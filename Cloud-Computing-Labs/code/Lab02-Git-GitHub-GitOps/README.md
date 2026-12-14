# GitOps Lab 02
**Student:** Sohail Saghir

Project used in Lab 02: branching, merging, Pull Requests, merge conflicts, stash, revert/reset,
tags, GitHub Actions CI and a GitOps deployment simulation.

## Structure
```
src/app.txt                     application file edited by feature branches
tests/test.txt                  test checklist
tests/validate.sh               automated validation script (run by CI)
conflict.txt                    file used for the merge-conflict exercise (resolved version)
.github/workflows/ci.yml        CI workflow (push + pull_request on main)
.github/workflows/deploy.yml    GitOps deployment simulation (builds an artifact)
commands.sh                     every command from the lab, task by task
```

## Important - GitHub Actions
GitHub only runs workflows that are in `.github/workflows` at the **root** of a repository.
To see the Actions run, copy this folder into its own repository named **gitops-lab02**:

```bash
cp -r Lab02-Git-GitHub-GitOps ~/gitops-lab02
cd ~/gitops-lab02
git init && git branch -M main
git add . && git commit -m "Initial commit for GitOps Lab 02"
git remote add origin https://github.com/sohailsaghir289/gitops-lab02.git
git push -u origin main
```
Then open the repo -> **Actions** tab.

## Test locally
```bash
bash tests/validate.sh
```
