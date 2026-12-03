output "lb_public_ip" {
  value = oci_load_balancer_load_balancer.this.ip_addresses[0].ip_address
}

output "lb_ocid" {
  value = oci_load_balancer_load_balancer.this.id
}
