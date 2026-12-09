# Terraform Static Website Hosting on AWS S3
Host a static website on Amazon S3 using Terraform. One command provisions the bucket, public access settings, bucket policy, website configuration, and uploads the site files.

# Overview<img width="1777" height="3132" alt="Adhar" src="https://github.com/user-attachments/assets/06442952-37cb-40ab-acdc-bf21b7681d6e" />


This project deploys a portfolio-style static site to S3 static website hosting. Everything is defined as code, so the whole environment can be created or destroyed with a single command.

# Prerequisites

- Aws Account
- Terraform installed
- Aws CLI with Aws Configure

### 1. Clone the repository

```bash
git clone https://github.com/Asad-024/terraform_static_website_hosting.git
cd terraform_static_website_hosting
```

### 2. Initialize Terraform

Downloads the required providers (`aws`, `random`) and prepares the working directory.

```bash
terraform init
```

### 3. Deploy

```bash
terraform apply
```

Type `yes` when prompted, or skip the prompt:

```bash
terraform apply -auto-approve
```
