#/bin/bash!

ENV=$1 
ACTION=$2

if [ -! -z $ENV ]; then    
    if [ $ACTION == "deploy" ]; then
        echo "Deploying..."
        terraform init
        terraform workspace select ${ENV}
        terraform plan -var-file=envs/${ENV}.tfvars -out=tfplan
        terraform apply "tfplan"
    
    elif [ $ACTION == "destroy"]; then
        echo "Deleting..."
        terraform init
        terraform workspace select ${ENV}
        terraform plan --destroy -var-file=envs/${ENV}.tfvars -out=tfplan
        terraform apply "tfplan"
    else
        echo "Usage: ./terraform_compile.sh {ENV} {ACTION}"
    fi
else 
    echo "Usage: ./terraform_compile.sh {ENV} {ACTION}"
fi
