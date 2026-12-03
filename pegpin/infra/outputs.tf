output "lb_public_ip" {
  value = module.loadbalancer.lb_public_ip
}

output "vm_private_ip" {
  value = module.compute.private_ip
}

output "bucket_name" {
  value = "pegpin-terraform-state"
}

output "atp_name" {
  value = module.atp.db_name
}
