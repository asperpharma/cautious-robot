# Usage Example

This document provides a step-by-step example of using the VIP folder copy script.

## Scenario

You have a VIP folder at `/home/user/projects/VIP-folder` containing:
- APPLY_TO_MAIN_SITE.md
- env.main-site.example

You want to copy these files to your project at `/home/user/projects/my-website`.

## Steps

### 1. Configure the Script

Edit `copy-vip-files.sh` and update the paths:

```bash
SOURCE_VIP_FOLDER="/home/user/projects/VIP-folder"
TARGET_PROJECT_FOLDER="/home/user/projects/my-website"
```

### 2. Run the Script

```bash
./copy-vip-files.sh
```

### 3. Interactive Prompts

The script will ask you several questions:

```
Do you want to copy env.main-site.example? (y/N): y
[✓] Copied env.main-site.example

Do you also want to create .env for local dev (never committed)? (y/N): y
[✓] Created .env for local dev (remember to fill real values)
Make sure .env is listed in .gitignore (never commit real secrets!)

Do you want to push changes to remote repository? (y/N): y
[✓] Changes pushed successfully

All done! Files copied and committed to understand-project.
```

## Expected Results

After running the script:

1. **In target project folder** (`/home/user/projects/my-website`):
   - `APPLY_TO_MAIN_SITE.md` - copied and committed
   - `env.main-site.example` - copied and committed (if you answered 'y')
   - `.env` - created for local use (if you answered 'y', NOT committed)

2. **Git commit created** with message like:
   - "Apply to main site: APPLY_TO_MAIN_SITE.md" (if only first file)
   - "Apply to main site: APPLY_TO_MAIN_SITE.md and env.main-site.example" (if both)

3. **Changes pushed** to remote (if you confirmed)

## Next Steps

1. Review the copied files in your target project
2. Customize `APPLY_TO_MAIN_SITE.md` checklist for your specific project
3. If you created `.env`, fill in real values (remember: this file is never committed!)
4. Follow the checklist in `APPLY_TO_MAIN_SITE.md` to apply configurations

## Troubleshooting

### "Source folder not found"
- Check that `SOURCE_VIP_FOLDER` path is correct
- Ensure the folder exists and you have read permissions

### "Target repo not found"
- Check that `TARGET_PROJECT_FOLDER` path is correct
- Ensure the folder exists and you have write permissions

### "File not found: .../APPLY_TO_MAIN_SITE.md"
- Ensure the VIP folder contains `APPLY_TO_MAIN_SITE.md`
- Check file name spelling and case

### "Warning: Target folder is not a git repository"
- The target folder is not initialized as a git repository
- Files are still copied, but no git operations are performed
- Run `git init` in the target folder if needed

### "Push failed"
- Check network connectivity
- Verify you have push permissions to the remote repository
- Ensure remote is configured: `git remote -v`
- You can manually push later: `git push`

## Tips

- Run the script from any directory - paths are absolute
- Answer 'N' (or just press Enter) to skip optional steps
- The script validates all inputs before making changes
- Review commits before pushing with: `git log -1`
- Revert last commit if needed: `git reset --soft HEAD~1`
