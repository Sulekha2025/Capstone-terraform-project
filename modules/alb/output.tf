#capstone-project-terraform/module/alb
# output of the application load balancer
output "alb_dns_name" {
  value = aws_lb.app_lb.dns_name
}
#output of the target group 
output "target_group_arn" {
  value = aws_lb_target_group.web_tg.arn
}
