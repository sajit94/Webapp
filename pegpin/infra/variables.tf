variable "tenancy_ocid" {
  type = string
}

variable "user_ocid" {
  type = string
}

variable "fingerprint" {
  type = string
}

variable "private_key_path" {
  type = string
}

variable "compartment_ocid" {
  type = string
}

variable "region" {
  type    = string
  default = "us-sanjose-1"
}

variable "project" {
  type    = string
  default = "pegpin"
}

variable "ssh_public_key" {
  type = string
}

variable "admin_cidr" {
  type        = string
  default     = ""
  description = "Public IP in /32 form for SSH access; leave empty to disable SSH ingress."
}

variable "db_admin_password" {
  type      = string
  sensitive = true
}
