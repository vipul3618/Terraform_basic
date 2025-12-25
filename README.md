# Terraform AWS Infrastructure

This repository contains Terraform configuration files to provision a basic AWS infrastructure, including networking components and an EC2 instance.

---

## Files Overview

### `network.tf`

Defines the networking layer of the infrastructure.

**Resources created:**

- **VPC**
  - Provides an isolated virtual network
- **Public Subnet**
  - Associated with the VPC
  - Automatically assigns public IPs
- **Internet Gateway**
  - Enables internet access for resources in the VPC
- **Route Table**
  - Routes outbound traffic (`0.0.0.0/0`) through the Internet Gateway
- **Route Table Association**
  - Connects the public subnet to the route table
- **Security Group**
  - Allows inbound traffic (such as SSH and/or HTTP)
  - Allows all outbound traffic

**Purpose:**  
Creates a publicly accessible network environment for EC2 instances.

---

### `main.tf`

Defines the compute resources and provider configuration.

**Resources and configuration:**

- **Terraform Block**
  - Specifies AWS as the required provider
- **AWS Provider**
  - Configured with a selected region
- **EC2 Instance**
  - Deployed in the public subnet
  - Associated with the security group
  - Assigned a public IP address
  - Tagged for easy identification

**Purpose:**  
Launches an EC2 instance within the defined network.

---

## Architecture
```bash
VPC
 └── Public Subnet
      ├── Internet Gateway
      ├── Route Table (0.0.0.0/0 → IGW)
      ├── Security Group (inbound/outbound rules)
      └── EC2 Instance (publicly accessible)
```

---

## Prerequisites

- Terraform installed (v1.0 or later)
- AWS account
- AWS credentials configured via AWS CLI or environment variables

---

## Usage

Initialize Terraform:

```bash
terraform init
```
## Preview the changes:

```bash
terraform plan
```

## Apply the configuration:

```bash
terraform apply
```

## Destroy the infrastructure:

```bash
terraform destroy
```
