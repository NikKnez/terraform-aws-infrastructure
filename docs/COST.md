# Cost Estimation

## Development Environment

### Monthly Costs (Approximate)
  - VPC: $0 (no charge for VPC itself)
  - NAT Gateway: $32 (1 gateway)
  - EC2 (t3.micro): $7 (1 instance)
  - ALB: $16
  - S3: $1-5 (depends on usage)
  - Data Transfer: $5-10

Total: ~$60-70/month

### Cost Optimization
  - Use single NAT Gateway
  - Minimal instance count
  - Turn off non-critical resources after hours
  - Use S3 lifecycle policies


## Staging Environment

### Monthly Costs (Approximate)
  - NAT Gateway: $32 (1 gateway)
  - EC2 (t3.small): $15 (2 instances)
  - ALB: $16
  - RDS (db.t3.small): $24
  - S3: $5-10
  - Data Transfer: $10-20

Total: ~$100-120/month


## Production Environment

### Monthly Costs (Approximate)
  - NAT Gateway: $64 (2 gateways, one per AZ)
  - EC2 (t3.medium): $60 (2-4 instances)
  - ALB: $16
  - RDS (db.t3.medium, Multi-AZ): $120
  - S3: $20-50
  - CloudWatch: $10
  - Data Transfer: $50-100

Total: ~$340-420/month

### Cost Optimization
  - Use Reserved Instances (after 3 months): 40% savings
  - Right-size instances based on metrics
  - Enable S3 Intelligent-Tiering
  - Use Auto Scaling to match demand
  - Review CloudWatch costs


## Estimated Annual Costs
  - Development: $720-840
  - Staging: $1,200-1,440
  - Production: $4,080-5,040 (can reduce with Reserved Instances)


## Cost Monitoring

### Set up billing alerts:
# Set billing alert at $50, $100, $200
aws cloudwatch put-metric-alarm \
  --alarm-name "Billing Alert $100" \
  --alarm-description "Alert when bill exceeds $100" \
  --metric-name EstimatedCharges \
  --namespace AWS/Billing \
  --statistic Maximum \
  --period 21600 \
  --evaluation-periods 1 \
  --threshold 100 \
  --comparison-operator GreaterThanThreshold
```

## Free Tier Benefits

If within first 12 months of AWS:
- 750 hours EC2 t2.micro/t3.micro per month
- 5GB S3 storage
- 1GB data transfer out
- Can reduce costs by $30-50/month
