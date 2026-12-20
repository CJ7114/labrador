terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.126.0"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://admin.tailc68d02.ts.net:8006/"
  api_token = var.proxmox_api_token

  # The cluster uses a self-signed TLS certificate.
  insecure = true
}

module "alpine_vm" {
  source = "./terraform/modules/proxmox_vm"
}

output "vm_id" {
  value = module.alpine_vm.vm_id
}
