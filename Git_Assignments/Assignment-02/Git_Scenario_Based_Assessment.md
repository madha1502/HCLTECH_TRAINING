# Git Scenario-Based Assessment — Solutions

All commands assume Git 2.28+, a bash-style terminal, main as the default branch and origin as the remote unless a question says otherwise.

## Question 1

```bash
git init -b main
git status
```

## Question 2

```bash
git config --global user.name "Arjun Kumar"
git config --global user.email "arjun@example.com"
git add index.html style.css
git commit -m "Add initial landing page"
```

## Question 3

```bash
git add attendance.py report.py
git commit -m "Add attendance report"
git status
```

## Question 4

```bash
git clone https://github.com/techsoft/inventory-system.git inventory
cd inventory
git log --oneline
```

## Question 5

```bash
git remote add origin git@github.com:karthik/library-app.git
git push -u origin main
git remote -v
```

## Question 6

```bash
git fetch origin
git log --oneline main..origin/main
git merge origin/main
git push origin main
```

## Question 7

```bash
Create .gitignore with:
config.env
build/
*.log
!audit.log

Then run:
git status
git add main.c utils.c audit.log .gitignore
git commit -m "Add source files and gitignore"
```

## Question 8

```bash
git rm --cached config.env
git commit -m "Stop tracking config.env"
git push origin main

Git ignores untracked files, but it does not stop tracking a file already committed. Rahul should change the exposed database password immediately and update the application configuration with the new secret.
```

## Question 9

```bash
ssh-keygen -t ed25519 -C "rahul@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com

After adding the displayed public key to GitHub:
git remote set-url origin git@github.com:rahul/payroll.git
git remote -v
```

## Question 10

```bash
git add login.css
git commit --amend -m "Add login page"
git log --oneline

Amending changes the commit hash. Rewriting a commit already pushed to a shared branch can disrupt teammates who based their work on the old commit.
```

## Question 11

```bash
git switch -c feature/search
git branch --show-current
git branch
```

## Question 12

```bash
git branch -m featur/login feature/login
git branch -d feature/signup
git push origin --delete feature/signup
```

## Question 13

```bash
git switch main
git merge --ff-only feature/search
git log --oneline --graph --all
```

## Question 14

```bash
git switch main
git merge --no-ff -m "Merge feature/reports into main" feature/reports
git log --oneline --graph --all
```

## Question 15

```bash
git merge feature/footer
git diff --name-only --diff-filter=U

Replace the conflicting title in index.html with:
<title>TechSoft Student Portal</title>

Then run:
git add index.html
git commit -m "Merge feature/footer into main"
```

## Question 16

```bash
git diff --name-only --diff-filter=U
git merge --abort
git status
```

## Question 17

```bash
git switch feature/profile
git rebase main
git log --oneline --graph
git switch main
git merge --ff-only feature/profile
```

## Question 18

```bash
Replace the conflict in pricing.c with:
#define DISCOUNT_RATE 15

Then run:
git add pricing.c
git rebase --continue

To cancel the rebase instead:
git rebase --abort
```

## Question 19

```bash
Merge is the safer choice because feature/api is already shared and teammates have based work on its commits. Rebasing would rewrite those commits and require a force push, which can disrupt their work.

git fetch origin
git switch feature/api
git merge origin/main
git push origin feature/api
```

## Question 20

```bash
git switch main
git switch -c feature/invoice

Create or edit invoice.c, then run:
git add invoice.c
git commit -m "Add invoice generation"
git fetch origin
git merge origin/main

Resolve invoice.c by keeping both changes, then run:
git add invoice.c
git commit

git push -u origin feature/invoice
git switch main
git merge --no-ff feature/invoice
git push origin main
git branch -d feature/invoice
git push origin --delete feature/invoice
```

