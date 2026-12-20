#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

# 1. Install dependencies
apt-get update -y
apt-get install -y adduser libfontconfig1 wget tar

# 2. Install Prometheus
PROMETHEUS_VERSION="2.53.1"
cd /tmp
wget -q "https://github.com/prometheus/prometheus/releases/download/v${PROMETHEUS_VERSION}/prometheus-${PROMETHEUS_VERSION}.linux-amd64.tar.gz"
tar -xf "prometheus-${PROMETHEUS_VERSION}.linux-amd64.tar.gz"

mkdir -p /etc/prometheus /var/lib/prometheus
cp "prometheus-${PROMETHEUS_VERSION}.linux-amd64/prometheus" /usr/local/bin/
cp "prometheus-${PROMETHEUS_VERSION}.linux-amd64/promtool" /usr/local/bin/
cp -r "prometheus-${PROMETHEUS_VERSION}.linux-amd64/consoles" /etc/prometheus/
cp -r "prometheus-${PROMETHEUS_VERSION}.linux-amd64/console_libraries" /etc/prometheus/
rm -rf "prometheus-${PROMETHEUS_VERSION}.linux-amd64"*

cat <<'EOF' > /etc/prometheus/prometheus.yml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: 'app_server_metrics'
    scrape_interval: 5s
    static_configs:
      - targets: ['target_ip:9100']
EOF

useradd --no-create-home --shell /bin/false prometheus || true
chown -R prometheus:prometheus /etc/prometheus /var/lib/prometheus
chown prometheus:prometheus /usr/local/bin/prometheus /usr/local/bin/promtool

cat <<EOF > /etc/systemd/system/prometheus.service
[Unit]
Description=Prometheus Monitoring Server
After=network-online.target
Wants=network-online.target

[Service]
User=prometheus
Group=prometheus
Type=simple
ExecStart=/usr/local/bin/prometheus \
    --config.file=/etc/prometheus/prometheus.yml \
    --storage.tsdb.path=/var/lib/prometheus/ \
    --web.console.templates=/etc/prometheus/consoles \
    --web.console.libraries=/etc/prometheus/console_libraries

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable prometheus
systemctl start prometheus

# 3. Install Grafana Enterprise
GRAFANA_VERSION="11.1.4"
cd /tmp
wget -q "https://dl.grafana.com/enterprise/release/grafana-enterprise_${GRAFANA_VERSION}_amd64.deb"
dpkg -i "grafana-enterprise_${GRAFANA_VERSION}_amd64.deb" || apt-get install -f -y
rm -f "grafana-enterprise_${GRAFANA_VERSION}_amd64.deb"

systemctl daemon-reload
systemctl enable grafana-server
systemctl start grafana-server