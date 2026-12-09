#!/bin/bash
# Practical 3: Directory-Oriented Commands

# 1. Setup real and symbolic directories
mkdir -p ~/directory_lab/real/html
cd ~/directory_lab
ln -s real/html link_dir
cd link_dir

# Display logical vs physical working path
pwd -L
pwd -P

# 2. CD shortcuts
cd ..
pwd
cd -
cd /
pwd
cd ~

# 3. MKDIR & RMDIR recursive creation and deletion
cd ~/directory_lab
mkdir -pm 755 app/build/logs/2026
mkdir -v test_folder
mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested
rmdir -v test_folder
