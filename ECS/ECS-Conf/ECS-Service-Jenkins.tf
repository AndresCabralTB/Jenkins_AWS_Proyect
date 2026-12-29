variable "Baseline-EC2-Security-Group-Id"{
    type = string
}

variable "jenkins_port"{
    type = number
}

variable "efs_dns_name" {
    type = string
}

#Create the Jenkins Service
resource "aws_ecs_service" "Jenkins-Service" {
    name                        = "jenkins-service-${var.project_environment}"
    iam_role                    = data.aws_iam_instance_profile.Baseline-Instance-Profile.arn
    cluster                     = aws_ecs_cluster.docker-cluster.id
    task_definition             = aws_ecs_task_definition.jenkins-task.arn
    desired_count               = var.desired_tasks
    launch_type                 = "EC2"  # or "EC2"
    enable_execute_command      = true        # add to allow connections to the docker container
    
    
    network_configuration {                                        # block, not = {}
        assign_public_ip = true
        security_groups  = [aws_security_group.Jenkins-Security-Group.id, var.Baseline-EC2-Security-Group-Id]
        subnets          = [var.subnet_a]             # must be a list
    }
}

# Create the task definition for the Jenkins ECS Task
resource "aws_ecs_task_definition" "jenkins-task" {
    family                   = var.project_environment
    network_mode             = "awsvpc"        # required for Fargate
    requires_compatibilities = ["EC2"]     # required for Fargate
    cpu                      = "1024"           # task-level, not container-level
    memory                   = "2048"           # task-level
    execution_role_arn       = data.aws_iam_role.ecs-task-role.arn
    task_role_arn            = data.aws_iam_role.ecs-task-role.arn  # runtime permissions

    volume {
        name = "jenkins-home"
        efs_volume_configuration {
            file_system_id = data.aws_efs_file_system.efs_id.id
            root_directory = "/jenkins_home" #Set the root so that it starts from / and uses the value in containerPath to actually mount the EFS
        }

        /*docker_volume_configuration {
            scope = "shared"
            autoprovision = true
            driver = "local"

            driver_opts = {
                "type"      = "nfs"
                "device"    = "${var.efs_dns_name}:/jenkins_home"
                "o"         = "addr=${var.efs_dns_name},rsize=1048576,wsize=1048576,hard,timeo=600,retrans=2,noresvport"
            }
        }*/
    }

    container_definitions = jsonencode([
        {
        name      = "jenkins-task-${var.project_environment}"
        image     = "${var.aws_account_id}.dkr.ecr.us-east-1.amazonaws.com/docker-images-repo-${var.project_environment}:${var.jenkins_image_name}"
        cpu       = 1024
        memory    = 2048
        essential = true
        portMappings = [
            {
            containerPort = "${var.jenkins_port}"
            hostPort      = "${var.jenkins_port}"
            }
        ]
        
        mountPoints = [
            {
                sourceVolume  = "jenkins-home"    # must match volume name above in line 35
                containerPath = "/var/jenkins_home"
                readOnly      = false
            }
        ]
        # Logging config
        logConfiguration = {
            logDriver = "awslogs"
            options = {
            awslogs-group         = "/ecs/jenkins/${var.project_environment}"
            awslogs-region        = "us-east-1"
            awslogs-stream-prefix = "ecs"
            }
        }
        }
    ])
}
