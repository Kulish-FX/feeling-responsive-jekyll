# Configuration Files

## Overview

Jekyll configuration is managed through YAML files that control site behavior, plugins, and build settings.

---

## Configuration Files

### _config.yml

**Purpose:** Main production configuration

**Location:** Root directory

**Loaded:** At site generation start

**Note:** Changes require full rebuild

---

### _config_dev.yml

**Purpose:** Development environment overrides

**Location:** Root directory

**Loaded:** After `_config.yml` (overrides values)

**Note:** Docker handles configuration loading automatically.

---

## Loading Multiple Configs

```bash
# Development (docker-compose handles config)
docker-compose up

# Production (default)
./build.sh

# Custom config
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --config _config.yml,_config_custom.yml"
```

---

## Core Configuration

### Site Settings

```yaml
# _config.yml
title: Feeling Responsive           # Site title
url: https://example.com            # Base URL
baseurl: ""                         # Subdirectory (e.g., "/blog")
language: "en"                      # Site language
timezone: "UTC"                     # Timezone
description: "Site description"     # Meta description
```

---

### Build Settings

```yaml
# Source and destination
source: .                           # Source directory
destination: ./_site                # Output directory

# Collections directory
collections_dir: .                  # Default: root

# Include/exclude files
include:
  - .htaccess
  - _pages

exclude:
  - "*.sublime-project"
  - "*.sublime-workspace"
  - .gitignore
  - Gemfile
  - node_modules

keep_files:
  - .git
  - .svn

encoding: "utf-8"                   # File encoding
markdown: kramdown                  # Markdown processor
highlighter: rouge                  # Syntax highlighter
lsi: false                          # Related posts (slow)
```

---

### Markdown Configuration (Kramdown)

```yaml
markdown: kramdown
kramdown:
  input: GFM                        # GitHub Flavored Markdown
  auto_ids: true                    # Auto-generate IDs
  footnote_nr: 1                    # Footnote numbering
  entity_output: as_char            # Entity output
  toc_levels: 1..6                  # TOC levels
  enable_coderay: false             # Use Rouge instead
  
  # Syntax highlighting
  syntax_highlighter: rouge
  syntax_highlighter_opts:
    default_lang: html
    css_class: highlight
    span:
      line_numbers: false
    block:
      line_numbers: true
      start_line: 1
```

---

### Sass Configuration

```yaml
# Production (_config.yml)
sass:
  sass_dir: _sass
  style: :compressed                # Minified output

# Development (_config_dev.yml)
sass:
  style: :expanded                  # Readable output
  line_numbers: true                # Show line numbers
```

---

### Pagination

```yaml
# Enable pagination
paginate: 5                         # Posts per page
paginate_path: "/blog/page:num/"    # URL pattern
```

**Usage:**
```liquid
{% for post in paginator.posts %}
  {{ post.title }}
{% endfor %}

{% if paginator.previous_page %}
  <a href="{{ paginator.previous_page_path }}">Previous</a>
{% endif %}
```

---

## Plugins

### Plugin Configuration

```yaml
# Jekyll 3.2+
plugins:
  - jekyll-paginate
  - jekyll-gist
  - jekyll-asciidoc
```

**Note:** Plugins are installed via Gemfile and built into the Docker container.

### Plugin Settings

```yaml
# jekyll-gist
gist:
  noscript: false

# jekyll-asciidoc
asciidoctor:
  base_dir: :docdir
  safe: unsafe
  attributes:
    - icons=font
    - source-highlighter=coderay
```

---

## Theme-Specific Configuration

### Social Media & Verification

```yaml
# Social media profiles
twitter: username                   # Twitter handle
facebook: username                  # Facebook page
google_plus: username               # Google+ profile
linkedin: username                  # LinkedIn profile
github: username                    # GitHub username

# Webmaster tools verification
google_verification: verification_code
bing_verification: verification_code
yandex_verification: verification_code
```

---

### Comments (Disqus)

```yaml
disqus_shortname: your-shortname    # Disqus site shortname
```

**Usage in posts:**
```yaml
---
layout: post
comments: true
---
```

---

### Live Chat (Tawk.to)

```yaml
tawkto_embed_uri: "//embed.tawk.to/YOUR_ID/default"
```

**Usage in pages:**
```yaml
---
layout: page
tawkto: true
---
```

---

### Analytics (Google Analytics)

```yaml
google_analytics: UA-XXXXX-Y        # Tracking ID
```

---

### Content Improvement

```yaml
# GitHub edit link
improve_content: https://github.com/username/repo/edit/branch/
```

**Usage:**
```liquid
{% include _improve_content.html %}
```

---

### Navigation Data

```yaml
# Data files (in _data/)
# navigation.yml - Site navigation
# services.yml - Footer services
# network.yml - Footer network links
# socialmedia.yml - Social profiles
# authors.yml - Author information
# language.yml - UI translations
```

---

## Front Matter Defaults

Avoid repetition by setting defaults:

```yaml
defaults:
  # All posts
  - scope:
      path: ""
      type: posts
    values:
      layout: page
      show_meta: true
      sidebar: right
      
  # Design category posts
  - scope:
      path: "_posts/design/"
      type: posts
    values:
      header:
        image_fullwidth: header.jpg
        
  # All pages
  - scope:
      path: "pages/"
      type: pages
    values:
      show_meta: false
      breadcrumb: true
      
  # Drafts
  - scope:
      path: "_drafts/"
    values:
      published: false
```

### Scope Matching

| Scope Key | Description |
|-----------|-------------|
| `path` | File path pattern |
| `type` | Content type (posts, pages, collections) |

---

## Collections Configuration

```yaml
collections:
  tutorials:
    output: true
    sort_by: lesson
    order:
      - introduction.md
      - basics.md
      - advanced.md
      
  team:
    output: true
    
  docs:
    output: true
    permalink: /documentation/:name/
```

---

## Permalink Configuration

### Global Permalink Style

```yaml
# Preset styles
permalink: pretty           # /foo/bar/
permalink: html             # /foo/bar.html
permalink: date             # /year/month/day/title.html
permalink: none             # /title
permalink: ordinal          # /:categories/:title:output_ext
```

### Custom Permalink Pattern

```yaml
permalink: /:categories/:year/:month/:title:output_ext
```

### Available Placeholders

| Placeholder | Example |
|-------------|---------|
| `:categories` | tech/programming |
| `:year` | 2024 |
| `:month` | 01 |
| `:day` | 15 |
| `:title` | my-post |
| `:name` | my-post (same as title) |
| `:output_ext` | .html |

---

## Environment Variables

### Jekyll Environment

```bash
# Set environment
JEKYLL_ENV=production jekyll build
JEKYLL_ENV=development jekyll serve
```

**Usage in templates:**
```liquid
{% if jekyll.environment == "production" %}
  <!-- Analytics code -->
{% endif %}
```

---

## Configuration Reference

### Complete Example

```yaml
# _config.yml
# Site Settings
title: Feeling Responsive
url: https://feeling-responsive.example.com
baseurl: ""
language: en
timezone: UTC
description: A responsive Jekyll theme

# Build Settings
source: .
destination: ./_site
markdown: kramdown
highlighter: rouge
encoding: utf-8

# Markdown
kramdown:
  input: GFM
  auto_ids: true
  toc_levels: 1..6
  syntax_highlighter: rouge

# Sass
sass:
  sass_dir: _sass
  style: :compressed

# Pagination
paginate: 5
paginate_path: "/blog/page:num/"

# Plugins
plugins:
  - jekyll-paginate
  - jekyll-gist
  - jekyll-asciidoc

# Theme Settings
twitter: username
facebook: username
github: username
disqus_shortname: shortname
google_analytics: UA-XXXXX-Y
improve_content: https://github.com/user/repo/edit/main/

# Collections
collections:
  tutorials:
    output: true

# Defaults
defaults:
  - scope:
      path: ""
      type: posts
    values:
      layout: page
      show_meta: true
```

---

## Development Configuration

### _config_dev.yml

```yaml
# Development overrides
url: http://localhost:4000

sass:
  style: :expanded
  line_numbers: true

# Disable analytics in development
google_analytics:

# Verbose output
verbose: true
```

---

## Best Practices

### 1. Separate Environment Configs

```yaml
# _config.yml - Production
url: https://example.com
sass:
  style: :compressed

# _config_dev.yml - Development
url: http://localhost:4000
sass:
  style: :expanded
```

### 2. Use Defaults

Set common values in `defaults` to avoid repetition.

### 3. Document Custom Settings

Keep comments explaining non-obvious configuration.

### 4. Version Control Configs

Track all config files in git (except secrets).

### 5. Use Environment Variables for Secrets

```bash
# Don't commit API keys
export DISQUS_SHORTNAME="my-shortname"
```

```liquid
{% if site.disqus_shortname %}
  <!-- Disqus code -->
{% endif %}
```

---

## Troubleshooting

### Issue: Config Changes Not Applied

**Cause:** Jekyll caches config

**Solution:** Restart `jekyll serve`

### Issue: Plugin Not Loading

**Cause:** Not in `plugins` list or not installed

**Solution:** Add to `plugins:` and run `bundle install`

### Issue: Pagination Not Working

**Cause:** Missing `jekyll-paginate` plugin

**Solution:** Add gem and configure `paginate`

---

## Related Documents

- **Data Model:** [`data-model.md`](data-model.md)
- **Front Matter:** `../02-jekyll-fundamentals/front-matter.md`
- **Development:** `../04-development-workflow/`
