# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a collection of reusable AWS Terraform modules. There are two categories:

- **`custom_*` modules** — Opinionated wrappers around community Terraform Registry modules (e.g., `terraform-aws-modules/vpc/aws`, `terraform-aws-modules/eks/aws`). These expose a curated subset of variables and pin upstream module versions.
- **`raw_resources/`** — Standalone Terraform configurations that use AWS provider resources directly (no upstream module wrappers). These cover EC2 (with VPC/subnet/SG), S3, and VPC with subnets/IGW/route tables.

## Terraform Versions

All modules pin **Terraform 1.14.4** and **AWS provider 6.30.0** (declared in `versions.tf`).

## Common Commands

```bash
# Validate a module
cd custom_vpc && terraform init && terraform validate

# Format check
terraform fmt -check -recursive

# Format fix
terraform fmt -recursive

# Plan (requires AWS credentials)
cd custom_eks && terraform init && terraform plan
```

## CI/CD

GitLab CI (`.gitlab-ci.yml`) runs three stages: `test`, `validate`, `release`. Pipelines are defined in external CI module templates from `firstgroup365/devops/ci-modules` (secret-detection, terraform validation, release). The `tf_security_scan` job is set to `allow_failure: true`.

## Architecture Notes

- `custom_vpc` wraps `terraform-aws-modules/vpc/aws` v6.6.0 — provides VPC with public/private subnets, optional NAT/VPN gateways.
- `custom_ec2` wraps `terraform-aws-modules/ec2-instance/aws` ~> 6.0 — provides EC2 instance with optional IAM profile, root block device customization, and user data. If no AMI is specified, the upstream module defaults to the latest Amazon Linux 2023 AMI.
- `custom_eks` wraps `terraform-aws-modules/eks/aws` ~> 21.0 — provides EKS cluster with managed node groups. Requires a VPC (use `custom_vpc` outputs as inputs).
- `raw_resources/resource_vpc` builds a VPC from scratch using `for_each` over a subnets map, with IGW and route table associations.
- `raw_resources/resource_ec2` depends on `resource_vpc` resources (references `aws_vpc.main` and `aws_subnet.main`); it creates a security group, EC2 instance with public IP, and uses an existing key pair.
- Each `custom_*` module includes a `provider "aws" {}` block in `versions.tf` — consumers should override this or use provider aliasing.
