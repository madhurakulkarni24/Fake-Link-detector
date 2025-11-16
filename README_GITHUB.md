# Upload to GitHub - Complete Guide

## Current Status
✅ Git repository initialized
✅ All files committed
✅ Remote repository configured
⚠️ Need authentication to push

## The Issue
Git is trying to use credentials from a different GitHub account (Madhurak20) 
but your repository is under madhurakulkarni24.

## Solution

### Step 1: Clear Cached Credentials

**Option A: Using Windows Credential Manager**
1. Press `Windows Key + R`
2. Type: `control /name Microsoft.CredentialManager`
3. Click "Windows Credentials"
4. Find entries with "github.com" or "git:"
5. Click "Remove" on each one

**Option B: Using Command (Run as Administrator)**
```bash
cmdkey /delete:git:https://github.com
```

### Step 2: Get Personal Access Token

1. **Login to GitHub as madhurakulkarni24**
2. Go to: https://github.com/settings/tokens
3. Click "Generate new token" → "Generate new token (classic)"
4. **Token name:** "Fake Detection Project"
5. **Expiration:** 90 days (or your choice)
6. **Select scopes:** Check ✅ **`repo`** (very important!)
7. Click "Generate token"
8. **Copy the token immediately** (it looks like: `ghp_xxxxxxxxxxxx`)

### Step 3: Push to GitHub

Run this command:
```bash
"C:\Program Files\Git\bin\git.exe" push -u origin main
```

When prompted:
- **Username:** `madhurakulkarni24`
- **Password:** Paste your Personal Access Token (NOT your GitHub password)

### Step 4: Verify

After successful push, check:
https://github.com/madhurakulkarni24/Fake-Link-detector

---

## Quick Scripts

- **FINAL_PUSH.bat** - Attempts to push (will prompt for credentials)
- **FIX_AUTH_AND_PUSH.bat** - Helps fix authentication issues
- **CLEAR_CREDENTIALS.bat** - Instructions to clear cached credentials

---

## Important Notes

1. **Use the correct account:** Make sure you're logged into GitHub as `madhurakulkarni24`
2. **Use Personal Access Token:** Not your GitHub password
3. **Token must have `repo` scope:** This gives permission to push
4. **Clear old credentials:** Remove any cached credentials from other accounts

---

## After Upload

Your project will be available at:
**https://github.com/madhurakulkarni24/Fake-Link-detector**

All 27 files will be uploaded including:
- Source code
- Web UI
- Documentation
- Setup scripts

