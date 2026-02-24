# Blog Features

## Overview

Feeling Responsive includes a full-featured blogging system with pagination, categories, tags, archives, and navigation.

---

## Configuration

### Blog Settings

**File:** `_config.yml`

```yaml
# Pagination
paginate: 5                        # Posts per page
paginate_path: "/blog/page:num/"   # URL pattern

# Blog location
collections:
  posts:
    output: true
    permalink: /:categories/:year/:month/:day/:title:output_ext
```

---

## Blog Layout

### Layout File

**Location:** `_layouts/blog.html`

**Extends:** `default.html`

**Features:**
- Post listing
- Excerpt display
- Pagination controls
- Category filtering

### Structure

```liquid
---
layout: default
---
<h1>{{ page.title }}</h1>

{% for post in paginator.posts %}
  <article>
    <h2><a href="{{ post.url }}">{{ post.title }}</a></h2>
    
    {% include _meta_information.html %}
    
    <div class="teaser">
      {{ post.excerpt }}
    </div>
    
    <a href="{{ post.url }}" class="button">
      {{ site.data.language.read_more }}
    </a>
  </article>
{% endfor %}

{% include _pagination.html %}
```

---

## Pagination

### Configuration

```yaml
# _config.yml
paginate: 5
paginate_path: "/blog/page:num/"
```

### Output Structure

```
blog/
├── index.html          # Page 1
├── page2/
│   └── index.html      # Page 2
├── page3/
│   └── index.html      # Page 3
```

### Pagination Controls

**Include:** `_includes/_pagination.html`

**Features:**
- Previous/Next buttons
- Page numbers
- First/Last links

**Appearance:**
```
← First  Previous  1  2  3  Next  Last →
```

### Usage in Templates

```liquid
{% for post in paginator.posts %}
  {{ post.title }}
{% endfor %}

{% if paginator.previous_page %}
  <a href="{{ paginator.previous_page_path }}">Previous</a>
{% endif %}

{% for page in (1..paginator.total_pages) %}
  {% if page == paginator.page %}
    <span class="current">{{ page }}</span>
  {% else %}
    <a href="{{ site.paginate_path | replace: ':num', page }}">
      {{ page }}
    </a>
  {% endif %}
{% endfor %}

{% if paginator.next_page %}
  <a href="{{ paginator.next_page_path }}">Next</a>
{% endif %}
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

### Front Matter

```yaml
---
layout: post
title: My Post
categories: design
# Or multiple
categories:
  - design
  - tutorials
---
```

### Access by Category

```liquid
{# All posts in category #}
{% for post in site.categories.design %}
  {{ post.title }}
{% endfor %}

{# Count posts in category #}
{{ site.categories.design.size }}
```

### Category Pages

Create category index pages:

```markdown
---
layout: blog
title: Design Posts
category: design
---
```

---

## Tags

### Front Matter

```yaml
---
layout: post
title: My Post
tags: jekyll tutorial
# Or as list
tags:
  - jekyll
  - tutorial
  - web
---
```

### Access by Tag

```liquid
{# All posts with tag #}
{% for post in site.tags.jekyll %}
  {{ post.title }}
{% endfor %}

{# Count posts with tag #}
{{ site.tags.jekyll.size }}
```

### Tag Cloud

```liquid
<div class="tag-cloud">
  {% for tag in site.tags %}
    {% assign tag_name = tag[0] %}
    {% assign posts = tag[1] %}
    <a href="/tags/{{ tag_name | slugify }}/" 
       class="tag-{{ posts.size }}">
      {{ tag_name }} ({{ posts.size }})
    </a>
  {% endfor %}
</div>
```

---

## Post Navigation

### Next/Previous Post

**Include:** `_includes/next-previous-post-in-category.html`

**Features:**
- Auto-detects current category
- Shows previous post in category
- Shows next post in category

### Usage

```liquid
{% include next-previous-post-in-category %}
```

### Output

```
← Previous Post Title    |    Next Post Title →
```

### Manual Navigation

```liquid
{# Previous post #}
{% if post.previous %}
  <a href="{{ post.previous.url }}">
    ← {{ post.previous.title }}
  </a>
{% endif %}

{# Next post #}
{% if post.next %}
  <a href="{{ post.next.url }}">
    {{ post.next.title }} →
  </a>
{% endif %}
```

---

## Blog Archive

### Layout

**File:** `blog/archive.html`

**Features:**
- Group posts by year
- Accordion-style display
- Post count per year

### Implementation

```liquid
---
layout: page
title: Blog Archive
---
{% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" %}

{% for year in posts_by_year %}
  <h2>{{ year.name }} ({{ year.items.size }})</h2>
  <ul>
    {% for post in year.items %}
      <li>
        <a href="{{ post.url }}">{{ post.title }}</a>
        <time>{{ post.date | date: "%B %d" }}</time>
      </li>
    {% endfor %}
  </ul>
{% endfor %}
```

---

## Post Metadata

### Include

**File:** `_includes/_meta_information.html`

**Displays:**
- Author
- Publication date
- Categories
- Tags
- Edit link

### Configuration

```yaml
---
show_meta: true  # Show/hide metadata
author: username # Author key from authors.yml
---
```

### Output

```
Written by John Doe on January 15, 2024
Categories: Design, Tutorial
Tags: jekyll, web
```

---

## Comments

### Disqus Integration

**Configuration:**
```yaml
# _config.yml
disqus_shortname: your-shortname
```

**Enable per post:**
```yaml
---
comments: true
---
```

**Include:**
```liquid
{% if page.comments %}
  {% include _comments.html %}
{% endif %}
```

### Disable Comments

```yaml
---
comments: false
---
```

---

## RSS/Atom Feeds

### Feed Files

| File | Location | Format |
|------|----------|--------|
| RSS | `feed.xml` | RSS 2.0 |
| Atom | `atom.xml` | Atom 1.0 |

### Configuration

```yaml
# _config.yml
title: Site Title
description: Site description
url: https://example.com
```

### Subscription Link

```liquid
<link rel="alternate" type="application/rss+xml" 
      title="{{ site.title }}" href="{{ '/feed.xml' | absolute_url }}">
```

---

## Blog Index Page

### Configuration

**File:** `blog/index.html`

```liquid
---
layout: blog
title: Blog
---
```

### Custom Content

```liquid
---
layout: blog
title: Blog
---
<p>Welcome to our blog!</p>
```

---

## Post Excerpt

### Automatic Excerpt

First paragraph before `<!--more-->`:

```markdown
This is the excerpt that will appear on the blog index.

<!--more-->

This is the rest of the post content.
```

### Manual Excerpt

```yaml
---
excerpt: "Custom excerpt text"
---
```

### Usage

```liquid
{{ post.excerpt }}
```

---

## Featured Posts

### Front Matter Flag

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

## Related Posts

### Basic Implementation

```liquid
<h3>Related Posts</h3>
<ul>
  {% for post in site.related_posts limit: 3 %}
    <li>
      <a href="{{ post.url }}">{{ post.title }}</a>
    </li>
  {% endfor %}
</ul>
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

## Best Practices

### 1. Consistent Posting

Maintain regular posting schedule.

### 2. Use Categories Wisely

Limit to 3-5 main categories.

### 3. Tag Liberally

Add relevant tags for discoverability.

### 4. Write Good Excerpts

First paragraph should hook readers.

### 5. Add Images

Include title images for visual appeal.

### 6. Enable Comments

Encourage reader engagement.

### 7. Share on Social

Add social sharing buttons.

---

## Troubleshooting

### Issue: Pagination Not Working

**Solutions:**

1. Check `jekyll-paginate` plugin installed
2. Verify `paginate` setting in config
3. Use `paginator.posts` not `site.posts`

### Issue: Categories Not Grouping

**Solutions:**

1. Check category name spelling
2. Use consistent naming (lowercase)
3. Verify posts in correct subdirectory

### Issue: Related Posts Empty

**Solutions:**

1. Enable `lsi` in config (slow)
2. Use manual category-based related posts
3. Add more posts for better matching

---

## Related Documents

- **Posts:** `../07-content-management/posts.md`
- **Components:** `./content-blocks.md`
- **Front Matter:** `../07-content-management/front-matter-vars.md`
