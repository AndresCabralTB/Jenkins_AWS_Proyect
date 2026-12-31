#/bin/bash!

ENV=$1
terraform init
terraform workspace select ${ENV}
terraform plan -var-file=envs/${ENV}.tfvars -out=tfplan

