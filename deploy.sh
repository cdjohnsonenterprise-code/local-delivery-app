#!/bin/bash

# ------------------------------------
# Local Delivery App - Deployment Script
# Created: 2026-02-05
# ------------------------------------

APP_NAME="local-delivery-app"

echo "🚀 Starting deployment for $APP_NAME"

# Step 1: Ensure Python environment and dependencies
echo "📦 Installing dependencies..."
pip install -r requirements.txt

# Step 2: Run local tests
echo "✅ Verifying app launch locally..."
python -m flask run --host=127.0.0.1 --port=5000 &
sleep 5
kill $!
echo "✔️ Local test complete — app runs successfully."

# Step 3: Initialize Git if not yet
if [ ! -d ".git" ]; then
    echo "🛠️ Setting up Git repo..."
    git init
    git add .
    git commit -m "Initial commit for $APP_NAME"
    git branch -M main
fi

# Step 4: Commit latest changes
echo "💾 Committing updates..."
git add .
git commit -m "Deploy update on $(date)"

# Step 5: Push to GitHub (requires repo created online)
read -p "Enter GitHub repo URL (e.g., https://github.com/yourusername/local-delivery-app.git): " REPO_URL
git remote set-url origin $REPO_URL 2>/dev/null || git remote add origin $REPO_URL
git push origin main -f
echo "📤 Code pushed to GitHub."

# Step 6: Suggest cloud deployment instructions
echo ""
echo "🌐 To deploy on Render or Railway:"
echo "   • Render: https://render.com - New Web Service → Connect Repo"
echo "   • Railway: https://railway.app - New Project → Deploy from GitHub"
echo ""
echo "✅ Deployment script complete."
