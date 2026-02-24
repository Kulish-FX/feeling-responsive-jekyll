# Static Site Export

## Overview

Build the production static site using Docker and deploy to any static hosting provider.

---

## Quick Start

### Build Production Site

```bash
./build.sh
```

**Output:** `_site/` directory containing all static files.

### Deploy

Copy `_site/` contents to your hosting provider.

---

## Build Commands

### Standard Build

```bash
# Using build script
./build.sh

# Direct Docker command
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

### Build with Environment

```bash
# Production environment
docker-compose run --rm -e JEKYLL_ENV=production jekyll sh -c "bundle exec jekyll build"
```

### Clean Build

```bash
# Clean previous build
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Then build
./build.sh
```

---

## Deployment Methods

### GitHub Pages

#### Option 1: Deploy from Branch

```bash
# Build site
./build.sh

# Copy to docs folder
cp -r _site/* docs/

# Commit and push
git add docs/
git commit -m "Deploy site"
git push

# Enable Pages in repository settings → Pages → Source: /docs
```

#### Option 2: Deploy to gh-pages Branch

```bash
# Build site
./build.sh

# Create gh-pages branch
git checkout --orphan gh-pages
git rm -rf .
cp -r _site/* .
git add .
git commit -m "Deploy site"
git push origin gh-pages

# Enable Pages in repository settings
```

#### Option 3: GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy

on:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    - name: Build with Docker
      run: |
        docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
    - name: Deploy
      uses: peaceiris/actions-gh-pages@v3
      with:
        github_token: ${{ secrets.GITHUB_TOKEN }}
        publish_dir: ./_site
```

---

### Netlify

#### Manual Deploy

```bash
# Build site
./build.sh

# Drag and drop _site/ to netlify.com
```

#### Netlify CLI

```bash
# Install CLI
npm install -g netlify-cli

# Build site
./build.sh

# Deploy
netlify deploy --prod --dir=_site
```

#### Git Integration

1. Connect GitHub repository to Netlify
2. Set build command: `docker-compose run --rm jekyll sh -c "bundle exec jekyll build"`
3. Set publish directory: `_site`

Or use `build.sh`:
- Build command: `./build.sh`
- Publish directory: `_site`

---

### Vercel

```bash
# Install Vercel CLI
npm install -g vercel

# Build site
./build.sh

# Deploy
vercel --prod
```

---

### AWS S3 + CloudFront

#### Upload to S3

```bash
# Build site
./build.sh

# Sync to S3
aws s3 sync _site/ s3://your-bucket-name --delete
```

#### Invalidate CloudFront

```bash
aws cloudfront create-invalidation \
  --distribution-id YOUR_DISTRIBUTION_ID \
  --paths "/*"
```

---

### Cloudflare Pages

1. Connect GitHub repository
2. Set build command: `./build.sh`
3. Set build output directory: `_site`

---

### Traditional Web Server

#### SCP/SFTP

```bash
# Build site
./build.sh

# Upload to server
scp -r _site/* user@server:/var/www/html/
```

#### Rsync

```bash
# Build site
./build.sh

# Sync to server
rsync -avz --delete _site/ user@server:/var/www/html/
```

---

## Pre-Deployment Checklist

### Content

- [ ] All links work
- [ ] Images load correctly
- [ ] No placeholder content
- [ ] Spelling/grammar checked

### Technical

- [ ] Site builds without errors
- [ ] All pages generate
- [ ] Feeds validate (RSS/Atom)
- [ ] Sitemap is correct
- [ ] robots.txt is correct

### SEO

- [ ] Meta descriptions set
- [ ] Title tags unique
- [ ] Canonical URLs correct

### Performance

- [ ] Images optimized
- [ ] CSS/JS minified
- [ ] No console errors

---

## Verification

### Check Build Output

```bash
# List generated files
ls -la _site/

# Count files
find _site/ -type f | wc -l

# Check file sizes
du -sh _site/
```

### Test Locally

```bash
# Serve locally
docker-compose run --rm jekyll sh -c "bundle exec jekyll serve --host 0.0.0.0"

# Access at http://localhost:4000
```

### Validate

```bash
# Check for errors in build
docker-compose run --rm jekyll sh -c "bundle exec jekyll build" 2>&1 | grep -i error

# Run doctor
docker-compose run --rm jekyll sh -c "bundle exec jekyll doctor"
```

---

## Production Configuration

### _config.yml Settings

```yaml
# Production URL
url: https://example.com
baseurl: ""

# Sass compression
sass:
  style: :compressed

# Plugins
plugins:
  - jekyll-paginate
  - jekyll-gist
  - jekyll-asciidoc

# Analytics
google_analytics: UA-XXXXX-Y

# Comments
disqus_shortname: your-shortname
```

---

## Rollback

### Keep Previous Build

```bash
# Before deploying
cp -r _site _site-backup

# If rollback needed
rm -rf _site
mv _site-backup _site
```

### Git Revert

```bash
# Revert to previous commit
git revert HEAD
git push
```

---

## Troubleshooting

### Build Fails

```bash
# View detailed logs
docker-compose logs

# Rebuild container
docker-compose build --no-cache

# Try again
./build.sh
```

### Assets Not Loading

**Solutions:**

1. Check baseurl in `_config.yml`
2. Verify asset paths are absolute
3. Clear CDN cache

### 404 Errors

**Solutions:**

1. Check permalinks are correct
2. Verify server configuration
3. Configure redirects if needed

---

## Related Documents

- **Docker Deployment:** [`docker.md`](docker.md)
- **Build Process:** `../04-development-workflow/build-process.md`
- **Production Config:** [`configuration.md`](configuration.md)
