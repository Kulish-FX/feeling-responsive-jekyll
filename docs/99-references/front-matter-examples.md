# Front Matter Templates

## Ready-to-use Front Matter Templates

---

## Blog Posts

### Standard Blog Post

```yaml
---
layout: post
title: Your Post Title
date: 2024-01-15 10:00:00 +0000
categories: category-name
tags:
  - tag1
  - tag2
image:
  title: header-image.jpg
  thumb: thumb-image.jpg
show_meta: true
breadcrumb: true
comments: true
---
```

### Tutorial Post

```yaml
---
layout: post
title: How to Do Something
date: 2024-01-15 10:00:00 +0000
categories: tutorials
tags:
  - tutorial
  - howto
image:
  title: tutorial-header.jpg
  thumb: tutorial-thumb.jpg
  caption: "Image source"
header:
  image_fullwidth: tutorial-header.jpg
show_meta: true
breadcrumb: true
comments: true
sidebar: right
---
```

### Post with Gallery

```yaml
---
layout: post
title: Photo Gallery Post
date: 2024-01-15 10:00:00 +0000
categories: photography
tags:
  - photos
  - gallery
image:
  title: gallery-header.jpg
gallery:
  - image_url: /images/photo-1.jpg
    caption: First photo
  - image_url: /images/photo-2.jpg
    caption: Second photo
  - image_url: /images/photo-3.jpg
---
```

### Video Post

```yaml
---
layout: video
title: Video Tutorial
date: 2024-01-15 10:00:00 +0000
categories: videos
tags:
  - video
  - tutorial
video:
  embedURL: https://youtube.com/embed/VIDEO_ID
  contentURL: https://youtube.com/watch?v=VIDEO_ID
  thumbnailUrl: http://img.youtube.com/vi/VIDEO_ID/hqdefault.jpg
---
```

### Minimal Post

```yaml
---
layout: post
title: Quick Update
---

Content without metadata display.
```

### Featured Post

```yaml
---
layout: post
title: Featured Article
date: 2024-01-15 10:00:00 +0000
categories: featured
featured: true
image:
  title: featured-header.jpg
  homepage: featured-homepage.jpg
---
```

---

## Pages

### Standard Page

```yaml
---
layout: page
title: Page Title
permalink: /page-url/
description: Meta description for SEO
show_meta: false
breadcrumb: true
---
```

### About Page

```yaml
---
layout: page
title: About Us
permalink: /about/
description: Learn about our company and team
image:
  title: about-header.jpg
show_meta: false
breadcrumb: true
sidebar: none
---
```

### Contact Page

```yaml
---
layout: page
title: Contact
permalink: /contact/
description: Get in touch with us
show_meta: false
breadcrumb: true
---
```

### Documentation Page

```yaml
---
layout: page
title: Documentation
permalink: /documentation/
description: Complete documentation
toc: true
show_meta: false
breadcrumb: true
sidebar: left
---
```

### Full-Width Landing Page

```yaml
---
layout: page-fullwidth
title: Landing Page
permalink: /landing/
description: Special landing page
show_meta: false
breadcrumb: false
noindex: true
---
```

### Search Page

```yaml
---
layout: page
title: Search
permalink: /search/
show_meta: false
breadcrumb: true
---

{% include _google_search.html %}
```

### 404 Error Page

```yaml
---
layout: page
title: Page Not Found
permalink: /404.html
sitemap: false
show_meta: false
breadcrumb: false
---

# 404 - Page Not Found

The page you're looking for doesn't exist.

[Return Home](/)
```

### Redirect Page

```yaml
---
layout: redirect
redirect:
  to: /new-location/
---
```

---

## Homepage

### Standard Homepage

```yaml
---
layout: frontpage
title: Welcome
permalink: /
homepage: true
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
widget3:
  title: Latest News
  url: /blog/
  image: news.jpg
  text: Read our latest updates
callforaction:
  url: /signup/
  text: Get Started Now
  style: success
---
```

### Minimal Homepage

```yaml
---
layout: frontpage
title: Welcome
permalink: /
homepage: true
---

# Welcome to Our Site

This is the homepage content.
```

---

## Special Pages

### Blog Archive

```yaml
---
layout: page
title: Blog Archive
permalink: /blog/archive/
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

### Tag Index

```yaml
---
layout: page
title: Tags
permalink: /tags/
---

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

### Category Index

```yaml
---
layout: page
title: Categories
permalink: /categories/
---

{% for category in site.categories %}
  <h2>{{ category[0] }}</h2>
  <ul>
    {% for post in category[1] %}
      <li>
        <a href="{{ post.url }}">{{ post.title }}</a>
      </li>
    {% endfor %}
  </ul>
{% endfor %}
```

---

## Drafts

### Draft Post

```yaml
---
layout: post
title: Draft Post Title
date: 2024-01-15 10:00:00 +0000
categories: category
published: false
---

This is a draft post that won't be published.
```

### Work in Progress

```yaml
---
layout: post
title: WIP Post
published: false
---

Post content under construction...
```

---

## SEO Optimized

### SEO-Optimized Post

```yaml
---
layout: post
title: Complete Guide to Topic
date: 2024-01-15 10:00:00 +0000
categories: guides
tags:
  - guide
  - tutorial
description: "Complete guide covering everything you need to know about topic"
image:
  title: guide-header.jpg
  thumb: guide-thumb.jpg
  caption: "Header image"
canonical: https://original-site.com/post/
---
```

### SEO-Optimized Page

```yaml
---
layout: page
title: Service Name | Company Name
permalink: /service/
description: "Professional service description for search engines"
image:
  title: service-header.jpg
noindex: false
nofollow: false
---
```

---

## Social Media Ready

### Open Graph Ready Post

```yaml
---
layout: post
title: Shareable Post
date: 2024-01-15 10:00:00 +0000
description: "Description for social sharing"
image:
  title: social-share.jpg
  thumb: social-thumb.jpg
---
```

---

## Accessibility Focused

### Accessible Page

```yaml
---
layout: page
title: Accessible Page
permalink: /accessible/
description: "Page with accessibility in mind"
lang: en
---
```

---

## Multi-language

### English Version

```yaml
---
layout: page
title: Page Title
permalink: /en/page/
lang: en
---
```

### German Version

```yaml
---
layout: page
title: Seitentitel
permalink: /de/seite/
lang: de
---
```

---

## Tips for Using Templates

### 1. Copy and Modify

Copy the template that best matches your needs and modify the values.

### 2. Keep Consistent

Use consistent front matter structure across similar content types.

### 3. Remove Unused

Remove any variables you don't need for cleaner front matter.

### 4. Add Custom

Add custom variables as needed for your specific use case.

### 5. Validate YAML

Always validate YAML syntax after editing:

```bash
ruby -ryaml -e "YAML.load_file('file.md')"
```

---

## Related Documents

- **Front Matter Reference:** [`front-matter-vars.md`](front-matter-vars.md)
- **Pages:** [`pages.md`](pages.md)
- **Posts:** [`posts.md`](posts.md)
- **Liquid Cookbook:** [`liquid-cookbook.md`](liquid-cookbook.md)
