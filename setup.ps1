# Local Environment Setup Script for React and Java Development

# This script installs the necessary tools for React and Java development on Windows.
# It uses Chocolatey to install Node.js, OpenJDK, and Gradle.
# Run this script as Administrator in PowerShell.

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsIdentity]::GetCurrent()).Groups -match "S-1-5-32-544"
if (-not $isAdmin) {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Please restart PowerShell as Administrator and try again." -ForegroundColor Yellow
    exit 1
}

Write-Host "Administrator mode detected. Proceeding with setup..." -ForegroundColor Green

# Check if Chocolatey is installed
if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host "Chocolatey is already installed." -ForegroundColor Green
} else {
    Write-Host "Chocolatey is not installed. Installing Chocolatey..." -ForegroundColor Yellow
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    Write-Host "Chocolatey installed successfully." -ForegroundColor Green
}

Write-Host ""

# Install Node.js LTS (for React development)
if (Get-Command node -ErrorAction SilentlyContinue) {
    Write-Host "`nNode.js is already installed."
} else {
    Write-Host "`nInstalling Node.js LTS..."
    choco install nodejs -y | Write-Host
}

# Install OpenJDK 21 (for Java development)
if (Get-Command java -ErrorAction SilentlyContinue) {
    Write-Host "`nOpenJDK 21 is already installed."
} else {
    Write-Host "`nInstalling OpenJDK 21..."
    choco install temurin21 -y | Write-Host
}

# Install Gradle (for Java and Kotlin project management)
if (Get-Command gradle -ErrorAction SilentlyContinue) {
    Write-Host "`nGradle is already installed."
} else {
    Write-Host "`nInstalling Gradle..."
    choco install gradle -y | Write-Host
}

# Setup Java environment variables
Write-Host "`nSetting up Java environment variables..."
$javaPath = (Get-Command java.exe | Select-Object -ExpandProperty Source | Split-Path -Parent)
$javaHome = (Get-Item $javaPath).Parent.FullName

# Set JAVA_HOME if not already set
if (-not [Environment]::GetEnvironmentVariable("JAVA_HOME", "User")) {
    [Environment]::SetEnvironmentVariable("JAVA_HOME", $javaHome, "User")
    Write-Host "`nJAVA_HOME set to: $javaHome"
}
else {
    Write-Host "`nJAVA_HOME is already set to: $([Environment]::GetEnvironmentVariable('JAVA_HOME', 'User'))"
}

# Verify installations
Write-Host "`nVerifying installations..."
Write-Host "`nNode.js version:"
node --version
Write-Host "`nJava version:"
java --version
Write-Host "`nGradle version:"
gradle --version

Write-Host "`nSetup complete! You can now create React apps with 'npx create-react-app my-app' and Java projects with Gradle."
Write-Host "`nNote: You may need to restart your terminal or computer for all environment variables to take effect."