variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH on port 22"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}

variable "project_name" {
  description = "Project tag for the EC2 instance"
  type        = string
  default     = "Maven-learning-repo"
}

variable "app_port" {
  description = "Application port for Spring Boot"
  type        = number
  default     = 8080
}

variable "app_cidr_blocks" {
  description = "CIDR blocks allowed to access the application port"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}