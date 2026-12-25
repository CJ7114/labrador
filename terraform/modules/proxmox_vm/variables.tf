variable "vm_name" {
  type    = string
  default = "alpine-nomad"
}

variable "node_name" {
  type    = string
  default = "admin"
}

variable "vm_id" {
  type    = number
  default = 101
}

variable "cpu_cores" {
  type    = number
  default = 6
}

variable "cpu_type" {
  type    = string
  default = "host"
}

variable "memory_mb" {
  type    = number
  default = 6144
}

variable "disk_datastore_id" {
  type    = string
  default = "local-lvm"
}

variable "disk_file_id" {
  type    = string
  default = "local:import/alpine-3.25.0-x86_64-cloudinit-r0.qcow2"
}

variable "disk_interface" {
  type    = string
  default = "scsi0"
}

variable "vm_username" {
  type = string
  default = "alphine"
}

variable "vm_password" {
  type      = string
  default = "alphine"
  sensitive = true
}

variable "disk_size_gb" {
  type    = number
  default = 50
}

variable "network_bridge" {
  type    = string
  default = "vmbr0"
}

variable "network_model" {
  type    = string
  default = "virtio"
}

variable "operating_system_type" {
  type    = string
  default = "l26"
}

variable "started" {
  type    = bool
  default = true
}
