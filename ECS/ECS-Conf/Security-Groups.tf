resource "aws_security_group" "Jenkins-Security-Group" {
  name        = "Allow SSH"
  description = "Allow SSH for Jenkins Container"
  vpc_id      = data.aws_vpc.vpc.id

  tags = {
    Name = "Allow SSH"
  }
}

resource "aws_vpc_security_group_ingress_rule" "Jenkins-Ingress-Rules" {
  security_group_id                     = aws_security_group.Jenkins-Security-Group.id
  referenced_security_group_id          = var.BastionHost_SecurityGroup_ID
  from_port                             = 22
  ip_protocol                           = "tcp"
  to_port                               = 22
}


resource "aws_vpc_security_group_egress_rule" "Jenkins-Engress-Rules" {
  security_group_id                     = aws_security_group.Jenkins-Security-Group.id
  referenced_security_group_id          = var.BastionHost_SecurityGroup_ID
  from_port                             = 22
  ip_protocol                           = "tcp"
  to_port                               = 22
}
