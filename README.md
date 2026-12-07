# azure-infrastructure-automation
Azure Infrastructure Automation using Terraform and Ansible | Automated Azure resource provisioning, network security, virtual machine deployment, and configuration management.

# Azure Infrastructure Automation using Terraform and Ansible

![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-blue)
![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC)
![Ansible](https://img.shields.io/badge/Automation-Ansible-EE0000)
![Linux](https://img.shields.io/badge/OS-Ubuntu-orange)

## Project Overview

This project demonstrates end-to-end Azure infrastructure provisioning and configuration management using Terraform and Ansible.

The objective is to automate the deployment of Azure cloud infrastructure and configure application servers using Infrastructure as Code (IaC) and configuration management practices.

Terraform is responsible for provisioning Azure resources, while Ansible automates software installation, server configuration, and application environment setup.

## Technologies and Tools

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud infrastructure |
| Terraform | Infrastructure provisioning |
| Ansible | Configuration management |
| Linux / Ubuntu | Server operating system |
| SSH | Secure remote connectivity |
| Git & GitHub | Version control |

## Infrastructure Architecture

The project uses a modular Terraform architecture to manage Azure infrastructure.

### Terraform Components

- Resource Group
- Virtual Network (VNet)
- Subnets
- Network Security Groups (NSGs)
- NSG Associations
- Virtual Machines
- Network Interfaces
- Public IP Addresses
- Application Gateway
- Database infrastructure

### Network Security Configuration

| Component | Port | Purpose |
|---|---:|---|
| SSH | 22 | Secure server administration |
| Frontend | 80 | HTTP traffic |
| Backend | 5000 | Application API |
| Database | 3306 | MySQL communication |

SSH access is restricted using an authorized public IP address.

## Terraform – Infrastructure as Code

Terraform modules are used to organize and reuse infrastructure configurations.

### Terraform Workflow

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

### Terraform Outputs

```bash
terraform output
```

Terraform provisions the required Azure infrastructure based on the defined configuration.

## Ansible – Configuration Management

Ansible manages the provisioned Azure virtual machines using SSH connectivity.

### Ansible Responsibilities

- Inventory management
- SSH connectivity
- Package installation
- Frontend server configuration
- Backend server configuration
- Service management
- Role-based automation
- Application deployment

### Test Ansible Connectivity

```bash
ansible all -i inventory/hosts.yml -m ping
```

### Run Ansible Playbook

```bash
ansible-playbook -i inventory/hosts.yml playbooks/site.yml
```

## Project Directory Structure

```text
azure-infrastructure-automation/
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variable.tf
│   ├── output.tf
│   └── module/
│       ├── application-gateway/
│       ├── database/
│       ├── nsg/
│       ├── nsg-association/
│       ├── resource/
│       ├── subnet/
│       ├── vm/
│       └── vnet/
│
├── ansible/
│   ├── ansible.cfg
│   ├── app/
│   │   ├── backend/
│   │   └── frontend/
│   ├── inventory/
│   │   ├── hosts.yml
│   │   └── group_vars/
│   ├── playbooks/
│   │   └── site.yml
│   └── roles/
│       ├── backend/
│       ├── common/
│       └── frontend/
│
├── screenshots/
├── README.md
└── .gitignore
```

## Terraform and Ansible Integration

The overall automation workflow:

1. Terraform provisions Azure infrastructure.
2. Azure creates virtual machines and networking resources.
3. Terraform outputs provide the VM connection details.
4. Ansible inventory identifies the frontend and backend servers.
5. Ansible connects to the servers through SSH.
6. Ansible roles configure the application environments.
7. The configured infrastructure is ready for application deployment and testing.

## Key Skills Demonstrated

- Azure infrastructure provisioning
- Infrastructure as Code
- Terraform modules and variables
- Azure networking and subnetting
- Network Security Group configuration
- Linux server administration
- SSH connectivity and security
- Ansible inventory and playbooks
- Ansible role-based automation
- Configuration management
- Git version control

## Security Best Practices

- Restrict SSH access to trusted IP addresses.
- Never commit passwords, private SSH keys, or credentials.
- Exclude Terraform state files from public repositories.
- Exclude sensitive Terraform variable files.
- Use secure remote state management for collaborative environments.

## Project Outcome

This project demonstrates the integration of Terraform and Ansible to automate Azure infrastructure provisioning and server configuration.

It provides a practical foundation for repeatable cloud deployments, infrastructure management, and DevOps automation.
