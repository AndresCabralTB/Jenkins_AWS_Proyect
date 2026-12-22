module "SecurityGroups_Module" {
  source                          = "./Security-Groups-Conf"
  vpc_id                          = var.vpc_id
  allowed_hosts                   = var.allowed_hosts
  TerraformDB_SecurityGroup_Id    = var.TerraformDB_SecurityGroup_Id
  project_environment             = var.project_environment
  deploy_private_resources        = var.deploy_private_resources
}

output "BastionHost_SecurityGroup_Id" {
  value = module.SecurityGroups_Module.BastionHostSecurityGroup_Id_Output
}

output "PrivateHost_SecurityGroup_Id" {
  value = one(module.SecurityGroups_Module.PrivateHostSecurityGroup_Id_Output[*])
}

output "ecs_jenkins_securitygroup_id"{
    value = module.SecurityGroups_Module.ecs_jenkins_securitygroup_id
}