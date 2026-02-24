# Creating Posts

## Overview

Blog posts are the core content type in Feeling Responsive, stored in `_posts/` with date-based filenames.

---

## Post Structure

### Filename Format

```
YEAR-MONTH-DAY-title.MARKUP
```

**Example:**
```
2024-01-15-my-first-post.md
```

### Basic Post

```markdown
---
layout: post
title: My First Post
---

Post content goes here...
```

---

## Creating Posts

### Step 1: Create File

**Location:** `_posts/` directory (or category subdirectory)

```bash
# Root level
touch _posts/2024-01-15-my-post.md

# Category subdirectory
mkdir -p _posts/design
touch _posts/design/2024-01-15-my-post.md
```

### Step 2: Add Front Matter

```yaml
---
layout: post
title: My Blog Post
date: 2024-01-15 10:00:00 +0000
categories: design
tags: [jekyll, tutorial]
image:
  title: header.jpg
---
```

### Step 3: Add Content

```markdown
---
layout: post
title: My Blog Post
---

# Introduction

Welcome to my post.

## Section 1

Content here...

## Section 2

More content...

## Conclusion

Thanks for reading!
```

---

## Front Matter Variables

### Required

| Variable | Description |
|----------|-------------|
| `layout` | Usually `post` |
| `title` | Post title |

### Date

```yaml
# Override filename date
date: 2024-01-15 14:30:00 +0000
```

### Categories

```yaml
# Single category
categories: design

# Multiple categories
categories:
  - design
  - tutorial
```

### Tags

```yaml
# Space-separated
tags: jekyll tutorial web

# List format
tags:
  - jekyll
  - tutorial
  - web
```

### Images

```yaml
image:
  title: header.jpg           # Title image
  thumb: thumb.jpg            # Thumbnail
  homepage: feature.jpg       # Homepage feature
  caption: Photo credit       # Caption
  caption_url: https://...    # Caption link
```

### Header

```yaml
header:
  image_fullwidth: header.jpg
  pattern: pattern.png
  background-color: "#334D5C"
```

### Display Options

```yaml
show_meta: true/false     # Show metadata
breadcrumb: true/false    # Show breadcrumbs
comments: true/false      # Enable comments
sidebar: left/right/none  # Sidebar position
```

---

## Categories

### Organization

Posts can be organized in category subdirectories:

```
_posts/
├── design/
│   ├── 2024-01-15-post-1.md
│   └── 2024-01-16-post-2.md
├── development/
│   └── 2024-01-17-post-3.md
└── tutorials/
    └── 2024-01-18-post-4.md
```

### Front Matter Categories

```yaml
---
categories: design
---
```

### Multiple Categories

```yaml
---
categories:
  - design
  - tutorials
---
```

### Access by Category

```liquid
{% for post in site.categories.design %}
  {{ post.title }}
{% endfor %}
```

---

## Tags

### Adding Tags

```yaml
---
tags: jekyll tutorial
---
```

### Multiple Tags

```yaml
---
tags:
  - jekyll
  - tutorial
  - web-development
---
```

### Access by Tag

```liquid
{% for post in site.tags.jekyll %}
  {{ post.title }}
{% endfor %}
```

---

## Post Content

### Excerpt

Automatic excerpt (first paragraph before `<!--more-->`):

```markdown
This is the excerpt that will appear on blog listings.

<!--more-->

This is the rest of the post content.
```

### Manual Excerpt

```yaml
---
excerpt: "Custom excerpt text"
---
```

### Using Includes

```markdown
{% include alert info="Important note" %}

{% include gallery %}

{% include list-posts entries=3 %}
```

### Code Blocks

````markdown
```python
def hello():
    print("Hello, World!")
```
````

### Images

```markdown
![Alt text](/images/image.jpg)
![Alt text](/images/image.jpg "Caption")
```

---

## Post Metadata

### Display

```liquid
{% include _meta_information.html %}
```

### Shows

- Author (from `authors.yml`)
- Publication date
- Categories
- Tags
- Edit link (if configured)

### Control

```yaml
---
show_meta: true/false
---
```

---

## Comments

### Enable Comments

```yaml
---
comments: true
---
```

### Configuration

```yaml
# _config.yml
disqus_shortname: your-shortname
```

### Include

```liquid
{% if page.comments %}
  {% include _comments.html %}
{% endif %}
```

---

## Post Navigation

### Next/Previous

```liquid
{% include next-previous-post-in-category %}
```

Shows navigation to adjacent posts in same category.

### Manual Navigation

```liquid
{% if post.previous %}
  <a href="{{ post.previous.url }}">
    ← {{ post.previous.title }}
  </a>
{% endif %}

{% if post.next %}
  <a href="{{ post.next.url }}">
    {{ post.next.title }} →
  </a>
{% endif %}
```

---

## Draft Posts

### Create Draft

**Location:** `_drafts/`

```markdown
---
layout: post
title: Draft Post
---

Draft content...
```

### Preview Drafts

```bash
bundle exec jekyll serve --drafts
```

### Publish Draft

1. Move file to `_posts/`
2. Rename with date: `YYYY-MM-DD-title.md`
3. Refresh browser

---

## Scheduled Posts

### Future Date

```yaml
---
date: 2025-01-01 10:00:00 +0000
---
```

### Preview Future Posts

```bash
bundle exec jekyll serve --future
```

---

## Featured Posts

### Mark as Featured

```yaml
---
featured: true
---
```

### Display Featured

```liquid
{% for post in site.posts %}
  {% if post.featured %}
    <article class="featured">
      {{ post.title }}
    </article>
  {% endif %}
{% endfor %}
```

---

## Post Templates

### Standard Post

```yaml
---
layout: post
title: Standard Post
categories: design
tags: [tutorial]
show_meta: true
comments: true
---
```

### Post with Image

```yaml
---
layout: post
title: Post with Image
image:
  title: header.jpg
  thumb: thumb.jpg
header:
  image_fullwidth: header.jpg
---
```

### Post without Metadata

```yaml
---
layout: post
title: Minimal Post
show_meta: false
---
```

### Post with Sidebar

```yaml
---
layout: post
title: Post with Sidebar
sidebar: right
---
```

---

## Related Posts

### Automatic

```liquid
{% for post in site.related_posts limit: 3 %}
  <a href="{{ post.url }}">{{ post.title }}</a>
{% endfor %}
```

### By Category

```liquid
{% assign related = site.categories[page.categories.first] 
                    | where_exp: "post", "post.url != page.url" 
                    | limit: 3 %}

{% for post in related %}
  <a href="{{ post.url }}">{{ post.title }}</a>
{% endfor %}
```

---

## RSS/Atom Feed

Posts automatically appear in:

- `/feed.xml` (RSS 2.0)
- `/atom.xml` (Atom 1.0)

### Subscription Link

```html
<link rel="alternate" type="application/rss+xml" 
      title="Site Title" href="/feed.xml">
```

---

## Best Practices

### 1. Consistent Naming

```
# Good
2024-01-15-getting-started-with-jekyll.md

# Bad
2024-01-15-My-Post.md
```

### 2. Use Categories

Organize posts logically:

```
_posts/
├── tutorials/
├── news/
└── updates/
```

### 3. Add Title Images

```yaml
---
image:
  title: post-header.jpg
---
```

### 4. Write Good Excerpts

First paragraph should hook readers.

### 5. Tag Appropriately

Add relevant tags for discoverability.

### 6. Enable Comments

Encourage reader engagement.

---

## Troubleshooting

### Issue: Post Not Showing

**Solutions:**

1. Check date is not in future
2. Verify front matter syntax
3. Check for build errors
4. Clear browser cache

### Issue: Wrong Date

**Solutions:**

1. Check filename format
2. Verify `date:` in front matter
3. Use full date format with timezone

### Issue: Categories Not Working

**Solutions:**

1. Check category name spelling
2. Use consistent naming (lowercase)
3. Verify subdirectory matches category

---

## Related Documents

- **Pages:** [`pages.md`](pages.md)
- **Front Matter:** [`front-matter-vars.md`](front-matter-vars.md)
- **Blog:** `../05-components/blog.md`
