# Modern Data Platform on AWS – Case Study & Implementation

This repository contains the **complete, production-ready implementation** of a **modern, serverless data platform built on AWS native technologies**, fully designed and implemented according to the **AWS Well-Architected Framework**.

It is inspired by an enterprise-grade modernization project executed for a SaaS provider requiring deep analytics, scalable architecture, and automated delivery.

### ✨ What's Included

This is a **comprehensive, end-to-end project** featuring:

- **Complete Infrastructure-as-Code** with Terraform for all AWS resources
- **Security-first design** with IAM roles, least-privilege access, encryption (KMS), and network isolation  
- **Data pipelines & ETL** with AWS Glue, dbt, and Python-based job definitions
- **Well-Architected Framework alignment** across all six pillars: Operational Excellence, Security, Reliability, Performance Efficiency, Cost Optimization, and Sustainability
- **Modular repository structure** with separate repos for infrastructure, data pipelines, web services, and dependencies
- **CI/CD automation** via GitHub Actions for consistent, reproducible deployments
- **Production-ready patterns** for both development and operations environments
- **Official documentation links** to AWS, Terraform, and architecture best practices for implementation guidance

#### ⚠️ Confidentiality Note

**Only the `/infra/networking` folder is exposed** with a bare minimum example to demonstrate AWS VPC and network architecture best practices. Other infrastructure folders (`dwh`, `datalake`, `reporting`, etc.) are intentionally empty for confidentiality reasons, as they contain proprietary configurations and business-specific implementations.

If you need details on other infrastructure components, please reach out directly. The networking example provides sufficient architectural guidance for building your own modern data platform on AWS.

## 📚 Where to Start – Navigation Guide

Depending on your area of interest, explore the following folders:

| Interest | Folder | Description |
|-----------|--------|-------------|
| **Data Engineering** | `infra/datalke` | Explore data pipeline implementations, ingestion jobs, and ETL orchestration in AWS Glue|
| **Cloud Architecture & Engineering** | `/infra/dwh` | *Configuration available upon request* |
| **Data Transformation & Modeling** | `/data-pipelines/dbt` | Dive into dbt models, transformations, and structured data schema design| *Configuration available upon request* |
| **Network Architecture** | `/infra/networking` | ✅ **Exposed as bare minimum example** – Examine VPC configuration, network security, and connectivity patterns |
| **Reporting & Serving Layer** | `/infra/reporting` | *Configuration available upon request* |
| **Design & Architecture Overview** | Continue Reading | For a comprehensive understanding of design principles, trade-offs, and architectural decisions, continue through this documentation |

---


## 🚀 Project Overview

As business requirements evolved with increasing data volume and user expectations for advanced analytics, a **next-generation data platform** was built on AWS to replace a legacy analytics infrastructure. This platform delivers:

- **Scalable storage and compute**
- **High-performance querying and reporting**
- **Decoupled, modular data pipelines**
- **Automated deployments via CI/CD**
- **Improved operational efficiency and extensibility**

> The architecture combines a **Data Lakehouse** approach with structured transformation and analytics layers on AWS. 

---

## 📌 Key Requirements

The platform was designed to overcome limitations of the previous system:

- Manual and costly adjustments for every new analytic requirement  
- Limited historical data (e.g., only 90 days)
- Restrictions in data granularity (brand/shop/daily only)
- High maintenance costs
- Lack of extensibility for new datasets and use cases

The new design needed to enable detailed analysis (including *product-level insights*) and support a wider range of analytical use cases.

---

## 🧠 Architecture Summary

![Architecture Diagram](docs/Architecture.png)

The architecture follows a **Lakehouse pattern**:

### ✔️ Core Layers

1. **Data Ingestion & Raw Storage**  
   - Ingest raw syndication and master data into a centralized **S3 Data Lake**  
   - Use AWS Glue jobs and crawlers for automated ingestion and metadata cataloging

2. **Standardization & Staging**  
   - Normalize data formats (Parquet) and capture metadata via the Glue Data Catalog

3. **Data Warehouse**  
   - Redshift Serverless as the centralized analytical data store  
   - Virtual staging via Redshift Spectrum

4. **Transformation & Modeling**  
   - Structured transformations using **dbt (data build tool)**  
   - Core data schema with presentation-ready tables

5. **BI & Analytics**  
   - Dashboards built on top of structured aggregates
   - Responsive, minimal latency experience for business users

6. **DataOps & Monitoring**  
   - Terraform for infrastructure-as-code
   - GitHub CI/CD workflows for deployments
   - CloudWatch + SNS for monitoring and alerting

> The combination of AWS Glue, S3, Redshift Serverless, and dbt ensures performance, scalability, and reduced operational overhead.



---

## 🛠️ AWS Technologies Used

| Component | Role |
|-----------|------|
| **Amazon S3** | Data Lake storage for raw and standard data |
| **AWS Glue** | ETL orchestration, data cataloging |
| **Redshift Serverless** | Central analytical engine |
| **dbt** | Transformation and data modeling |
| **AWS CloudWatch** | Monitoring of infrastructure and pipelines |
| **AWS SNS** | Notification / alerting |
| **Terraform** | Infrastructure provisioning |
| **GitHub Actions** | CI/CD for pipelines & infra |

> This design enables serverless workflows and scalable analytics with minimal infrastructure management. 

---

## 📈 Outcome & Benefits

- 🚀 **Scalable Lakehouse Architecture**  
  Supports deeper analytics, long-term history, and multi-source integration. 

- ⏱️ **Faster Dashboard Delivery**  
  Standard models and automated pipelines reduced dashboard creation effort by ~75%. 

- 💼 **New Analytics Product Capabilities**  
  Product-level insights and rich event data became available for value-added analytics. 

- 📉 **Reduced Costs, Increased Scale**  
  Lower operational cost with serverless services while handling significantly more data. 

## 🧩 Alignment with the AWS Well-Architected Framework

This data platform was designed and implemented following the six pillars of the **:contentReference[oaicite:1]{index=1}**.

| Pillar | Key Practices & Design Decisions |
|--------|----------------------------------|
| **Operational Excellence** | • Infrastructure-as-Code (Terraform) enables repeatable, automated deployments.<br>• CI/CD via GitHub Actions ensures consistent promotion across environments.<br>• Logging and alerting (CloudWatch, SNS) support proactive operations and continuous improvement. |
| **Security** | • IAM roles and least-privilege access for all services.<br>• KMS encryption for S3, Redshift, and Glue.<br>• Network isolation using VPC endpoints and private subnets.<br>• Centralized audit via CloudTrail. |
| **Reliability** | • Serverless components (S3, Glue, Redshift Serverless) provide managed fault tolerance.<br>• Data pipeline retries and checkpointing ensure delivery guarantees.<br>• Multi-AZ data durability across AWS regions. |
| **Performance Efficiency** | • On-demand scaling with serverless compute for Glue and Redshift.<br>• Columnar storage (Parquet) and partitioning strategies for optimized queries.<br>• Query optimization through dbt transformations and materialized views. |
| **Cost Optimization** | • Pay-per-use architecture with Glue and Redshift Serverless.<br>• Tiered S3 storage classes for raw and historical data.<br>• Data lifecycle management policies for archival and deletion. |
| **Sustainability** *(optional)* | • Serverless design minimizes idle resources.<br>• Automated data tiering reduces storage footprint.<br>• Centralized logging and governance reduce redundant processing. |

> By aligning with these pillars, the platform ensures long-term maintainability, compliance, and cost-efficient scalability under real-world workloads.

## 📁 Project Repository Structure

![Project Repository Diagram](docs/Repository_Structure.png)

### 🏗️ Infrastructure (`/infra`) 

The `/infra` folder contains separate repositories for deploying and managing AWS resources and data pipeline jobs:

- **Each subfolder represents a separate repository** containing:
  - **Terraform configurations** to provision required AWS resources  
  - **Job definitions** for data pipelines and transformations
  - **Infrastructure code for both environments**: Dev and Operations/Production

This modular approach enables:
- Isolated version control and change management per component
- Environment-specific deployments (dev vs. ops)
- Clear separation of concerns for infrastructure and pipeline management
- Automated CI/CD workflows for infrastructure provisioning and job deployments

---

## 🔗 Official Resources & Documentation

### 📖 AWS Well-Architected Framework & Architecture Patterns

- **[AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)** - Six pillars and best practices for designing reliable, secure, efficient, cost-effective, and sustainable systems
- **[AWS Reference Architectures](https://aws.amazon.com/architecture/reference-architecture-diagrams/)** - Pre-built, vetted architecture patterns for common use cases
- **[AWS Lakehouse Architecture](https://aws.amazon.com/blogs/big-data/build-a-lake-house-architecture-on-aws/)** - Guidance on implementing lakehouse patterns with S3, Glue, and Redshift
- **[Data Lake Foundation on AWS](https://aws.amazon.com/solutions/implementations/data-lake-foundation/)** - Complete solution implementation with CloudFormation templates

### 🕸️ VPC & Network Architecture

#### Official AWS Documentation
- **[AWS VPC User Guide](https://docs.aws.amazon.com/vpc/latest/userguide/)** - Comprehensive VPC concepts, configuration, and best practices
- **[VPC Security Best Practices](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security.html)** - Network security guidelines and implementation patterns
- **[VPC Architecture with Multiple Availability Zones](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Subnets.html)** - Multi-AZ design for high availability
- **[NAT Gateway vs. NAT Instance](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-nat-gateway.html)** - When to use each option for cost and performance
- **[VPC Endpoints](https://docs.aws.amazon.com/vpc/latest/privatelink/vpc-endpoints.html)** - Private connectivity to AWS services without internet gateway

#### AWS Sample Repositories
- **[AWS Samples - VPC Examples](https://github.com/aws-samples)** - Official AWS code examples and sample implementations
- **[AWS Architecture Center](https://aws.amazon.com/architecture/)** - Curated architectures with code samples and best practices

### 🔧 Terraform & Infrastructure-as-Code

#### Official Terraform Documentation
- **[Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)** - Complete Terraform AWS provider reference
- **[Terraform VPC Module](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest)** - Community-maintained, production-ready VPC module
- **[Terraform Best Practices](https://www.terraform.io/cloud-docs/recommended-practices)** - Official Terraform best practices guide
- **[Terraform AWS Provider Examples](https://github.com/hashicorp/terraform-provider-aws/tree/main/examples)** - Official Terraform AWS provider code examples

#### Terraform AWS Modules (Community)
- **[terraform-aws-modules/vpc](https://github.com/terraform-aws-modules/terraform-aws-vpc)** - Well-maintained VPC module with comprehensive networking features
- **[terraform-aws-modules/security-group](https://github.com/terraform-aws-modules/terraform-aws-security-group)** - Security group module for managing network access

### 🏗️ Networking Implementation Guide

#### Getting Started with This Repository's Networking Example
1. **Review the networking module** in `/infra/networking/main.tf` for VPC, subnet, NAT gateway, and route table configuration
2. **Check environment-specific variables** in `dev.tfvars` and `prod.tfvars` for CIDR block and NAT gateway count differences
3. **Reference the variables definition** in `variables.tf` for parameter descriptions and validation rules

#### Key Networking Concepts Used in This Implementation
- **Multi-AZ VPC with public and private subnets** - Resilience across availability zones
- **Environment-specific CIDR blocks** - Dev (10.10.0.0/16) vs. Prod (10.20.0.0/16) for network isolation
- **Configurable NAT gateways** - Cost optimization for dev (1 gateway) vs. HA for prod (multiple gateways)
- **Per-AZ private route tables** - Granular routing control and fault isolation
- **Automatic DNS hostname support** - Simplified resource naming and service discovery

---

## 🎯 Quick Start with the Networking Example

To implement your own VPC using this repository's networking module:

```bash
# 1. Navigate to the networking module
cd infra/networking

# 2. Initialize Terraform with your backend configuration
terraform init -backend-config="bucket=your-bucket" -backend-config="key=networking/dev"

# 3. Review and customize the tfvars for your environment
cat dev.tfvars  # or prod.tfvars

# 4. Plan the infrastructure
terraform plan -var-file=dev.tfvars

# 5. Apply the configuration
terraform apply -var-file=dev.tfvars
```

For detailed implementation guidance, refer to the **[AWS VPC User Guide](https://docs.aws.amazon.com/vpc/latest/userguide/)** and **[Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)**.

---






