# Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

## 1. Project Overview

This project automates AWS infrastructure provisioning and web application deployment using Terraform and GitHub Actions.

The infrastructure is provisioned through reusable Terraform modules, while GitHub Actions automates the Terraform lifecycle with a manual production approval stage before applying changes.

## 2. Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Create reusable Networking and Compute modules.
- Deploy an Ubuntu EC2 instance.
- Configure Nginx automatically using Terraform User Data.
- Create and configure AWS networking resources.
- Store Terraform state securely in Amazon S3.
- Implement remote state locking.
- Implement CI/CD using GitHub Actions.
- Authenticate GitHub Actions with AWS using OIDC.
- Require manual approval before production deployment.
- Validate deployed AWS infrastructure automatically.

## 3. Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Git and GitHub
- GitHub Actions
- OpenID Connect (OIDC)
- Ubuntu Linux
- Nginx
- Amazon S3

## 4. AWS Resources Created

- VPC
- Two Public Subnets
- Internet Gateway
- Public Route Table
- Route Table Associations
- Security Group
- Ubuntu EC2 Instance
- Elastic IP
- S3 Application Bucket
- S3 Remote State Bucket
- IAM Role
- IAM Instance Profile

## 5. Project Folder Structure

```text
Project-03-Terraform/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── backend.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## 6. Terraform Infrastructure

Terraform provisions AWS infrastructure using reusable modules.

### Networking Module

Creates the VPC, public subnets, Internet Gateway, route table, associations and Security Group.

### Compute Module

Creates the EC2 instance, Elastic IP, IAM Role and Instance Profile.

The EC2 instance uses Ubuntu and automatically installs and starts Nginx through Terraform User Data.

## 7. Terraform Variables and Outputs

Terraform variables make the infrastructure configurable.

Important variables include:

- AWS Region: eu-north-1
- Environment: dev
- VPC CIDR: 10.20.0.0/16
- Public Subnet CIDRs: 10.20.1.0/24 and 10.20.2.0/24
- Instance Type: t3.micro
- AMI ID: Configured through Terraform variables

Important Terraform outputs include:

- VPC ID
- EC2 Instance ID
- Elastic IP
- Application URL
- S3 Bucket Name

## 8. Terraform Remote State and Locking

Terraform uses Amazon S3 to store the remote state file.

Configuration includes:

- Remote state storage in Amazon S3.
- Server-side encryption.
- S3 bucket versioning.
- Public access protection.
- Native S3 state locking using Terraform's `use_lockfile` setting.

Terraform state files are excluded from Git through `.gitignore`.

## 9. S3 Security Configuration

The application S3 bucket is configured with:

- Versioning enabled.
- Encryption enabled.
- Public access blocked.

The remote state bucket is also protected and used for Terraform state management.

## 10. AWS Authentication and Security

GitHub Actions authenticates with AWS through OpenID Connect (OIDC).

An IAM role allows GitHub Actions to obtain temporary AWS credentials without storing permanent AWS access keys in GitHub.

The EC2 instance uses an IAM Role and Instance Profile.

Security Groups restrict network access to the required application and administration ports.

Terraform state is stored remotely with encryption and locking.

## 11. GitHub Actions CI/CD Pipeline

The workflow is automatically triggered whenever code is pushed to the `main` branch. It can also be started manually using `workflow_dispatch`.

### Pipeline Workflow

GitHub Push → GitHub Actions → Checkout → AWS OIDC Authentication → Terraform Setup → Format → Init → Validate → Plan → Encrypt Plan → Upload Artifact → Production Approval → Apply → Outputs → Infrastructure Validation

### Pipeline Stages

1. Checkout repository.
2. Configure AWS credentials using OIDC.
3. Set up Terraform.
4. Check Terraform formatting.
5. Initialize Terraform.
6. Validate Terraform configuration.
7. Generate Terraform execution plan.
8. Encrypt the Terraform plan.
9. Upload the encrypted plan as a GitHub Actions artifact.
10. Wait for manual production approval.
11. Download and decrypt the approved plan.
12. Apply the saved Terraform plan.
13. Display Terraform outputs.
14. Perform automated infrastructure validation.

### Production Approval

The Apply job uses the GitHub `production` environment.

A required reviewer must approve the deployment before Terraform Apply can execute.

This provides an additional safety checkpoint before infrastructure changes are made.

### Plan Artifact Security

The Terraform execution plan is encrypted before being uploaded as a GitHub Actions artifact.

The artifact is retained for seven days.

The encryption key is stored securely as a GitHub Actions repository secret.

## 12. Automated Infrastructure Validation

After Terraform Apply, the workflow verifies:

- EC2 instance is running.
- Elastic IP matches the Terraform output.
- EC2 instance belongs to the expected VPC.
- Security Group exists.
- EC2 Instance Profile is attached.
- S3 application bucket exists.
- Nginx website responds with the expected Project 03 welcome message.

The workflow reports success only after all validation checks pass.

## 13. Application URL

The deployed Nginx application is available through the EC2 Elastic IP.

http://13.63.226.69

Expected landing page:

**Welcome to Project 03!**

AWS Infrastructure Automated Using Terraform.

Deployed successfully using Ubuntu EC2 and Nginx.

## 14. Terraform Outputs

The deployment produced the following outputs:

| Output | Value |
|---|---|
| Application URL | http://13.63.226.69 |
| EC2 Instance ID | i-01746765114baf176 |
| Elastic IP | 13.63.226.69 |
| S3 Bucket | project-03-terraform-267278680285-eun1-app |
| VPC ID | vpc-028ffeb7e9e50a9e6 |

## 15. GitHub Repository

https://github.com/Prash-hash/Terraform-AWS-Automation

## 16. Project Result

Successfully automated AWS infrastructure provisioning and application deployment using Terraform and GitHub Actions.

The project implements reusable Terraform modules, secure remote state management, OIDC-based AWS authentication, encrypted Terraform plan artifacts, manual production approval and automated infrastructure validation.

The GitHub Actions workflow completed successfully, and the deployed Nginx landing page was verified.

**Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions — Successfully Completed.**