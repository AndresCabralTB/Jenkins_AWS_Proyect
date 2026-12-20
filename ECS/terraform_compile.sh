#/bin/bash!

terraform init
terraform workspace select test
terraform plan -var-file=envs/test.tfvars -out=test_plan.tfplan

