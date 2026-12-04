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

variable "tenancy_ocid" {
  type = string
}

variable "project" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "instance_count" {
  type    = number
  default = 2
}
