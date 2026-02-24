# Creating Pages

## Overview

Static pages in Feeling Responsive are Markdown or HTML files with front matter, stored in the `pages/` directory or root.

---

## Page Structure

### Basic Page

```markdown
---
layout: page
title: Page Title
---

Page content goes here...
```

### Full Front Matter

```yaml
---
layout: page
title: Page Title
permalink: /custom-url/
description: Meta description
image:
  title: header.jpg
show_meta: false
breadcrumb: true
sidebar: right
---
```

---

## Page Layouts

### Standard Page

**Layout:** `page`

**Features:**
- Sidebar support (left/right)
- Metadata display
- Breadcrumbs
- Comments (optional)

```yaml
---
layout: page
title: About Us
---
```

### Full-Width Page

**Layout:** `page-fullwidth`

**Features:**
- No sidebar
- Full-width content
- Minimal structure

```yaml
---
layout: page-fullwidth
title: Landing Page
---
```

### Homepage

**Layout:** `frontpage`

**Features:**
- Widget areas
- Call-to-action section
- Feature image

```yaml
---
layout: frontpage
title: Welcome
widget1:
  title: Widget 1
  url: /link/
  image: widget.jpg
  text: Description
---
```

---

## Creating Pages

### Step 1: Create File

**Location:** `pages/` directory

```bash
touch pages/about.md
```

### Step 2: Add Front Matter

```yaml
---
layout: page
title: About Us
permalink: /about/
---
```

### Step 3: Add Content

```markdown
---
layout: page
title: About Us
permalink: /about/
---

# About Our Company

We are a company that does things.

## Our Mission

To do things well.

## Our Team

Great people doing great work.
```

### Step 4: Build/Refresh

```bash
bundle exec jekyll serve
```

---

## Page Locations

### Root Level

```
index.md          → Homepage (/)
404.md            → 404 page (/404.html)
```

### Pages Directory

```
pages/
├── about.md          → /about/
├── contact.md        → /contact/
├── documentation.md  → /documentation/
└── team/
    └── index.md      → /team/
```

### Custom Permalinks

```yaml
---
permalink: /custom/path/
---
```

---

## Special Pages

### Homepage (index.md)

**Location:** `pages/pages-root-folder/index.md`

```yaml
---
layout: frontpage
title: Welcome
permalink: /
homepage: true
---
```

### 404 Error Page

**Location:** `pages/pages-root-folder/404.md`

```yaml
---
layout: page
title: Page Not Found
permalink: /404.html
sitemap: false
---

# 404 - Page Not Found

The page you're looking for doesn't exist.

[Go Home](/)
```

### Search Page

**Location:** `pages/search.md`

```yaml
---
layout: page
title: Search
permalink: /search/
---

{% include _google_search.html %}
```

### Redirect Page

**Location:** `pages/redirected_page.md`

```yaml
---
layout: redirect
redirect:
  to: /new-location/
---
```

---

## Content Features

### Including Components

```markdown
---
layout: page
title: Documentation
---

{% include alert info="Important information" %}

## Section 1

Content here...

{% include gallery %}

## Section 2

More content...
```

### Using Data Files

```markdown
---
layout: page
title: Team
---

# Our Team

{% for member in site.data.team %}
## {{ member.name }}

{{ member.bio }}
{% endfor %}
```

### Lists

```markdown
## Posts List

{% include list-posts entries=5 category="design" %}

## Collection List

{% include list-collection collection="tutorials" %}
```

---

## Page Metadata

### Description

```yaml
---
description: "Page description for SEO"
---
```

### Images

```yaml
---
image:
  title: page-header.jpg
  thumb: page-thumb.jpg
  caption: Photo credit
---
```

### SEO Settings

```yaml
---
noindex: true     # Don't index page
nofollow: true    # Don't follow links
---
```

---

## Navigation

### Add to Navigation

Edit `_data/navigation.yml`:

```yaml
- title: About
  url: /about/
  side: left
```

### Breadcrumbs

Automatic based on URL structure:

```
Home > Documentation > Getting Started
```

Control with:

```yaml
---
breadcrumb: true/false
---
```

---

## Draft Pages

### Create Draft

```markdown
---
layout: page
title: Draft Page
published: false
---

Draft content...
```

### Preview Drafts

```bash
bundle exec jekyll serve --unpublished
```

---

## Page Templates

### Simple Page

```yaml
---
layout: page
title: Simple Page
show_meta: false
---

Content only, no metadata.
```

### Page with Sidebar

```yaml
---
layout: page
title: Page with Sidebar
sidebar: right
---

Main content...
```

### Page with Table of Contents

```yaml
---
layout: page
title: Documentation
toc: true
---

Content with auto-generated TOC.
```

---

## Markdown Features

### Headers

```markdown
# H1 Header
## H2 Header
### H3 Header
```

### Links

```markdown
[Text](url)
[Text](url "Title")
```

### Images

```markdown
![Alt text](image.jpg)
![Alt text](image.jpg "Caption")
```

### Lists

```markdown
- Item 1
- Item 2
  - Subitem

1. First
2. Second
```

### Code

````markdown
Inline `code` here.

```python
def hello():
    print("Hello")
```
````

### Tables

```markdown
| Header | Header |
|--------|--------|
| Cell   | Cell   |
| Cell   | Cell   |
```

---

## HTML in Pages

Mix HTML with Markdown:

```markdown
---
layout: page
title: Custom Page
---

<div class="custom-container">
  <h2>Custom HTML Section</h2>
  <p>With custom styling.</p>
</div>

## Markdown Section

Regular markdown content...
```

---

## Best Practices

### 1. Use Descriptive Titles

```yaml
# Good
title: About Our Company

# Bad
title: About
```

### 2. Set Permalinks

```yaml
# Explicit permalink
permalink: /about/

# Not relying on auto-generation
```

### 3. Add Meta Descriptions

```yaml
---
description: "Learn about our company and team"
---
```

### 4. Use Appropriate Layout

- `page` - Standard pages
- `page-fullwidth` - Landing pages
- `frontpage` - Homepage

### 5. Organize in Subdirectories

```
pages/
├── about/
│   └── index.md
├── team/
│   └── index.md
└── history/
    └── index.md
```

---

## Troubleshooting

### Issue: Page Not Found

**Solutions:**

1. Check file has front matter
2. Verify permalink is correct
3. Check for build errors
4. Clear browser cache

### Issue: Layout Not Applied

**Solutions:**

1. Check layout name in front matter
2. Verify layout file exists
3. Check for YAML syntax errors

### Issue: Content Not Rendering

**Solutions:**

1. Check Markdown syntax
2. Verify Liquid tags are correct
3. Check for unclosed HTML tags

---

## Related Documents

- **Posts:** [`posts.md`](posts.md)
- **Front Matter:** [`front-matter-vars.md`](front-matter-vars.md)
- **Layouts:** `../03-architecture/layouts.md`
