# Destroy Terraform environment
set -euo pipefail

ENVIRONMENT=$1

if [ -z "$ENVIRONMENT" ]; then
echo "Usage: $0 <environment>"
echo "Example: $0 dev"
exit 1
fi

echo "WARNING: This will destroy all resources in $ENVIRONMENT environment!"
read -p "Are you sure? (type 'yes' to confirm): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
echo "Destruction cancelled"
exit 0
fi

cd "environments/$ENVIRONMENT"
echo "Destroying $ENVIRONMENT environment..."
terraform destroy -auto-approve
echo "Environment destroyed"
