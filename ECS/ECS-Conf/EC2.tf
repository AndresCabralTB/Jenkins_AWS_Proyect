variable "file_system_id"{
    type = string
}

variable "IAM_Instance_Profile"{
    type = string
}

data "aws_iam_instance_profile" "Baseline-Instance-Profile"{
    name = "${var.IAM_Instance_Profile}"
}

locals {
    Jenkins_Home = "/u01/app/Jenkins-Volume"
}

resource "aws_instance" "EC2_Instance_Jenkins" {
    #ami                         = "ami-0bbab131ebb18fcb4"
    launch_template{
      name = aws_launch_template.BastionHost_LaunchTemplate.name
    } 
    associate_public_ip_address = true
    availability_zone           = "us-east-1f"
    iam_instance_profile        =  data.aws_iam_instance_profile.Baseline-Instance-Profile.name
    instance_type               = "t3.medium"
    user_data_replace_on_change = true
    key_name                    = "EC2-Jenkins-Instance"
    timeouts {
        create = "15m"  # Increases wait time to 15 minutes
      }
    #private_dns_name_options {
    #    enable_resource_name_dns_a_record   = true
    #    hostname_type                       = "resource-name"
    #}
    user_data = <<-EOF
        #!/bin/bash
        sudo yum install -y amazon-efs-utils
        sudo yum update -y
        sudo yum install docker -y
        sudo service docker start
        sudo usermod -a -G docker ec2-user

        mkdir -p /etc/ecs/ && touch /etc/ecs/ecs.config
        echo "ECS_CLUSTER=${aws_ecs_cluster.docker-cluster.name}" >> /etc/ecs/ecs.config

        export JENKINS_HOME=${local.Jenkins_Home}
        export EFS_ID=${var.file_system_id}

        mkdir -p "$JENKINS_HOME"
        chown 1000:1000 "$JENKINS_HOME"

        grep -q " $JENKINS_HOME " /etc/fstab || \
            echo "$EFS_ID:/ $JENKINS_HOME efs _netdev,tls,nofail,x-systemd.automount 0 0" >> /etc/fstab

        systemctl daemon-reload
        mount -a
    EOF

    vpc_security_group_ids      = [aws_security_group.Jenkins-Security-Group.id, var.Baseline-EC2-Security-Group-Id]
    subnet_id                   = var.subnet_a

    root_block_device {
        delete_on_termination  = true
        volume_size = 25
        volume_type = "standard"

        tags = {
            Name = "Jenkins-ec2-root-block-device-${var.project_environment}"
        }
    }

    tags = {
        Name = "Jenkins-EC2-${var.project_environment}"
    }
}
