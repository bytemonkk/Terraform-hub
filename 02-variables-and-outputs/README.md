# Lab 02 – Terraform Variables, Outputs and Dynamic Provisioning

## Overview

This lab demonstrates parameterized infrastructure provisioning
using Terraform and Docker.

It covers input variables, validation, local values, dynamic
blocks, outputs, horizontal scaling, and safe resource migration.

## Learning Objectives

- Understand Terraform input variables and data types.
- Implement variable validation.
- Use locals and dynamic blocks.
- Generate structured Terraform outputs.
- Perform horizontal scaling using count.
- Provision named resources using for_each.
- Migrate resource addresses using moved blocks.
- Perform selective resource removal.
- Detect infrastructure configuration inconsistencies.
- Safely destroy Terraform-managed infrastructure.

## Technology Stack

| Technology | Purpose |
|------------|---------|
| Terraform | Infrastructure as Code |
| Docker Desktop | Container runtime |
| Docker Provider | Docker resource management |
| Nginx | Web server |
| PowerShell | Automation and verification |
| Git and GitHub | Version control |

## Prerequisites

- Terraform 1.5 or higher
- Docker Desktop running in Linux container mode
- Windows PowerShell
- Git
- Available host ports 8085, 8086 and 8087

Docker provider: kreuzwerker/docker ~> 4.2.0

## Project Structure

    02-variables-and-outputs/
    ├── versions.tf
    ├── providers.tf
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    ├── moved.tf
    ├── terraform.example.tfvars
    ├── .terraform.lock.hcl
    └── README.md

## Architecture

    Terraform Configuration
             |
        Docker Provider
             |
       Shared Nginx Image
             |
     +-------+-------+
     |       |       |
    Dev     Test    Prod
    8085    8086    8087

All application ports are bound to localhost.

These environments are local simulations for learning purposes.

## Deployment Instructions

### 1. Clone the repository

    git clone https://github.com/bytemonkk/Terraform-hub.git
    cd Terraform-hub/02-variables-and-outputs

### 2. Prepare local configuration

    Copy-Item terraform.example.tfvars terraform.tfvars

Review the configuration and confirm that the required ports
and container names are available.

### 3. Initialize Terraform

    terraform init

### 4. Format and validate

    terraform fmt -check
    terraform validate

### 5. Generate execution plan

    terraform plan -out deployment.tfplan

### 6. Deploy infrastructure

    terraform apply "deployment.tfplan"

### 7. Verify deployment

    docker ps --filter "name=terraform-nginx-lab02"
    terraform state list
    terraform output

## Application Endpoints

| Environment | Application URL |
|-------------|-----------------|
| Development | http://localhost:8085 |
| Testing | http://localhost:8086 |
| Production | http://localhost:8087 |

## Automated Smoke Testing

    $servers = terraform output -json application_urls | ConvertFrom-Json

    foreach ($server in $servers.PSObject.Properties) {
        $name = $server.Name
        $url = $server.Value

        $status = curl.exe -s --max-time 10 -o NUL -w "%{http_code}" $url

        if ($status -eq "200") {
            Write-Host "PASS: $name - $url - HTTP $status" -ForegroundColor Green
        }
        else {
            Write-Host "FAIL: $name - $url - HTTP $status" -ForegroundColor Red
        }
    }

## Experiments Completed

| Experiment | Result |
|------------|--------|
| Input variable validation | Passed |
| Port conflict recovery | Passed |
| Horizontal scale-up from 1 to 3 | Successful |
| Horizontal scale-down from 3 to 2 | Successful |
| Migration from single resource to count | Successful |
| Migration from count to for_each | Successful |
| Existing container ID preservation | Verified |
| Named resource provisioning | Successful |
| Selective testing server removal | Successful |
| HTTP application verification | Passed |
| Infrastructure consistency | Verified |
| Infrastructure cleanup | Successful |

## Count vs For Each

| Feature | count | for_each |
|---------|-------|----------|
| Resource identity | Numeric index | Unique key |
| Input | Number | Map or set |
| Individual configuration | Less convenient | Flexible |
| Selective removal | Index dependent | Key dependent |

The final implementation uses for_each with a map of objects.

## State Migration

The moved.tf file preserves the resource migration history.

Migration sequence:

    web_server
        -> web_server[0]
        -> web_server["development"]

    web_server[1]
        -> web_server["testing"]

Existing containers were preserved during migration.

## Selective Resource Removal

Remove the corresponding server entry from terraform.tfvars.

Generate and review the execution plan before applying:

    terraform plan -out removal.tfplan
    terraform apply "removal.tfplan"

Terraform should remove only the resource associated with the
deleted map key, provided other configurations remain unchanged.

## Infrastructure Cleanup

    terraform plan -destroy -out cleanup.tfplan
    terraform apply "cleanup.tfplan"

Verify cleanup:

    terraform state list
    docker ps -a --filter "name=terraform-nginx-lab02"
    docker images nginx

The Nginx image is retained when keep_image_locally is true.

## Security and Best Practices

- Do not commit Terraform state files.
- Do not commit environment-specific terraform.tfvars files.
- Do not commit saved execution plans.
- Commit the Terraform provider lock file.
- Review execution plans before applying.
- Use variable validation to reject invalid configurations.
- Use stable resource keys for independently managed resources.
- Use moved blocks for safe infrastructure refactoring.
- Restrict local application ports to localhost.

## Key Takeaways

This lab demonstrates configuration-driven infrastructure,
resource lifecycle management, safe scaling, structured outputs,
and state-aware infrastructure refactoring using Terraform.

## Next Lab

Lab 03 – Docker Networking Using Terraform

Topics include custom bridge networks, container DNS,
network isolation and container-to-container communication.
