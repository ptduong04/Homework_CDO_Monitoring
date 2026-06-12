variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "email_address" {
  description = "Email address to receive alarm notifications"
  type        = string
  
  validation {
    condition     = can(regex("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$", var.email_address))
    error_message = "Must be a valid email address."
  }
}

variable "instance_id" {
  description = "EC2 Instance ID to monitor"
  type        = string
  
  validation {
    condition     = can(regex("^i-[a-z0-9]{8,17}$", var.instance_id))
    error_message = "Must be a valid EC2 instance ID (e.g., i-1234567890abcdef0)."
  }
}

variable "cpu_threshold" {
  description = "CPU utilization threshold percentage"
  type        = number
  default     = 80
  
  validation {
    condition     = var.cpu_threshold >= 1 && var.cpu_threshold <= 100
    error_message = "CPU threshold must be between 1 and 100."
  }
}

variable "alarm_period" {
  description = "Period in seconds (300 = 5 minutes)"
  type        = number
  default     = 300
  
  validation {
    condition     = contains([60, 300, 600, 900, 1800, 3600], var.alarm_period)
    error_message = "Period must be one of: 60, 300, 600, 900, 1800, 3600 seconds."
  }
}

variable "evaluation_periods" {
  description = "Number of periods to evaluate"
  type        = number
  default     = 1
  
  validation {
    condition     = var.evaluation_periods >= 1 && var.evaluation_periods <= 10
    error_message = "Evaluation periods must be between 1 and 10."
  }
}
