resource "oci_database_autonomous_database" "this" {
  compartment_id          = var.compartment_id
  db_name                 = "PEGPIN"
  display_name            = "PEGPIN"
  is_free_tier            = true
  db_workload             = "OLTP"
  license_model           = "LICENSE_INCLUDED"
  compute_model           = "ECPU"
  compute_count           = 2
  data_storage_size_in_gb = 20
  admin_password          = var.db_admin_password

  # OCI rejects ECPU updates for an existing Always Free database.
  lifecycle {
    ignore_changes = [compute_count]
  }
}
