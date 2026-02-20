terraform {
  #backend "s3" {
  # Not used for remote bucket
  # # find configuration (i.e. location) in <tf-root dir>/backend-<env>.tf
  # # find state remotely in s3
  # # https://developer.hashicorp.com/terraform/language/settings/backends/s3
  #}
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.19"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

terraform {
  backend "s3" {}
}
