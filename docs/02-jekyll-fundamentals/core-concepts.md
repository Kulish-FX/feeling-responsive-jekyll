# Jekyll Core Concepts

## What is Jekyll?

Jekyll is a **static site generator** that transforms plain text (Markdown, HTML, etc.) into complete, static websites. It's written in Ruby and powers GitHub Pages.

---

## How Jekyll Works

### Build Process

```
┌─────────────────┐
│  Source Files   │
│  (Markdown,     │
│   HTML, YAML)   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│    Jekyll       │
│   Processor     │
│                 │
│  ┌───────────┐  │
│  │   Liquid  │  │
│  │ Templates │  │
│  └───────────┘  │
│  ┌───────────┐  │
│  │  Markdown │  │
│  │ Converter │  │
│  └───────────┘  │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Static HTML    │
│  (_site/)       │
└─────────────────┘
```

### Key Steps

1. **Read Configuration** - Load `_config.yml`
2. **Load Data** - Process `_data/` files
3. **Process Content** - Convert Markdown, apply layouts
4. **Generate Output** - Write static files to `_site/`

---

## Directory Structure

### Special Directories

| Directory | Purpose | Output |
|-----------|---------|--------|
| `_posts/` | Blog posts | Individual pages |
| `_drafts/` | Unpublished posts | With `--drafts` flag |
| `_includes/` | Reusable snippets | When included |
| `_layouts/` | Templates | Not directly output |
| `_data/` | Structured data | `site.data` object |
| `_sass/` | Sass partials | Compiled CSS |
| `_site/` | Generated output | Deploy this |

### Regular Directories

Any other directory (e.g., `pages/`, `blog/`) is copied verbatim to `_site/`.

---

## Content Processing

### Files with Front Matter

Files starting with YAML front matter (`---`) are processed:

```markdown
---
layout: page
title: My Page
---

# Content here
```

**Processing:**
1. Parse front matter
2. Apply layout
3. Convert Markdown
4. Write to `_site/`

### Files without Front Matter

Static files are copied as-is:
- Images
- CSS (non-Sass)
- JavaScript
- PDFs

---

## Front Matter

### Definition

YAML block at the start of a file that configures how Jekyll processes it.

### Basic Example

```yaml
---
layout: post
title: My Blog Post
date: 2024-01-15 10:00:00 +0000
categories: tech
tags: [jekyll, static]
---
```

### Common Variables

| Variable | Purpose |
|----------|---------|
| `layout` | Template to use |
| `title` | Page/post title |
| `date` | Publication date |
| `categories` | Post categories |
| `tags` | Post tags |
| `permalink` | Custom URL |

**Full Reference:** [`front-matter.md`](front-matter.md)

---

## Templating with Liquid

### Syntax

| Type | Syntax | Example |
|------|--------|---------|
| **Output** | `{{ }}` | `{{ page.title }}` |
| **Tags** | `{% %}` | `{% if condition %}` |
| **Comments** | `{# #}` | `{# comment #}` |

### Objects

| Object | Purpose |
|--------|---------|
| `site` | Site-wide data |
| `page` | Current page data |
| `post` | Current post data |
| `content` | Rendered content |

### Filters

```liquid
{{ page.title | upcase }}
{{ post.content | truncate: 100 }}
{{ site.posts | where: "category", "tech" }}
```

### Tags

```liquid
{% for post in site.posts %}
  <h2>{{ post.title }}</h2>
{% endfor %}

{% include footer.html %}

{% if page.draft %}
  <p>Draft</p>
{% endif %}
```

**Full Reference:** [`liquid.md`](liquid.md)

---

## Data Files

### Purpose

Store structured data separately from content.

### Location

`_data/` directory

### Formats

- YAML (`.yml`, `.yaml`)
- JSON (`.json`)
- CSV (`.csv`)
- TSV (`.tsv`)

### Access

```liquid
{% for member in site.data.members %}
  {{ member.name }}
{% endfor %}
```

**Full Reference:** [`data-files.md`](data-files.md)

---

## Collections

### Purpose

Group related content beyond posts.

### Definition

```yaml
# _config.yml
collections:
  tutorials:
    output: true
```

### Directory

`_tutorials/` (underscore prefix)

### Access

```liquid
{% for tutorial in site.tutorials %}
  {{ tutorial.title }}
{% endfor %}
```

**Full Reference:** [`collections.md`](collections.md)

---

## Permalinks

### Default Structure

Posts: `/:categories/:year/:month/:day/:title:output_ext`

### Custom Permalinks

**In front matter:**
```yaml
---
permalink: /custom-url/
---
```

**In configuration:**
```yaml
permalink: pretty  # /foo/bar/
permalink: none    # /foo/bar.html
permalink: date    # /2024/01/15/foo.html
```

---

## Variables

### Global Variables

| Variable | Description |
|----------|-------------|
| `site.title` | Site title from config |
| `site.posts` | All blog posts |
| `site.pages` | All pages |
| `site.data` | All data files |
| `site.collections` | All collections |

### Page Variables

| Variable | Description |
|----------|-------------|
| `page.title` | Page title |
| `page.content` | Rendered content |
| `page.url` | Page URL |
| `page.path` | Source file path |

### Post Variables

| Variable | Description |
|----------|-------------|
| `post.title` | Post title |
| `post.date` | Post date |
| `post.categories` | Post categories |
| `post.tags` | Post tags |
| `post.next` | Next post |
| `post.previous` | Previous post |

---

## Plugins

### Types

1. **Gems** - Installed via Bundler
2. **Local** - In `_plugins/` directory
3. **Inline** - In `_config.yml`

### Official Plugins

| Plugin | Purpose |
|--------|---------|
| `jekyll-paginate` | Pagination |
| `jekyll-gist` | GitHub Gists |
| `jekyll-feed` | RSS/Atom feed |
| `jekyll-sitemap` | Sitemap generation |

### Installation

```ruby
# Gemfile
gem 'jekyll-paginate'
```

```yaml
# _config.yml
plugins:
  - jekyll-paginate
```

---

## Build Commands

### Development

```bash
# Start development server
jekyll serve

# With drafts
jekyll serve --drafts

# With future posts
jekyll serve --future

# Incremental rebuild
jekyll serve --incremental
```

### Production

```bash
# Build static site
jekyll build

# Build with drafts
jekyll build --drafts

# Build with future posts
jekyll build --future
```

### Configuration

```bash
# Use specific config
jekyll serve --config _config.yml,_config_dev.yml

# Set destination
jekyll build --destination ./output
```

---

## Environments

### Development

```yaml
# _config_dev.yml
url: http://localhost:4000
sass:
  style: :expanded
  line_numbers: true
```

### Production

```yaml
# _config.yml
url: https://example.com
sass:
  style: :compressed
```

### Usage

```bash
# Development
jekyll serve --config _config.yml,_config_dev.yml

# Production
jekyll build
```

---

## Best Practices

### Content Organization

1. **Use categories** for broad topics
2. **Use tags** for specific keywords
3. **Organize posts** in category subdirectories
4. **Use drafts** for work-in-progress

### Performance

1. **Enable incremental builds** for development
2. **Compress assets** for production
3. **Minimize plugins** to reduce build time
4. **Use collections** for related content

### Maintenance

1. **Version control** all source files
2. **Exclude `_site/`** from git
3. **Document custom variables** in front matter
4. **Test with drafts** before publishing

---

## Common Patterns

### List Recent Posts

```liquid
{% for post in site.posts limit: 5 %}
  <h2>{{ post.title }}</h2>
  <time>{{ post.date | date: "%B %d, %Y" }}</time>
{% endfor %}
```

### Filter by Category

```liquid
{% for post in site.categories.design %}
  {{ post.title }}
{% endfor %}
```

### Include with Parameters

```liquid
{% include alert warning="Important message" %}
```

### Conditional Content

```liquid
{% if page.sidebar %}
  {% include sidebar.html %}
{% endif %}
```

---

## Related Documents

- **Front Matter:** [`front-matter.md`](front-matter.md)
- **Liquid:** [`liquid.md`](liquid.md)
- **Data Files:** [`data-files.md`](data-files.md)
- **Collections:** [`collections.md`](collections.md)
- **Configuration:** `../03-architecture/configuration.md`

---

## External Resources

- [Jekyll Documentation](https://jekyllrb.com/docs/)
- [Liquid Documentation](https://shopify.github.io/liquid/)
- [GitHub Pages](https://pages.github.com/)
