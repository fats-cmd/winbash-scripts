#!/bin/bash

# 1. Define variables
KEY_PATH="$HOME/.ssh/id_github_fats"
PUB_KEY_PATH="${KEY_PATH}.pub"
CONFIG_PATH="$HOME/.ssh/config"

echo "=== Starting Git SSH Setup ==="

# 2. Generate the SSH Key if it doesn't exist
if [ ! -f "$KEY_PATH" ]; then
    echo "Generating brand-new Ed25519 SSH key..."
    ssh-keygen -t ed25519 -C "okpararonald0@gmail.com" -f "$KEY_PATH" -N ""
else
    echo "SSH key already exists at $KEY_PATH"
fi

# 3. Create or overwrite the SSH config file
echo "Configuring SSH routing..."
mkdir -p "$HOME/.ssh"
cat << EOF > "$CONFIG_PATH"
Host github.com
  HostName github.com
  User git
  IdentityFile $KEY_PATH
  IdentitiesOnly yes
EOF

# 4. Display the key for the user
echo ""
echo "================================================================="
echo " COPY THE SSH KEY BELOW AND PASTE IT TO GITHUB:"
echo " (Go to https://github.com -> New SSH Key)"
echo "================================================================="
cat "$PUB_KEY_PATH"
echo "================================================================="
echo ""

# 5. Pause to let the user add the key online
read -p "Press [Enter] AFTER you have successfully added the key to your GitHub account..."

# 6. Set up the local Git repository
echo "Configuring local repository remote to use SSH..."
git remote set-url origin git@github.com:fats-cmd/skills.git

# 7. Check if there are uncommitted files, then push
if [ -z "$(git status --porcelain)" ]; then
    echo "Working directory clean. Forcing initial push..."
else
    echo "Staging and committing local changes..."
    git add .
    git commit -m "Initial automated commit"
fi

# 8. Set branch to main and push
git branch -M main
echo "Pushing code to GitHub..."
git push -u origin main

echo "=== Setup Completed! ==="
