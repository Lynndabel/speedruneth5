# 🎨 CSS Not Showing - Troubleshooting Guide

## Most Likely Cause: Frontend Not Running

The CSS configuration is **correct**, but the frontend server needs to be started.

---

## ✅ Solution: Start the Frontend

### In your terminal, run:

```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn start
```

### Wait for these messages:
```
▲ Next.js 15.x.x
- Local:        http://localhost:3000
- ready started server on 0.0.0.0:3000
```

Then open: **http://localhost:3000**

---

## 🔍 What's Configured (All Correct):

✅ **Tailwind CSS v4** - Latest version installed
✅ **DaisyUI** - Component library configured
✅ **PostCSS** - Properly configured
✅ **Global CSS** - Imported in layout.tsx
✅ **Theme System** - Light/dark themes defined

---

## 🐛 If CSS Still Not Showing After Starting:

### 1. Hard Refresh Browser
- **Chrome/Edge**: `Ctrl + Shift + R` (Windows/Linux) or `Cmd + Shift + R` (Mac)
- **Firefox**: `Ctrl + F5` (Windows/Linux) or `Cmd + Shift + R` (Mac)

### 2. Clear Next.js Cache
```bash
cd ~/speedrun/challenge-over-collateralized-lending/packages/nextjs
rm -rf .next
cd ../..
yarn start
```

### 3. Reinstall Dependencies
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn install
yarn start
```

### 4. Check Browser Console
- Open DevTools (F12)
- Look for CSS loading errors
- Check Network tab for failed CSS requests

---

## 📋 Verify Setup:

### Check if frontend is running:
```bash
lsof -i :3000 | grep LISTEN
```
Should show: `node ... LISTEN`

### Check if blockchain is running:
```bash
lsof -i :8545 | grep LISTEN
```
Should show: `MainThrea ... LISTEN`

---

## 🎯 Expected Behavior:

When working correctly, you should see:
- ✅ Styled buttons and cards
- ✅ Proper colors (cyan/teal theme)
- ✅ Rounded corners on buttons
- ✅ Responsive layout
- ✅ Theme switcher working

---

## 💡 Quick Test:

Once the frontend loads, check if you can see:
1. **Header** with wallet connect button
2. **Styled cards** with shadows
3. **Color scheme** (light blue/cyan)
4. **Rounded buttons**

If you see plain HTML with no styling, the CSS isn't loading.

---

## 🔧 CSS Files Location:

- Main CSS: `packages/nextjs/styles/globals.css`
- PostCSS Config: `packages/nextjs/postcss.config.js`
- Layout: `packages/nextjs/app/layout.tsx`

All files are properly configured! Just need to start the server.
