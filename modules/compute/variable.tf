#capstone-project-terraform/modules/compute/variable.tf 
#create the variable of the project name
variable "project_name" {
  description = "name of the project name"
  type        = string 
}

#create the variable of the tags
variable "tags" {
  description = "tags to apply and map resource"
  type        = map(string)
}

#create the variable of the environment
variable "environment" {
  description = "environment of the project dev and testing prod"
  type        = string
}

#create the variable of the instance type
variable "instance_type" {
  description = "instance type of the EC2"
  type        = string
}

#create the variable of the ami id
variable "ami_id" {
  description = "ami id of the ec2 instance"
  type        = string
}

#create the variable of the security group of the ec2 instance
variable "web_sg" {
  description = "security group to each ec2 instance"
  type        = string
}