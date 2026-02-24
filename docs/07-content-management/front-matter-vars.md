# Front Matter Variables Reference

## Overview

Complete reference of all front matter variables supported by Feeling Responsive theme.

---

## Standard Jekyll Variables

| Variable | Type | Description |
|----------|------|-------------|
| `layout` | String | Layout template name |
| `title` | String | Page/post title |
| `permalink` | String | Custom URL |
| `published` | Boolean | Publish status |
| `date` | DateTime | Publication date |
| `categories` | List/String | Post categories |
| `tags` | List/String | Post tags |
| `excerpt` | String | Manual excerpt |

---

## Layout Variable

### Values

| Value | Description |
|-------|-------------|
| `page` | Standard page/post |
| `post` | Blog post |
| `frontpage` | Homepage |
| `blog` | Blog index |
| `page-fullwidth` | Full-width page |
| `video` | Video layout |
| `redirect` | Redirect page |
| `null` | No layout |

### Example

```yaml
---
layout: page
---
```

---

## Title Variable

### Description

Page or post title displayed in header and browser title.

### Example

```yaml
---
title: About Our Company
---
```

---

## Permalink Variable

### Custom URL

```yaml
---
permalink: /custom-url/
---
```

### Patterns

```yaml
# Static
permalink: /about/

# Dynamic
permalink: /blog/:title/

# No trailing slash
permalink: /page.html
```

---

## Image Variables

### Complete Image Configuration

```yaml
image:
  title: header.jpg              # Main title image
  thumb: thumb.jpg               # Thumbnail (150x150)
  homepage: feature.jpg          # Homepage feature image
  caption: "Photo by John Doe"   # Caption text
  caption_url: https://...       # Caption link URL
```

### Individual Properties

| Property | Description | Used In |
|----------|-------------|---------|
| `title` | Main title image | Posts, pages |
| `thumb` | Thumbnail image | Blog listings |
| `homepage` | Feature image | Homepage widgets |
| `caption` | Image caption | All images |
| `caption_url` | Caption link | All images |

### Example

```yaml
---
image:
  title: /images/post-header.jpg
  thumb: /images/post-thumb.jpg
  caption: "Unsplash"
  caption_url: https://unsplash.com
---
```

---

## Header Variables

### Full Configuration

```yaml
header:
  image_fullwidth: header.jpg    # Background image
  pattern: pattern.png           # Overlay pattern
  background-color: "#334D5C"    # Color overlay
  title: "Header Text"           # Text header
  caption: "Caption"             # Header caption
```

### Header Types

#### Type 1: Full-Width Image

```yaml
---
header:
  image_fullwidth: header.jpg
---
```

#### Type 2: Image with Pattern

```yaml
---
header:
  image_fullwidth: header.jpg
  pattern: pattern.png
---
```

#### Type 3: Image with Color

```yaml
---
header:
  image_fullwidth: header.jpg
  background-color: "#334D5C"
---
```

#### Type 4: Logo Only

```yaml
---
header:
  image: logo.png
---
```

#### Type 5: Text Header

```yaml
---
header:
  title: "Welcome Text"
---
```

#### Type 6: No Header

```yaml
---
# No header configuration
---
```

---

## Display Variables

### show_meta

**Type:** Boolean  
**Default:** true (for posts)  
**Description:** Show/hide post metadata (author, date, categories, tags)

```yaml
---
show_meta: false
---
```

### breadcrumb

**Type:** Boolean  
**Default:** true  
**Description:** Show/hide breadcrumb navigation

```yaml
---
breadcrumb: false
---
```

### comments

**Type:** Boolean  
**Default:** false  
**Description:** Enable/disable Disqus comments

```yaml
---
comments: true
---
```

### sidebar

**Type:** String  
**Values:** `left`, `right`, `none`  
**Description:** Sidebar position

```yaml
---
sidebar: right
---
```

---

## Homepage Widget Variables

### Widget Configuration

```yaml
widget1:
  title: Widget Title
  url: /link/
  image: widget.jpg
  text: Description text
  video: <embed code>  # Optional

widget2:
  title: Widget 2
  url: /link2/
  image: widget2.jpg
  text: More description

# Up to widget6
```

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `title` | String | Widget title |
| `url` | String | Link URL |
| `image` | String | Widget image |
| `text` | String | Description text |
| `video` | String | Embed code (optional) |

### Example

```yaml
---
layout: frontpage
widget1:
  title: Our Services
  url: /services/
  image: services.jpg
  text: Learn about what we offer
widget2:
  title: Contact Us
  url: /contact/
  image: contact.jpg
  text: Get in touch today
---
```

---

## Call-to-Action Variable

### Configuration

```yaml
callforaction:
  url: https://example.com
  text: Button Text
  style: alert  # alert, success, secondary
```

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `url` | String | Button link URL |
| `text` | String | Button text |
| `style` | String | Button style |

### Example

```yaml
---
callforaction:
  url: /signup/
  text: Get Started Now
  style: success
---
```

---

## Video Variables

### Configuration

```yaml
video:
  embedURL: https://youtube.com/embed/VIDEO_ID
  contentURL: https://youtube.com/watch?v=VIDEO_ID
  thumbnailUrl: http://img.youtube.com/vi/VIDEO_ID/hqdefault.jpg
```

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `embedURL` | String | Embed URL for player |
| `contentURL` | String | Original video URL |
| `thumbnailUrl` | String | Video thumbnail |

### Example

```yaml
---
layout: video
video:
  embedURL: https://youtube.com/embed/abc123
  contentURL: https://youtube.com/watch?v=abc123
---
```

---

## Gallery Variable

### Configuration

```yaml
gallery:
  - image_url: image1.jpg
    caption: First image caption
  - image_url: image2.jpg
    caption: Second image caption
  - image_url: image3.jpg
    # Caption optional
```

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `image_url` | String | Full-size image path |
| `caption` | String | Image caption (optional) |
| `thumb_url` | String | Thumbnail path (optional) |

### Example

```yaml
---
gallery:
  - image_url: /images/gallery-1.jpg
    caption: First image
  - image_url: /images/gallery-2.jpg
    caption: Second image
---
```

**Usage:** `{% include gallery %}`

---

## Special Flags

### noindex

**Type:** Boolean  
**Description:** Prevent search engine indexing

```yaml
---
noindex: true
---
```

### tawkto

**Type:** Boolean  
**Description:** Enable Tawk.to live chat

```yaml
---
tawkto: true
---
```

### mediaplayer

**Type:** Boolean  
**Description:** Enable MediaElement.js player

```yaml
---
mediaplayer: true
---
```

### homepage

**Type:** Boolean  
**Description:** Mark as homepage for navigation

```yaml
---
homepage: true
---
```

### skip_boilerplate

**Type:** Boolean  
**Description:** Skip navigation/footer

```yaml
---
skip_boilerplate: true
---
```

---

## Author Variable

### Description

Reference to author in `authors.yml`.

### Example

```yaml
---
author: moritz
---
```

**Data file:**
```yaml
# _data/authors.yml
moritz:
  name: Moritz Sauer
  twitter: phlow
```

---

## SEO Variables

### description

**Type:** String  
**Description:** Meta description for SEO

```yaml
---
description: "Page description for search engines"
---
```

### canonical

**Type:** String  
**Description:** Canonical URL

```yaml
---
canonical: https://example.com/original-page/
---
```

---

## Complete Examples

### Blog Post

```yaml
---
layout: post
title: Getting Started with Jekyll
date: 2024-01-15 10:00:00 +0000
categories: tutorials
tags:
  - jekyll
  - static-site
  - tutorial
image:
  title: jekyll-header.jpg
  thumb: jekyll-thumb.jpg
  caption: "Jekyll Logo"
header:
  image_fullwidth: jekyll-header.jpg
show_meta: true
breadcrumb: true
comments: true
sidebar: right
author: moritz
---
```

### Static Page

```yaml
---
layout: page
title: About Us
permalink: /about/
description: Learn about our company
image:
  title: about-header.jpg
show_meta: false
breadcrumb: true
sidebar: none
---
```

### Homepage

```yaml
---
layout: frontpage
title: Welcome
permalink: /
homepage: true
widget1:
  title: Services
  url: /services/
  image: services.jpg
  text: Our offerings
widget2:
  title: Contact
  url: /contact/
  image: contact.jpg
  text: Get in touch
callforaction:
  url: /signup/
  text: Get Started
  style: success
---
```

### Full-Width Landing

```yaml
---
layout: page-fullwidth
title: Landing Page
permalink: /landing/
show_meta: false
breadcrumb: false
noindex: true
---
```

---

## Related Documents

- **Pages:** [`pages.md`](pages.md)
- **Posts:** [`posts.md`](posts.md)
- **Front Matter:** `../02-jekyll-fundamentals/front-matter.md`
