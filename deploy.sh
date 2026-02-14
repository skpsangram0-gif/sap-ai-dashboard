#!/bin/bash

# Sangram Patra's SAP AI Dashboard - Quick Git Setup Script
# This script helps you quickly deploy your dashboard to GitHub

echo "================================================"
echo "Sangram Patra's SAP AI Dashboard"
echo "GitHub Deployment Script"
echo "================================================"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null
then
    echo "❌ Git is not installed!"
    echo "Please install Git first:"
    echo "  - Windows: https://git-scm.com/download/win"
    echo "  - Mac: brew install git"
    echo "  - Linux: sudo apt-get install git"
    echo ""
    exit 1
fi

echo "✅ Git is installed"
echo ""

# Get user input
read -p "Enter your GitHub username (default: sangrampatra): " github_user
github_user=${github_user:-sangrampatra}

read -p "Enter repository name (default: sap-ai-dashboard): " repo_name
repo_name=${repo_name:-sap-ai-dashboard}

echo ""
echo "Configuration:"
echo "  GitHub User: $github_user"
echo "  Repository: $repo_name"
echo "  URL: https://github.com/$github_user/$repo_name"
echo ""

read -p "Is this correct? (y/n): " confirm
if [ "$confirm" != "y" ]; then
    echo "Setup cancelled."
    exit 0
fi

echo ""
echo "================================================"
echo "Setting up Git repository..."
echo "================================================"
echo ""

# Initialize git if not already initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi

# Configure git user (only if not configured)
if [ -z "$(git config user.name)" ]; then
    echo ""
    read -p "Enter your name for Git commits: " git_name
    git config user.name "$git_name"
    echo "✅ Git name configured: $git_name"
fi

if [ -z "$(git config user.email)" ]; then
    echo ""
    read -p "Enter your email for Git commits: " git_email
    git config user.email "$git_email"
    echo "✅ Git email configured: $git_email"
fi

echo ""
echo "================================================"
echo "Adding files to Git..."
echo "================================================"
echo ""

# Add all files
git add .
echo "✅ Files added"

# Commit
git commit -m "Initial commit - Sangram Patra's SAP AI Dashboard"
echo "✅ Changes committed"

# Add remote (if not exists)
if ! git remote get-url origin &> /dev/null; then
    git remote add origin "https://github.com/$github_user/$repo_name.git"
    echo "✅ Remote added: https://github.com/$github_user/$repo_name.git"
else
    echo "✅ Remote already exists"
fi

# Rename branch to main
git branch -M main
echo "✅ Branch renamed to main"

echo ""
echo "================================================"
echo "Ready to push to GitHub!"
echo "================================================"
echo ""
echo "⚠️  IMPORTANT: Before pushing, make sure you have:"
echo "   1. Created the repository on GitHub"
echo "   2. Set it to Public visibility"
echo "   3. Generated a personal access token (if using HTTPS)"
echo ""
echo "To create the repository:"
echo "   1. Go to: https://github.com/new"
echo "   2. Repository name: $repo_name"
echo "   3. Description: Sangram Patra's SAP AI Dashboard - AI-Powered Expert Advisor"
echo "   4. Visibility: Public"
echo "   5. Click 'Create repository'"
echo ""

read -p "Have you created the repository on GitHub? (y/n): " repo_created
if [ "$repo_created" != "y" ]; then
    echo ""
    echo "Please create the repository first, then run:"
    echo "  git push -u origin main"
    echo ""
    exit 0
fi

echo ""
echo "Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "================================================"
    echo "✅ SUCCESS! Dashboard pushed to GitHub!"
    echo "================================================"
    echo ""
    echo "Next steps:"
    echo "1. Enable GitHub Pages:"
    echo "   - Go to: https://github.com/$github_user/$repo_name/settings/pages"
    echo "   - Source: main branch, / (root)"
    echo "   - Click Save"
    echo ""
    echo "2. Wait 2-3 minutes for deployment"
    echo ""
    echo "3. Access your dashboard at:"
    echo "   https://$github_user.github.io/$repo_name/"
    echo ""
    echo "4. Share with the SAP community! 🚀"
    echo ""
else
    echo ""
    echo "❌ Push failed!"
    echo ""
    echo "Common issues:"
    echo "1. Repository doesn't exist - Create it first on GitHub"
    echo "2. Authentication failed - Set up a personal access token"
    echo "3. Permission denied - Check repository permissions"
    echo ""
    echo "For help, see: GITHUB_DEPLOYMENT.md"
    echo ""
fi
