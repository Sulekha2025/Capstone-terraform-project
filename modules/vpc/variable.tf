#cpaston-project-terraform/modules/vpc/variable. tf
#variable of the project name
variable "project_name" {
  description = "name of the project name"
  type        = string
}

#variable of the environment 
variable "environment" {
  description = "enviroment of the project like dev test and prod"
  type        = string
}

#variable of the tags
variable "tags" {
  description = "tags to apply all resource to map"
  type        = map(string)
}

#variable of the vpc cidr blocks
variable "cidr_block" {
  description = "CIDR blocks of the vpc"
  type        = string
}

#variable of the public subnet block
variable "public_subnet_block" {
  description = "name of the public subnet block"
  type        = list(string)
}

#variable of the private subnet block
variable "private_subnet_block" {
  description = "name of the private subnet block"
  type        = list(string)
}

#variable of the availability zones
variable "aws_availability_zones" {
  description = "aws availability zones of the subnet"
  type        = list(string)
}