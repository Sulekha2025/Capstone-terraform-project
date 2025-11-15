#capstone-project-terraform/modules/vpc/main
#create the vpc
resource "aws_vpc" "main" {
  cidr_block           = var.cidr_block
  enable_dns_hostnames = true #address to the ip address
  enable_dns_support   = true #allow to the ip address

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-vpc"
    "environment" = var.environment
    }
  )



}

#create the resource of internet gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-igw"
    "environment" = var.environment
    }
  )
}

#create the resource of the nat gateway
resource "aws_eip" "nat_gateway" {
  domain = "vpc"

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-epi_nat_gateway"
    "environment" = var.environment
    }
  )
}

#create the resource of the public subnet
resource "aws_subnet" "public" {
  count                   = length(var.public_subnet_block)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_block[count.index]
  availability_zone       = var.aws_availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-public_subnet-${var.aws_availability_zones[count.index]}"
    "environment" = var.environment
    }
  )
}

#create the resource of the private subnet
resource "aws_subnet" "private" {
  count                   = length(var.private_subnet_block)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.private_subnet_block[count.index]
  availability_zone       = var.aws_availability_zones[count.index]
  map_public_ip_on_launch = false

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-private_subnet-${var.aws_availability_zones[count.index]}"
    "environment" = var.environment
    }
  )
}

#create the resource of the route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-public_rt"
    "environment" = var.environment
    }
  )
}
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = merge(var.tags, {
    "name"        = "${var.project_name}-${var.environment}-private_rt"
    "environment" = var.environment
    }
  )
}

#create the resource of the route table connect to public subnet
resource "aws_route" "aws_internet_gateway" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0" #anywhere
  gateway_id             = aws_internet_gateway.main.id


}

#create the resource of the private route table connect to nat gateway
resource "aws_route" "epi_nat_gateway" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0" #anywhere
  nat_gateway_id         = aws_eip.nat_gateway.id
}

#create the resource of the public subnet association 
resource "aws_route_table_association" "public" {
  count          = length(var.public_subnet_block)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

#create the resource of the private subnet association
resource "aws_route_table_association" "private" {
  count          = length(var.private_subnet_block)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}