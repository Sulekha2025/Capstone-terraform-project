#capstone-project-terraform/modules/vpc/output . tf
#output of the vpc id
output "vpc_id" {
  value = aws_vpc.main.id
}

#output of the public subnet
output "private_subnet_block" {
  value = aws_subnet.private[*].id
}

#output of the private subnet
output "public_subnet_block" {
  value = aws_subnet.public[*].id
}