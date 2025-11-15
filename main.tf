data "aws_availability_zones" "available" {
  state = "available"
}


module "vpc" {
  source                 = "./modules/vpc"
  project_name           = var.project_name
  cidr_block             = var.cidr_block
  public_subnet_block    = var.public_subnet_block
  private_subnet_block   = var.private_subnet_block
  aws_availability_zones = data.aws_availability_zones.available.names
  environment            = var.environment
  tags                   = var.tags
}

module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
  environment  = var.environment
  tags         = var.tags
}

module "alb" {
  source              = "./modules/alb"
  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.vpc.vpc_id
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  public_subnet_block = module.vpc.public_subnet_block
  aws_security_group  = module.security.alb_sg_id
  tags                = var.tags
}

module "compute" {
  source        = "./modules/compute"
  project_name  = var.project_name
  environment   = var.environment
  ami_id        = var.ami_id
  instance_type = var.instance_type
  web_sg        = module.security.web_sg_id
  tags          = var.tags
}
