# Media Management

## Overview

Guide to working with images, galleries, and video embeds in Feeling Responsive.

---

## Image Locations

### Directory Structure

```
images/                    # Content images
├── headers/               # Header images
├── galleries/             # Gallery images
├── posts/                 # Post images
└── pages/                 # Page images

assets/
└── img/                   # Site assets
    ├── logo.png
    ├── favicon-*.png
    └── touch-icon-*.png
```

---

## Image Types

### Title Images

**Purpose:** Post/page header images

**Size:** 1920px wide minimum

**Location:** `images/`

**Configuration:**
```yaml
---
image:
  title: post-header.jpg
---
```

### Thumbnails

**Purpose:** Blog listings, galleries

**Size:** 150x150px

**Location:** `images/`

**Configuration:**
```yaml
---
image:
  thumb: post-thumb.jpg
---
```

### Homepage Feature Images

**Purpose:** Homepage widgets

**Size:** 970px wide

**Location:** `images/`

**Configuration:**
```yaml
---
widget1:
  image: feature.jpg
---
```

### Header Images

**Purpose:** Full-width headers

**Size:** 1920px wide minimum

**Location:** `images/`

**Configuration:**
```yaml
---
header:
  image_fullwidth: header.jpg
---
```

---

## Image Optimization

### Recommended Formats

| Type | Format | Use Case |
|------|--------|----------|
| Photos | JPEG | Most images |
| Graphics | PNG | Logos, icons |
| Animated | GIF | Simple animations |
| Modern | WebP | Modern browsers |

### Size Guidelines

| Image Type | Max Size | Dimensions |
|------------|----------|------------|
| Title/Header | 500KB | 1920x600 |
| Thumbnail | 50KB | 150x150 |
| Content | 200KB | 800x600 |
| Feature | 300KB | 970x400 |

### Compression Tools

```bash
# JPEG optimization
jpegoptim --max=80 image.jpg

# PNG optimization
optipng -o7 image.png

# WebP conversion
cwebp -q 80 image.jpg -o image.webp
```

---

## Using Images in Content

### Markdown Syntax

```markdown
![Alt text](/images/image.jpg)

![Alt text](/images/image.jpg "Caption")
```

### HTML Syntax

```html
<img src="/images/image.jpg" alt="Alt text">

<figure>
  <img src="/images/image.jpg" alt="Alt text">
  <figcaption>Caption text</figcaption>
</figure>
```

### With Link

```markdown
[![Alt text](/images/image.jpg)](/link/)
```

---

## Galleries

### Configuration

**Front Matter:**
```yaml
---
gallery:
  - image_url: /images/gallery-1.jpg
    caption: First image
  - image_url: /images/gallery-2.jpg
    caption: Second image
  - image_url: /images/gallery-3.jpg
---
```

### Usage

```liquid
{% include gallery %}
```

### Features

- Foundation Clearing lightbox
- Responsive images
- Keyboard navigation
- Touch support
- Optional captions

### Thumbnail Generation

Create thumbnails manually:

```bash
# Using ImageMagick
convert image.jpg -thumbnail 150x150^ -gravity center -extent 150x150 thumb.jpg
```

Or specify in gallery:

```yaml
gallery:
  - image_url: /images/large-1.jpg
    thumb_url: /images/thumb-1.jpg
```

---

## Video Embeds

### YouTube

#### Basic Embed

```markdown
<iframe width="560" height="315" 
  src="https://www.youtube.com/embed/VIDEO_ID" 
  frameborder="0" allowfullscreen>
</iframe>
```

#### Responsive Embed

```html
<div class="flex-video">
  <iframe src="https://www.youtube.com/embed/VIDEO_ID"></iframe>
</div>
```

#### Front Matter Configuration

```yaml
---
layout: video
video:
  embedURL: https://youtube.com/embed/VIDEO_ID
  contentURL: https://youtube.com/watch?v=VIDEO_ID
  thumbnailUrl: http://img.youtube.com/vi/VIDEO_ID/hqdefault.jpg
---
```

### Vimeo

```html
<div class="flex-video">
  <iframe src="https://player.vimeo.com/video/VIDEO_ID"></iframe>
</div>
```

### Self-Hosted Video

```html
<video controls poster="/images/poster.jpg">
  <source src="/videos/video.mp4" type="video/mp4">
  <source src="/videos/video.webm" type="video/webm">
  Your browser does not support the video tag.
</video>
```

### MediaElement.js

Enable in front matter:

```yaml
---
mediaplayer: true
---
```

Usage:
```html
<video class="mejs-player" controls>
  <source src="/videos/video.mp4">
</video>
```

---

## Responsive Images

### Picture Element

```html
<picture>
  <source media="(min-width: 1024px)" srcset="/images/large.jpg">
  <source media="(min-width: 640px)" srcset="/images/medium.jpg">
  <img src="/images/small.jpg" alt="Description">
</picture>
```

### srcset Attribute

```html
<img src="/images/medium.jpg" 
     srcset="/images/small.jpg 480w,
             /images/medium.jpg 800w,
             /images/large.jpg 1200w"
     sizes="(max-width: 640px) 480px,
            (max-width: 1024px) 800px,
            1200px"
     alt="Description">
```

---

## Image Captions

### With Front Matter

```yaml
---
image:
  title: header.jpg
  caption: "Photo by John Doe"
  caption_url: https://example.com
---
```

### In Content

```html
<figure>
  <img src="/images/image.jpg" alt="Description">
  <figcaption>Photo by John Doe</figcaption>
</figure>
```

### Markdown with HTML

```markdown
![Description](/images/image.jpg)
*Photo by John Doe*
```

---

## Background Images

### CSS Background

```scss
.header {
  background-image: url('/images/header.jpg');
  background-size: cover;
  background-position: center;
}
```

### Inline Style

```html
<div style="background-image: url('/images/header.jpg')">
  Content
</div>
```

---

## Favicons & Touch Icons

### Location

`assets/img/`

### Required Files

| File | Size | Purpose |
|------|------|---------|
| `favicon-32x32.png` | 32x32 | Browser favicon |
| `touch-icon-192x192.png` | 192x192 | Android icon |
| `apple-touch-icon.png` | 180x180 | iOS icon |
| `apple-touch-icon-*.png` | Multiple | iOS variants |
| `msapplication_tileimage.png` | 144x144 | Windows tile |

### Include

```liquid
{% include _favicon.html %}
```

---

## Logo

### Location

`assets/img/logo.png`

### Configuration

```yaml
---
header:
  image: logo.png
---
```

### Recommended Size

- Width: 200-400px
- Height: 50-150px
- Format: PNG (transparent)

---

## Best Practices

### 1. Optimize Before Upload

Compress images before adding to project.

### 2. Use Descriptive Alt Text

```markdown
<!-- Good -->
![Jekyll logo on white background](/images/jekyll-logo.png)

<!-- Bad -->
![Image](/images/jekyll-logo.png)
```

### 3. Consistent Naming

```
# Good
about-us-header.jpg
about-us-thumb.jpg

# Bad
IMG_1234.jpg
image1.jpg
```

### 4. Responsive Images

Provide multiple sizes for different screens.

### 5. Lazy Loading

```html
<img src="/images/image.jpg" loading="lazy" alt="Description">
```

---

## Troubleshooting

### Issue: Image Not Displaying

**Solutions:**

1. Check file path is correct
2. Verify file exists
3. Check case sensitivity
4. Clear browser cache

### Issue: Image Too Large

**Solutions:**

1. Compress image
2. Resize to appropriate dimensions
3. Use modern formats (WebP)

### Issue: Gallery Not Working

**Solutions:**

1. Check front matter syntax
2. Verify image paths
3. Ensure Foundation JS loaded
4. Check browser console for errors

---

## Related Documents

- **Content Blocks:** `../05-components/content-blocks.md`
- **Front Matter:** [`front-matter-vars.md`](front-matter-vars.md)
- **Styling:** `../06-styling/sass-structure.md`
