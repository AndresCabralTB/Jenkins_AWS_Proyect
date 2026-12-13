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

variable "efs_id"{
    type = string
}

variable "enable_garafana" {
    type = bool
}

variable "vpc_id"{
  type = string
}

variable "subnet_a"{
  type = string
}

/* data "aws_vpc" "vpc"{
    filter {
        name   = "tag:Name"
        values = ["VPC-Terraform-${var.project_environment}"]
  }
}

data "aws_subnet" "subnet_A" {
  filter {
    name   = "tag:Name"
    values = ["VPC-Subnet-A-Terraform-${var.project_environment}"]
  }
} */

/* data "aws_efs_file_system" "efs_tag" {
  tags = {
    Name = "efs-docker-volumes-${var.project_environment}"
  }
} */

data "aws_iam_role" "ecs-task-role"{
    name = "ecs-role-${var.project_environment}"
}

#Create the ECS Cluster for all PROD ECS Services
resource "aws_ecs_cluster" "docker-cluster" {
    name = "containers-cluster-${var.project_environment}"
}




