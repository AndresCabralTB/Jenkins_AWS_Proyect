variable "vpc_id" {
  type = string
}

variable "allowed_hosts" {
  type = list
}

variable "project_environment" {
  type = string
}
##########################################################################
# CREATE THE SECURITY GROUP FOR THE BASTION HOST (ATTACH IT TO THE EFS TOO)
##########################################################################

resource "aws_security_group" "BastionHostSG" {
    name = "Bastion-Host-Security-Group-${var.project_environment}"
    vpc_id = var.vpc_id
    description = "Security Group for the Bastion Host - ${var.project_environment}"

    tags = {
      Name = "Bastion-Host-Security-Group-${var.project_environment}"
    }
}
##########################################################################
# CREATE THE INGRESS RULE OF THE BASTION HOST
##########################################################################

resource "aws_vpc_security_group_ingress_rule" "BastionHostIngress" {
    for_each = toset(var.allowed_hosts)
    cidr_ipv4 = each.key
    description = "Allow connections from Mac - ${var.project_environment}"
    from_port = 22
    ip_protocol = "tcp"
    to_port = 22
    security_group_id = aws_security_group.BastionHostSG.id

    tags = {
        Name = "IngressRule-BastionHost-SG-${var.project_environment}"
    }
}

##########################################################################
# CREATE THE EGRESS RULE OF THE BASTION HOST
##########################################################################

resource "aws_vpc_security_group_egress_rule" "BastionHostEgress" {
    cidr_ipv4 = "0.0.0.0/0" # Allow connection to access the internet
    ip_protocol = "-1"
    security_group_id = aws_security_group.BastionHostSG.id
    #referenced_security_group_id = aws_security_group.PrivateHostSG.id
    tags = {
      Name = "EgressRule-BastionHost-SG-${var.project_environment}"
    }
}

output "BastionHostSecurityGroup_Id_Output" {
  value = aws_security_group.BastionHostSG.id
}