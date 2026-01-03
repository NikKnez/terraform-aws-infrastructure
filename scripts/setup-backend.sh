#!/bin/bash

# Setup Terraform backend (S3 + DynamoDB)
set -euo pipefail
BUCKET_NAME="terraform-state-nikknez"
DYNAMODB_TABLE="terraform-state-lock"
REGION="eu-central-1"
echo "Setting up Terraform backend..."


# Create S3 bucket
echo "Creating S3 bucket: $BUCKET_NAME"
aws s3api create-bucket 
--bucket "$BUCKET_NAME" 
--region "$REGION" 
--create-bucket-configuration LocationConstraint="$REGION" 
2>/dev/null || echo "Bucket already exists"


# Enable versioning
echo "Enabling versioning..."
aws s3api put-bucket-versioning 
--bucket "$BUCKET_NAME" 
--versioning-configuration Status=Enabled


# Enable encryption
echo "Enabling encryption..."
aws s3api put-bucket-encryption 
--bucket "$BUCKET_NAME" 
--server-side-encryption-configuration '{
"Rules": [{
"ApplyServerSideEncryptionByDefault": {
"SSEAlgorithm": "AES256"
}
}]
}'


# Block public access
echo "Blocking public access..."
aws s3api put-public-access-block 
--bucket "$BUCKET_NAME" 
--public-access-block-configuration 
"BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"


# Create DynamoDB table
echo "Creating DynamoDB table: $DYNAMODB_TABLE"
aws dynamodb create-table 
--table-name "$DYNAMODB_TABLE" 
--attribute-definitions AttributeName=LockID,AttributeType=S 
--key-schema AttributeName=LockID,KeyType=HASH 
--billing-mode PAY_PER_REQUEST 
--region "$REGION" 
2>/dev/null || echo "Table already exists"
echo "=========================================="
echo "Terraform backend setup complete!"
echo "Bucket: $BUCKET_NAME"
echo "Table: $DYNAMODB_TABLE"
echo "Region: $REGION"
echo "=========================================="









