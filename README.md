# CCGC 5502 Automation Project (Terraform + Ansible)

Humber ID: 8365 | Region: eastus (database: canadacentral)

## What it builds (48 resources, 1 resource group)
- Network: VNet, subnet, NSG (rules from a variable map)
- Common: Log Analytics, Recovery Services vault, storage account
- 3 Ubuntu 22.04 Linux VMs (one per availability zone) + 1 Windows VM
- 4 x 10 GB data disks (3 Linux + 1 Windows), Standard load balancer, PostgreSQL flexible server
- Remote backend: Azure storage account (tfstate)

## Ansible roles (ansible/)
- profile-8365: adds TMOUT lines to /etc/profile
- user-8365: group cloudadmins, user100/200/300, SSH keys
- datadisk-8365: 4 GB XFS (/xfs) and 5 GB EXT4 (/ext4)
- webserver-8365: Apache, vmX.html as index.html, handler, 0444

## How to run

export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
terraform init
terraform validate
terraform plan
terraform apply -auto-approve

Terraform (terraform_data provisioner) runs 8365-playbook.yml by itself.

## Test
Open http://n8365-lb.eastus.cloudapp.azure.com and refresh: vm1, vm2, vm3 appear.

## Notes
terraform.tfvars (secrets) is git-ignored.
