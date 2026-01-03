# Terraform AWS Infrastructure

Production-ready Infrastructure as Code using Terraform. Demonstrates multi-environment AWS infrastructure provisioning with reusable modules and best practices.

## Architecture
```
VPC (10.0.0.0/16)
├── Public Subnets (2 AZs)
│   ├── NAT Gateway
│   └── Application Load Balancer
├── Private Subnets (2 AZs)
│   ├── EC2 Instances (Auto Scaling Group)
│   └── RDS Database (Multi-AZ)
└── S3 Bucket (Static Assets)
```

## Features

- Multi-environment setup (dev, staging, production)
- Reusable Terraform modules
- High availability across multiple AZs
- Auto Scaling for compute resources
- RDS Multi-AZ for database
- S3 for static content and backups
- Security groups with least privilege
- Remote state management (S3 + DynamoDB)
- Cost optimization per environment
- Comprehensive tagging strategy

## Prerequisites

- AWS Account with appropriate permissions
- AWS CLI configured
- Terraform 1.5+ installed
- Basic understanding of AWS services

## Quick Start

### 1. Configure AWS Credentials
```bash
aws configure
```

### 2. Initialize Backend

First, create S3 bucket and DynamoDB table for state management:
```bash
cd scripts
./setup-backend.sh
```

### 3. Deploy Infrastructure
```bash
# Deploy to development
cd environments/dev
terraform init
terraform plan
terraform apply

# Deploy to staging
cd ../staging
terraform init
terraform plan
terraform apply

# Deploy to production
cd ../prod
terraform init
terraform plan
terraform apply
```

## Repository Structure
```
.
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── terraform.tfvars
│   ├── staging/
│   └── prod/
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── ec2/
│   ├── rds/
│   └── s3/
├── scripts/
│   ├── setup-backend.sh
│   ├── destroy-env.sh
│   └── validate-all.sh
├── docs/
│   ├── ARCHITECTURE.md
│   ├── MODULES.md
│   └── COST.md
└── README.md
```

## Modules

### VPC Module
Creates Virtual Private Cloud with:
- Public and private subnets across 2 AZs
- Internet Gateway
- NAT Gateway
- Route tables
- Network ACLs

### EC2 Module
Provisions compute resources:
- Launch template
- Auto Scaling Group
- Application Load Balancer
- Target groups
- Security groups

### RDS Module
Database infrastructure:
- PostgreSQL or MySQL
- Multi-AZ deployment
- Automated backups
- Parameter groups
- Security groups

### S3 Module
Object storage:
- Versioning enabled
- Encryption at rest
- Lifecycle policies
- Bucket policies

## Environment Differences

### Development
- Single NAT Gateway
- Smaller instance types (t3.micro)
- Single-AZ RDS
- Minimal redundancy
- Cost: ~$50-100/month

### Staging
- Single NAT Gateway
- Medium instance types (t3.small)
- Multi-AZ RDS
- Moderate redundancy
- Cost: ~$150-250/month

### Production
- NAT Gateway per AZ
- Larger instance types (t3.medium)
- Multi-AZ RDS with read replicas
- Full redundancy
- Cost: ~$400-600/month

## Usage

### Initialize Environment
```bash
cd environments/dev
terraform init
```

### Plan Changes
```bash
terraform plan -out=tfplan
```

### Apply Changes
```bash
terraform apply tfplan
```

### Show Current State
```bash
terraform show
```

### List Resources
```bash
terraform state list
```

### Destroy Environment
```bash
terraform destroy
# Or use helper script
../../scripts/destroy-env.sh dev
```

## State Management

Remote state is stored in S3 with DynamoDB locking:
```hcl
backend "s3" {
  bucket         = "terraform-state-yourcompany"
  key            = "environments/dev/terraform.tfstate"
  region         = "eu-central-1"
  dynamodb_table = "terraform-state-lock"
  encrypt        = true
}
```

## Security Best Practices

- All data encrypted at rest
- Security groups follow least privilege
- No hardcoded credentials
- State file encrypted in S3
- DynamoDB locking prevents concurrent modifications
- IAM roles for EC2 instances
- Private subnets for application and database
- VPC Flow Logs enabled

## Cost Optimization

- Development environment uses smaller resources
- Spot instances for non-critical workloads (optional)
- Auto Scaling based on demand
- S3 lifecycle policies for old data
- Reserved instances for production (consider after 3 months)

## Tagging Strategy

All resources tagged with:
- Environment (dev/staging/prod)
- Project name
- Managed by (Terraform)
- Owner
- Cost center

## Validation

Validate all environments:
```bash
./scripts/validate-all.sh
```

## Troubleshooting

### State Lock Error
```bash
# If state is locked due to interrupted operation
terraform force-unlock LOCK_ID
```

### Plan Shows Unexpected Changes
```bash
# Refresh state
terraform refresh

# Compare with actual infrastructure
terraform plan
```

### Resource Already Exists
```bash
# Import existing resource
terraform import module.vpc.aws_vpc.main vpc-12345678
```

## Maintenance

### Update Terraform Version
```bash
# Check current version
terraform version

# Update providers
terraform init -upgrade
```

### State File Backup
```bash
# Manual backup
terraform state pull > backup.tfstate

# Automated backups in S3 versioning
```

## CI/CD Integration

This infrastructure can be deployed via CI/CD:
```yaml
# Example GitHub Actions workflow
- terraform init
- terraform plan
- terraform apply -auto-approve
```

See `.github/workflows/terraform.yml` for complete example.

## Contributing

1. Create feature branch
2. Make infrastructure changes
3. Test in dev environment
4. Create pull request
5. Review Terraform plan in PR
6. Merge and deploy

## License

MIT License

## Author

*Nikola Knezevic*
- AWS Certified Cloud Practitioner
- GitHub: [@NikKnez](https://github.com/NikKnez)
- LinkedIn: [Nikola Knezevic](https://linkedin.com/in/nikola-knezevic-devops)

## References

- Terraform Documentation
- AWS Well-Architected Framework
- Terraform Best Practices
- AWS Security Best Practices
