#!/bin/bash

# Script to push app-ads.txt to GitHub and enable Pages
# Run this after creating the repository on GitHub

echo "🚀 Setting up GitHub repository for app-ads.txt..."

# Check if remote already exists
if git remote get-url origin &>/dev/null; then
    echo "✅ Remote already configured"
else
    echo "📝 Adding remote repository..."
    git remote add origin https://github.com/irfan137/app-ads-txt.git
fi

# Push to GitHub
echo "📤 Pushing files to GitHub..."
git branch -M main
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Success! Files pushed to GitHub"
    echo ""
    echo "📋 Next steps:"
    echo "1. Go to: https://github.com/irfan137/app-ads-txt/settings/pages"
    echo "2. Under 'Source', select 'Deploy from a branch'"
    echo "3. Select branch: 'main' and folder: '/ (root)'"
    echo "4. Click 'Save'"
    echo ""
    echo "⏳ Wait 1-2 minutes, then your file will be at:"
    echo "   https://irfan137.github.io/app-ads-txt/app-ads.txt"
else
    echo ""
    echo "❌ Error: Could not push to GitHub"
    echo "Please make sure:"
    echo "1. Repository 'app-ads-txt' exists at https://github.com/irfan137/app-ads-txt"
    echo "2. You have push access to the repository"
    echo "3. You're authenticated with GitHub (git credentials or SSH key)"
fi

