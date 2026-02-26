# cautious-robot

A utility repository for managing VIP folder configurations and applying them to target projects.

## Overview

This repository contains a bash script (`copy-vip-files.sh`) that helps copy configuration files from a VIP (Very Important Project) folder to a target project repository. This is useful for applying standardized configurations, checklists, and environment settings across multiple projects.

## Files

- **copy-vip-files.sh**: Main bash script for copying files
- **APPLY_TO_MAIN_SITE.md**: Template checklist for applying configurations to main production sites
- **env.main-site.example**: Example environment configuration file

## Usage

### Prerequisites

1. A VIP folder containing the source files
2. A target project repository where files will be copied

### Setup

1. Edit `copy-vip-files.sh` and update the paths at the top:
   ```bash
   SOURCE_VIP_FOLDER="/path/to/VIP-folder"
   TARGET_PROJECT_FOLDER="/path/to/understand-project"
   ```

2. Make sure the script is executable:
   ```bash
   chmod +x copy-vip-files.sh
   ```

### Running the Script

Execute the script:
```bash
./copy-vip-files.sh
```

The script will:
1. Check that source and target folders exist
2. Copy `APPLY_TO_MAIN_SITE.md` from the VIP folder to the target project
3. Prompt whether to copy `env.main-site.example`
4. Optionally create a `.env` file for local development (never committed)
5. Commit and push changes to the target repository

### Interactive Prompts

- **Copy env.main-site.example?** (y/N): Choose whether to copy the environment example file
- **Create .env for local dev?** (y/N): Only appears if you chose to copy env.main-site.example. Creates a local `.env` file from the example.

## Security Notes

- The `.env` file is automatically excluded from git via `.gitignore`
- Never commit real secrets or credentials to version control
- Always use example files (`.example` suffix) for templates
- Fill in real values in `.env` only on your local machine or secure environments

## File Descriptions

### APPLY_TO_MAIN_SITE.md

A comprehensive checklist covering:
- Social media integration
- Google Merchant Center setup
- SEO and meta tags
- Performance optimization
- Analytics and tracking
- Security measures
- Accessibility compliance
- Legal and compliance requirements
- Deployment steps and rollback procedures

### env.main-site.example

Template environment configuration including:
- Application settings
- Database configuration
- Social media API keys
- Google services integration
- Payment gateway settings
- Email configuration
- Cache and session management
- CDN and storage settings
- Security keys
- Third-party service integrations
- Feature flags

## Workflow

1. Maintain your VIP folder with up-to-date configuration templates
2. Run the script to copy files to target projects
3. Review and customize copied files for the specific project
4. The script automatically commits and pushes changes

## Contributing

When updating template files, make sure to:
1. Keep sensitive data out of example files
2. Document any new configuration options
3. Update the README if adding new files
4. Test the script after modifications