output "lb_public_ip" {
  value = module.loadbalancer.lb_public_ip
}

output "vm_private_ip" {
  value = module.compute.private_ips[0]
}

output "public_ips" {
  value = module.compute.public_ips
}

output "bucket_name" {
  value = "PegPin"
}

output "atp_name" {
  value = module.atp.db_name
}
