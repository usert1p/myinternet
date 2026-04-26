#!/usr/bin/env pwsh
# GitHub Upload Script (Windows PowerShell compatible)
$ErrorActionPreference = "Stop"

$Username = "usert1p"
$repoName = "moyinternet"

Write-Host ""
Write-Host "Enter your GitHub Personal Access Token (from https://github.com/settings/tokens):"
$SecureToken = Read-Host -AsSecureString

# Convert SecureString to plain text (compatible with older PowerShell)
$ptr = [System.Runtime.InteropServices.Marshal]::SecureStringToCoTaskMemUnicode($SecureToken)
$Token = [System.Runtime.InteropServices.Marshal]::PtrToStringUni($ptr)
[System.Runtime.InteropServices.Marshal]::ZeroFreeCoTaskMemUnicode($ptr)

Write-Host ""
Write-Host "========================================"
Write-Host "Uploading to GitHub..." -ForegroundColor Cyan
Write-Host "========================================"
Write-Host ""

# Check git
if (-not (Test-Path ".git")) {
    Write-Host "ERROR: Git repository not found!" -ForegroundColor Red
    exit 1
}

Write-Host "Git repository found" -ForegroundColor Green

# Remove old remote if exists
$remoteUrl = git config --get remote.origin.url 2>$null
if ($remoteUrl) {
    Write-Host "Removing existing remote..."
    git remote remove origin
}

# Add remote
Write-Host "Adding remote repository..."
$repoUrl = "https://${Username}:${Token}@github.com/${Username}/${repoName}.git"
git remote add origin $repoUrl

# Rename branch to main
Write-Host "Setting main branch..."
git branch -M main

# Push
Write-Host "Pushing to GitHub..."
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your site will be available at:" -ForegroundColor Cyan
    Write-Host "https://${Username}.github.io/${repoName}" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Configure GitHub Pages:" -ForegroundColor Yellow
    Write-Host "1. Go to: https://github.com/${Username}/${repoName}/settings/pages"
    Write-Host "2. Source Branch: main"
    Write-Host "3. Source Folder: / (root)"
    Write-Host "4. Click Save"
    Write-Host ""
    Write-Host "Wait 1-2 minutes for deployment..." -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "ERROR: Failed to push!" -ForegroundColor Red
    Write-Host "Check your credentials and token" -ForegroundColor Red
    exit 1
}
