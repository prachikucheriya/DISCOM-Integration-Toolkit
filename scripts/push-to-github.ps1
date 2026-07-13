# Push Discom toolkit to GitHub (run after `gh auth login`)

$ErrorActionPreference = "Stop"
Set-Location "D:\My_AI_Project\Discom-project"

# Repo already exists: https://github.com/prachikucheriya/DISCOM-Integration-Toolkit
if (-not (git remote get-url origin 2>$null)) {
  git remote add origin https://github.com/prachikucheriya/DISCOM-Integration-Toolkit.git
} else {
  git remote set-url origin https://github.com/prachikucheriya/DISCOM-Integration-Toolkit.git
}

git push -u origin main

Write-Host ""
Write-Host "Live repo: https://github.com/prachikucheriya/DISCOM-Integration-Toolkit"
Write-Host "Portfolio card already points to this URL in Portfolio.tsx — redeploy portfolio when ready."
