#!/bin/bash
# Practical 7: Version Control with Git

# 1. Installing Git (Ubuntu / Debian)
sudo apt update
sudo apt install git -y

# 2. Initial One-Time Configuration
git config --global user.name "Poorvika Kandwal"
git config --global user.email "poorvika0346.chitkara.edu.in@gmail.com"
git config --global init.defaultBranch main

# 3. Step 1: Repository Initialization
mkdir ~/git_demo
cd ~/git_demo
git init

# 4. Step 2: Creating and Inspecting Untracked Files
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# 5. Step 3: Staging Changes for Commit
git add README.md
git add .
git status

# 6. Step 4: Committing Staged Changes
git commit -m "Initial commit: Add README.md and app.js"
git status

# 7. Step 5: Modifying Files and Reviewing Differences
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

# 8. Step 6: Viewing Commit History
git log
git log --oneline
git log --stat
git log --oneline --graph
