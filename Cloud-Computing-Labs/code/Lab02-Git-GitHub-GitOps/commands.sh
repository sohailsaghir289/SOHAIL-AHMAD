#!/bin/bash
# Lab 02 - Git, GitHub & GitOps  (Sohail Saghir)
# Reference list of every command, task by task. Run them one at a time
# inside a NEW folder (gitops-lab02), not inside the SOHAIL-AHMAD repo.

# Task 1 - identity
git --version
git config --global user.name "Sohail Saghir"
git config --global user.email "your-github-email@example.com"
git config --global init.defaultBranch main
git config --global --list

# Task 2 - repository
mkdir gitops-lab02 && cd gitops-lab02
git init
git branch -M main
echo "# GitOps Lab 02" > README.md
git add README.md
git commit -m "Initial commit for GitOps Lab 02"
git log --oneline --decorate

# Task 3 - project files
mkdir src tests
echo "GitOps Student Project" > src/app.txt
echo "Version 1" >> src/app.txt
echo "Test checklist" > tests/test.txt
git add .
git commit -m "Add initial application and test files"
git log --oneline --decorate --graph --all

# Task 4 - connect to GitHub (create EMPTY repo gitops-lab02 first)
git remote add origin https://github.com/sohailsaghir289/gitops-lab02.git
git remote -v
git push -u origin main

# Task 5 - feature branch
git switch -c feature/login
echo "Login feature implemented" >> src/app.txt
git diff
git add src/app.txt
git commit -m "Add login feature"
git push -u origin feature/login

# Task 6 - merge
git switch main
git pull origin main
git merge feature/login
git push origin main
git branch -d feature/login
git push origin --delete feature/login

# Task 7 - pull request
git switch -c feature/student-profile
echo "Student profile feature" >> src/app.txt
git add .
git commit -m "Add student profile feature"
git push -u origin feature/student-profile
# -> open a Pull Request on GitHub and merge it, then:
git switch main && git pull

# Task 8 - merge conflict
echo "Main branch version" > conflict.txt
git add conflict.txt && git commit -m "Add conflict file"
git switch -c feature/conflict
echo "Feature branch version" > conflict.txt
git add conflict.txt && git commit -m "Change conflict file on feature branch"
git switch main
echo "Main branch updated version" > conflict.txt
git add conflict.txt && git commit -m "Change conflict file on main"
git merge feature/conflict          # CONFLICT - edit conflict.txt in VS Code
git add conflict.txt
git commit -m "Resolve merge conflict"
git log --oneline --graph --decorate --all

# Task 9 - inspect
git status
git log --oneline --graph --decorate --all
git show HEAD
git diff main feature/conflict
git branch -a
git remote -v

# Task 10 - stash
git switch -c feature/stash-demo
echo "Temporary unfinished work" >> src/app.txt
git stash push -m "Temporary unfinished feature"
git stash list
git stash show
git stash pop
git checkout -- src/app.txt
git switch main

# Task 11 - revert vs reset
echo "Commit to demonstrate recovery" >> src/app.txt
git add . && git commit -m "Demonstrate recovery"
git revert HEAD --no-edit
git log --oneline -5
git reset --soft HEAD~1
git status
git reset --hard HEAD~1

# Task 12 - tag
git tag -a v1.0.0 -m "Release version 1.0.0"
git show v1.0.0
git push origin v1.0.0
git tag -l

# Task 13 - fetch vs pull
git fetch origin
git branch -r
git pull origin main

# Task 15/16 - CI + validation script (files already in .github/workflows and tests/)
mkdir -p .github/workflows
chmod +x tests/validate.sh
./tests/validate.sh
git add .github tests
git commit -m "Add GitHub Actions CI workflow and validation script"
git push origin main

# Task 17 - GitOps deployment simulation (deploy.yml)
git add .github/workflows/deploy.yml
git commit -m "Add GitOps deployment simulation"
git push origin main

# Task 18 - PR with CI checks
git switch -c feature/ci-check
echo "Feature verified through CI" >> src/app.txt
git add . && git commit -m "Update app via PR with CI"
git push -u origin feature/ci-check
# -> open PR, wait for green check, merge
