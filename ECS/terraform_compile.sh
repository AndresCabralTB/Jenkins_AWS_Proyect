#/bin/bash!

ENV=$1 
ACTION=$2

if [ -z $ENV ]; then
    echo "Enter environment: ./terraform_compile.sh {ENV} {ACTION}"
    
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
        echo "Enter environment: ./terraform_compile.sh {ENV} {ACTION}"
    fi
fi
