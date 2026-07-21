# Azure Firewall & Bastion Architecture using Terraform

## Project Overview

This project provisions a secure Azure infrastructure using Terraform modules.

The architecture demonstrates an enterprise Hub-and-Spoke style deployment with Azure Firewall controlling outbound traffic, Azure Bastion for secure VM management, multiple subnets protected by Network Security Groups, User Defined Routes (UDRs), and both Windows and Linux virtual machines.

The entire infrastructure is deployed using reusable Terraform modules following Infrastructure as Code (IaC) best practices.

---

## Architecture

```

                        Internet
                            │
                    Public IP Addresses
                     │              │
             Azure Firewall     Azure Bastion
                     │
        -------------------------------
        │             │               │
 Management      Application      Database
    Subnet          Subnet         Subnet
       │               │
 Windows VM       Ubuntu Linux VM

```

---

## Resources Deployed

### Networking

- Resource Group
- Virtual Network
- AzureFirewallSubnet
- AzureBastionSubnet
- Management Subnet
- Application Subnet
- Database Subnet

---

### Security

- Azure Firewall
- Azure Firewall Policy
- Azure Bastion
- Network Security Groups
- User Defined Routes (UDRs)

---

### Compute

- Windows Virtual Machine
- Ubuntu Linux Virtual Machine
- Network Interfaces
- Public IP Addresses
- Managed OS Disks

---

## Terraform Modules

```

modules/
├── resource_group
├── virtual_network
├── subnet
├── network_security_group
├── route_table
├── public_ip
├── firewall_policy
├── firewall
├── bastion
├── network_interface
├── windows_vm
└── linux_vm

```

---

## Repository Structure

```

terraform-azure-firewall-bastion-architecture/

├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── provider.tf
├── locals.tf
├── versions.tf
└── modules/

```

---

## Features

- Modular Terraform Design
- Reusable Infrastructure
- Azure Firewall with Firewall Policy
- Azure Bastion Deployment
- Windows & Linux Virtual Machines
- Route Tables (UDRs)
- Network Security Groups
- Secure Network Segmentation
- Infrastructure as Code (IaC)
- Easy to Extend

---

## Deployment

Initialize Terraform

```bash
terraform init
```

Validate Configuration

```bash
terraform validate
```

Review Execution Plan

```bash
terraform plan
```

Deploy Infrastructure

```bash
terraform apply
```

Destroy Infrastructure

```bash
terraform destroy
```

---

## Skills Demonstrated

- Terraform Modules
- Azure Virtual Network
- Azure Firewall
- Azure Bastion
- Network Security Groups
- User Defined Routes
- Public IP Management
- Windows VM Deployment
- Linux VM Deployment
- Infrastructure as Code
- Terraform Variables
- Terraform Outputs
- Modular Architecture
- Azure Networking
- Secure Cloud Design

---

## Learning Outcomes

This project demonstrates how to:

- Build reusable Terraform modules
- Secure Azure Virtual Networks
- Deploy Azure Firewall with Firewall Policy
- Configure Azure Bastion
- Deploy Windows and Linux virtual machines
- Implement User Defined Routes
- Configure Network Security Groups
- Follow Infrastructure as Code best practices

---

## Future Improvements

- Azure Monitor
- Log Analytics Workspace
- Diagnostic Settings
- Azure Key Vault
- Availability Zones
- Virtual Machine Scale Sets
- CI/CD using GitHub Actions
- Remote Backend
- Multi-Environment Deployment

---

## Author

**Susanta Nath Sharma**

Azure Cloud Engineer | Terraform | Infrastructure as Code | Azure Networking