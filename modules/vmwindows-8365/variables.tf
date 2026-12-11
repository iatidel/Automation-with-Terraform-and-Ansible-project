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

variable "windows_name" {
  type = string
}

variable "avset_name" {
  type = string
}

variable "nb_count" {
  type = number
}

variable "windows_admin_user" {
  type = string
}

variable "windows_admin_password" {
  type = string
}

variable "hostname_prefix" { type = string }
variable "os_disk" { type = map(string) }
variable "os_disk_size" { type = number }
variable "fault_domains" { type = number }
variable "update_domains" { type = number }
variable "windows_image" { type = map(string) }
variable "antimalware" { type = map(string) }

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

variable "winrm_protocol" {
  type    = string
  default = "Http"
}

variable "auto_upgrade" {
  type    = bool
  default = true
}
