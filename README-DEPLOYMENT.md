# Server 2025 - AWS EC2 Deployment Guide

## Prerequisites

1. **AWS Account** with appropriate permissions
2. **AWS CLI** installed and configured locally
3. **Terraform** installed (v1.0+)
4. **EC2 Key Pair** created in AWS
5. **GitHub Secrets** configured in your repository

## Setup Instructions

### Step 1: Create EC2 Key Pair

```bash
aws ec2 create-key-pair --key-name server-2025-key --region us-east-1 \
  --query 'KeyMaterial' --output text > server-2025-key.pem
chmod 400 server-2025-key.pem
```

### Step 2: Configure Terraform

1. Navigate to the `terraform/` directory
2. Create `terraform.tfvars`:

```hcl
aws_region = "us-east-1"
instance_type = "t3.micro"
key_name = "server-2025-key"
```

### Step 3: Deploy Infrastructure

```bash
cd terraform
terraform init
terraform apply
```

Terraform will output the EC2 instance's public IP address.

### Step 4: Add GitHub Secrets

In your GitHub repository settings, add these secrets:

| Secret Name | Value |
|-------------|-------|
| `AWS_ACCESS_KEY_ID` | Your AWS access key |
| `AWS_SECRET_ACCESS_KEY` | Your AWS secret key |
| `EC2_HOST` | Public IP from Terraform output |
| `EC2_USER` | `ubuntu` |
| `EC2_KEY_PATH` | Path to your key pair file |

### Step 5: Deploy Application

1. Push code to the `main` branch
2. GitHub Actions will automatically deploy to EC2
3. SSH into your instance to verify:

```bash
ssh -i server-2025-key.pem ubuntu@<EC2_PUBLIC_IP>
pm2 logs
```

## Monitoring and Management

### SSH into your instance:
```bash
ssh -i server-2025-key.pem ubuntu@<EC2_PUBLIC_IP>
```

### View application logs:
```bash
pm2 logs server-2025
```

### Restart application:
```bash
pm2 restart server-2025
```

### Stop application:
```bash
pm2 stop server-2025
```

## Cleanup

To destroy all AWS resources created by Terraform:

```bash
cd terraform
terraform destroy
```

## Troubleshooting

- **Connection refused**: Check security group allows SSH (port 22)
- **Deployment fails**: Check EC2 instance has internet access and proper IAM permissions
- **Application not running**: SSH in and check `pm2 logs`

## Cost Estimation

- **t3.micro**: ~$0.0104/hour (eligible for AWS free tier for 12 months)
- **Data transfer**: Varies based on usage