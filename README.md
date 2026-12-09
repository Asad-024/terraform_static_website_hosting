# Terraform Static Website Hosting on AWS S3
Host a static website on Amazon S3 using Terraform. One command provisions the bucket, public access settings, bucket policy, website configuration, and uploads the site files.

# Overview

This project deploys a portfolio-style static site to S3 static website hosting. Everything is defined as code, so the whole environment can be created or destroyed with a single command.

# Prerequisites

- Aws Account
- Terraform installed
- Aws CLI with Aws Configure

# Install Provider
```
terraform init
```
# Apply terraform code
```
terraform apply -auto-approve
```
