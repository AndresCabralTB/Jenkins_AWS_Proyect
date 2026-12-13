
resource "aws_security_group" "ecs_task_securitygroup" {
  name        = "ecs-task-securitygroup-${var.project_environment}"
  description = "Allow all traffic"
  vpc_id      = var.vpc_id

  tags = {
    Name = "ecs-task-sg-${var.project_environment}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "ecs_task_securitygroup_ingress" {
  security_group_id = aws_security_group.ecs_task_securitygroup.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  tags = {
      Name = "IngressRule-ECS-Task-SG-${var.project_environment}"
    }
}

resource "aws_vpc_security_group_egress_rule" "ecs_task_securitygroup_egress" {
  security_group_id = aws_security_group.ecs_task_securitygroup.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
  tags = {
      Name = "EgressRule-ECS-Task-SG-${var.project_environment}"
    }
}

output "ecs_jenkins_securitygroup_id"{
    value = aws_security_group.ecs_task_securitygroup.id
}