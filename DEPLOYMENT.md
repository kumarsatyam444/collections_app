# Collections App - Deployment Guide

## Quick Start

The app is ready to deploy. Choose one of the methods below.

## Prerequisites

Before deploying, ensure the web build is created:

```bash
flutter build web --release
```

This generates optimized production files in `build/web/` directory.

## Option 1: GitHub Pages (Recommended)

### Step 1: Create GitHub Repository

1. Go to [github.com/new](https://github.com/new)
2. Create repository named `collections-app`
3. Make it Public (required for GitHub Pages)

### Step 2: Push Code

```bash
git remote add origin https://github.com/YOUR_USERNAME/collections-app.git
git branch -M main
git push -u origin main
```

### Step 3: Enable GitHub Pages

1. Go to repository Settings → Pages
2. Under "Build and deployment":
   - Source: Deploy from a branch
   - Branch: main
   - Folder: /(root)

### Step 4: Build and Deploy

```bash
# Build web
flutter build web --release

# Create gh-pages branch with web build
git checkout --orphan gh-pages
git rm -rf .
xcopy build\web\* . /E /I
git add .
git commit -m "Deploy web build"
git push origin gh-pages
```

### Step 5: Access Live App

Your app will be live at:
```
https://YOUR_USERNAME.github.io/collections-app
```

---

## Option 2: Netlify

### Step 1: Connect GitHub

1. Go to [netlify.com](https://netlify.com)
2. Sign up with GitHub
3. Click "New site from Git"
4. Connect to your `collections-app` repository

### Step 2: Configure Build

- **Build command**: `flutter build web --release`
- **Publish directory**: `build/web`

### Step 3: Deploy

Netlify will automatically deploy on every push to main branch.

Access your app at:
```
https://[your-app-name].netlify.app
```

---

## Option 3: Vercel

### Step 1: Connect Repository

1. Go to [vercel.com](https://vercel.com)
2. Sign in with GitHub
3. Click "Import Project"
4. Select `collections-app` repository

### Step 2: Configure

- **Framework**: Other
- **Build Command**: `flutter build web --release`
- **Output Directory**: `build/web`

### Step 3: Deploy

Click "Deploy" and your app will be live at:
```
https://collections-app-[random].vercel.app
```

---

## Manual Deployment (Hosting Static Files)

If using any other hosting provider:

1. Build the web app:
```bash
flutter build web --release
```

2. Upload contents of `build/web/` to your hosting provider
3. Set root index to `index.html`
4. Enable gzip compression for better performance

---

## Verification Checklist

After deployment:

- [ ] App loads without errors
- [ ] Collections display correctly
- [ ] Accordion expand/collapse works
- [ ] Images load from Unsplash
- [ ] Arrow animation smooth
- [ ] Scrolling works on web
- [ ] Only one collection expanded at a time
- [ ] No console errors (F12 → Console)

## Troubleshooting

### Images not loading
- Check browser console (F12)
- Verify internet connection
- Clear browser cache
- Try different browser

### CORS errors on images
- Unsplash images are public and should work
- If blocked, use alternative image URLs

### Blank page after deploy
- Check web/index.html exists
- Verify `build/web/` is fully uploaded
- Clear cache and reload

## Performance Tips

### Optimize Web Build
```bash
flutter build web --web-renderer=html --release
```

### Enable Gzip Compression

**GitHub Pages**: Automatic
**Netlify**: Automatic
**Vercel**: Automatic
**Other**: Configure on your hosting provider

### Monitor Performance

Use Lighthouse in Chrome DevTools (F12 → Lighthouse) to test performance.

---

## Continuous Deployment

All hosting platforms support automatic deployment:

- Push to `main` branch
- Automatic build triggers
- Site updates within minutes
- No manual deployment needed

## Rollback

To rollback to previous version:

1. Revert commit: `git revert [commit-hash]`
2. Push to main: `git push origin main`
3. Hosting platform auto-deploys previous version

---

## Support

For issues with specific platforms:
- **GitHub Pages**: [help.github.com/pages](https://help.github.com/pages)
- **Netlify**: [docs.netlify.com](https://docs.netlify.com)
- **Vercel**: [vercel.com/docs](https://vercel.com/docs)

For Flutter Web issues: [flutter.dev/web](https://flutter.dev/web)
