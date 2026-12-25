\# Project-03: AWS Infrastructure Automation Using Terraform \& GitHub Actions



\## 1. Project Overview



This project automates AWS infrastructure provisioning and application deployment using Terraform and GitHub Actions.



The infrastructure is created automatically in AWS when code is pushed to the GitHub repository.



\## 2. Project Objectives



\- Automate AWS infrastructure using Terraform.

\- Create reusable Terraform modules.

\- Deploy an Ubuntu EC2 instance.

\- Configure Nginx web server automatically.

\- Create and configure AWS networking resources.

\- Store Terraform state securely in an S3 bucket.

\- Implement CI/CD using GitHub Actions.

\- Authenticate GitHub Actions with AWS using OIDC.



\## 3. Technologies Used



\- AWS

\- Terraform

\- Git and GitHub

\- GitHub Actions

\- OpenID Connect (OIDC)

\- Ubuntu Linux

\- Nginx



\## 4. AWS Resources Created



\- VPC

\- Two public subnets

\- Internet Gateway

\- Public Route Table

\- Route Table Associations

\- Security Group

\- Ubuntu EC2 Instance

\- Elastic IP

\- S3 Application Bucket

\- S3 Remote State Bucket

\- IAM Role

\- IAM Instance Profile



\## 5. Project Folder Structure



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

├── .gitignore

└── README.md

```



\## 6. Infrastructure Deployment



Terraform provisions the AWS infrastructure, including networking, EC2, security groups, Elastic IP and S3 resources.



The EC2 instance runs Ubuntu and hosts an Nginx web server.



\## 7. CI/CD Pipeline Using GitHub Actions



The pipeline is triggered automatically whenever code is pushed to the main branch.



Pipeline stages:



1\. Checkout source code.

2\. Configure AWS credentials using OIDC.

3\. Set up Terraform.

4\. Check Terraform formatting.

5\. Initialize Terraform.

6\. Validate Terraform configuration.

7\. Generate Terraform execution plan.

8\. Apply Terraform changes automatically.



\## 8. AWS Authentication Using OIDC



GitHub Actions authenticates with AWS using OpenID Connect.



This allows GitHub Actions to assume an IAM role and obtain temporary AWS credentials without storing permanent AWS access keys in GitHub.



\## 9. Terraform Remote State



Terraform state is stored remotely in an Amazon S3 bucket.



\- State encryption enabled.

\- Bucket versioning enabled.

\- Public access blocked.

\- S3 native state locking enabled.



\## 10. Application URL



The deployed Nginx application is accessible through the EC2 Elastic IP.



http://13.63.226.69



\## 11. GitHub Repository



https://github.com/Prash-hash/Terraform-AWS-Automation



\## 12. Project Result



Successfully automated AWS infrastructure provisioning and application deployment using Terraform and GitHub Actions.



The CI/CD pipeline executes automatically on code push, and the deployed website is accessible through its public IP address.

