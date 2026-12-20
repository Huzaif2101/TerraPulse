provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "app_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  user_data = join("\n", [
    file("${path.module}/scripts/app-setup.sh"),
    file("${path.module}/scripts/node-exporter-setup.sh")

  ])
  tags = {
    Name = "App-server"
  }

}


resource "aws_instance" "monitoring_server" {
  depends_on             = [aws_instance.app_server]
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.monitoring_sg.id]
  user_data = replace(
    file("${path.module}/scripts/monitoring-setup.sh"),
    "target_ip",
    aws_instance.app_server.public_ip
  )
  tags = {
    Name = "Monitoring-server"
  }


}
