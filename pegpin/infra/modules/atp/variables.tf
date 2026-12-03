terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 8.6"
    }
  }
}

variable "compartment_id" {
  type = string
}

variable "db_admin_password" {
  type      = string
  sensitive = true
}
