# Front Matter Reference

## What is Front Matter?

Front matter is a **YAML block** at the beginning of a file that tells Jekyll how to process it. It must be:

- The **first thing** in the file
- Enclosed between **triple-dashed lines** (`---`)
- Valid **YAML syntax**

### Basic Structure

```yaml
---
layout: post
title: My Blog Post
---

Content starts here...
```

---

## Standard Jekyll Variables

### Global Variables

| Variable | Type | Description |
|----------|------|-------------|
| `layout` | String | Layout template to use (without `.html`) |
| `permalink` | String | Custom URL for the page |
| `published` | Boolean | Set `false` to hide from output |

### Layout Options

```yaml
# Use a specific layout
layout: post

# No layout
layout: null

# Skip layout (v3.5.0+)
layout: none
```

### Permalink Examples

```yaml
# Custom URL
permalink: /custom-path/

# Override date structure
permalink: /blog/my-post/

# With variables
permalink: /{{ page.category }}/{{ page.title }}/
```

---

## Post-Specific Variables

| Variable | Type | Description |
|----------|------|-------------|
| `date` | DateTime | Override date from filename |
| `categories` | List/String | Post categories |
| `tags` | List/String | Post tags |

### Date Format

```yaml
# Full format with timezone
date: 2024-01-15 14:30:00 +0800

# Minimal format
date: 2024-01-15
```

### Categories

```yaml
# Space-separated string
categories: tech programming

# YAML list
categories:
  - tech
  - programming

# Nested categories
categories:
  - tech
  - jekyll
```

### Tags

```yaml
# Space-separated string
tags: jekyll static-site

# YAML list
tags:
  - jekyll
  - static-site
  - ruby
```

---

## Feeling Responsive Theme Variables

### Image Configuration

```yaml
image:
  title: image.jpg              # Main title image
  thumb: thumb.jpg              # Thumbnail (150x150)
  homepage: feature.jpg         # Homepage feature image
  caption: "Image credit"       # Caption text
  caption_url: https://...      # Caption link
```

### Header Configuration

```yaml
# Full-width image header
header:
  image_fullwidth: header.jpg

# Image with pattern
header:
  image_fullwidth: header.jpg
  pattern: pattern.png

# Image with color overlay
header:
  image_fullwidth: header.jpg
  background-color: "#334D5C"

# Text header
header:
  title: "Welcome Text"

# Logo only
header:
  image: logo.png
```

### Display Options

```yaml
# Show/hide metadata
show_meta: true/false

# Show breadcrumbs
breadcrumb: true/false

# Enable comments
comments: true/false

# Sidebar configuration
sidebar: left/right/none
```

### Homepage Widgets

```yaml
# Widget configuration (frontpage layout)
widget1:
  title: Widget Title
  url: /link/
  image: widget.jpg
  text: Description
  video: <embed code>

widget2:
  title: Widget 2
  # ... same structure
```

### Call-to-Action

```yaml
callforaction:
  url: https://example.com
  text: Button Text
  style: alert/success/secondary
```

### Video Configuration

```yaml
video:
  embedURL: https://youtube.com/embed/VIDEO_ID
  contentURL: https://youtube.com/watch?v=VIDEO_ID
  thumbnailUrl: http://img.youtube.com/vi/VIDEO_ID/hqdefault.jpg
```

### Gallery Configuration

```yaml
gallery:
  - image_url: image1.jpg
    caption: Caption 1
  - image_url: image2.jpg
    caption: Caption 2
```

### Special Flags

```yaml
# Prevent search indexing
noindex: true

# Skip navigation/footer
skip_boilerplate: true

# Mark as homepage
homepage: true

# Enable Tawk.to chat
tawkto: true

# Enable MediaElement.js
mediaplayer: true
```

---

## Custom Variables

You can define **any custom variable** and access it via Liquid:

```yaml
---
author: John Doe
food: Pizza
custom_data:
  key: value
---

<h1>{{ page.title }}</h1>
<p>By {{ page.author }}</p>
<p>Favorite: {{ page.food }}</p>
<p>Custom: {{ page.custom_data.key }}</p>
```

---

## Front Matter Defaults

Avoid repetition by setting defaults in `_config.yml`:

```yaml
defaults:
  - scope:
      path: ""              # Empty string = all files
      type: "posts"         # posts, pages, or collection name
    values:
      layout: "post"
      author: "John Doe"
      
  - scope:
      path: "pages/"
      type: "pages"
    values:
      layout: "page"
      show_meta: false
      
  - scope:
      path: "_drafts/"
    values:
      published: false
```

### Scope Matching

| Scope | Matches |
|-------|---------|
| `path: ""` | All files |
| `path: "pages/"` | Files in pages/ |
| `type: "posts"` | All posts |
| `type: "pages"` | All pages |
| `type: "tutorials"` | Custom collection |

---

## Empty Front Matter

For files that need Liquid processing but no variables:

```yaml
---
---
```

**Use cases:**
- CSS files with Liquid variables
- RSS/Atom feeds
- Sitemap files

---

## Draft Posts

### Without Front Matter

Drafts don't require front matter but can have it:

```yaml
---
layout: post
title: Draft Post
---
```

### Preview Drafts

```bash
jekyll serve --drafts
```

### Unpublished Posts

```yaml
---
published: false
---
```

Preview with:
```bash
jekyll serve --unpublished
```

---

## Best Practices

### 1. UTF-8 Encoding

**Always use UTF-8 without BOM.** Windows editors may add BOM which breaks Jekyll.

### 2. Consistent Formatting

```yaml
# Good - consistent indentation
---
layout: post
title: My Post
categories:
  - tech
  - programming
---

# Bad - inconsistent
---
layout: post
title: My Post
categories: [tech,programming]
---
```

### 3. Use Defaults

Set common values in `_config.yml` to avoid repetition.

### 4. Document Custom Variables

Keep a reference of custom variables used in your project.

### 5. Validate YAML

Use a YAML linter to catch syntax errors:

```bash
# Online: yamllint.com
# Or use Ruby
ruby -ryaml -e "puts YAML.load_file('file.md')"
```

---

## Common Issues

### Issue: Front Matter Not Recognized

**Cause:** BOM characters or whitespace before `---`

**Solution:** Ensure `---` is the very first characters in the file.

### Issue: Invalid YAML

**Cause:** Incorrect indentation or syntax

**Solution:** Validate YAML syntax

### Issue: Date Not Recognized

**Cause:** Wrong date format

**Solution:** Use `YYYY-MM-DD HH:MM:SS +/-TTTT` format

### Issue: Layout Not Found

**Cause:** Typo in layout name or missing file

**Solution:** Check layout name matches file in `_layouts/`

---

## Quick Reference

### Minimal Post

```yaml
---
layout: post
title: My Post
---
```

### Full Post Example

```yaml
---
layout: post
title: Complete Post Example
date: 2024-01-15 10:00:00 +0000
categories: tech programming
tags:
  - jekyll
  - static-site
image:
  title: header.jpg
  thumb: thumb.jpg
  caption: Photo by John
show_meta: true
breadcrumb: true
comments: true
sidebar: right
---
```

### Page Example

```yaml
---
layout: page
title: About Us
permalink: /about/
show_meta: false
breadcrumb: true
---
```

---

## Related Documents

- **Core Concepts:** [`core-concepts.md`](core-concepts.md)
- **Liquid:** [`liquid.md`](liquid.md)
- **Theme Variables:** `../07-content-management/front-matter-vars.md`
- **Configuration:** `../03-architecture/configuration.md`
