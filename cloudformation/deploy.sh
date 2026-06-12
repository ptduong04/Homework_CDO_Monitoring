#!/bin/bash

###############################################################################
# CloudFormation Deployment Script
# Deploy CPU Alarm Stack with SNS Email Notification
###############################################################################

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  CloudFormation Deployment Script${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Variables
STACK_NAME="cpu-alarm-stack"
TEMPLATE_FILE="cpu-alarm-stack.yaml"
REGION="ap-southeast-1"  # Change to your region

# Prompt for parameters
read -p "Enter your email address: " EMAIL
read -p "Enter EC2 Instance ID (e.g., i-1234567890abcdef0): " INSTANCE_ID
read -p "Enter CPU threshold (default 80): " CPU_THRESHOLD
CPU_THRESHOLD=${CPU_THRESHOLD:-80}

echo ""
echo -e "${YELLOW}[INFO] Deploying stack with following parameters:${NC}"
echo "  - Stack Name: $STACK_NAME"
echo "  - Region: $REGION"
echo "  - Email: $EMAIL"
echo "  - Instance ID: $INSTANCE_ID"
echo "  - CPU Threshold: $CPU_THRESHOLD%"
echo ""

# Deploy stack
echo -e "${YELLOW}[INFO] Creating CloudFormation stack...${NC}"
aws cloudformation create-stack \
  --stack-name $STACK_NAME \
  --template-body file://$TEMPLATE_FILE \
  --parameters \
    ParameterKey=EmailAddress,ParameterValue=$EMAIL \
    ParameterKey=InstanceId,ParameterValue=$INSTANCE_ID \
    ParameterKey=CPUThreshold,ParameterValue=$CPU_THRESHOLD \
  --region $REGION

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}[SUCCESS] Stack creation initiated!${NC}"
    echo ""
    echo -e "${YELLOW}[INFO] Waiting for stack to complete...${NC}"
    
    aws cloudformation wait stack-create-complete \
      --stack-name $STACK_NAME \
      --region $REGION
    
    if [ $? -eq 0 ]; then
        echo ""
        echo -e "${GREEN}========================================${NC}"
        echo -e "${GREEN}  Stack Deployed Successfully! 🎉${NC}"
        echo -e "${GREEN}========================================${NC}"
        echo ""
        echo -e "${YELLOW}[IMPORTANT] Check your email ($EMAIL) and confirm the SNS subscription!${NC}"
        echo ""
        echo -e "${GREEN}Stack Outputs:${NC}"
        aws cloudformation describe-stacks \
          --stack-name $STACK_NAME \
          --region $REGION \
          --query 'Stacks[0].Outputs[*].[OutputKey,OutputValue]' \
          --output table
    else
        echo -e "${RED}[ERROR] Stack creation failed!${NC}"
        exit 1
    fi
else
    echo -e "${RED}[ERROR] Failed to initiate stack creation!${NC}"
    exit 1
fi
