terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-nikknez"
    key            = "environments/dev/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = "dev"
      Project     = "terraform-demo"
      ManagedBy   = "Terraform"
      Owner       = "Nikola Knezevic"
    }
  }
}

# VPC
module "vpc" {
  source = "../../modules/vpc"

  environment        = "dev"
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  single_nat_gateway = true
  enable_nat_gateway = true
  enable_flow_logs   = false

  common_tags = var.common_tags
}

# EC2
module "ec2" {
  source = "../../modules/ec2"

  environment        = "dev"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  ami_id             = var.ami_id
  instance_type      = "t3.micro"
  desired_capacity   = 1
  min_size           = 1
  max_size           = 2
  ssh_cidr_blocks    = var.ssh_cidr_blocks

  common_tags = var.common_tags
}

# S3
module "s3" {
  source = "../../modules/s3"

  environment       = "dev"
  bucket_name       = "app-assets-${data.aws_caller_identity.current.account_id}"
  enable_versioning = false
  enable_lifecycle  = false

  common_tags = var.common_tags
}

# Data source for current AWS account
data "aws_caller_identity" "current" {}
