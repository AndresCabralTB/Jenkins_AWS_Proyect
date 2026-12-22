
resource "aws_security_group" "ecs_task_securitygroup" {
  name        = "ecs-task-securitygroup-${var.project_environment}"
  description = "Security Group for the ECS Jenkins Service"
  vpc_id      = var.vpc_id

  tags = {
    Name = "ecs-task-sg-${var.project_environment}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "ecs_task_securitygroup_ingress" {
    for_each = toset(var.allowed_hosts)
    cidr_ipv4 = each.key
    security_group_id = aws_security_group.ecs_task_securitygroup.id
    ip_protocol       = "tcp"
    tags = {
        Name = "IngressRule-ECS-Task-SG-${var.project_environment}"
        }
}

resource "aws_vpc_security_group_egress_rule" "ecs_task_securitygroup_egress" {
    for_each = toset(var.allowed_hosts)
    cidr_ipv4 = each.key
    security_group_id = aws_security_group.ecs_task_securitygroup.id
    ip_protocol       = "tcp"
    tags = {
        Name = "EgressRule-ECS-Task-SG-${var.project_environment}"
        }
}

output "ecs_jenkins_securitygroup_id"{
    value = aws_security_group.ecs_task_securitygroup.id
}