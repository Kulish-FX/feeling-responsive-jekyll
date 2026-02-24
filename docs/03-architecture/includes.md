# Includes System

## Overview

Includes are reusable template snippets stored in the `_includes/` directory. They allow you to DRY (Don't Repeat Yourself) up your templates.

---

## Syntax

### Basic Include

```liquid
{% include filename.html %}
```

### Include with Parameters

```liquid
{% include alert warning="Important message" %}
```

### Include with Multiple Parameters

```liquid
{% include my-include.html 
   title=page.title 
   author="John Doe"
   date=page.date %}
```

---

## Include Types

### Template Includes (prefixed with `_`)

These are structural components used in layouts:

| Include | Purpose | Used In |
|---------|---------|---------|
| `_head.html` | HTML head section | `default.html` |
| `_navigation.html` | Top navigation bar | `default.html` |
| `_masthead.html` | Header variants | `default.html` |
| `_footer.html` | Site footer | `default.html` |
| `_footer_scripts.html` | Footer JavaScript | `default.html` |
| `_breadcrumb.html` | Breadcrumb navigation | `default.html`, `page.html` |
| `_sidebar.html` | Sidebar content | `page.html` |
| `_pagination.html` | Blog pagination | `blog.html` |

### Content Includes (no prefix)

These are content components used in posts/pages:

| Include | Purpose | Parameters |
|---------|---------|------------|
| `alert` | Alert boxes | `warning`, `info`, `success`, `alert`, `text`, `terminal` |
| `gallery` | Image gallery | Uses `page.gallery` front matter |
| `list-posts` | List blog posts | `entries`, `offset`, `category`, `tag` |
| `list-collection` | List collection | `collection` |
| `next-previous-post-in-category` | Post navigation | Auto-detects category |
| `sitemap_collection.xml` | Sitemap helper | `links`, `name`, `priority`, `changefreq` |

### Utility Includes

| Include | Purpose |
|---------|---------|
| `_comments.html` | Disqus comments |
| `_favicon.html` | Favicon links |
| `_frontpage-widget.html` | Homepage widget |
| `_google_search.html` | Google search |
| `_improve_content.html` | GitHub edit link |
| `_meta_information.html` | Post metadata |

---

## Detailed Include Documentation

### _head.html

**Purpose:** HTML head section with meta tags, CSS, fonts

**Location:** `_includes/_head.html`

**Includes:**
- Meta charset, viewport
- SEO meta tags
- Open Graph tags
- Twitter Card tags
- Favicon links
- CSS includes
- WebFont loader

**Usage:**
```liquid
{% include _head.html %}
```

---

### _navigation.html

**Purpose:** Top bar navigation with dropdowns

**Location:** `_includes/_navigation.html`

**Data Source:** `site.data.navigation`

**Features:**
- Left and right menu sections
- Dropdown menu support
- Active state highlighting
- Mobile hamburger menu

**Usage:**
```liquid
{% include _navigation.html %}
```

**Configuration:** See `../05-components/navigation.md`

---

### _masthead.html

**Purpose:** Header variants (7 types)

**Location:** `_includes/_masthead.html`

**Header Types:**
1. Full-width image
2. Image with pattern
3. Image with color overlay
4. Logo only
5. Text header
6. No header
7. No header but with image

**Configuration:** Via page front matter `header:`

**Usage:**
```liquid
{% include _masthead.html %}
```

**Documentation:** See `../05-components/masthead.md`

---

### _footer.html

**Purpose:** Site footer with services and network links

**Location:** `_includes/_footer.html`

**Data Sources:**
- `site.data.services`
- `site.data.network`
- `site.data.socialmedia`

**Usage:**
```liquid
{% include _footer.html %}
```

**Documentation:** See `../05-components/footer.md`

---

### _footer_scripts.html

**Purpose:** Footer JavaScript includes

**Location:** `_includes/_footer_scripts.html`

**Includes:**
- jQuery
- Foundation
- Custom JavaScript
- Tawk.to (optional)
- Google Analytics (optional)

**Usage:**
```liquid
{% include _footer_scripts.html %}
```

---

### _breadcrumb.html

**Purpose:** Breadcrumb navigation

**Location:** `_includes/_breadcrumb.html`

**Features:**
- Automatic path generation
- Home link
- Current page (non-linked)

**Usage:**
```liquid
{% include _breadcrumb.html %}
```

**Control:** Via `breadcrumb: true/false` in front matter

---

### _sidebar.html

**Purpose:** Sidebar content

**Location:** `_includes/_sidebar.html`

**Features:**
- Left or right position
- Custom content per page

**Usage:**
```liquid
{% if page.sidebar %}
  {% include _sidebar.html %}
{% endif %}
```

**Control:** Via `sidebar: left/right` in front matter

---

### _pagination.html

**Purpose:** Blog pagination controls

**Location:** `_includes/_pagination.html`

**Features:**
- Previous/Next links
- Page numbers
- First/Last links

**Usage:**
```liquid
{% include _pagination.html %}
```

**Requires:** `jekyll-paginate` plugin

---

### _meta_information.html

**Purpose:** Display post metadata

**Location:** `_includes/_meta_information.html`

**Displays:**
- Author
- Date
- Categories
- Tags
- Edit link

**Usage:**
```liquid
{% include _meta_information.html %}
```

**Control:** Via `show_meta: true/false` in front matter

---

### _comments.html

**Purpose:** Disqus comment integration

**Location:** `_includes/_comments.html`

**Configuration:** `disqus_shortname` in `_config.yml`

**Usage:**
```liquid
{% if page.comments %}
  {% include _comments.html %}
{% endif %}
```

---

### _favicon.html

**Purpose:** Favicon and touch icons

**Location:** `_includes/_favicon.html`

**Includes:**
- Standard favicon
- Apple touch icons (multiple sizes)
- Android touch icon
- Windows tile

**Usage:**
```liquid
{% include _favicon.html %}
```

---

### _frontpage-widget.html

**Purpose:** Homepage widget component

**Location:** `_includes/_frontpage-widget.html`

**Parameters:**
- `widget.title`
- `widget.url`
- `widget.image`
- `widget.text`
- `widget.video`

**Usage:**
```liquid
{% include _frontpage-widget.html widget=page.widget1 %}
```

---

### _improve_content.html

**Purpose:** GitHub edit link

**Location:** `_includes/_improve_content.html`

**Configuration:** `improve_content` in `_config.yml`

**Usage:**
```liquid
{% include _improve_content.html %}
```

---

### _google_search.html

**Purpose:** Google site search form

**Location:** `_includes/_google_search.html`

**Configuration:** Google Custom Search Engine

**Usage:**
```liquid
{% include _google_search.html %}
```

---

### alert

**Purpose:** Display alert boxes

**Location:** `_includes/alert`

**Types:**
- `warning` - Orange alert
- `info` - Blue alert
- `success` - Green alert
- `alert` - Red alert
- `text` - Custom text alert
- `terminal` - Terminal-style alert

**Usage:**
```liquid
{% include alert warning="This is a warning" %}
{% include alert info="This is information" %}
{% include alert success="Success message" %}
{% include alert alert="Alert message" %}
{% include alert text="Custom message" %}
{% include alert terminal="Terminal output" %}
```

**Output:**
```html
<div class="alert-box warning">
  This is a warning
</div>
```

---

### gallery

**Purpose:** Responsive image gallery

**Location:** `_includes/gallery`

**Data Source:** `page.gallery` front matter

**Front Matter:**
```yaml
gallery:
  - image_url: image1.jpg
    caption: Caption 1
  - image_url: image2.jpg
    caption: Caption 2
```

**Usage:**
```liquid
{% include gallery %}
```

**Features:**
- Foundation Clearing lightbox
- Responsive images
- Optional captions

---

### list-posts

**Purpose:** List blog posts

**Location:** `_includes/list-posts`

**Parameters:**
- `entries` - Number of posts
- `offset` - Skip first N posts
- `category` - Filter by category
- `tag` - Filter by tag

**Usage:**
```liquid
{# List recent posts #}
{% include list-posts entries=5 %}

{# List posts from category #}
{% include list-posts entries=10 category="design" %}

{# List posts with tag #}
{% include list-posts entries=5 tag="tutorial" %}

{# With offset for "more posts" #}
{% include list-posts entries=5 offset=5 %}
```

---

### list-collection

**Purpose:** List collection entries

**Location:** `_includes/list-collection`

**Parameters:**
- `collection` - Collection name

**Usage:**
```liquid
{% include list-collection collection="tutorials" %}
```

---

### next-previous-post-in-category

**Purpose:** Post navigation within category

**Location:** `_includes/next-previous-post-in-category`

**Features:**
- Auto-detects current post category
- Shows previous and next post
- Links with titles

**Usage:**
```liquid
{% include next-previous-post-in-category %}
```

---

### sitemap_collection.xml

**Purpose:** Sitemap generation helper

**Location:** `_includes/sitemap_collection.xml`

**Parameters:**
- `links` - Collection or posts
- `name` - Site name
- `priority` - URL priority
- `changefreq` - Change frequency

**Usage:**
```liquid
{% include sitemap_collection.xml 
   links=site.posts 
   name="My Site" 
   priority="0.8" 
   changefreq="monthly" %}
```

---

## Creating Custom Includes

### Step 1: Create File

Create `_includes/my-include.html`:

```liquid
<div class="my-component">
  <h3>{{ include.title }}</h3>
  <p>{{ include.description }}</p>
  {{ include.extra_content }}
</div>
```

### Step 2: Use Include

```liquid
{% include my-include.html 
   title="My Title" 
   description="My description"
   extra_content="<p>More content</p>" %}
```

---

## Best Practices

### 1. Naming Conventions

```liquid
{# Good - descriptive names #}
{% include _header.html %}
{% include alert warning="Message" %}

{# Bad - vague names #}
{% include thing.html %}
{% include stuff.html %}
```

### 2. Use Parameters

Make includes flexible:

```liquid
{# Good #}
{% include alert type="warning" message="Text" %}

{# Bad - hardcoded #}
{% include warning.html %}
```

### 3. Document Parameters

Keep a reference of available parameters for each include.

### 4. Keep Includes Focused

Each include should do one thing well.

### 5. Use Conditional Includes

```liquid
{% if page.comments %}
  {% include _comments.html %}
{% endif %}
```

---

## Common Patterns

### Reusable CTA

```liquid
{# _includes/cta.html #}
<div class="cta-box">
  <h3>{{ include.title }}</h3>
  <p>{{ include.text }}</p>
  <a href="{{ include.url }}" class="button">
    {{ include.button_text }}
  </a>
</div>

{# Usage #}
{% include cta.html 
   title="Get Started" 
   text="Try it now" 
   url="/signup/" 
   button_text="Sign Up" %}
```

### Author Box

```liquid
{# _includes/author-box.html #}
<div class="author-box">
  {% assign author = site.data.authors[include.author_key] %}
  <img src="{{ author.avatar }}" alt="{{ author.name }}">
  <h4>{{ author.name }}</h4>
  <p>{{ author.bio }}</p>
</div>

{# Usage #}
{% include author-box.html author_key=page.author %}
```

### Social Share

```liquid
{# _includes/social-share.html #}
<div class="social-share">
  <a href="https://twitter.com/share?url={{ include.url | url_encode }}&text={{ include.title }}">
    Twitter
  </a>
  <a href="https://facebook.com/sharer.php?u={{ include.url | url_encode }}">
    Facebook
  </a>
</div>

{# Usage #}
{% include social-share.html url=page.url title=page.title %}
```

---

## Troubleshooting

### Issue: Include Not Found

**Error:** `Included file '_includes/my-include.html' not found`

**Solution:** Check filename and path

### Issue: Parameters Not Working

**Cause:** Wrong parameter syntax

**Solution:** Use `key=value` without quotes for simple values

### Issue: Content Not Rendering

**Cause:** Missing front matter in included file

**Solution:** Ensure included files don't need front matter

---

## Related Documents

- **Layouts:** [`layouts.md`](layouts.md)
- **Components:** `../05-components/`
- **Liquid:** `../02-jekyll-fundamentals/liquid.md`
