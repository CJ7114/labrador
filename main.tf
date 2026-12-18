terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.126.0" # x-release-please-version
    }
  }
}

provider "proxmox" {
  endpoint = "https://admin.tailc68d02.ts.net:8006/"

  # TODO: use terraform variable or remove the line, and use PROXMOX_VE_USERNAME environment variable
  # TODO: use terraform variable or remove the line, and use PROXMOX_VE_PASSWORD environment variable

  api_token = var.proxmox_api_token


  # because self-signed TLS certificate is in use
  insecure = true
}

resource "proxmox_virtual_environment_vm" "alpine" {
  name      = "alpine-nomad"
  node_name = "admin"
  vm_id     = 101

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"

    file_id = "local:iso/alpine-3.25.0-x86_64-cloudinit-r0.qcow2"

    interface = "scsi0"
    size      = 16
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  operating_system {
    type = "l26"
  }

  started = true
}

output "vm_id" {
  value = proxmox_virtual_environment_vm.alpine.vm_id
}
