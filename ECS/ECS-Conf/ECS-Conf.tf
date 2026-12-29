variable "project_environment"{
    type = string
}

variable "aws_account_id"{
    type = string
}

variable "desired_tasks" {
    type = number
}

variable "jenkins_image_name" {
  type = string
}

variable "garafana_image_name"{
  type = string
}

variable "enable_garafana" {
    type = bool
}

variable "subnet_a"{
  type = string
}

variable "ecs-task-role"{
    type = string
} 

data "aws_vpc" "vpc"{
    filter {
        name   = "tag:Name"
        values = ["Baseline-VPC-Terraform-Project"]
  }
}

#Create the ECS Cluster for all PROD ECS Services
resource "aws_ecs_cluster" "docker-cluster" {
    name = "containers-cluster-${var.project_environment}"
}




