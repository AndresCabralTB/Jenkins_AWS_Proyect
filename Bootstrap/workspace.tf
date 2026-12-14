terraform { 
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

    backend "s3" {
        region = "us-east-1"
    }

}

#s3://cabral-terraform-test/jenkins-project-bootstrap/

provider "aws" {
  region = var.project_region
}
