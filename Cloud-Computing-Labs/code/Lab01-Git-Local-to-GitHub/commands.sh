#!/bin/bash
# Lab 01 - Git Locally and Connect to GitHub  (Sohail Saghir)
# Run these one at a time. Run them OUTSIDE this repo (e.g. in your home folder),
# because they create a NEW repository called cloud-git-lab.

# Task 0 - check Git
git --version

# Task 1 - identity
git config --global user.name "Sohail Saghir"
git config --global user.email "your-github-email@example.com"
git config --global --list

# Task 2 - project folder
cd ~
mkdir cloud-git-lab
cd cloud-git-lab
pwd

# Task 3 - initialise
git init
git status

# Task 4 - README + stage
echo "# Cloud Computing Git Lab" > README.md
echo "" >> README.md
echo "This project demonstrates Git local version control and GitHub connectivity." >> README.md
git status
git add README.md
git status

# Task 5 - first commit
git commit -m "Initial commit"
git log --oneline

# Task 6 - second change
echo "Lab 01: Git local repository connected to GitHub." >> README.md
git status
git diff
git add README.md
git commit -m "Update lab README"
git log --oneline

# Task 7 - create EMPTY repo "cloud-git-lab" on github.com (no README/.gitignore/license)

# Task 8 - connect
git branch -M main
git remote add origin https://github.com/sohailsaghir289/cloud-git-lab.git
git remote -v

# Task 9 - push
git push -u origin main

# Task 10 - verify
git status
git log --oneline
git remote -v
git branch -vv
