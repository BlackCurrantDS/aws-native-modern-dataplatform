################################################################################
# AWS VPC - AWS-Native Modern Data Platform
# ============================================================================
# 
# Architecture:
#   - Multi-AZ deployment for high availability
#   - Public subnets for internet-facing resources (Loadbalancer used in later modules)
#   - Private subnets for data processing and compute (Reporting Server, RDS, etc used in later modules)
#   - Per-AZ NAT Gateways for fault isolation (Even if Cost is higher, it is recommended for production workloads to avoid single point of failure)
#   - Per-AZ private route tables for granular routing control
#
################################################################################

locals {
  universal_name = "${var.workload}-${var.workload_unique_id}-${var.env}"
  
  common_tags = {
    Name        = local.universal_name
    GithubRepo  = var.gitrepo
    Environment = var.env
    Project     = var.workload
    Owner       = var.owner
    CostCenter  = var.cost_tag
    Terraform   = "true"
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

# Create VPC with proper DNS settings
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block

  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-vpc"
    }
  )
}

# Create public subnets - one per availability zone
resource "aws_subnet" "public" {
  count                   = var.subnet_count_public
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr_blocks[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true  # Auto-assign public IP to EC2 instances

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-public-subnet-${count.index + 1}"
      Type = "Public"
    }
  )
}

# Create private subnets - one per availability zone
resource "aws_subnet" "private" {
  count                   = var.subnet_count_private
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.private_subnet_cidr_blocks[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-private-subnet-${count.index + 1}"
      Type = "Private"
    }
  )
}

# Create Internet Gateway for public subnet internet access
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-igw"
    }
  )
}


# Create public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-public-rt"
      Type = "Public"
    }
  )
}

# Create route to Internet Gateway for public subnets
resource "aws_route" "public_igw" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id

  depends_on = [aws_internet_gateway.main]
}

# Associate public subnets with public route table
resource "aws_route_table_association" "public" {
  count          = var.subnet_count_public
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# Create Private Route Table
resource "aws_route_table" "private" {
  count  = var.subnet_count_private
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-private-rt-${count.index + 1}"
      Type = "Private"
    }
  )
}

# Elastic IPs for NAT Gateways
# Dev: 1 NAT Gateway (cost-optimized, single point of egress)
# Prod: Multiple NAT Gateways (HA, distributed across AZs)
# Can be increased later if needed without major infrastructure changes
resource "aws_eip" "nat" {
  count  = var.nat_gateway_count
  domain = "vpc"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-nat-eip-${count.index + 1}"
    }
  )

  depends_on = [aws_internet_gateway.main]
}

# NAT Gateways - configurable count for cost/HA trade-off
# Dev: 1 gateway for cost optimization
# Prod: Multiple gateways for high availability (can add more if needed)
resource "aws_nat_gateway" "main" {
  count         = var.nat_gateway_count
  allocation_id = aws_eip.nat[count.index].id
  subnet_id     = aws_subnet.public[count.index].id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.universal_name}-nat-${count.index + 1}"
    }
  )

  depends_on = [aws_internet_gateway.main]
}


# Create routes to NAT Gateways for private subnets
# Distributes private subnets across available NAT Gateways using round-robin
# Dev: All private subnets route through the single NAT Gateway
# Prod: Private subnets distributed across multiple NAT Gateways for resilience
resource "aws_route" "private_nat" {
  count                  = var.nat_gateway_count > 0 ? var.subnet_count_private : 0
  route_table_id         = aws_route_table.private[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main[count.index % var.nat_gateway_count].id

  depends_on = [aws_nat_gateway.main]
}

# Associate private subnets with their respective private route tables
resource "aws_route_table_association" "private" {
  count          = var.subnet_count_private
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private[count.index].id
}


# ============================================================================
# OUTPUTS
# ============================================================================

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "nat_gateway_ips" {
  description = "Elastic IPs of NAT Gateways"
  value       = var.nat_gateway_count > 0 ? aws_eip.nat[*].public_ip : []
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "nat_gateway_ids" {
  description = "List of NAT Gateway IDs"
  value       = var.nat_gateway_count > 0 ? aws_nat_gateway.main[*].id : []
}


