# Troubleshooting Guide

## Common Issues and Solutions for Docker Development

---

## Docker Issues

### Container Won't Start

**Symptoms:**
```
ERROR: Service 'jekyll' failed to build
```

**Solutions:**

```bash
# View detailed logs
docker-compose logs

# Check Docker is running
docker ps

# Rebuild without cache
docker-compose build --no-cache
docker-compose up

# Check Docker resources
docker system df
```

### Port Already in Use

**Symptoms:**
```
Error starting userland proxy: bind tcp 0.0.0.0:4000: bind: address already in use
```

**Solutions:**

```bash
# Find process using port 4000
lsof -ti:4000

# Kill the process
kill -9 $(lsof -ti:4000)

# Or change port in docker-compose.yml
# ports:
#   - "4001:4000"
```

### Permission Denied

**Symptoms:**
```
Permission denied @ dir_s_mkdir - /srv/jekyll/_site
```

**Solutions:**

```bash
# Fix ownership on host
sudo chown -R $(whoami):$(whoami) _site/

# Or run container as root (not recommended)
docker-compose run --user root jekyll sh
```

### Changes Not Detected

**Symptoms:**
```
File changes don't trigger rebuild
```

**Solutions:**

```bash
# Restart with fresh polling
docker-compose restart

# Or rebuild
docker-compose down
docker-compose up

# Check file is saved on host
ls -la _posts/
```

---

## Build Issues

### Build Fails

**Symptoms:**
```
jekyll 3.9.0 | Error:  Invalid date: 'YEAR-MONTH-DAY'
```

**Solutions:**

1. Check post filename format:
   ```bash
   # Correct format
   2024-01-15-my-post.md
   
   # Incorrect
   YEAR-MONTH-DAY-my-post.md
   ```

2. Check front matter date:
   ```yaml
   # Correct
   date: 2024-01-15 10:00:00 +0000
   
   # Incorrect
   date: January 15, 2024
   ```

3. View detailed error:
   ```bash
   docker-compose logs --tail=100
   ```

### Configuration Not Applied

**Symptoms:**
```
Changes to _config.yml not reflected
```

**Solution:**

```bash
# Configuration changes require restart
docker-compose down
docker-compose up
```

**Note:** Config changes always require restart.

### Sass Not Compiling

**Symptoms:**
```
Error: Undefined variable $primary-color
```

**Solutions:**

1. Check variable definition in `_sass/_01_settings_colors.scss`

2. Check import order in main.scss

3. View detailed error:
   ```bash
   docker-compose logs | grep -i error
   ```

---

## Liquid Errors

### Unknown Tag

**Symptoms:**
```
Liquid syntax error: Unknown tag 'include'
```

**Solutions:**

1. Check tag syntax:
   ```liquid
   {# Wrong #}
   { include footer.html }
   
   {# Correct #}
   {% include footer.html %}
   ```

2. Check for typos in the error message line

### Variable Not Displaying

**Symptoms:**
```
{{ page.title }} shows nothing
```

**Solutions:**

1. Check front matter exists:
   ```yaml
   ---
   title: My Title
   ---
   ```

2. Debug variable:
   ```bash
   docker-compose run --rm jekyll sh -c "bundle exec jekyll build" 2>&1 | head
   ```

3. Check variable name is lowercase:
   ```liquid
   {# Correct - case sensitive #}
   {{ page.title }}
   ```

### Include Not Found

**Symptoms:**
```
Included file '_includes/header.html' not found
```

**Solutions:**

```bash
# Check file exists
ls _includes/

# Check filename (case sensitive)
ls _includes/ | grep -i header

# Check file extension
ls _includes/header.html
```

---

## Layout Issues

### Layout Not Found

**Symptoms:**
```
Layout "page" does not exist
```

**Solutions:**

```bash
# Check layout file exists
ls _layouts/

# Check filename
ls _layouts/page.html

# Check front matter (no .html extension)
# layout: page  (not layout: page.html)
```

### Content Not Showing

**Symptoms:**
```
Page renders but content is empty
```

**Solutions:**

1. Check layout has `{{ content }}`:
   ```liquid
   <!-- In _layouts/page.html -->
   <main>
     {{ content }}
   </main>
   ```

2. Check front matter exists:
   ```yaml
   ---
   layout: page
   ---
   ```

---

## Navigation Issues

### Navigation Not Showing

**Symptoms:**
```
Top navigation bar is empty
```

**Solutions:**

```bash
# Check navigation data file
cat _data/navigation.yml

# Validate YAML
docker-compose run --rm jekyll sh -c "ruby -ryaml -e 'puts YAML.load_file(\"_data/navigation.yml\")'"
```

### Active State Not Working

**Symptoms:**
```
Navigation items never show as active
```

**Solutions:**

1. Check URL matching in `_includes/_navigation.html`

2. Check trailing slashes match:
   ```yaml
   # navigation.yml
   - url: "/blog/"
   
   # Page permalink
   permalink: /blog/
   ```

---

## Performance Issues

### Slow Builds

**Symptoms:**
```
Build takes more than 2 minutes
```

**Solutions:**

```bash
# Clean build cache
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Check Docker resources
# Docker Desktop → Settings → Resources
# Recommended: 4GB memory minimum

# Optimize images
# Compress large images before adding
```

### Slow Page Load

**Symptoms:**
```
Pages take long to load in browser
```

**Solutions:**

1. Check image sizes:
   ```bash
   ls -lh images/
   ```

2. Clear browser cache

3. Check browser DevTools Network tab

---

## Content Issues

### Post Not Showing

**Symptoms:**
```
New post doesn't appear on site
```

**Solutions:**

```bash
# Check file has front matter
head -5 _posts/2024-01-15-my-post.md

# Check date is not in future
# Check for build errors
docker-compose logs | grep -i error

# Hard refresh browser
# Ctrl+Shift+R or Cmd+Shift+R
```

### Images Not Displaying

**Symptoms:**
```
Image broken icon
```

**Solutions:**

1. Check image path:
   ```markdown
   <!-- Correct - from root -->
   ![Image](/images/image.jpg)
   ```

2. Check file exists:
   ```bash
   ls images/image.jpg
   ```

3. Check case sensitivity:
   ```bash
   # Linux is case sensitive
   ls images/ | grep -i image
   ```

---

## Comments Issues

### Disqus Not Loading

**Symptoms:**
```
Comments section is empty
```

**Solutions:**

1. Check shortname configured in `_config.yml`:
   ```yaml
   disqus_shortname: your-shortname
   ```

2. Check comments enabled in front matter:
   ```yaml
   ---
   comments: true
   ---
   ```

3. Check browser console for errors

---

## Docker Volume Issues

### Volume Permission

**Symptoms:**
```
Can't write to mounted volumes
```

**Solutions:**

```bash
# Fix ownership
sudo chown -R $(whoami):$(whoami) _site/

# Or recreate volume
docker-compose down -v
docker-compose up
```

### Lost Dependencies

**Symptoms:**
```
Gems need to be reinstalled every time
```

**Solutions:**

```bash
# Check volume exists
docker volume ls | grep jekyll-vendor

# Recreate volume
docker volume rm feeling-responsive_jekyll-vendor
docker-compose up
```

---

## Debugging Techniques

### Enable Verbose Output

```bash
# View detailed logs
docker-compose logs -f

# View last 100 lines
docker-compose logs --tail=100
```

### Check Generated Files

```bash
# List all generated files
docker-compose run --rm jekyll sh -c "find _site/ -type f"

# Check specific file
docker-compose run --rm jekyll sh -c "cat _site/index.html"
```

### Debug Variables

Create a test page:

```yaml
---
layout: page
title: Debug
---
<pre>{{ page | jsonify }}</pre>
<pre>{{ site | jsonify }}</pre>
```

### Isolate Issues

```liquid
{% comment %}
Comment out sections to isolate issue
{% endcomment %}
```

---

## Recovery Steps

### Full Reset

```bash
# Stop everything
docker-compose down

# Clean volumes
docker volume rm feeling-responsive_jekyll-vendor

# Clean generated files
rm -rf _site/
rm -rf .jekyll-cache/

# Rebuild
docker-compose build --no-cache
docker-compose up
```

### Check System Health

```bash
# Docker status
docker info

# Disk space
docker system df

# Prune unused resources
docker system prune -f
```

---

## Getting Help

### Collect Information

When seeking help, include:

1. Docker version: `docker --version`
2. Docker Compose version: `docker-compose --version`
3. Error message (full text from logs)
4. Steps to reproduce
5. What you've tried

### Resources

- [Docker Documentation](https://docs.docker.com/)
- [Jekyll Documentation](https://jekyllrb.com/docs/)
- [GitHub Issues](https://github.com/Phlow/feeling-responsive/issues)

---

## Related Documents

- **Docker Workflow:** [`docker.md`](docker.md)
- **Build Process:** [`build-process.md`](build-process.md)
- **Local Setup:** [`local-setup.md`](local-setup.md)
