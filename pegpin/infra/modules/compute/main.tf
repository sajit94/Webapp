data "oci_identity_availability_domains" "ads" {
  compartment_id = var.tenancy_ocid
}

data "oci_core_images" "oracle_linux_9" {
  compartment_id           = var.compartment_id
  operating_system         = "Oracle Linux"
  operating_system_version = "9"
  shape                    = "VM.Standard.E2.1.Micro"
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}

resource "oci_core_instance" "this" {
  count               = var.instance_count
  compartment_id      = var.compartment_id
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  display_name        = "${var.project}-vm-${count.index + 1}"
  fault_domain        = "FAULT-DOMAIN-${count.index % 3 + 1}"
  shape               = "VM.Standard.E2.1.Micro"

  create_vnic_details {
    subnet_id        = var.subnet_id
    assign_public_ip = true
  }

  source_details {
    source_type = "image"
    source_id   = data.oci_core_images.oracle_linux_9.images[0].id
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data = base64encode(<<-CLOUDINIT
    #cloud-config
    runcmd:
      - dnf install -y nginx iptables-services
      - printf 'PegPin is up on %s\n' "$(hostname)" > /usr/share/nginx/html/index.html
      - systemctl enable --now nginx
      - systemctl enable --now iptables
      - iptables -I INPUT -p tcp --dport 80 -j ACCEPT
      - service iptables save
    CLOUDINIT
    )
  }
}
