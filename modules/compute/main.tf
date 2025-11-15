#capstone-project-terraform/modules/compute/main.tf 
#create the resource of the launch template 
resource "aws_launch_template" "main" {
  name_prefix   = "my-app-1T-ABC"
  image_id      = var.ami_id
  instance_type = var.instance_type

  network_interfaces {
                        security_groups             = [var.web_sg]
                        associate_public_ip_address = false 
                     }
   tags          = merge(var.tags,{
                                      "name"         = "${var.project_name}-${var.environment}-web_1t"
                                      "environment"  = var.environment
                                  }
                         )
}