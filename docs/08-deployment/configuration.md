# Production Configuration

## Overview

Configuration settings for deploying Feeling Responsive to production using Docker.

---

## _config.yml for Production

### Complete Production Configuration

```yaml
# Site Settings
title: Feeling Responsive
url: https://example.com              # Your production URL
baseurl: ""                           # Subdirectory if needed
language: en
timezone: UTC
description: Site description for SEO

# Build Settings
source: .
destination: ./_site
markdown: kramdown
highlighter: rouge
encoding: utf-8

# Markdown Configuration
kramdown:
  input: GFM
  auto_ids: true
  footnote_nr: 1
  entity_output: as_char
  toc_levels: 1..6
  syntax_highlighter: rouge

# Sass Configuration (Production)
sass:
  sass_dir: _sass
  style: :compressed                  # Minified CSS

# Pagination
paginate: 5
paginate_path: "/blog/page:num/"

# Plugins
plugins:
  - jekyll-paginate
  - jekyll-gist
  - jekyll-asciidoc

# Social Media & Verification
twitter: username
facebook: username
github: username
google_plus: username
linkedin: username

google_verification: verification_code
bing_verification: verification_code
yandex_verification: verification_code

# Comments
disqus_shortname: your-shortname

# Analytics
google_analytics: UA-XXXXX-Y

# Live Chat (Optional)
tawkto_embed_uri: "//embed.tawk.to/YOUR_ID/default"

# Content Improvement
improve_content: https://github.com/username/repo/edit/main/

# Collections
collections:
  tutorials:
    output: true
    sort_by: lesson

# Front Matter Defaults
defaults:
  - scope:
      path: ""
      type: posts
    values:
      layout: page
      show_meta: true
      sidebar: right
      
  - scope:
      path: "pages/"
      type: pages
    values:
      show_meta: false
      breadcrumb: true

# Exclude Files
exclude:
  - Gemfile
  - Gemfile.lock
  - .ruby-version
  - docker-compose.yml
  - Dockerfile
  - build.sh
  - README.md
  - LICENSE
  - "*.sublime-project"
  - "*.sublime-workspace"
  - node_modules
  - package.json

# Permalink Structure
permalink: /:categories/:year/:month/:day/:title:output_ext
```

---

## Build with Docker

### Production Build

```bash
# Standard build
./build.sh

# With environment
docker-compose run --rm -e JEKYLL_ENV=production jekyll sh -c "bundle exec jekyll build"
```

### Verify Build

```bash
# Check output
ls -la _site/

# Count files
find _site/ -type f | wc -l

# Check for errors
docker-compose run --rm jekyll sh -c "bundle exec jekyll doctor"
```

---

## Environment Variables

### Set at Build Time

```bash
docker-compose run --rm \
  -e JEKYLL_ENV=production \
  -e GOOGLE_ANALYTICS=UA-XXXXX-Y \
  -e DISQUS_SHORTNAME=your-shortname \
  jekyll sh -c "bundle exec jekyll build"
```

### Usage in Templates

```liquid
{% if jekyll.environment == "production" %}
  <!-- Google Analytics -->
  <script async src="https://www.googletagmanager.com/gtag/js?id={{ site.google_analytics }}"></script>
{% endif %}
```

---

## SEO Configuration

### Meta Tags

Ensure all pages have:

```yaml
---
title: Page Title
description: Meta description
image: /images/social-share.jpg
---
```

### Sitemap

Generate in `sitemap.xml`:

```liquid
---
layout: compress
sitemap: true
---
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
        xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  {% for post in site.posts %}
    <url>
      <loc>{{ post.url | absolute_url }}</loc>
      <lastmod>{{ post.date | date_to_xmlschema }}</lastmod>
      <changefreq>weekly</changefreq>
      <priority>0.8</priority>
    </url>
  {% endfor %}
  {% for page in site.pages %}
    {% if page.sitemap != false %}
      <url>
        <loc>{{ page.url | absolute_url }}</loc>
        <changefreq>monthly</changefreq>
        <priority>0.5</priority>
      </url>
    {% endif %}
  {% endfor %}
</urlset>
```

### robots.txt

Create `pages/pages-root-folder/robots.txt`:

```
User-agent: *
Allow: /

Sitemap: https://example.com/sitemap.xml
```

---

## Security

### HTTPS Redirect

Add to web server configuration:

**Apache (.htaccess):**
```apache
RewriteEngine On
RewriteCond %{HTTPS} off
RewriteRule ^(.*)$ https://%{HTTP_HOST}%{REQUEST_URI} [L,R=301]
```

**Nginx:**
```nginx
server {
    listen 80;
    server_name example.com;
    return 301 https://$server_name$request_uri;
}
```

### Security Headers

**Apache:**
```apache
<IfModule mod_headers.c>
  Header set X-Content-Type-Options "nosniff"
  Header set X-Frame-Options "SAMEORIGIN"
  Header set X-XSS-Protection "1; mode=block"
</IfModule>
```

**Nginx:**
```nginx
add_header X-Content-Type-Options "nosniff";
add_header X-Frame-Options "SAMEORIGIN";
add_header X-XSS-Protection "1; mode=block";
```

---

## Analytics & Tracking

### Google Analytics

```yaml
# _config.yml
google_analytics: UA-XXXXX-Y
```

```liquid
<!-- In _includes/_footer_scripts.html -->
{% if site.google_analytics and jekyll.environment == "production" %}
<script async src="https://www.googletagmanager.com/gtag/js?id={{ site.google_analytics }}"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', '{{ site.google_analytics }}');
</script>
{% endif %}
```

---

## Caching Strategy

### Browser Caching

**Apache (.htaccess):**
```apache
<IfModule mod_expires.c>
  ExpiresActive On
  ExpiresByType text/css "access plus 1 year"
  ExpiresByType application/javascript "access plus 1 year"
  ExpiresByType image/jpeg "access plus 1 year"
  ExpiresByType image/png "access plus 1 year"
</IfModule>
```

**Nginx:**
```nginx
location ~* \.(css|js|jpg|png|gif|ico)$ {
    expires 1y;
    add_header Cache-Control "public, immutable";
}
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

## Build Verification

```bash
# Clean build
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Production build
./build.sh

# Check file count
find _site/ -type f | wc -l

# Check for errors
docker-compose logs | grep -i error

# Run doctor
docker-compose run --rm jekyll sh -c "bundle exec jekyll doctor"
```

---

## Rollback Plan

### Keep Previous Build

```bash
# Before deploying
cp -r _site _site-backup

# If rollback needed
rm -rf _site
mv _site-backup _site
```

### Version Tags

```bash
git tag v1.0.0
git push origin v1.0.0
```

---

## Monitoring

### Uptime Monitoring

- UptimeRobot
- Pingdom
- StatusCake

### Performance Monitoring

- Google PageSpeed Insights
- WebPageTest
- GTmetrix

---

## Related Documents

- **Static Export:** [`static-export.md`](static-export.md)
- **Docker Deployment:** [`docker.md`](docker.md)
- **Configuration:** `../03-architecture/configuration.md`
