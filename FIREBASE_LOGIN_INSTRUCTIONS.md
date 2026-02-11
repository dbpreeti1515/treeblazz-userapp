# Firebase Login Instructions

## Quick Login

Run this command in your terminal:

```bash
npx firebase-tools login
```

## What Happens

1. **Opens Browser**: The command will automatically open your default web browser
2. **Sign In**: You'll be asked to sign in with your Google account (the one associated with your Firebase project)
3. **Grant Access**: Click "Allow" to grant Firebase CLI access
4. **Success**: You'll see "Success! Logged in as [your-email]" in the terminal

## Verify Login

Check if you're logged in:

```bash
npx firebase-tools login:list
```

This shows all accounts you're logged in with.

## Select Project

If you have multiple Firebase projects, select the correct one:

```bash
npx firebase-tools use --add
```

Or set it directly:

```bash
npx firebase-tools use your-project-id
```

## Troubleshooting

### Browser Doesn't Open

If the browser doesn't open automatically:
1. Copy the URL shown in the terminal
2. Paste it into your browser manually
3. Complete the authentication

### Wrong Account

To logout and login with a different account:

```bash
npx firebase-tools logout
npx firebase-tools login
```

### CI/CD Token (For Automated Deployments)

If you need a token for CI/CD (not needed for local development):

```bash
npx firebase-tools login:ci
```

This generates a token you can use in automated environments.

---

**Once logged in, you can proceed with the webhook setup!**



