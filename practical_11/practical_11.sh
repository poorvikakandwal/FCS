#!/bin/bash
# Practical 11: Cloud VM System Administration Commands

pwd
mkdir cloudlab && cd cloudlab
echo "Cloud Computing Lab" > test.txt && cat test.txt
whoami
free -h
df -h /
uname -a
head -n 4 /etc/os-release
