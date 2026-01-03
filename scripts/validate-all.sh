# Validate all Terraform configurations
set -euo pipefail
echo "Validating Terraform configurations..."
for env in dev staging prod; do
echo "=========================================="
echo "Validating $env environment..."
cd "environments/$env"
terraform init -backend=false
terraform validate
echo "$env validation: PASSED"
cd ../..
done
echo "=========================================="
echo "All environments validated successfully"
