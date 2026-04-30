# GitHub Push Script
# Run this after installing Git

# Configure Git (replace with your details)
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# Initialize repository
cd "f:\Data Analytics\Gen AI"
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit - Login authentication page"

# Create GitHub repository at https://github.com/new
# Then replace YOUR_USERNAME and YOUR_REPO below with your details

$repoUrl = Read-Host "Enter your GitHub repository URL (e.g., https://github.com/username/repo.git)"
if ($repoUrl) {
    git remote add origin $repoUrl
    git branch -M main
    git push -u origin main
    Write-Host "Successfully pushed to GitHub!" -ForegroundColor Green
} else {
    Write-Host "No URL provided. Run the push commands manually after creating repo." -ForegroundColor Yellow
}

Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")