#!/bin/bash

# Internet Speed Monitor Script
# Uses only built-in macOS tools (curl, ping)
# Console output only

# Configuration
INTERVAL=900  # 15 minutes in seconds

# Test files for download speed
TEST_FILE_10MB="http://speedtest.ftp.otenet.gr/files/test10Mb.db"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to test ping/latency
test_latency() {
    local host="8.8.8.8"  # Google DNS
    local result=$(ping -c 5 "$host" 2>&1 | tail -1)
    
    if echo "$result" | grep -q "avg"; then
        local avg=$(echo "$result" | awk -F'/' '{print $5}')
        echo "$avg"
    else
        echo "N/A"
    fi
}

# Function to test download speed
test_download_speed() {
    local test_url="$TEST_FILE_10MB"
    
    # Download file and measure time
    local output=$(curl -o /dev/null -w "%{speed_download} %{time_total}" -s "$test_url" 2>&1)
    
    if [ $? -eq 0 ]; then
        local speed_bytes=$(echo "$output" | awk '{print $1}')
        
        # Convert bytes/sec to Mbps
        local speed_mbps=$(echo "scale=2; $speed_bytes * 8 / 1000000" | bc)
        echo "$speed_mbps"
    else
        echo "N/A"
    fi
}

# Function to test upload speed
test_upload_speed() {
    # Create a temporary 1MB file
    local temp_file=$(mktemp)
    dd if=/dev/zero of="$temp_file" bs=1024 count=1024 2>/dev/null
    
    # Upload to a test endpoint
    local output=$(curl -o /dev/null -w "%{speed_upload} %{time_total}" -s -F "file=@$temp_file" https://httpbin.org/post 2>&1)
    
    rm -f "$temp_file"
    
    if [ $? -eq 0 ]; then
        local speed_bytes=$(echo "$output" | awk '{print $1}')
        
        # Convert bytes/sec to Mbps
        local speed_mbps=$(echo "scale=2; $speed_bytes * 8 / 1000000" | bc)
        echo "$speed_mbps"
    else
        echo "N/A"
    fi
}

# Function to run complete speed test
run_speedtest() {
    local timestamp=$(date "+%Y-%m-%d %H:%M:%S")
    echo -e "${BLUE}[$timestamp] Running speed test...${NC}"
    
    # Test latency
    echo -e "${YELLOW}Testing latency...${NC}"
    local latency=$(test_latency)
    
    # Test download speed
    echo -e "${YELLOW}Testing download speed...${NC}"
    local download=$(test_download_speed)
    
    # Test upload speed
    echo -e "${YELLOW}Testing upload speed...${NC}"
    local upload=$(test_upload_speed)
    
    # Display results
    echo -e "${GREEN}=== Results ===${NC}"
    echo "Ping: ${latency} ms"
    echo "Download: ${download} Mbps"
    echo "Upload: ${upload} Mbps"
    echo ""
}

# Function to handle script termination
cleanup() {
    echo -e "\n${BLUE}Stopping speed test monitor...${NC}"
    exit 0
}

# Trap Ctrl+C (SIGINT) and SIGTERM
trap cleanup SIGINT SIGTERM

# Main execution
echo -e "${GREEN}Internet Speed Monitor Started${NC}"
echo "Interval: 15 minutes"
echo "Press Ctrl+C to stop"
echo ""

# Run continuously
while true; do
    run_speedtest
    echo -e "${BLUE}Waiting 15 minutes until next test...${NC}\n"
    sleep $INTERVAL
done
