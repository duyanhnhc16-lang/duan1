# Colab -> GitHub (README)

This README explains how to run a prepared bash script inside Google Colab to create a file and push it to your GitHub repository duyanhnhc16-lang/duan1.

Files added by this commit:
- `colab_git_push.sh` — a bash script that creates `app_from_colab.py`, clones the repo, commits and pushes the file to the `main` branch.

Important security notes
- Create a GitHub Personal Access Token (PAT) with `repo` scope: https://github.com/settings/tokens
- Do NOT hard-code or share your PAT. In Colab, use getpass() to input the token at runtime and store it in an environment variable (the value is kept only for the session).

Quick steps to run in Colab
1. Open a new Colab notebook.
2. Create two cells: one Python cell to read the token into an environment variable, and one code cell to download and run the script.

Python cell (paste and run):

from getpass import getpass
import os
os.environ['GITHUB_TOKEN'] = getpass('Paste your GitHub PAT (repo scope): ')

Bash cell (download the script and run it):

!curl -s -O https://raw.githubusercontent.com/duyanhnhc16-lang/duan1/main/colab_git_push.sh
!bash colab_git_push.sh

What the script does
- Creates a simple `app_from_colab.py` file with a hello message.
- Configures git user.name/user.email in the Colab environment.
- Clones the repository using the token provided in the script (via environment variable GITHUB_TOKEN).
- Moves the created file into the cloned repository, commits, and pushes to the `main` branch.

If your repository uses a different default branch (e.g., `master`), open `colab_git_push.sh` and change the BRANCH variable accordingly.

Troubleshooting
- Authentication errors: ensure PAT has `repo` scope and you exported it correctly in the Colab session.
- Large files: GitHub rejects files >100 MB. Use Git LFS for large assets.

For an API-based approach (no git) see the notebook `colab_to_github_example.ipynb` in this repo.