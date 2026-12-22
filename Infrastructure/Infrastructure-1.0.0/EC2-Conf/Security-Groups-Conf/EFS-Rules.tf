resource "aws_vpc_security_group_ingress_rule" "EFSIngress" {
    cidr_ipv4 = "0.0.0.0/0"
    description = "Allow connections for EFS"
    from_port = 2049
    to_port = 2049
    ip_protocol = "tcp"
    security_group_id = aws_security_group.BastionHostSG.id
    #referenced_security_group_id = aws_security_group.BastionHostSG.id #Reference itself because we will be assigned the rules to the Security Group of the Bastion Host, which is the same as the EFS
    tags = {
        Name = "EFS-IngressRule-BastionHost-SG-${var.project_environment}"
    }
}

resource "aws_vpc_security_group_egress_rule" "EFSEgress" {
    cidr_ipv4 = "0.0.0.0/0" # Allow connection to access the internet
    description = "Allow connections for EFS"
    from_port = 2049
    to_port = 2049
    ip_protocol = "tcp"
    security_group_id = aws_security_group.BastionHostSG.id
    #referenced_security_group_id = aws_security_group.BastionHostSG.id #Reference itself because we will be assigned the rules to the Security Group of the Bastion Host, which is the same as the EFS
    #referenced_security_group_id = aws_security_group.PrivateHostSG.id
    tags = {
      Name = "EFS-EgressRule-BastionHost-SG-${var.project_environment}"
    }
}