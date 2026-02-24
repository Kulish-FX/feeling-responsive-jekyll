# Docker Deployment

## Overview

Deploy Feeling Responsive sites using Docker for consistent production builds.

---

## Quick Start

### Build Production Site

```bash
./build.sh
```

**Output:** `_site/` directory ready for deployment.

---

## Build Commands

### Standard Build

```bash
# Using build script
./build.sh

# Direct command
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"
```

### Production Environment

```bash
docker-compose run --rm -e JEKYLL_ENV=production jekyll sh -c "bundle exec jekyll build"
```

---

## Deployment Workflows

### Deploy to Static Host

```bash
# Build site
./build.sh

# Sync to S3
aws s3 sync _site/ s3://your-bucket --delete

# Or copy to web server
scp -r _site/* user@server:/var/www/html/
```

### Deploy to GitHub Pages

```bash
# Build
./build.sh

# Deploy using gh-pages
npm install -g gh-pages
gh-pages -d _site
```

### Deploy to Netlify

```bash
# Build
./build.sh

# Deploy with CLI
netlify deploy --prod --dir=_site
```

---

## Multi-Stage Build (Optional)

For production Docker images:

```dockerfile
# Dockerfile.production
FROM ruby:3.1-slim as builder

RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    build-essential libssl-dev && rm -rf /var/lib/apt/lists/*

WORKDIR /srv/jekyll
COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .
RUN bundle exec jekyll build

# Production stage
FROM nginx:alpine
COPY --from=builder /srv/jekyll/_site /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

### Build and Run

```bash
# Build image
docker build -f Dockerfile.production -t feeling-responsive-prod .

# Run container
docker run -d -p 80:80 feeling-responsive-prod
```

---

## Volume Management

### Persistent Dependencies

```yaml
# In docker-compose.yml
volumes:
  - jekyll-vendor:/srv/jekyll/vendor/bundle
```

Preserves Ruby gems between builds.

### Clean Volumes

```bash
# Remove specific volume
docker volume rm feeling-responsive_jekyll-vendor

# Remove all volumes
docker-compose down -v
```

---

## Platform Support

### Intel/AMD (x86_64)

Native support, optimal performance.

### Apple Silicon (M1/M2)

Supported via `aarch64-linux` platform in docker-compose.yml.

---

## Optimization

### Reduce Build Time

```bash
# Keep volume for dependencies
# Don't remove jekyll-vendor between builds

# Use build cache
docker-compose build
```

### Reduce Image Size

```dockerfile
# Use Alpine-based Ruby image
FROM ruby:3.1-alpine

# Install only production dependencies
RUN bundle install --without development
```

---

## Environment Variables

### Set for Production

```bash
docker-compose run --rm \
  -e JEKYLL_ENV=production \
  -e GOOGLE_ANALYTICS=UA-XXXXX-Y \
  jekyll sh -c "bundle exec jekyll build"
```

### In docker-compose.yml

```yaml
services:
  jekyll:
    environment:
      - JEKYLL_ENV=production
```

---

## Troubleshooting

### Build Fails

```bash
# View logs
docker-compose logs

# Rebuild without cache
docker-compose build --no-cache

# Try again
./build.sh
```

### Permission Issues

```bash
# Fix ownership
sudo chown -R $(whoami):$(whoami) _site/
```

### Slow Builds

```bash
# Check Docker resources
# Docker Desktop → Settings → Resources
# Recommended: 4GB memory minimum

# Clean cache
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"
```

---

## Related Documents

- **Static Export:** [`static-export.md`](static-export.md)
- **Build Process:** `../04-development-workflow/build-process.md`
- **Docker Workflow:** `../04-development-workflow/docker.md`
