# Firebase CLI Setup Guide

## Problem: Permission Denied Error

When trying to install Firebase CLI globally, you may encounter:
```
npm error EACCES: permission denied
```

## Solution 1: Use npx (Recommended - No Installation)

Use `npx` to run Firebase CLI without installing globally:

```bash
# Instead of: firebase init
npx firebase-tools init

# Instead of: firebase deploy
npx firebase-tools deploy

# Instead of: firebase functions:log
npx firebase-tools functions:log
```

**Advantages:**
- ✅ No permission issues
- ✅ Always uses latest version
- ✅ No global installation needed
- ✅ Works immediately

## Solution 2: Fix npm Permissions (Optional)

If you prefer global installation, configure npm to use a user-writable directory:

```bash
# Create a directory for global packages
mkdir ~/.npm-global

# Configure npm to use this directory
npm config set prefix '~/.npm-global'

# Add to your PATH (for zsh)
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zshrc

# Reload your shell configuration
source ~/.zshrc

# Now install globally (no sudo needed)
npm install -g firebase-tools
```

**Verify installation:**
```bash
firebase --version
```

## Solution 3: Use sudo (Not Recommended)

If you must use the default location, you can use sudo:

```bash
sudo npm install -g firebase-tools
```

**Warning:** Using sudo with npm can cause security issues and permission problems later.

## Recommended Approach

**Use `npx firebase-tools`** for all Firebase commands. It's the simplest and most reliable method.

### Common Commands with npx

```bash
# Initialize Firebase
npx firebase-tools init

# Login to Firebase
npx firebase-tools login

# Deploy functions
npx firebase-tools deploy --only functions

# View logs
npx firebase-tools functions:log

# Start emulators
npx firebase-tools emulators:start

# Set config
npx firebase-tools functions:config:set aeropay.webhook_secret="secret"
```

## Create Aliases (Optional)

To make commands shorter, add aliases to `~/.zshrc`:

```bash
# Add to ~/.zshrc
alias firebase='npx firebase-tools'
alias fb='npx firebase-tools'

# Then reload
source ~/.zshrc

# Now you can use:
firebase init
fb deploy
```

---

**For this project, all setup guides use `npx firebase-tools` to avoid permission issues.**



