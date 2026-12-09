#!/bin/bash
# Practical 13: System Performance Monitoring

# Step 1: Monitor Live CPU and Processes
top -n 1 | head -n 20

# Step 2: Install and Run htop
sudo apt update
sudo apt install -y htop
# Run htop in non-interactive batch mode to capture output
htop --delay=10 -n 1 | head -n 20

# Step 3: Monitor Virtual Memory and CPU
vmstat 2 3

# Step 4: Install sysstat and Monitor Disk I/O
sudo apt install -y sysstat
iostat

# Step 5: Inspect RAM and Swap Usage
free -h
