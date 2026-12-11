variable "humber_id" {
  type    = string
  default = "8365"
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "db_location" {
  type    = string
  default = "canadacentral"
}

variable "vnet_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "subnet_space" {
  type    = list(string)
  default = ["10.0.0.0/24"]
}

variable "linux_vm_size" {
  type    = string
  default = "Standard_F1ads_v7"
}

variable "windows_vm_size" {
  type    = string
  default = "Standard_F1ads_v7"
}

variable "admin_username" {
  type    = string
  default = "n10038365"
}

variable "public_key_path" {
  type    = string
  default = "/home/n10038365/.ssh/id_rsa.pub"
}

variable "private_key_path" {
  type    = string
  default = "/home/n10038365/.ssh/id_rsa"
}

variable "linux_vms" {
  type = map(string)
  default = {
    "8365-u-vm1" = "1"
    "8365-u-vm2" = "2"
    "8365-u-vm3" = "3"
  }
}

variable "windows_count" {
  type    = number
  default = 1
}

variable "disk_size" {
  type    = number
  default = 10
}

variable "lb_sku" {
  type    = string
  default = "Standard"
}

variable "db_version" {
  type    = string
  default = "12"
}

variable "db_sku" {
  type    = string
  default = "B_Standard_B1ms"
}

variable "db_storage_mb" {
  type    = number
  default = 32768
}

variable "hostname_prefix" {
  default = "n"
}
variable "os_disk" {
  default = {
    caching = "ReadWrite"
    type    = "StandardSSD_LRS"
  }
}
variable "image" {
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}
variable "network_watcher" {
  default = {
    name                 = "NetworkWatcherAgentLinux"
    publisher            = "Microsoft.Azure.NetworkWatcher"
    type                 = "NetworkWatcherAgentLinux"
    type_handler_version = "1.4"
  }
}
variable "azure_monitor" {
  default = {
    name                 = "AzureMonitorLinuxAgent"
    publisher            = "Microsoft.Azure.Monitor"
    type                 = "AzureMonitorLinuxAgent"
    type_handler_version = "1.0"
  }
}

variable "os_disk_size" { default = 128 }
variable "fault_domains" { default = 2 }
variable "update_domains" { default = 5 }
variable "windows_image" {
  default = {
    publisher = "MicrosoftWindowsServer"
    offer     = "windowsserver2022"
    sku       = "2022-datacenter-g2"
    version   = "latest"
  }
}
variable "antimalware" {
  default = {
    name                 = "IaaSAntimalware"
    publisher            = "Microsoft.Azure.Security"
    type                 = "IaaSAntimalware"
    type_handler_version = "1.3"
  }
}

variable "windows_admin_user" { default = "n10038365" }
variable "windows_admin_password" {
  type      = string
  sensitive = true
}

variable "db_admin_user" { default = "dbadmin8365" }
variable "db_admin_password" {
  type      = string
  sensitive = true
}

variable "lb_allocation_method" {
  type    = string
  default = "Static"
}

variable "lb_protocol" {
  type    = string
  default = "Tcp"
}

variable "lb_web_port" {
  type    = number
  default = 80
}

variable "nsg_rules" {
  type = map(object({
    priority = number
    port     = string
  }))
  default = {
    "allow-ssh"   = { priority = 100, port = "22" }
    "allow-rdp"   = { priority = 110, port = "3389" }
    "allow-winrm" = { priority = 120, port = "5985" }
    "allow-http"  = { priority = 130, port = "80" }
  }
}
