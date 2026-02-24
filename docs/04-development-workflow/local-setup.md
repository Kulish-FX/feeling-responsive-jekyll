# Local Development Setup

## Overview

**All development runs through Docker.** This document explains the Docker-based setup for local development.

For detailed Docker commands and workflows, see [`docker.md`](docker.md).

---

## Prerequisites

| Software | Version | Installation |
|----------|---------|--------------|
| **Docker Desktop** | Latest | [docker.com](https://www.docker.com/products/docker-desktop) |
| **Git** | Latest | [git-scm.com](https://git-scm.com/) |

**Note:** No Ruby, Bundler, or Jekyll installation needed on your host system.

---

## Quick Start

### 1. Clone Repository

```bash
git clone https://github.com/Phlow/feeling-responsive.git
cd feeling-responsive
```

### 2. Start Development Server

```bash
docker-compose up
```

### 3. Access Site

Open browser: **http://localhost:4000**

---

## Docker Setup

### First Run

On first run, Docker will:

1. Build the container image (~2-3 minutes)
2. Install Ruby dependencies (~1-2 minutes)
3. Start Jekyll server

```bash
docker-compose up
```

**Output:**
```
jekyll_1  | Configuration file: /srv/jekyll/_config.yml
jekyll_1  |             Source: /srv/jekyll
jekyll_1  |        Destination: /srv/jekyll/_site
jekyll_1  |      Server address: http://0.0.0.0:4000/
```

### Subsequent Runs

Container rebuilds are much faster:

```bash
docker-compose up
# Starts in ~5-10 seconds
```

---

## Development Workflow

### Edit Files

Edit files on your host system with any editor:

```bash
# Example: Edit a post
nano _posts/2024-01-15-my-post.md

# Example: Edit styles
code _sass/_01_settings_colors.scss

# Example: Edit layout
code _layouts/page.html
```

### Auto-Rebuild

Docker automatically detects changes and rebuilds:

| File Type | Rebuild Time |
|-----------|--------------|
| Markdown (`.md`) | 1-2 seconds |
| Layout (`.html`) | 2-3 seconds |
| Sass (`.scss`) | 1-2 seconds |
| Config (`.yml`) | Requires restart |

### View Changes

Refresh browser to see changes:
```
http://localhost:4000
```

---

## Essential Commands

### Start/Stop

```bash
# Start (foreground)
docker-compose up

# Start (background)
docker-compose up -d

# Stop
docker-compose down
```

### View Logs

```bash
# Real-time logs
docker-compose logs -f

# Last 50 lines
docker-compose logs --tail=50
```

### Build Production

```bash
# Build static site
./build.sh

# Output in _site/
ls -la _site/
```

---

## Working with Content

### Create New Post

```bash
# Create file
touch _posts/$(date +%Y-%m-%d)-my-new-post.md

# Add front matter and content
nano _posts/$(date +%Y-%m-%d)-my-new-post.md
```

**Template:**
```yaml
---
layout: post
title: My New Post
categories: general
tags:
  - new
---

Post content here...
```

### Create New Page

```bash
# Create file
touch pages/about.md

# Add front matter
nano pages/about.md
```

**Template:**
```yaml
---
layout: page
title: About Us
permalink: /about/
---

Page content here...
```

### Edit Navigation

```bash
# Edit navigation data file
nano _data/navigation.yml
```

---

## Troubleshooting

### Container Won't Start

```bash
# Check Docker is running
docker ps

# View logs
docker-compose logs

# Rebuild container
docker-compose build --no-cache
docker-compose up
```

### Port 4000 Already in Use

```bash
# Find what's using port 4000
lsof -ti:4000

# Kill the process
kill -9 $(lsof -ti:4000)

# Or change port in docker-compose.yml
```

### Changes Not Showing

```bash
# Hard refresh browser
# Chrome/Edge: Ctrl+Shift+R or Cmd+Shift+R
# Firefox: Ctrl+F5 or Cmd+Shift+R

# Restart container
docker-compose restart

# Check logs for errors
docker-compose logs -f
```

### Permission Issues

```bash
# Files in _site/ may be owned by root
sudo chown -R $(whoami):$(whoami) _site/
```

### Slow Performance

```bash
# Check Docker resources
# Docker Desktop → Settings → Resources

# Increase memory allocation if needed
# Recommended: 4GB minimum for Jekyll
```

---

## File Structure

```
feeling-responsive/
├── _config.yml              # Production config
├── docker-compose.yml       # Docker configuration
├── Dockerfile               # Container definition
├── build.sh                 # Build script
├── _posts/                  # Blog posts
├── _drafts/                 # Draft posts
├── _layouts/                # Layout templates
├── _includes/               # Reusable components
├── _sass/                   # Stylesheets
├── _data/                   # Data files
├── pages/                   # Static pages
├── assets/                  # Static assets
└── _site/                   # Generated output (gitignore)
```

---

## Best Practices

### 1. Keep Docker Running

Let `docker-compose up` run while you work. It auto-rebuilds on changes.

### 2. Edit on Host

Use your preferred editor on the host system. Changes sync to container.

### 3. Don't Edit _site/

The `_site/` directory is generated. Edit source files only.

### 4. Commit Source Files

```bash
# Add source files
git add _posts/
git add pages/
git add _layouts/

# Don't add generated files
# _site/ is in .gitignore
```

### 5. Regular Cleanup

```bash
# Clean Jekyll cache
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Clean Docker system
docker system prune -f
```

---

## Config Changes

### When _config.yml Changes

Configuration changes require a restart:

```bash
# Stop server
# Ctrl+C or docker-compose down

# Restart
docker-compose up
```

### Development Config

The container uses `_config.yml` by default. Development settings are handled in the Docker configuration.

---

## Moving from Native to Docker

If you previously used native Jekyll:

### 1. Stop Native Server

```bash
# Kill any running Jekyll processes
killall ruby
```

### 2. Clean Up

```bash
# Remove native gems (optional)
gem cleanup
```

### 3. Start Docker

```bash
docker-compose up
```

### 4. Update Workflow

Replace native commands with Docker:

| Native Command | Docker Equivalent |
|----------------|-------------------|
| `bundle exec jekyll serve` | `docker-compose up` |
| `bundle exec jekyll build` | `./build.sh` |
| `bundle install` | Done in container |
| `jekyll clean` | `docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"` |

---

## Related Documents

- **Docker Workflow:** [`docker.md`](docker.md)
- **Build Process:** [`build-process.md`](build-process.md)
- **Troubleshooting:** [`troubleshooting.md`](troubleshooting.md)
