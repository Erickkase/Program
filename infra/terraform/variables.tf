variable "project_name" { type = string default = "diagnostico" }
variable "env"          { type = string } # qa | main

variable "aws_region"   { type = string default = "us-east-1" }

variable "instance_type" { type = string default = "t3.micro" }

variable "asg_min"     { type = number default = 2 }
variable "asg_max"     { type = number default = 3 }
variable "asg_desired" { type = number default = 2 }

variable "ssh_cidr" { type = string default = "" } # e.g. "1.2.3.4/32"

# Docker images (recommended: push to Docker Hub)
variable "dockerhub_user" { type = string } # e.g. "erickkase"
variable "frontend_image" { type = string default = "diagnostico-frontend:latest" }
variable "backend_image"  { type = string default = "diagnostico-backend:latest" }

# RDS
variable "db_instance_class" { type = string default = "db.t3.micro" }
variable "db_name"           { type = string default = "diagnostico" }
variable "db_user"           { type = string default = "diagnostico" }
variable "db_password"       { type = string sensitive = true }
