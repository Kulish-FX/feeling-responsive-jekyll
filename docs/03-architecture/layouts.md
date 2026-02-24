# Layout System

## Overview

Layouts are templates that wrap around your content. They define the structure of your pages and are stored in the `_layouts/` directory.

---

## Layout Hierarchy

Feeling Responsive uses a hierarchical layout system:

```
compress.html (HTML minification wrapper)
└── default.html (Base layout with navigation, masthead, footer)
    ├── page.html (Standard page/post)
    ├── blog.html (Blog index)
    ├── frontpage.html (Homepage)
    ├── page-fullwidth.html (Full-width layout)
    ├── video.html (Video-focused layout)
    └── redirect.html (Redirect page)
```

---

## Layout Files

### compress.html

**Purpose:** HTML minification using jekyll-compress-html

**File:** `_layouts/compress.html`

**Usage:** All layouts extend this for automatic HTML compression

**Key Feature:**
```liquid
---
# Compress HTML layout
---
{{ content }}
```

---

### default.html

**Purpose:** Base layout with site structure

**File:** `_layouts/default.html`

**Extends:** `compress.html`

**Components:**
- HTML head (`_head.html`)
- Navigation (`_navigation.html`)
- Masthead/Header (`_masthead.html`)
- Breadcrumbs (`_breadcrumb.html`)
- Main content area
- Footer (`_footer.html`)
- Footer scripts (`_footer_scripts.html`)

**Key Structure:**
```liquid
---
layout: compress
---
<!DOCTYPE html>
<html lang="{{ site.language }}">
<head>
  {% include _head.html %}
</head>
<body>
  {% include _navigation.html %}
  {% include _masthead.html %}
  {% include _breadcrumb.html %}
  
  <main>
    {{ content }}
  </main>
  
  {% include _footer.html %}
  {% include _footer_scripts.html %}
</body>
</html>
```

---

### page.html

**Purpose:** Standard page and post layout

**File:** `_layouts/page.html`

**Extends:** `default.html`

**Features:**
- Optional sidebar (left/right)
- Metadata display (`show_meta`)
- Comments support
- Table of contents

**Structure:**
```liquid
---
layout: default
---
<article>
  <header>
    <h1>{{ page.title }}</h1>
    {% if page.show_meta %}
      {% include _meta_information.html %}
    {% endif %}
  </header>
  
  <div class="content">
    {{ content }}
  </div>
  
  {% if page.comments %}
    {% include _comments.html %}
  {% endif %}
  
  {% include next-previous-post-in-category %}
</article>

{% if page.sidebar %}
  {% include _sidebar.html %}
{% endif %}
```

**Usage:**
```yaml
---
layout: page
title: About Us
show_meta: false
sidebar: right
---
```

---

### blog.html

**Purpose:** Blog index with pagination

**File:** `_layouts/blog.html`

**Extends:** `default.html`

**Features:**
- Post listing
- Pagination controls
- Category filtering

**Structure:**
```liquid
---
layout: default
---
<h1>{{ page.title }}</h1>

{% for post in paginator.posts %}
  <article>
    <h2><a href="{{ post.url }}">{{ post.title }}</a></h2>
    {% include _meta_information.html %}
    {{ post.excerpt }}
    <a href="{{ post.url }}">Read more →</a>
  </article>
{% endfor %}

{% include _pagination.html %}
```

**Usage:**
```yaml
---
layout: blog
title: Blog
---
```

---

### frontpage.html

**Purpose:** Homepage with widgets

**File:** `_layouts/frontpage.html`

**Extends:** `default.html`

**Features:**
- Widget areas (up to 6)
- Call-to-action section
- Feature image support

**Structure:**
```liquid
---
layout: default
---
{% if page.image.feature %}
  <div class="feature-image">{{ page.image.feature }}</div>
{% endif %}

{% if page.widget1 %}
  {% include _frontpage-widget.html widget=page.widget1 %}
{% endif %}

{% if page.callforaction %}
  <section class="cta">
    <a href="{{ page.callforaction.url }}">
      {{ page.callforaction.text }}
    </a>
  </section>
{% endif %}
```

**Usage:**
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

### page-fullwidth.html

**Purpose:** Full-width layout without constraints

**File:** `_layouts/page-fullwidth.html`

**Extends:** `default.html`

**Features:**
- No sidebar
- Full-width content area
- Minimal structure

**Usage:**
```yaml
---
layout: page-fullwidth
title: Full Width Page
---
```

---

### video.html

**Purpose:** Video-focused layout with dark theme

**File:** `_layouts/video.html`

**Extends:** `default.html`

**Features:**
- Dark background
- Video player integration
- Responsive embeds

**Usage:**
```yaml
---
layout: video
title: Video Page
video:
  embedURL: https://youtube.com/embed/VIDEO_ID
---
```

---

### redirect.html

**Purpose:** Page redirect with meta refresh

**File:** `_layouts/redirect.html`

**Features:**
- Meta refresh redirect
- JavaScript redirect
- SEO-friendly

**Structure:**
```liquid
---
layout: compress
---
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="refresh" content="0; url={{ page.redirect.to }}">
  <script>
    window.location = "{{ page.redirect.to }}";
  </script>
</head>
<body>
  <p>Redirecting to <a href="{{ page.redirect.to }}">{{ page.redirect.to }}</a>...</p>
</body>
</html>
```

**Usage:**
```yaml
---
layout: redirect
redirect:
  to: /new-location/
---
```

---

### xml-style.xsl

**Purpose:** XSLT stylesheet for RSS/Atom feeds

**File:** `_layouts/xml-style.xsl`

**Usage:** Applied to XML feeds for browser viewing

---

## Layout Variables

### Common Variables

| Variable | Description |
|----------|-------------|
| `layout` | Layout name to use |
| `title` | Page/post title |
| `description` | Meta description |

### Page-Specific Variables

| Variable | Description |
|----------|-------------|
| `show_meta` | Show/hide metadata |
| `sidebar` | Sidebar position (left/right/none) |
| `breadcrumb` | Show/hide breadcrumbs |
| `comments` | Enable/disable comments |
| `tawkto` | Enable Tawk.to chat |

### Post-Specific Variables

| Variable | Description |
|----------|-------------|
| `date` | Publication date |
| `categories` | Post categories |
| `tags` | Post tags |
| `image` | Post images |

### Homepage Variables

| Variable | Description |
|----------|-------------|
| `widget1-6` | Homepage widgets |
| `callforaction` | CTA section |
| `homepage` | Mark as homepage |

---

## Creating Custom Layouts

### Step 1: Create File

Create `_layouts/my-layout.html`:

```liquid
---
layout: default
---
<article class="my-layout">
  <header>
    <h1>{{ page.title }}</h1>
  </header>
  
  <div class="content">
    {{ content }}
  </div>
  
  <footer>
    {% include _meta_information.html %}
  </footer>
</article>
```

### Step 2: Use in Front Matter

```yaml
---
layout: my-layout
title: My Page
---
```

---

## Layout Best Practices

### 1. Extend Existing Layouts

```liquid
---
layout: default  {# Don't start from compress #}
---
```

### 2. Use Includes

Break layouts into reusable includes:

```liquid
{% include _head.html %}
{% include _navigation.html %}
```

### 3. Conditional Components

```liquid
{% if page.sidebar %}
  {% include _sidebar.html %}
{% endif %}
```

### 4. Document Layout Variables

Keep a reference of supported variables per layout.

---

## Common Patterns

### Custom Header

```liquid
---
layout: default
---
<header class="custom-header">
  {% if page.header.image %}
    <img src="{{ page.header.image }}" alt="{{ page.title }}">
  {% else %}
    <h1>{{ page.title }}</h1>
  {% endif %}
</header>

{{ content }}
```

### Sidebar Layout

```liquid
---
layout: default
---
<div class="row">
  <div class="medium-8 columns">
    {{ content }}
  </div>
  <div class="medium-4 columns">
    {% include _sidebar.html %}
  </div>
</div>
```

### Table of Contents

```liquid
---
layout: default
toc: true
---
{% if page.toc %}
  <nav class="toc">
    {{ content | toc }}
  </nav>
{% endif %}

{{ content }}
```

---

## Troubleshooting

### Issue: Layout Not Found

**Error:** `Layout "my-layout" not found`

**Solution:** Check filename matches exactly (case-sensitive)

### Issue: Content Not Showing

**Cause:** Missing `{{ content }}` in layout

**Solution:** Add `{{ content }}` where content should appear

### Issue: Double HTML

**Cause:** Layout doesn't extend compress.html

**Solution:** Ensure chain: `compress → default → custom`

---

## Related Documents

- **Includes:** [`includes.md`](includes.md)
- **Front Matter:** `../02-jekyll-fundamentals/front-matter.md`
- **Components:** `../05-components/`
