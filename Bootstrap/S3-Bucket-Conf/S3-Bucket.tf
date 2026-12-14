variable "project_environment" {
    type = string
}


#####################################################
###### CREATE BUCKETS (AKA FOLDERS)
#####################################################

# Jenkins buckets to store terraform state files of docker pipeline
resource "aws_s3_bucket" "jenkins-project-docker"{
    bucket = "jenkins-project-docker"
    tags = {
        Name = "jenkins-project-docker"
    }
    lifecycle {
        prevent_destroy = true
    }
}

# Jenkins buckets to store terraform state files of infrastructure pipeline
resource "aws_s3_bucket" "jenkins-project-infrastructure"{
    bucket = "jenkins-project-infrastructure"
    tags = {
        Name = "jenkins-project-infrastructure"
    }
    lifecycle {
        prevent_destroy = true
    }
}

# resource "aws_s3_bucket" "vpn_config_bucket"{
#     bucket = "cloud-cabral-ovpn-files"
#     tags = {
#         Name = "cloud-cabral-ovpn-files"
#     }
# }
# resource "aws_s3_bucket" "docker-volumes" {
#     bucket = "docker-volumes-bucket-cabral"
#     tags = {
#         Name = "docker-volumes-bucket-cabral"
#     }
#     lifecycle {
#         prevent_destroy = true
#     }
# }

# resource "aws_s3_bucket" "artifacts-cloud" {
#     bucket  = "artifacts-cabral-cloud"
#     tags    = {
#         Name = "extra-files"
#     }
#     lifecycle {
#         prevent_destroy = true
#     }
# }

#####################################################
###### CREATE OBJECTS WITHIN BUCKETS (AKA FOLDERS)
#####################################################

resource "aws_s3_object" "vpn_config_folder" {
    bucket = "cabral-terraform-${var.project_environment}"
    key    = "ovpn-files/"
}

resource "aws_s3_object" "docker_volumes_folder" {
    bucket = "cabral-terraform-${var.project_environment}"
    key    = "docker-volumes/${var.project_environment}/"  # Trailing slash makes it a folder
}

resource "aws_s3_object" "artifacts" {
    bucket = "cabral-terraform-${var.project_environment}"
    key    = "artifacts-cloud/"
}

# resource "aws_s3_bucket_public_access_block" "vpn_configs" {
#   bucket                  = aws_s3_bucket.vpn_config_bucket.id
#   block_public_acls       = true
#   block_public_policy     = true
#   ignore_public_acls      = true
#   restrict_public_buckets = true
#   depends_on              = [aws_s3_bucket.vpn_config_bucket]
# }