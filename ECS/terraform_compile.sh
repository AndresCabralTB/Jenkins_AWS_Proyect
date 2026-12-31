#/bin/bash!

$1=ENV

terraform init
terraform workspace select ${ENV}
terraform plan -var-file=envs/${ENV}.tfvars -out=tfplan

