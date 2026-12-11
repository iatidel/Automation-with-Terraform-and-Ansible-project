variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "lb_name" {
  type = string
}

variable "lb_sku" {
  type = string
}

variable "nic_ids" {
  type = map(string)
}

variable "lb_dns_label" {
  type    = string
  default = "n8365-lb"
}
variable "allocation_method" {
  type    = string
  default = "Static"
}
variable "frontend_name" {
  type    = string
  default = "frontend"
}
variable "pool_name" {
  type    = string
  default = "backend-pool"
}
variable "probe_name" {
  type    = string
  default = "http-probe"
}
variable "rule_name" {
  type    = string
  default = "http-rule"
}
variable "protocol" {
  type    = string
  default = "Tcp"
}
variable "web_port" {
  type    = number
  default = 80
}
