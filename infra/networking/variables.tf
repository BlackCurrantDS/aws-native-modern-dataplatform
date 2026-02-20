variable "aws_region" {
  type = string
  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-\\d$", var.aws_region))
    error_message = "Invalid value for aws_region. Region must be an AWS identifier such as: eu-central-1"
  }
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.10.0.0/16"
  
  validation {
    condition     = can(cidrhost(var.vpc_cidr_block, 0))
    error_message = "vpc_cidr_block must be a valid CIDR block."
  }
}

variable "public_subnet_cidr_blocks" {
  description = "Available CIDR blocks for public subnets"
  type        = list(string)
  default = [
    "10.10.1.0/24",
    "10.10.2.0/24",
    "10.10.3.0/24",
    "10.10.4.0/24"
  ]
}
variable "private_subnet_cidr_blocks" {
  description = "Available CIDR blocks for private subnets"
  type        = list(string)
  default = [
    "10.10.101.0/24",
    "10.10.102.0/24",
    "10.10.103.0/24",
    "10.10.104.0/24",
  ]
}
variable "subnet_count_public" {
  description = "Number of public subnets"
  type        = number
}
variable "subnet_count_private" {
  description = "Number of private subnets"
  type        = number
}

variable "nat_gateway_count" {
  description = "Number of NAT Gateways to create. Dev: 1 (cost-optimized), Prod: 2+ (HA). Set to 0 to disable. Can be increased later if needed."
  type        = number
  default     = 1
  
  validation {
    condition     = var.nat_gateway_count >= 0
    error_message = "nat_gateway_count must be 0 or greater."
  }
}

variable "workload" {
  description = "The AWS Account Name."
  type        = string
}

variable "workload_unique_id" {
  description = "Unique identifier to ensure naming uniqueness across deployments"
  type        = string
}

variable "env" {
  description = "Environment abbreviation (dev, test, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "test", "prod", "mabi"], var.env)
    error_message = "Valid values for var:env are (dev, test, prod, mabi)."
  }
}

variable "gitrepo" {
  description = "URL of git repository (used for tagging)"
  type        = string
}

variable "github_deploy_code_arn" {}

variable "owner" {
  description =  "Owner"
  type        = string

}

variable "cost_tag" {
  description =  "Cost tag of the workload"
  type        = string

}
