# Build Process

## Overview

Jekyll transforms source files into a complete static website. All build commands run through Docker.

---

## Build Commands

### Production Build

```bash
# Using build script (recommended)
./build.sh

# Direct Docker command
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

**Output:** `_site/` directory

### Development Build

```bash
# Start development server (auto-rebuilds)
docker-compose up
```

---

## Build Stages

```
┌─────────────────────────────────────────────────────────────┐
│  Stage 1: Configuration                                     │
│  - Load _config.yml                                         │
│  - Initialize plugins                                       │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  Stage 2: Data Loading                                      │
│  - Process _data/ files                                     │
│  - Load collections                                         │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  Stage 3: Content Processing                                │
│  - Read posts, pages, drafts                                │
│  - Parse front matter                                       │
│  - Apply layouts                                            │
│  - Convert Markdown                                         │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  Stage 4: Asset Processing                                  │
│  - Compile Sass to CSS                                      │
│  - Process Liquid in assets                                 │
│  - Copy static files                                        │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  Stage 5: Output Generation                                 │
│  - Write HTML files to _site/                               │
│  - Write CSS/JS files                                       │
│  - Copy images and assets                                   │
└─────────────────────────────────────────────────────────────┘
```

---

## Docker Build Commands

### Standard Build

```bash
./build.sh
```

This runs:
```bash
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

### Build with Options

```bash
# Build with drafts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --drafts"

# Build with future posts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --future"

# Verbose build
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --trace"

# Build with specific config
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --config _config.yml"
```

### Clean Build

```bash
# Clean generated site
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Then rebuild
./build.sh
```

---

## File Processing

### Files with Front Matter

**Extensions:** `.md`, `.markdown`, `.html`, `.htm`

**Process:**
1. Parse YAML front matter
2. Apply layout chain
3. Process Liquid tags
4. Convert Markdown to HTML
5. Write to `_site/`

### Files without Front Matter

**Extensions:** Static files (`.jpg`, `.png`, `.js`, `.css`)

**Process:**
1. Copy verbatim to `_site/`
2. No processing

### Sass Files

**Location:** `_sass/`

**Process:**
1. Import into main `.scss` file
2. Compile to CSS
3. Minify (production)
4. Write to `_site/assets/css/`

---

## Output Structure

```
_site/
├── index.html                    # Homepage
├── blog/
│   ├── index.html                # Blog index
│   └── page2/
│       └── index.html            # Pagination
├── posts/
│   └── design/
│       └── 2024-01-15-title/
│           └── index.html        # Individual post
├── pages/
│   ├── about/
│   │   └── index.html            # Static page
│   └── contact/
│       └── index.html
├── assets/
│   ├── css/
│   │   └── main.css              # Compiled CSS
│   ├── js/
│   │   └── javascript.js         # JavaScript
│   └── img/
│       └── (images)              # Copied images
├── feed.xml                      # RSS feed
├── atom.xml                      # Atom feed
└── sitemap.xml                   # XML sitemap
```

---

## Build Performance

### Typical Build Times

| Site Size | Build Time |
|-----------|------------|
| Small (< 50 posts) | 10-20 seconds |
| Medium (50-200 posts) | 30-60 seconds |
| Large (200+ posts) | 1-2 minutes |

### Optimization in Docker

The Docker configuration includes optimizations:

```yaml
# Persistent volume for gems
volumes:
  - jekyll-vendor:/srv/jekyll/vendor/bundle
```

This avoids reinstalling dependencies on each build.

---

## Environment Variables

### Set for Production Build

```bash
docker-compose run --rm -e JEKYLL_ENV=production jekyll sh -c "bundle exec jekyll build"
```

### Usage in Templates

```liquid
{% if jekyll.environment == "production" %}
  <!-- Analytics code -->
  <script>
    // Production analytics
  </script>
{% endif %}
```

---

## Build Verification

### Check Generated Files

```bash
# List generated files
docker-compose run --rm jekyll sh -c "ls -la _site/"

# Count files
docker-compose run --rm jekyll sh -c "find _site/ -type f | wc -l"
```

### Validate Build

```bash
# Run Jekyll doctor
docker-compose run --rm jekyll sh -c "bundle exec jekyll doctor"

# Check for warnings in logs
docker-compose logs | grep -i warn
```

### Test Locally

```bash
# Build
./build.sh

# Serve locally for testing
docker-compose run --rm jekyll sh -c "bundle exec jekyll serve --host 0.0.0.0"

# Access at http://localhost:4000
```

---

## Caching

### Jekyll Cache

**Location:** `.jekyll-cache/`

**Purpose:** Speeds up subsequent builds

**Management:**
```bash
# Clear cache
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"
```

### Metadata File

**Location:** `.jekyll-metadata`

**Purpose:** Tracks changes for incremental builds

---

## Build Hooks

### Custom Build Steps

Create `_plugins/` directory with Ruby files:

```ruby
# _plugins/pre_build.rb
Jekyll::Hooks.register :site, :pre_render do |site|
  puts "Starting build..."
end

Jekyll::Hooks.register :site, :post_render do |site|
  puts "Build complete!"
end
```

### Available Hooks

| Hook | Timing |
|------|--------|
| `:site, :pre_render` | Before site rendering |
| `:site, :post_render` | After site rendering |
| `:pages, :pre_render` | Before page rendering |
| `:pages, :post_render` | After page rendering |

---

## Common Build Issues

### Issue: Liquid Syntax Error

**Error:** `Liquid syntax error: Unknown tag`

**Solution:**
1. Check error message for file and line
2. Verify Liquid syntax
3. Check for missing quotes or brackets

### Issue: Layout Not Found

**Error:** `Layout "my-layout" does not exist`

**Solution:**
1. Check layout file exists in `_layouts/`
2. Verify filename matches exactly
3. Check case sensitivity

### Issue: Sass Compilation Error

**Error:** `Error: Undefined variable`

**Solution:**
1. Check variable is defined
2. Verify import order
3. Check for typos

### Issue: Build Fails in Docker

**Solution:**
```bash
# View detailed logs
docker-compose logs

# Rebuild container
docker-compose build --no-cache
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

---

## Deployment Preparation

### Pre-Build Checklist

- [ ] Test all links
- [ ] Verify images load
- [ ] Check responsive design
- [ ] Test search (if applicable)

### Build for Production

```bash
# Clean previous build
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Build with production config
./build.sh

# Verify output
ls -la _site/
```

---

## Build Script

### build.sh

```bash
#!/bin/bash
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

### Usage

```bash
# Make executable (if needed)
chmod +x build.sh

# Run build
./build.sh
```

---

## Related Documents

- **Docker Workflow:** [`docker.md`](docker.md)
- **Troubleshooting:** [`troubleshooting.md`](troubleshooting.md)
- **Deployment:** `../08-deployment/static-export.md`
