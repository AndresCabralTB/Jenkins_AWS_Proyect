terraform { 
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

    backend "s3" {
        bucket = "cabral-terraform-${var.project_environment}/jenkins-project-bootstrap"
        key    = "terraform.tfstate"
        region = "us-east-1"
    }

}

#s3://cabral-terraform-test/jenkins-project-bootstrap/

provider "aws" {
  region = var.project_region
}
