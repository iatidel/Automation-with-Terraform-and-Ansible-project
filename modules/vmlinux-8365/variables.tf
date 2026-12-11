variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "subnet_id" {
  type = string
}

variable "storage_uri" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "linux_vms" {
  description = "Map of VM name to availability zone"
  type        = map(string)
}
variable "disk_attachment_ids" {
  type = list(string)
}

variable "ansible_dir" {
  type    = string
  default = "ansible"
}

variable "ansible_inventory" {
  type    = string
  default = "hosts"
}

variable "ansible_playbook" {
  type    = string
  default = "8365-playbook.yml"
}

variable "private_key_path" {
  type = string
}

variable "hostname_prefix" { type = string }
variable "os_disk" { type = map(string) }
variable "image" { type = map(string) }
variable "network_watcher" { type = map(string) }
variable "azure_monitor" { type = map(string) }

variable "pip_allocation" {
  type    = string
  default = "Static"
}

variable "pip_sku" {
  type    = string
  default = "Standard"
}

variable "private_ip_allocation" {
  type    = string
  default = "Dynamic"
}

variable "auto_upgrade" {
  type    = bool
  default = true
}
