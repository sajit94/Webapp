terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 8.6"
    }
  }

  backend "s3" {
    bucket                      = "pegpin-terraform-state"
    key                         = "pegpin/terraform.tfstate"
    region                      = "us-sanjose-1"
    use_path_style              = true
    use_lockfile                = true
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_s3_checksum            = true
  }
}

provider "oci" {
  tenancy_ocid     = var.tenancy_ocid
  user_ocid        = var.user_ocid
  fingerprint      = var.fingerprint
  private_key_path = var.private_key_path
  region           = var.region
}
