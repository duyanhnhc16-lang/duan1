#!/bin/bash
set -e

# colab_git_push.sh
# Usage:
# 1) In Colab, set GITHUB_TOKEN env var (see README_COLAB.md). Example in Python:
#    from getpass import getpass
#    import os
#    os.environ['GITHUB_TOKEN'] = getpass('Paste your GitHub PAT (repo scope): ')
# 2) Download this script in Colab and run: !bash colab_git_push.sh

OWNER=duyanhnhc16-lang
REPO=duan1
BRANCH=main
FILE_PATH=app_from_colab.py
COMMIT_MSG="Add app_from_colab.py from Colab via script"

# Create a simple Python app file in the Colab working dir
cat > "$FILE_PATH" <<'PY'
print("Hello from Colab -> GitHub via bash script")
PY

# Basic git config for the Colab session (adjust as you like)
git config --global user.email "you@example.com"
git config --global user.name "Colab Script"

if [ -z "$GITHUB_TOKEN" ]; then
  echo "ERROR: GITHUB_TOKEN is not set. Export it before running: export GITHUB_TOKEN=your_token"
  exit 1
fi

# Clone the repository using the token (token appears in the command during runtime only)
# Note: avoid committing this notebook or sharing the token.
TMPDIR=$(mktemp -d)
cd "$TMPDIR"

echo "Cloning https://github.com/$OWNER/$REPO.git"
# Use token in URL for non-interactive auth
git clone https://$GITHUB_TOKEN@github.com/$OWNER/$REPO.git repo
cd repo

# Move the generated file into the repo, add, commit and push
mv ../$FILE_PATH . || true

# If there are no changes git commit will fail; handle it gracefully
if git status --porcelain | grep .; then
  git add "$FILE_PATH"
  git commit -m "$COMMIT_MSG"
  git push origin $BRANCH
  echo "Pushed $FILE_PATH to https://github.com/$OWNER/$REPO/blob/$BRANCH/$FILE_PATH"
else
  echo "No changes to commit. The file may already exist with identical content."
fi

# Cleanup
cd /
rm -rf "$TMPDIR"

exit 0
