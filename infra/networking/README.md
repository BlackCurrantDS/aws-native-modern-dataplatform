# AWS VPC Deployment with Terraform for Service Reporting

This repository contains Terraform code to deploy a Virtual Private Cloud (VPC) in an AWS account. The infrastructure can be deployed to different environments, such as production and development, using separate variable files.

## Prerequisites

Before you begin, ensure you have the following:

1. A Github Deployment role configured to Deploy to the AWS account

## Repository Structure

The repository is structured as follows:


- `main.tf`: Main Terraform configuration for the VPC.
- `variables.tf`: Defines input variables used in the Terraform configuration.
- `provider.tf`: Configures the AWS provider for Terraform.
- `prod.tfvars`: Variables file for the production environment.
- `dev.tfvars`: Variables file for the development environment.
- `.github/workflows/`: GitHub Actions workflows for continuous deployment to AWS.
  - `tf_network_prod.yml`: Workflow for deploying to the production environment.
  - `tf_network_dev .yml`: Workflow for deploying to the development environment.

## Usage

1. Clone the repository to your local machine:


git clone https://github.com/your-username/your-use-case-name-network.git
cd your-use-case-name-network

2. Fill in the necessary values in prod.tfvars and dev.tfvars for your respective environments. These files contain variables that will be used during the Terraform deployment.

Terraform State Configuration
To store the Terraform state files remotely, we'll use Amazon S3. The GitHub Actions workflows are configured to automatically store the state files for each environment in separate S3 buckets.

The S3 bucket and key configuration can be found in the respective workflow files:

.github/workflows/prod.yml: Specifies the S3 bucket name and key for the production environment.
.github/workflows/dev.yml: Specifies the S3 bucket name and key for the development environment.
S3 Buckets are creating through your-use-case-name-terraform-remote-state repository.

For detailed documentation please refer: https://lb-wiki.atlassian.net/wiki/spaces//your-use-case-name-network+Details+-WIP
