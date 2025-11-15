#capstone-project-terraform/modules/alb/variable . tf 
#create the variable of the project name
variable "project_name" {
  description = "name of the project"
  type        = string
}

#create the variable of the environment of the project
variable "environment" {
  description = "name of the project environment of dev test and prod"
  type        = string
}

#create the variable of the tags 
variable "tags" {
  description = "tags of the apply of all resource to map"
  type        = map(string)
}


#create the variable of the security group
variable "aws_security_group" {
  description = "security group of application load application"
  type        = string
}
#create the variable of the ami id 
variable "ami_id" {
  description = "the ami id of the ec2 instance "
  type        = string
}

#create the instance type
variable "instance_type" {
  description = "instance type of ec2 instance"
  type        = string
}

#create the variable of the public subnet
variable "public_subnet_block" {
  description = "CIDR of the public subnet"
  type        = list(string)
}

variable "vpc_id" {
  type = string
}
