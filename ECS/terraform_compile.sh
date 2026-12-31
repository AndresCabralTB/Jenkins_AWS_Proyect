#/bin/bash!

ENV=$1

if [ -z $ENV ]; then
    echo "Enter environment: ./terraform_compile.sh ENV"
else
    echo "Deploying..."
    terraform init
    terraform workspace select ${ENV}
    terraform plan -var-file=envs/${ENV}.tfvars -out=tfplan
    terraform apply "tfplan"
fi
