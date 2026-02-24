# Docker Development Workflow

## Overview

**All development for Feeling Responsive runs through Docker.** This ensures consistent environments across all developers and eliminates "works on my machine" issues.

---

## Prerequisites

| Software | Version | Purpose |
|----------|---------|---------|
| **Docker** | Latest | Container runtime |
| **Docker Compose** | Latest | Multi-container orchestration |
| **Git** | Latest | Version control |

**No Ruby installation required** - everything runs in containers.

---

## Quick Start

### Start Development Server

```bash
docker-compose up
```

**Access:** http://localhost:4000

### Stop Server

```bash
docker-compose down
```

---

## Docker Configuration

### docker-compose.yml

```yaml
services:
  jekyll:
    build:
      context: .
      dockerfile: Dockerfile
    image: feeling-responsive-jekyll
    working_dir: /srv/jekyll
    command: >
      sh -c "bundle lock --add-platform x86_64-linux --add-platform aarch64-linux
      && bundle config set --local deployment true
      && bundle install
      && exec bundle exec jekyll serve --host 0.0.0.0 --force_polling"
    ports:
      - "4000:4000"
    volumes:
      - .:/srv/jekyll                          # Source code mount
      - jekyll-vendor:/srv/jekyll/vendor/bundle  # Persistent dependencies

volumes:
  jekyll-vendor:
```

### Key Features

| Feature | Description |
|---------|-------------|
| **Source Mount** | Current directory mounted to `/srv/jekyll` |
| **Persistent Volume** | `jekyll-vendor` preserves Ruby gems |
| **Force Polling** | `--force_polling` for reliable file watching |
| **Host Binding** | `--host 0.0.0.0` for external access |
| **Multi-Platform** | Supports x86_64 and aarch64 (Apple Silicon) |

---

## Daily Development Commands

### Start/Stop

```bash
# Start server (foreground)
docker-compose up

# Start server (background)
docker-compose up -d

# Stop server
docker-compose down

# Restart server
docker-compose restart
```

### View Logs

```bash
# Follow logs (real-time)
docker-compose logs -f

# View last 100 lines
docker-compose logs --tail=100

# View specific service logs
docker-compose logs jekyll
```

### Rebuild Container

```bash
# Rebuild after Dockerfile changes
docker-compose build

# Rebuild without cache
docker-compose build --no-cache
```

---

## Working with Content

### Create New Post

```bash
# Create file (on host system)
touch _posts/$(date +%Y-%m-%d)-my-new-post.md

# Edit file (use your editor)
nano _posts/$(date +%Y-%m-%d)-my-new-post.md
```

**Docker automatically rebuilds** when you save files.

### Create New Page

```bash
# Create file
touch pages/my-page.md

# Edit with front matter
nano pages/my-page.md
```

### Edit Styles

```bash
# Edit any Sass file
nano _sass/_01_settings_colors.scss

# Changes auto-rebuild in browser
```

### Edit Templates

```bash
# Edit layouts
nano _layouts/page.html

# Edit includes
nano _includes/_navigation.html
```

---

## Build Commands

### Production Build

```bash
# Using build script (recommended)
./build.sh

# Or directly
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

**Output:** `_site/` directory

### Build with Options

```bash
# Build with drafts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --drafts"

# Build with future posts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --future"

# Verbose build
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --trace"
```

### Clean Build

```bash
# Clean generated site
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"
```

---

## Shell Access

### Interactive Shell

```bash
# Open shell in container
docker-compose run --rm jekyll sh
```

**Use for:** Running multiple commands, exploring environment

### Run Single Command

```bash
# Check Jekyll version
docker-compose run --rm jekyll sh -c "jekyll --version"

# Check Ruby version
docker-compose run --rm jekyll sh -c "ruby --version"

# List files
docker-compose run --rm jekyll sh -c "ls -la"
```

### Execute in Running Container

```bash
# If container is running
docker-compose exec jekyll sh

# Run command in running container
docker-compose exec jekyll sh -c "ls -la"
```

---

## Dependency Management

### Install New Gem

1. Edit `Gemfile`:
   ```ruby
   gem 'jekyll-sitemap'
   ```

2. Rebuild container:
   ```bash
   docker-compose build
   docker-compose up
   ```

### Update Dependencies

```bash
# Update all gems
docker-compose run --rm jekyll sh -c "bundle update"

# Update specific gem
docker-compose run --rm jekyll sh -c "bundle update jekyll"
```

### Lock Platform

The Dockerfile handles platform locking automatically:

```bash
# Done automatically in container
bundle lock --add-platform x86_64-linux
bundle lock --add-platform aarch64-linux
```

---

## Volume Management

### Persistent Volume

The `jekyll-vendor` volume preserves Ruby gems between container restarts.

```bash
# View volume
docker volume ls | grep jekyll-vendor

# Inspect volume
docker volume inspect feeling-responsive_jekyll-vendor
```

### Clean Volumes

```bash
# Remove specific volume
docker volume rm feeling-responsive_jekyll-vendor

# Remove all volumes (with container)
docker-compose down -v
```

**Note:** Removing volume means gems will be reinstalled on next run.

---

## Platform Support

### Intel/AMD (x86_64)

Full native support, optimal performance.

### Apple Silicon (M1/M2)

Supported via `aarch64-linux` platform:

```yaml
# In docker-compose.yml command
bundle lock --add-platform x86_64-linux --add-platform aarch64-linux
```

---

## File Watching

### Force Polling

Docker uses `--force_polling` for reliable file watching:

```bash
jekyll serve --host 0.0.0.0 --force_polling
```

**Why:** Docker volume mounts don't always trigger inotify events.

**Impact:** Slightly higher CPU usage, but reliable change detection.

### Auto-Rebuild

When you save files, Jekyll automatically:
1. Detects the change
2. Rebuilds affected pages
3. Updates `_site/`
4. Browser refresh shows changes

**Typical rebuild times:**
- Content (`.md`): 1-2 seconds
- Layout (`.html`): 2-3 seconds
- Sass (`.scss`): 1-2 seconds

---

## Environment Variables

### Set in docker-compose.yml

```yaml
services:
  jekyll:
    environment:
      - JEKYLL_ENV=development
      - JEKYLL_LOG_LEVEL=info
```

### Pass at Runtime

```bash
docker-compose run --rm -e JEKYLL_ENV=production jekyll sh -c "bundle exec jekyll build"
```

---

## Common Tasks

### Check Build Health

```bash
# Run Jekyll doctor
docker-compose run --rm jekyll sh -c "bundle exec jekyll doctor"
```

### View Generated Files

```bash
# List generated site
docker-compose run --rm jekyll sh -c "ls -la _site/"

# Count files
docker-compose run --rm jekyll sh -c "find _site/ -type f | wc -l"
```

### Test Production Build Locally

```bash
# Build production site
./build.sh

# Serve locally for testing
docker-compose run --rm jekyll sh -c "bundle exec jekyll serve --host 0.0.0.0"
```

---

## Troubleshooting

### Container Won't Start

```bash
# View detailed logs
docker-compose logs

# Rebuild without cache
docker-compose build --no-cache
docker-compose up
```

### Changes Not Detected

```bash
# Restart with fresh polling
docker-compose restart

# Or rebuild
docker-compose down
docker-compose up
```

### Permission Issues

```bash
# Files created by container may be owned by root
# Fix on host:
sudo chown -R $(whoami):$(whoami) _site/
```

### Port Already in Use

```yaml
# Change port in docker-compose.yml
ports:
  - "4001:4000"
```

### Slow Performance

**Causes:**
- Large number of files
- Slow disk I/O
- Resource constraints

**Solutions:**
1. Close unnecessary applications
2. Increase Docker memory limit
3. Use native file system for source (not network mount)

---

## Best Practices

### 1. Keep Container Running

Let `docker-compose up` run in background while working.

### 2. Use Your Host Editor

Edit files with your preferred editor on host system.

### 3. Commit Source, Not Output

```bash
# Add to .gitignore
_site/
.jekyll-cache/
.jekyll-metadata
```

### 4. Regular Cleanup

```bash
# Weekly cleanup
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"
docker system prune -f
```

### 5. Backup Volume

```bash
# Backup vendor volume
docker run --rm -v feeling-responsive_jekyll-vendor:/source -v $(pwd):/backup alpine tar czf /backup/jekyll-vendor-backup.tar.gz -C /source .
```

---

## Related Documents

- **Build Process:** [`build-process.md`](build-process.md)
- **Troubleshooting:** [`troubleshooting.md`](troubleshooting.md)
- **Deployment:** `../08-deployment/docker.md`

---

## External Resources

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
