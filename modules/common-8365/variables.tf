variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "law_name" {
  type = string
}

variable "vault_name" {
  type = string
}

variable "storage_name" {
  type = string
}

variable "law_sku" {
  type    = string
  default = "PerGB2018"
}

variable "law_retention_days" {
  type    = number
  default = 30
}

variable "vault_sku" {
  type    = string
  default = "Standard"
}

variable "storage_tier" {
  type    = string
  default = "Standard"
}

variable "storage_replication" {
  type    = string
  default = "LRS"
}
