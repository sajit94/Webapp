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

variable "project" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "backend_ips" {
  type = list(string)
}
