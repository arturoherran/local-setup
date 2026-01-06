# Local Environment Setup for React and Java Development

This repository contains a PowerShell script to set up your local development environment for React and Java projects.

## Prerequisites

- Windows 10 or later
- Administrator privileges to run the script
- Internet connection (for downloading tools)

## What the Script Installs

- **Chocolatey**: Package manager for Windows (auto-installed if not present)
- **Node.js LTS**: JavaScript runtime for React development
- **OpenJDK 21**: Java Development Kit for Java development
- **Gradle**: Build automation tool for Java and Kotlin projects
- **JAVA_HOME Environment Variable**: Automatically configured for Java tools

## How to Run the Setup Script

1. Open PowerShell as Administrator:
   - Press `Win + X` and select "Windows PowerShell (Admin)" or "Terminal (Admin)"

2. Navigate to this directory:
   ```
   cd "c:\Users\artur\code\local-setup"
   ```

3. Allow script execution (if not already allowed):
   ```
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

4. Run the setup script:
   ```
   .\setup.ps1
   ```

The script will:
- Check if Chocolatey is installed, and install it if needed
- Check if each tool is already installed before attempting installation
- Skip installation for tools that are already present
- Display progress and output from each installation
- Set up Java environment variables automatically

## Next Steps

After running the setup:

### For React Development:
- Create a new React app: `npx create-react-app my-react-app`
- Navigate to the app: `cd my-react-app`
- Start the development server: `npm start`

### For Java Development:
- Create a new Gradle project: `gradle init --type java-application --dsl groovy`
- Navigate to the project: `cd my-java-app`
- Compile and run with Gradle: `gradle run`

## Troubleshooting

- **Chocolatey installation fails**: Ensure you're running PowerShell as Administrator and have an active internet connection.
- **Choco commands not recognized**: You may need to restart PowerShell or your computer after Chocolatey installation for the `choco` command to be available.
- **Permission errors**: Ensure you're running PowerShell as Administrator.
- **Installation failures**: Check your internet connection and try running the script again. Some installations may require additional system configurations.
- **JAVA_HOME not set**: The script automatically sets the `JAVA_HOME` environment variable. You may need to restart your terminal or computer for it to take effect in all applications.
- **Tools not recognized**: After installation, you may need to restart PowerShell or your computer for the new commands to be recognized in your PATH.

## What if a Tool is Already Installed?

The script intelligently checks if each tool is already present on your system before attempting installation. If a tool is detected, it will skip the installation and display a message indicating it's already installed. This allows you to run the script multiple times safely.

## Additional Tools (Optional)

You may also want to install:
- VS Code with extensions for React (ES7+ React/Redux/React-Native snippets) and Java (Extension Pack for Java)
- Git for version control: `choco install git -y`
- Yarn as an alternative to npm: `choco install yarn -y`