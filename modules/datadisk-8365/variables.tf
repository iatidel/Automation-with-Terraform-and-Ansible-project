variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "linux_vm_ids" {
  type = map(string)
}

variable "linux_zones" {
  type = map(string)
}

variable "windows_vm_ids" {
  type = list(string)
}

variable "windows_names" {
  type = list(string)
}

variable "disk_size" {
  type = number
}

variable "disk_storage_type" {
  type    = string
  default = "Standard_LRS"
}

variable "disk_create_option" {
  type    = string
  default = "Empty"
}

variable "disk_lun" {
  type    = number
  default = 0
}

variable "disk_caching" {
  type    = string
  default = "ReadWrite"
}
