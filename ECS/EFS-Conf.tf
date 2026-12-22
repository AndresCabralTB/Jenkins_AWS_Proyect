data "aws_subnet" "subnet_A" {
  filter {
    name   = "tag:Name"
    values = ["Baseline-Subnet-A"]
  }
} 

data "aws_security_group" "BastionHost_SG"{
    filter {
    name   = "tag:Name"
    values = ["Baseline-SecurityGroup-EC2"]
  }
}

data "aws_efs_file_system" "efs_file_system_id" {
  file_system_id = "fs-0dd2c88f4b3f57e1b"
}

data "aws_iam_role" "ecs-task-role"{
    name = "ecs-role-${var.project_environment}"
}

#This is the security group that allows the EFS (or any other) to be mounted to the Baseline EC2 Instance
data "aws_security_group" "Baseline-SecurityGroup-EFS" {
  id = "sg-00a8493e787c70824"
}

# resource "aws_efs_file_system" "efs_system" {
#   creation_token = "efs-docker-volumes-${var.project_environment}"
#   encrypted = true

#   tags = {
#     Name = "efs-docker-volumes-${var.project_environment}"
#   }
# }

resource "aws_efs_mount_target" "efs_mount_target" {
  file_system_id    = data.aws_efs_file_system.efs_file_system_id.id
  subnet_id         = data.aws_subnet.subnet_A.id
  #security_groups   = [data.aws_security_group.BastionHost_SG.id, module.Docker_Module.EFS-Security-Group-Id]
  security_groups   = [module.Docker_Module.EFS-Security-Group-Id, data.aws_security_group.Baseline-SecurityGroup-EFS.id]
}

# output "efs_system_id" {
#     value = data.aws_efs_file_system.efs_file_system_id
# }

# variable "BastionHost_SG_id"{
#     type = string
# }