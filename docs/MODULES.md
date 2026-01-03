# Terraform Modules Documentation

## VPC Module
Creates complete network infrastructure.

### Inputs
  - environment: Environment name (dev/staging/prod)
  - vpc_cidr: VPC CIDR block
  - availability_zones: List of AZs
  - enable_nat_gateway: Enable NAT Gateway (bool)
  - single_nat_gateway: Use single NAT (bool)
  - enable_flow_logs: Enable VPC Flow Logs (bool)
  - common_tags: Tags to apply

### Outputs
  - vpc_id: VPC ID
  - vpc_cidr: VPC CIDR block
  - public_subnet_ids: Public subnet IDs
  - private_subnet_ids: Private subnet IDs
  - nat_gateway_ids: NAT Gateway IDs

### Usage
module "vpc" {
  source = "../../modules/vpc"

  environment        = "dev"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["eu-central-1a", "eu-central-1b"]
  single_nat_gateway = true
  
  common_tags = {
    Project = "my-project"
  }
}


## EC2 Module
Creates compute resources with Auto Scaling and Load Balancing.

### Inputs
  - environment: Environment name
  - vpc_id: VPC ID
  - public_subnet_ids: Public subnet IDs
  - private_subnet_ids: Private subnet IDs
  - ami_id: AMI ID for instances
  - instance_type: EC2 instance type
  - desired_capacity: Desired number of instances
  - min_size: Minimum instances
  - max_size: Maximum instances
  - ssh_cidr_blocks: CIDR blocks for SSH
  - common_tags: Tags to apply

### Outputs
  - alb_dns_name: Load Balancer DNS name
  - alb_arn: Load Balancer ARN
  - asg_name: Auto Scaling Group name
  - security_group_id: EC2 Security Group ID

### Usage
module "ec2" {
  source = "../../modules/ec2"

  environment        = "dev"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  ami_id             = "ami-xxxxx"
  instance_type      = "t3.micro"
  desired_capacity   = 2
  min_size           = 1
  max_size           = 4
  
  common_tags = {
    Project = "my-project"
  }
}


## S3 Module
Creates S3 buckets with security and lifecycle policies.

### Inputs
  - environment: Environment name
  - bucket_name: S3 bucket name (will be prefixed with environment)
  - enable_versioning: Enable versioning (bool)
  - enable_lifecycle: Enable lifecycle policies (bool)
  - common_tags: Tags to apply

### Outputs
  - bucket_id: S3 bucket ID
  - bucket_arn: S3 bucket ARN
  - bucket_domain_name: Bucket domain name

### Usage
module "s3" {
  source = "../../modules/s3"

  environment       = "dev"
  bucket_name       = "my-app-assets"
  enable_versioning = true
  enable_lifecycle  = true
  
  common_tags = {
    Project = "my-project"
  }
}


## Creating Custom Modules

### Follow these principles:
1. Keep modules focused on single responsibility
2. Use variables for customization
3. Provide meaningful outputs
4. Include examples in module README
5. Version modules for stability
6. Test modules in isolation




































