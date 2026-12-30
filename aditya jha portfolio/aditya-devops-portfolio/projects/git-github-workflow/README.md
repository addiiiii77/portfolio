# Git & GitHub Workflow — Practice Lab

**Goal:** Practise the basic Git workflow locally, then publish a repository to GitHub.

## 1. Configure Git (one-time setup)

```bash
git --version
git config --global user.name "Aditya Jha"
git config --global user.email "YOUR_EMAIL@example.com"
git config --global --list
```

Replace the email placeholder with the email you use for GitHub. Do not put passwords or access tokens in Git configuration.

## 2. Create a local repository

Open PowerShell or the VS Code terminal:

```powershell
mkdir git-practice
cd git-practice
git init
"Hello Git" | Out-File -Encoding utf8 index.txt
git status
```

## 3. Stage and commit

```bash
git add index.txt
git status
git commit -m "Add first practice file"
git log --oneline
```

- `git add`: stages changes for the next commit.
- `git commit`: saves a snapshot in local Git history.
- `git status`: shows changed/staged files.
- `git log`: displays commit history.

## 4. Make another change

```powershell
"Practising Git and GitHub" | Out-File -Append -Encoding utf8 index.txt
git diff
git add .
git commit -m "Update practice notes"
```

## 5. Connect to GitHub

1. Sign in to your GitHub account: https://github.com/addiiiii77
2. Create a **new empty repository** (for example, `git-practice`).
3. Copy the repository's HTTPS URL from GitHub.
4. Run these commands in your local project folder, replacing the URL:

```bash
git branch -M main
git remote add origin https://github.com/addiiiii77/git-practice.git
git remote -v
git push -u origin main
```

If you chose a different repository name, update the URL accordingly. GitHub may ask you to authenticate through a browser or credential manager; never paste a password or personal access token into a public file.

## 6. Branch practice

```bash
git switch -c feature/update-readme
echo "Branch practice" >> README.md
git add README.md
git commit -m "Add branch practice note"
git push -u origin feature/update-readme
git switch main
git branch
```

Open a pull request on GitHub if you want to practise the collaboration workflow.

## 7. Common commands

| Command | Purpose |
|---|---|
| `git init` | Start a repository |
| `git status` | Check working tree |
| `git add .` | Stage changes |
| `git commit -m "message"` | Save a commit |
| `git log --oneline` | View commit history |
| `git branch` | List branches |
| `git switch -c name` | Create and switch branch |
| `git remote -v` | View remote URL |
| `git push` | Upload commits |
| `git pull` | Fetch and integrate remote changes |

## 8. Evidence for your portfolio

Add screenshots of `git status`, commit history, branch list and the GitHub repository page after you complete the exercise. Do not claim completion until you have run the lab and verified the repository.
