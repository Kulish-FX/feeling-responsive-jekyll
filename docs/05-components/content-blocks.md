# Content Blocks & Includes

## Overview

Feeling Responsive provides reusable content includes for common patterns like alerts, galleries, and post listings.

---

## Alert Boxes

### Purpose

Display highlighted messages in 5 styles plus custom.

### Types

| Type | Color | Usage |
|------|-------|-------|
| `warning` | Orange | Warnings, cautions |
| `info` | Blue | Information, notes |
| `success` | Green | Success messages |
| `alert` | Red | Errors, alerts |
| `text` | Gray | Custom text |
| `terminal` | Black | Code/terminal output |

### Usage

```liquid
{# Warning #}
{% include alert warning="This is a warning message" %}

{# Info #}
{% include alert info="This is an informational message" %}

{# Success #}
{% include alert success="Operation completed successfully" %}

{# Alert #}
{% include alert alert="Critical error occurred" %}

{# Text #}
{% include alert text="Custom message text" %}

{# Terminal #}
{% include alert terminal="$ command output" %}
```

### Output

```html
<div class="alert-box warning">
  This is a warning message
</div>
```

### Multiple Paragraphs

```liquid
{% capture alert_text %}
This is a longer message.

It can have multiple paragraphs.
{% endcapture %}

{% include alert text=alert_text %}
```

### Styling

```scss
// _09_elements.scss
.alert-box {
  padding: 1rem;
  margin: 1rem 0;
  border-radius: 3px;
  
  &.warning {
    background: $ci-4;  // Orange
    color: #fff;
  }
  
  &.info {
    background: $ci-1;  // Blue
    color: #fff;
  }
  
  &.success {
    background: $ci-6;  // Green
    color: #fff;
  }
  
  &.alert {
    background: $ci-5;  // Red
    color: #fff;
  }
}
```

---

## Gallery

### Purpose

Display responsive image galleries with lightbox.

### Configuration

**Front Matter:**
```yaml
---
gallery:
  - image_url: image1.jpg
    caption: First image caption
  - image_url: image2.jpg
    caption: Second image caption
  - image_url: image3.jpg
    # Caption optional
---
```

### Usage

```liquid
{% include gallery %}
```

### Output

```html
<div class="gallery">
  <ul class="clearing-thumbs" data-clearing>
    <li>
      <a href="/images/image1.jpg">
        <img src="/images/image1-thumb.jpg" alt="">
      </a>
      <div class="clearing-caption">First image caption</div>
    </li>
    <!-- More images -->
  </ul>
</div>
```

### Features

- Foundation Clearing lightbox
- Responsive images
- Keyboard navigation
- Touch support
- Optional captions

### Image Requirements

| Type | Size | Purpose |
|------|------|---------|
| Full | 1200px+ | Lightbox display |
| Thumb | 150x150 | Gallery thumbnails |

### Without Thumbnails

```yaml
gallery:
  - image_url: image1.jpg
    thumb_url: image1-thumb.jpg
```

---

## List Posts

### Purpose

Display lists of blog posts.

### Location

`_includes/list-posts`

### Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `entries` | Number | All | Number of posts to show |
| `offset` | Number | 0 | Skip first N posts |
| `category` | String | All | Filter by category |
| `tag` | String | All | Filter by tag |

### Usage

```liquid
{# Recent posts #}
{% include list-posts entries=5 %}

{# Posts from category #}
{% include list-posts entries=10 category="design" %}

{# Posts with tag #}
{% include list-posts entries=5 tag="tutorial" %}

{# With offset (for "more posts") #}
{% include list-posts entries=5 offset=5 %}

{# Combined #}
{% include list-posts entries=3 category="development" offset=2 %}
```

### Output

```html
<ul class="posts">
  <li>
    <a href="/post-url/">Post Title</a>
    <time>January 15, 2024</time>
  </li>
  <!-- More posts -->
</ul>
```

### Implementation

```liquid
{# _includes/list-posts #}
{% assign posts_list = site.posts %}

{% if include.category %}
  {% assign posts_list = site.categories[include.category] %}
{% endif %}

{% if include.tag %}
  {% assign posts_list = site.tags[include.tag] %}
{% endif %}

{% for post in posts_list limit: include.entries offset: include.offset %}
  <li>
    <a href="{{ post.url }}">{{ post.title }}</a>
    <time>{{ post.date | date: "%B %d, %Y" }}</time>
  </li>
{% endfor %}
```

---

## List Collection

### Purpose

Display lists from custom collections.

### Location

`_includes/list-collection`

### Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `collection` | String | Collection name |

### Usage

```liquid
{% include list-collection collection="tutorials" %}
{% include list-collection collection="team" %}
{% include list-collection collection="docs" %}
```

### Output

```html
<ul class="collection-list">
  <li>
    <a href="/tutorial-url/">Tutorial Title</a>
  </li>
  <!-- More items -->
</ul>
```

---

## Next/Previous Post

### Purpose

Navigate between posts in same category.

### Location

`_includes/next-previous-post-in-category`

### Usage

```liquid
{% include next-previous-post-in-category %}
```

### Output

```html
<nav class="post-navigation">
  <div class="row">
    <div class="medium-6 columns">
      <a href="/previous-post/" class="previous">
        ← Previous Post Title
      </a>
    </div>
    <div class="medium-6 columns">
      <a href="/next-post/" class="next">
        Next Post Title →
      </a>
    </div>
  </div>
</nav>
```

### Features

- Auto-detects current post category
- Shows first category if multiple
- Only shows links when posts exist

---

## Sitemap Collection

### Purpose

Generate sitemap entries for collections.

### Location

`_includes/sitemap_collection.xml`

### Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `links` | Array | Collection or posts |
| `name` | String | Site name |
| `priority` | Number | URL priority (0.0-1.0) |
| `changefreq` | String | Change frequency |

### Usage

```liquid
{% include sitemap_collection.xml 
   links=site.posts 
   name="My Site" 
   priority="0.8" 
   changefreq="monthly" %}
```

### Output

```xml
<url>
  <loc>https://example.com/post-url/</loc>
  <lastmod>2024-01-15</lastmod>
  <priority>0.8</priority>
  <changefreq>monthly</changefreq>
</url>
```

---

## Frontpage Widget

### Purpose

Display widgets on homepage.

### Location

`_includes/_frontpage-widget.html`

### Parameters

```yaml
widget:
  title: Widget Title
  url: /link/
  image: widget.jpg
  text: Description text
  video: <embed code>  # Optional
```

### Usage

```liquid
{% include _frontpage-widget.html widget=page.widget1 %}
```

### Output

```html
<div class="widget">
  <a href="/link/">
    <img src="/images/widget.jpg" alt="">
    <h3>Widget Title</h3>
  </a>
  <p>Description text</p>
</div>
```

---

## Breadcrumb

### Purpose

Show navigation path.

### Location

`_includes/_breadcrumb.html`

### Usage

```liquid
{% include _breadcrumb.html %}
```

### Output

```html
<nav class="breadcrumbs">
  <ul>
    <li><a href="/">Home</a></li>
    <li><a href="/category/">Category</a></li>
    <li class="current">Current Page</li>
  </ul>
</nav>
```

### Control

```yaml
---
breadcrumb: true  # Show/hide
---
```

---

## Meta Information

### Purpose

Display post metadata.

### Location

`_includes/_meta_information.html`

### Usage

```liquid
{% include _meta_information.html %}
```

### Output

```html
<div class="meta">
  <span class="author">By John Doe</span>
  <time>January 15, 2024</time>
  <span class="categories">In Design</span>
  <span class="tags">Tags: jekyll, web</span>
</div>
```

### Control

```yaml
---
show_meta: true  # Show/hide
---
```

---

## Improve Content

### Purpose

Link to GitHub for content editing.

### Location

`_includes/_improve_content.html`

### Configuration

```yaml
# _config.yml
improve_content: https://github.com/user/repo/edit/main/
```

### Usage

```liquid
{% include _improve_content.html %}
```

### Output

```html
<p class="improve">
  <a href="https://github.com/user/repo/edit/main/path/to/file.md">
    Improve this page
  </a>
</p>
```

---

## Comments

### Purpose

Disqus comment integration.

### Location

`_includes/_comments.html`

### Configuration

```yaml
# _config.yml
disqus_shortname: your-shortname
```

### Usage

```liquid
{% if page.comments %}
  {% include _comments.html %}
{% endif %}
```

---

## Google Search

### Purpose

Site search form.

### Location

`_includes/_google_search.html`

### Configuration

Requires Google Custom Search Engine.

### Usage

```liquid
{% include _google_search.html %}
```

---

## Best Practices

### 1. Use Alerts Sparingly

Reserve for important messages.

### 2. Optimize Gallery Images

Compress before uploading.

### 3. Limit Post Lists

Show 5-10 posts max.

### 4. Provide Context

Add introductions before includes.

### 5. Test Responsiveness

Check on mobile devices.

---

## Creating Custom Includes

### Step 1: Create File

`_includes/my-component.html`:

```liquid
<div class="my-component">
  <h3>{{ include.title }}</h3>
  <p>{{ include.content }}</p>
</div>
```

### Step 2: Use Include

```liquid
{% include my-component.html 
   title="My Title" 
   content="My content" %}
```

---

## Related Documents

- **Includes System:** `../03-architecture/includes.md`
- **Blog:** [`blog.md`](blog.md)
- **Front Matter:** `../07-content-management/front-matter-vars.md`
