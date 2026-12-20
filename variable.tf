variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "ap-south-1"
}

variable "ami_id" {

  description = "Id of the AMI for server "
  type        = string
}
variable "instance_type" {
  description = "EC2 instance type for both servers"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of AWS EC2 key pair "
  type        = string
}

variable "allowed_ssh_cidr" {
  description = " public IP in CIDR  for SSH access"
  type        = string
  default     = "0.0.0.0/0"
}

