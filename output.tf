
output "app_url" {
  description = "URL to access the deployed web application"
  value       = "http://${aws_instance.app_server.public_ip}"
}

output "node_exporter" {

  description = "URL to access to node exporter"
  value       = "http://${aws_instance.app_server.public_ip}:9100"
}

output "prometheus_url" {
  description = "URL to access Prometheus UI"
  value       = "http://${aws_instance.monitoring_server.public_ip}:9090"
}

output "grafana_url" {
  description = "URL to access Grafana UI (default login: admin/admin)"
  value       = "http://${aws_instance.monitoring_server.public_ip}:3000"
}