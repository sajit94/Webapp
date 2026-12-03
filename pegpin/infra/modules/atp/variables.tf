variable "compartment_id" {
  type = string
}

variable "db_admin_password" {
  type      = string
  sensitive = true
}
