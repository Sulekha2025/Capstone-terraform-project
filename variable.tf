############################################
# General Project Variables
############################################

# Project name
variable "project_name" {
  description = "The name of the project used for tagging AWS resources"
  type        = string
  default     = "capstone-app"
}

# AWS region
variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Environment name (e.g., dev, stage, prod)"
  type        = string
  default     = "dev"
}

# Common tags
variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
    CreatedBy = "DevOpsTeam"
  }
}

############################################
# VPC Configuration
############################################

# VPC CIDR block
variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# Public subnet CIDRs
variable "public_subnet_block" {
  description = "List of public subnet CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

# Private subnet CIDRs
variable "private_subnet_block" {
  description = "List of private subnet CIDRs"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

# Availability Zones (optional)
variable "aws_availability_zones" {
  description = "List of availability zones to deploy subnets"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

############################################
# EC2 Compute Configuration
############################################

# EC2 AMI ID
variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = ""
}

# Instance type
variable "instance_type" {
  description = "EC2 instance type for the web server"
  type        = string
  default     = "t3.small"
}

############################################
# Auto Scaling Group Configuration
############################################

# Minimum number of instances
variable "asg_min_size" {
  description = "Minimum number of instances in the Auto Scaling Group"
  type        = number
  default     = 2
}

# Maximum number of instances
variable "asg_max_size" {
  description = "Maximum number of instances in the Auto Scaling Group"
  type        = number
  default     = 4
}

# Desired number of instances
variable "asg_desired_capacity" {
  description = "Desired number of instances at launch"
  type        = number
  default     = 2
}

############################################
# Security and Networking
############################################

# Allowed HTTP CIDR
variable "allowed_http_cidr" {
  description = "CIDR blocks allowed to access the Application Load Balancer"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
