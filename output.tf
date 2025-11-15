#capstone-project-terraform/output .tf 
#output of the load balacer 

output "load_balancer_dns" {
  value = module.alb.alb_dns_name
}