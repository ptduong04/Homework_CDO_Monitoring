#!/bin/bash

###############################################################################
# CPU Stress Test Script
# Purpose: Generate high CPU load to trigger CloudWatch alarm
# Usage: bash stress_cpu.sh [duration_in_seconds] [cpu_cores]
###############################################################################

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Default values
DURATION=${1:-600}  # Default: 600 seconds (10 minutes)
CPU_CORES=${2:-4}   # Default: 4 cores

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}    CPU Stress Test Script${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Check if stress is installed
if ! command -v stress &> /dev/null; then
    echo -e "${YELLOW}[INFO] 'stress' tool not found. Installing...${NC}"
    
    # Detect OS and install
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        OS=$ID
        
        case $OS in
            amzn|amazonlinux)
                echo -e "${YELLOW}[INFO] Detected Amazon Linux${NC}"
                sudo yum install stress -y
                ;;
            ubuntu|debian)
                echo -e "${YELLOW}[INFO] Detected Ubuntu/Debian${NC}"
                sudo apt-get update
                sudo apt-get install stress -y
                ;;
            centos|rhel)
                echo -e "${YELLOW}[INFO] Detected CentOS/RHEL${NC}"
                sudo yum install epel-release -y
                sudo yum install stress -y
                ;;
            *)
                echo -e "${RED}[ERROR] Unsupported OS: $OS${NC}"
                echo -e "${YELLOW}[INFO] Please install 'stress' manually${NC}"
                exit 1
                ;;
        esac
    else
        echo -e "${RED}[ERROR] Cannot detect OS${NC}"
        exit 1
    fi
    
    # Verify installation
    if ! command -v stress &> /dev/null; then
        echo -e "${RED}[ERROR] Failed to install 'stress' tool${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}[SUCCESS] 'stress' tool installed successfully${NC}"
    echo ""
fi

# Get total CPU cores
TOTAL_CORES=$(nproc)

echo -e "${GREEN}[INFO] System Information:${NC}"
echo "  - Total CPU cores: $TOTAL_CORES"
echo "  - Stress duration: $DURATION seconds ($((DURATION/60)) minutes)"
echo "  - CPU cores to stress: $CPU_CORES"
echo ""

# Validate CPU cores input
if [ "$CPU_CORES" -gt "$TOTAL_CORES" ]; then
    echo -e "${YELLOW}[WARNING] Requested $CPU_CORES cores but only $TOTAL_CORES available${NC}"
    echo -e "${YELLOW}[INFO] Using all $TOTAL_CORES cores instead${NC}"
    CPU_CORES=$TOTAL_CORES
fi

echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}    Starting CPU Stress Test${NC}"
echo -e "${YELLOW}========================================${NC}"
echo ""
echo -e "${RED}⚠️  WARNING: This will generate HIGH CPU load!${NC}"
echo -e "${YELLOW}[INFO] Press Ctrl+C to stop early${NC}"
echo ""

# Countdown
for i in {5..1}; do
    echo -e "${YELLOW}Starting in $i seconds...${NC}"
    sleep 1
done

echo ""
echo -e "${GREEN}[START] Stressing $CPU_CORES CPU cores...${NC}"
echo -e "${GREEN}[INFO] Monitor CPU usage: 'top' or 'htop' in another terminal${NC}"
echo -e "${GREEN}[INFO] CloudWatch should trigger alarm in ~5-6 minutes${NC}"
echo ""

# Run stress test
stress --cpu $CPU_CORES --timeout ${DURATION}s --verbose

# Check exit status
if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}    Stress Test Completed${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo ""
    echo -e "${GREEN}[SUCCESS] Stress test completed successfully${NC}"
    echo -e "${YELLOW}[INFO] Check your email for CloudWatch alarm notification${NC}"
    echo -e "${YELLOW}[INFO] CPU should return to normal levels now${NC}"
else
    echo ""
    echo -e "${RED}[ERROR] Stress test was interrupted${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}[NEXT STEPS]${NC}"
echo "1. Check AWS CloudWatch Console:"
echo "   https://console.aws.amazon.com/cloudwatch/home#alarmsV2:"
echo ""
echo "2. Verify alarm state changed to 'In alarm'"
echo ""
echo "3. Check your email inbox for SNS notification"
echo ""
echo "4. (Optional) Wait for CPU to drop below 80% to receive 'OK' notification"
echo ""
