#capstone-project-terraform/modules/security/variable . tf 
#create the variable of the project name
variable "project_name" {
  description = "name of the project name"
  type        = string
}

#create the variable of the environment used for project
variable "environment" {
  description = "environment of the project like dev test and prod"
  type        = string
}

#create the variable of the tags
variable "tags" {
  description = "name of the tags to apply all resource to map"
  type        = map(string)
}

#create the variable of the vpc id
variable "vpc_id" {
  description = "vpc id of the block"
  type        = string
}