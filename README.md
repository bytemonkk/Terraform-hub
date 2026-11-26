# Lab 01 – Terraform Docker Infrastructure

## Objective

Provision and manage an Nginx web server using Terraform and Docker, demonstrating Infrastructure as Code principles.

## Technologies

- Terraform
- Docker Desktop
- Nginx
- Git and GitHub
- Windows PowerShell

## Infrastructure

- One Nginx Docker image
- One Docker container
- Host port: 8081
- Container port: 80

## Deployment

```powershell
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Verification

```powershell
docker ps
curl.exe -I http://localhost:8081
terraform state list
terraform plan
```

Application URL: http://localhost:8081

## Infrastructure Cleanup

```powershell
terraform destroy
```

## Learning Outcomes

- Understanding Infrastructure as Code
- Configuring Terraform providers
- Provisioning Docker resources
- Understanding resource dependencies
- Managing Terraform state
- Understanding the Terraform lifecycle
- Version-controlling infrastructure configurations