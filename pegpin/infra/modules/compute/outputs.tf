output "private_ips" {
  value = oci_core_instance.this[*].private_ip
}

output "public_ips" {
  value = oci_core_instance.this[*].public_ip
}
