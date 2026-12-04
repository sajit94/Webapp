module "network" {
  source = "./modules/network"

  compartment_id = var.compartment_ocid
  project        = var.project
  admin_cidr     = var.admin_cidr
}

module "compute" {
  source = "./modules/compute"

  compartment_id = var.compartment_ocid
  tenancy_ocid   = var.tenancy_ocid
  project        = var.project
  subnet_id      = module.network.public_subnet_id
  ssh_public_key = var.ssh_public_key
  instance_count = 2
}

module "loadbalancer" {
  source = "./modules/loadbalancer"

  compartment_id = var.compartment_ocid
  project        = var.project
  subnet_id      = module.network.public_subnet_id
  backend_ips    = module.compute.private_ips
}

module "atp" {
  source = "./modules/atp"

  compartment_id    = var.compartment_ocid
  db_admin_password = var.db_admin_password
}
