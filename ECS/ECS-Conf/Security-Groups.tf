variable "network_ip"{
  type = string
}

#### EFS Security Group #### 
resource "aws_security_group" "EFS-Security-Group" {
  name        = "EFS-Security-Group-${var.project_environment}"
  description = "Security Group for EFS"
  vpc_id      = data.aws_vpc.vpc.id

  tags = {
    Name = "EFS-Security-Group-${var.project_environment}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "EFS-Ingress-Rules" {
  security_group_id                   = aws_security_group.EFS-Security-Group.id
  referenced_security_group_id        = aws_security_group.Jenkins-Security-Group.id
  from_port                           = 2049
  ip_protocol                         = "tcp"
  to_port                             = 2049

  tags = {
    Name = "EFS-Ingress-Rules-${var.project_environment}"
  }

}

resource "aws_vpc_security_group_egress_rule" "EFS-Engress-Rules" {
  security_group_id   = aws_security_group.EFS-Security-Group.id
  referenced_security_group_id        = aws_security_group.Jenkins-Security-Group.id
  from_port                           = 2049
  ip_protocol                         = "tcp"
  to_port                             = 2049
  
  tags = {
    Name = "EFS-Engress-Rules-${var.project_environment}"
  }
}

#### Jenkins Security Group #### 
resource "aws_security_group" "Jenkins-Security-Group" {
  name        = "Jenkins-Security-Group-${var.project_environment}"
  description = "Security Group for Jenkins Container"
  vpc_id      = data.aws_vpc.vpc.id

  tags = {
    Name = "Jenkins-Security-Group-${var.project_environment}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "Jenkins-Ingress-Rules-Baseline-EC2" {
  security_group_id                     = aws_security_group.Jenkins-Security-Group.id
  referenced_security_group_id          = var.Baseline-EC2-Security-Group-Id
  from_port                             = 22
  ip_protocol                           = "tcp"
  to_port                               = 22

  tags = {
    Name = "Jenkins-Baseline-EC2-Security-Group-${var.project_environment}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "Jenkins-Ingress-Rules-Network-Ip" {
  security_group_id                     = aws_security_group.Jenkins-Security-Group.id
  #referenced_security_group_id          = aws_security_group.EFS-Security-Group.id
  cidr_ipv4                             = "${var.network_ip}"
  from_port                             = "${var.jenkins_port}"
  ip_protocol                           = "tcp"
  to_port                               = "${var.jenkins_port}"

  tags = {
    Name = "Jenkins-Network-Ip-Security-Group-${var.project_environment}"
  }
}

resource "aws_vpc_security_group_egress_rule" "Jenkins-Engress-Rules" {
  security_group_id                     = aws_security_group.Jenkins-Security-Group.id
  referenced_security_group_id          = aws_security_group.EFS-Security-Group.id
  #cidr_ipv4 = "0.0.0.0/0"
  from_port                             = 2049
  ip_protocol                           = "tcp"
  to_port                               = 2049

  tags = {
    Name = "Jenkins-EFS-Egress-${var.project_environment}"
  }
}

output "EFS-Security-Group-Id"{
  value = aws_security_group.EFS-Security-Group.id
}