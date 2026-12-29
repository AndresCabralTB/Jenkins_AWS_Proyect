module "ECS_Module"{
    source                          = "./ECS-Conf"
    project_environment             = var.project_environment
    aws_account_id                  = var.aws_account_id
    desired_tasks                   = var.desired_tasks
    jenkins_image_name              = var.jenkins_image_name
    garafana_image_name             = var.garafana_image_name
    file_system_id                  = data.aws_efs_file_system.efs_file_system_id.id
    efs_dns_name                    = data.aws_efs_file_system.efs_file_system_id.dns_name
    enable_garafana                 = var.enable_garafana
    subnet_a                        = data.aws_subnet.subnet_A.id
    Baseline-EC2-Security-Group-Id  = data.aws_security_group.BastionHost_SG.id
    network_ip                      = var.network_ip
    jenkins_port                    = var.jenkins_port
    IAM_Instance_Profile            = var.iam_instance_profile
    ecs-task-role                   = aws_iam_role.ecs-task-role.arn
}
