# Deploy AI Native Textbook to Netlify

## Method 1: Deploy via GitHub (Recommended - Easiest)

### Step 1: Create GitHub Repository

```bash
# Initialize git (if not already done)
cd "Physical AI & Humanoid Robotics — Essentials_Mohsinrazajunaid23_0001"
git init
git add .
git commit -m "Initial commit: AI Native Software Development Textbook"
```

### Step 2: Push to GitHub

1. Go to https://github.com/new
2. Create a new repository (name it: `ai-native-textbook`)
3. **DO NOT** initialize with README
4. Copy the commands shown and run:

```bash
git remote add origin https://github.com/YOUR_USERNAME/ai-native-textbook.git
git branch -M main
git push -u origin main
```

### Step 3: Deploy on Netlify

1. Go to https://app.netlify.com/
2. Click **"Add new site"** → **"Import an existing project"**
3. Choose **"Deploy with GitHub"**
4. Authorize Netlify to access your GitHub
5. Select your `ai-native-textbook` repository
6. Netlify will auto-detect settings from `netlify.toml`:
   - **Base directory**: `textbook-frontend`
   - **Build command**: `npm run build`
   - **Publish directory**: `textbook-frontend/build`
7. Click **"Deploy site"**

**Done!** Netlify will build and deploy your site in 2-3 minutes.

Your live URL will be: `https://random-name-123.netlify.app`

### Step 4: Custom Domain (Optional)

1. In Netlify dashboard, go to **Site settings** → **Domain management**
2. Click **"Add custom domain"**
3. Follow instructions to:
   - Either use a custom domain you own
   - Or change the Netlify subdomain (e.g., `ai-native-textbook.netlify.app`)

---

## Method 2: Netlify CLI (Alternative)

### Step 1: Install Netlify CLI

```bash
npm install -g netlify-cli
```

### Step 2: Login

```bash
netlify login
```

This opens browser for authentication.

### Step 3: Deploy

```bash
cd "Physical AI & Humanoid Robotics — Essentials_Mohsinrazajunaid23_0001/textbook-frontend"

# Build the site first
npm run build

# Deploy to Netlify
netlify deploy --prod --dir=build
```

**Follow the prompts:**
1. Create & configure a new site? **Yes**
2. Team: **Select your team**
3. Site name: **Enter name** (e.g., `ai-native-textbook`)
4. Publish directory: **build** (already set)

**Done!** Your site will be live at: `https://YOUR-SITE-NAME.netlify.app`

---

## Method 3: Drag & Drop (Quickest, No Git)

### Step 1: Build Locally

```bash
cd "Physical AI & Humanoid Robotics — Essentials_Mohsinrazajunaid23_0001/textbook-frontend"
npm run build
```

This creates a `build/` folder.

### Step 2: Deploy via Drag & Drop

1. Go to https://app.netlify.com/drop
2. Drag the `build/` folder into the dropzone
3. **Done!** Site live instantly

**Limitation**: No automatic updates. You must rebuild and re-upload for changes.

---

## Troubleshooting

### Build Fails on Netlify

If build fails due to path issues (spaces in directory name), Netlify will show error logs. To fix:

1. **Rename your project directory** to remove spaces:
   ```bash
   cd "C:/Users/Administrator/Documents"
   mv "Physical AI & Humanoid Robotics — Essentials_Mohsinrazajunaid23_0001" "ai-native-textbook"
   ```

2. Update all references and re-deploy.

### Webpack Errors

The 3-4 webpack errors you see locally are due to the directory path with special characters (`&` and `—`).

**On Netlify:** These will be resolved because Netlify clones to a clean path.

### Build Takes Too Long

First build may take 5-10 minutes. Subsequent builds are faster (2-3 minutes) due to caching.

---

## What Gets Deployed

✅ **Included in deployment:**
- All 14 parts of the textbook
- Chapter 12: Context Engineering
- Chapter 13: SDD-RI Understanding
- Chapter 14: Spec-Kit Plus
- Physical AI chapters (Part 13)
- All documentation and intro pages

✅ **Optimized:**
- Static HTML/CSS/JS (fast loading)
- Image optimization
- Code splitting
- SEO-friendly

---

## Post-Deployment

### Enable Analytics (Optional)

1. Netlify dashboard → **Site settings** → **Analytics**
2. Enable **Netlify Analytics** (paid) or integrate Google Analytics

### Set Up Continuous Deployment

Once connected to GitHub:
- Push code → Automatic deployment
- Pull requests → Deploy previews
- Branches → Branch deploys

### Monitor Builds

- **Build logs**: See what happened during build
- **Deploy previews**: Test before going live
- **Rollback**: Instantly revert to previous version

---

## Final Checklist

- [ ] Chapter 13 visible on site
- [ ] Chapter 14 visible on site
- [ ] All 14 parts navigable
- [ ] Images loading correctly
- [ ] Mobile responsive (test on phone)
- [ ] Search working
- [ ] Custom domain configured (optional)

---

## Your Localhost vs Production

**Localhost** (http://localhost:3000/Physical-AI-Textbook/):
- For development
- Live reload on changes
- Shows webpack errors (due to path)

**Netlify** (https://your-site.netlify.app/):
- For production
- Static optimized build
- No path issues
- Fast CDN delivery
- HTTPS by default

---

## Need Help?

**Netlify Support:**
- Documentation: https://docs.netlify.com/
- Community: https://answers.netlify.com/
- Status: https://status.netlify.com/

**Quick Commands:**

```bash
# Check Netlify CLI version
netlify --version

# View site status
netlify status

# Open site in browser
netlify open

# View site logs
netlify logs

# Update site
git add .
git commit -m "Update content"
git push
# Netlify auto-deploys!
```

---

**Congratulations!** Your AI Native Software Development textbook is now live on the internet! 🚀
