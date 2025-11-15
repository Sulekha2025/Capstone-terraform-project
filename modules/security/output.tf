#capstone-project-terraform/modules/security/output . tf
#output of the application  load balancer
# Output for ALB security group
output "alb_sg_id" {
  value = aws_security_group.alb_sg.id
}

# Output for Web Server security group
output "web_sg_id" {
  value = aws_security_group.web_sg.id
}
