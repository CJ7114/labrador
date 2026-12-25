terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.126.0"
    }
  }
}

resource "proxmox_virtual_environment_vm" "alpine" {
  name      = var.vm_name
  node_name = var.node_name
  vm_id     = var.vm_id

  cpu {
    cores = var.cpu_cores
    type  = var.cpu_type
  }

  memory {
    dedicated = var.memory_mb
  }

  disk {
    datastore_id = var.disk_datastore_id
    file_id      = var.disk_file_id
    interface    = var.disk_interface
    size         = var.disk_size_gb
  }

  initialization {
    datastore_id = var.disk_datastore_id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    user_account {
      username = var.vm_username
      password = var.vm_password
      ###keys     = var.vm_ssh_public_keys
    }
  }

  network_device {
    bridge = var.network_bridge
    model  = var.network_model
  }

  operating_system {
    type = var.operating_system_type
  }

  started = var.started
}
