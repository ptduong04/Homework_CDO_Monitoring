# Terraform - CPU Alarm with SNS

## 📋 Mô tả
Infrastructure as Code để tạo CloudWatch CPU Alarm và SNS Email Notification

## 🚀 Cách sử dụng

### 1. Cài đặt Terraform
```bash
# Download từ: https://www.terraform.io/downloads
# Hoặc dùng package manager

# Verify installation
terraform version
```

### 2. Cấu hình AWS Credentials
```bash
# Option 1: AWS CLI
aws configure

# Option 2: Environment variables
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="ap-southeast-1"
```

### 3. Tạo file terraform.tfvars
```bash
cp terraform.tfvars.example terraform.tfvars
```

Chỉnh sửa `terraform.tfvars`:
```hcl
aws_region         = "ap-southeast-1"
email_address      = "your-email@gmail.com"
instance_id        = "i-0123456789abcdef0"
cpu_threshold      = 80
alarm_period       = 300
evaluation_periods = 1
```

### 4. Deploy Infrastructure

```bash
# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply changes
terraform apply
```

Nhập `yes` khi được hỏi để confirm.

### 5. Confirm Email Subscription
Kiểm tra email và click link xác nhận!

### 6. Outputs
Sau khi deploy thành công, bạn sẽ thấy outputs:
```
Outputs:

alarm_arn = "arn:aws:cloudwatch:ap-southeast-1:123456789012:alarm:EC2-High-CPU-Alert"
alarm_name = "EC2-High-CPU-Alert"
instructions = "⚠️  IMPORTANT: Check your email and confirm the SNS subscription!"
sns_topic_arn = "arn:aws:sns:ap-southeast-1:123456789012:EC2-CPU-Alert-Topic"
subscription_email = "your-email@gmail.com"
```

## 🧹 Cleanup

Để xóa tất cả resources:
```bash
terraform destroy
```

## 📁 File structure
```
terraform/
├── main.tf                    # Main configuration
├── variables.tf               # Variable definitions
├── outputs.tf                 # Output definitions
├── terraform.tfvars.example   # Example variables
├── terraform.tfvars          # Your variables (gitignored)
└── README.md                 # This file
```

## 🔧 Customization

### Thay đổi threshold
Edit `terraform.tfvars`:
```hcl
cpu_threshold = 90  # Raise to 90%
```

Then:
```bash
terraform apply
```

### Monitor multiple instances
Create multiple alarm resources in `main.tf`

## ⚠️ Lưu ý
- File `terraform.tfvars` chứa thông tin nhạy cảm, đừng commit lên Git
- Email confirmation là bắt buộc để nhận được alerts
- Terraform state file có thể chứa sensitive data, bảo mật cẩn thận
