# TerraPulse

**TerraPulse** is a simple cloud monitoring project built with **Terraform**, **AWS**, **Prometheus**, **Node Exporter**, and **Grafana**.

With just one Terraform command, it creates two AWS servers:
1. **App Server:** Runs a sample Amazon clone website and **Node Exporter** (to collect server metrics like CPU, RAM, and disk usage).
2. **Monitoring Server:** Runs **Prometheus** (to collect and store metrics) and **Grafana** (to show those metrics in nice dashboards).

---

## How It Works

1. Terraform creates two EC2 servers and their security groups on AWS.
2. On the **App Server**, it installs Nginx, deploys the website, and starts Node Exporter on port `9100`.
3. On the **Monitoring Server**, it installs Prometheus and Grafana.