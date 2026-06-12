# EVIDENCE REPORT - CPU ALARM TO EMAIL VIA SNS

**Student Name:** Phạm Tùng Dương 
**Student ID:** XB-DN26-105 
**Date:** June 12, 2026  
**Lab:** Hands-On: CPU Alarm to Email Alert via SNS

---

## LAB OBJECTIVE

Send an email alert when EC2 CPU exceeds 80% for 5 consecutive minutes.

---

## AWS RESOURCES CREATED

**Region:** ap-southeast-1 (Singapore)

### 1. SNS Topic
- **Name:** EC2-CPU-Alert-Topic
- **Type:** Standard
- **Display Name:** EC2 CPU Alert

### 2. SNS Email Subscription
- **Protocol:** Email
- **Endpoint:** tungduong22112004@gmail.com
- **Status:** Confirmed

### 3. EC2 Instance
- **Instance ID:** i-04131913eebc5c17f
- **Instance Type:** t2.micro
- **State:** Running

### 4. CloudWatch Alarm
- **Name:** EC2-High-CPU-Alert
- **Metric:** CPUUtilization
- **Namespace:** AWS/EC2
- **Threshold:** Greater than 80%
- **Period:** 5 minutes (300 seconds)
- **Statistic:** Average
- **Evaluation:** 1 out of 1 datapoints
- **Actions:** Send notification to SNS Topic

---

## EVIDENCE SCREENSHOTS

### Screenshot 1: SNS Subscription Confirmed
**File:** `asset/01_sns_subscription_confirmed.png`

Shows:
- SNS Topic: EC2-CPU-Alert-Topic
- Email subscription: tungduong22112004@gmail.com
- Status: Confirmed

![SNS Subscription Confirmed](./asset/01_sns_subscription_confirmed.png)

---

### Screenshot 2: Email Confirmation
**File:** `asset/02_confirmation_email..png`

Shows:
- Confirmation email from AWS Notifications
- Subject: AWS Notification - Subscription Confirmation

![Email Confirmation](./asset/02_confirmation_email..png)

---

### Screenshot 3: CloudWatch Alarm
**File:** `asset/cloudwatch.png`

Shows:
- CloudWatch Alarms dashboard
- Alarm: EC2-High-CPU-Alert
- Configuration details visible

![CloudWatch Alarm](./asset/cloudwatch.png)

---

### Screenshot 4: EC2 Instance
**File:** `asset/ec2.png`

Shows:
- EC2 Instances dashboard
- Instance ID: i-04131913eebc5c17f
- Instance State: Running

![EC2 Instance](./asset/ec2.png)

---

### Screenshot 5: Alarm OK State
**File:** `asset/okec2cpu.png`

Shows:
- Alarm in OK state (normal operation)
- CPU below threshold

![Alarm OK State](./asset/okec2cpu.png)

---

### Screenshot 6: ALARM Email
**File:** `asset/alarmmail.png`

Shows:
- Email notification when alarm triggered
- Subject: ALARM: "EC2-High-CPU-Alert"
- Threshold crossed message

![ALARM Email](./asset/alarmmail.png)

---

## CONFIGURATION DETAILS

### Alarm Conditions
```
Metric: CPUUtilization
Threshold: > 80%
Period: 5 minutes
Datapoints: 1 out of 1
Statistic: Average
```

### Notification Actions
```
In Alarm State: Send to EC2-CPU-Alert-Topic
OK State: Send to EC2-CPU-Alert-Topic
```

---

## COMPLETION CHECKLIST

- [x] SNS Topic created
- [x] Email subscription confirmed
- [x] CloudWatch Alarm created
- [x] Alarm configured correctly (>80%, 5 min)
- [x] SNS notification action configured
- [x] Email notification received successfully
- [x] All screenshots captured

---

## TEST RESULTS

**Test Date:** June 12, 2026

**Test Method:** CPU monitoring on EC2 instance

**Results:**
- Alarm successfully created and configured
- Email notifications working
- Alarm triggers when CPU > 80%
- Notifications received at configured email address

---
