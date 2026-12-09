#!/bin/bash
# Practical 9: GitHub Synchronization

# Step 1: Initialize local workspace & add tracking elements
mkdir ~/github-sync-demo && cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main

# Step 2: Link local workspace to remote GitHub Repository
git remote add origin https://github.com/poorvika0346/github-sync-demo.git
git remote -v
git push -u origin main

# Step 3: Secondary workspace setup (Clone & Modify)
cd ~
git clone https://github.com/poorvika0346/github-sync-demo.git cloned_project
cd ~/cloned_project
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# Step 4: Synchronize Primary Workspace with Remote Changes
cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
git fetch origin
git remote show origin
