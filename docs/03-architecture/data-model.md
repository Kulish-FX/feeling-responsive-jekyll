# Data Model

## Overview

Feeling Responsive uses YAML data files in `_data/` to manage structured content separately from pages and posts.

---

## Data Directory Structure

```
_data/
├── authors.yml           # Author profiles
├── language.yml          # English translations
├── language_de.yml       # German translations
├── navigation.yml        # Site navigation
├── network.yml           # Footer network links
├── services.yml          # Footer services
└── socialmedia.yml       # Social media profiles
```

---

## authors.yml

### Purpose

Store author information for blog posts and content attribution.

### Structure

```yaml
author_key:
  name: Full Name
  siterole: Role/Title
  uri: Personal website URL
  twitter: Twitter handle
  avatar: avatar.jpg (optional)
```

### Example

```yaml
moritz:
  name: Moritz Sauer
  siterole: Developer
  uri: https://phlow.de/
  twitter: phlow

john:
  name: John Doe
  siterole: Content Writer
  twitter: johndoe
  avatar: john.jpg
```

### Usage in Templates

```liquid
{# Get author by key #}
{% assign author = site.data.authors[page.author] %}

{# Display author info #}
{% if author %}
  <div class="author-meta">
    <span class="author-name">{{ author.name }}</span>
    <span class="author-role">{{ author.siterole }}</span>
    {% if author.twitter %}
      <a href="https://twitter.com/{{ author.twitter }}">
        @{{ author.twitter }}
      </a>
    {% endif %}
  </div>
{% endif %}
```

### Usage in Front Matter

```yaml
---
layout: post
title: My Post
author: moritz  # References author_key
---
```

---

## language.yml / language_de.yml

### Purpose

Store UI translations for internationalization.

### Structure

```yaml
key: "Translation string"
```

### Example (English)

```yaml
read_more: "Read more"
share: "Share"
next: "Next"
previous: "Previous"
written_by: "Written by"
posted_by: "Posted by"
on_date: "on"
categories: "Categories"
tags: "Tags"
comments: "Comments"
search: "Search"
search_placeholder: "Type and hit enter..."
loading: "Loading..."
```

### Example (German)

```yaml
# language_de.yml
read_more: "Mehr lesen"
share: "Teilen"
next: "Weiter"
previous: "Zurück"
written_by: "Geschrieben von"
```

### Usage in Templates

```liquid
{# Direct access #}
{{ site.data.language.read_more }}

{# In links #}
<a href="{{ post.url }}">
  {{ site.data.language.read_more }} →
</a>

{# Conditional language #}
{% if site.language == "de" %}
  {% assign lang = site.data.language_de %}
{% else %}
  {% assign lang = site.data.language %}
{% endif %}

{{ lang.read_more }}
```

### Supported Languages

| File | Language | Code |
|------|----------|------|
| `language.yml` | English | en |
| `language_de.yml` | German | de |

### Adding New Languages

1. Create `_data/language_xx.yml`
2. Copy all keys from `language.yml`
3. Translate values
4. Update language selector (if applicable)

---

## navigation.yml

### Purpose

Define site navigation structure including dropdown menus.

### Structure

```yaml
- title: Menu Text
  url: /path/
  side: left  # or right
  dropdown:  # Optional
    - title: Submenu Item
      url: /subpath/
```

### Example

```yaml
# Left navigation
- title: Start
  url: "/"
  side: left

- title: Templates
  url: "/design/"
  side: left
  dropdown:
    - title: Grid & Colors
      url: "/design/grid/"
    - title: Typography
      url: "/design/typography/"
    - title: Headers
      url: "/headers/"

- title: Blog
  url: "/blog/"
  side: left

- title: Documentation
  url: "/documentation/"
  side: left

# Right navigation
- title: Search
  url: "/search/"
  side: right

- title: About
  url: "/about/"
  side: right
```

### Usage in Templates

```liquid
{# Iterate navigation #}
{% for link in site.data.navigation %}
  <li class="{% if page.url contains link.url %}active{% endif %}">
    <a href="{{ link.url }}">{{ link.title }}</a>
    
    {% if link.dropdown %}
      <ul class="dropdown">
        {% for dropdown_item in link.dropdown %}
          <li>
            <a href="{{ dropdown_item.url }}">
              {{ dropdown_item.title }}
            </a>
          </li>
        {% endfor %}
      </ul>
    {% endif %}
  </li>
{% endfor %}
```

### Navigation Sides

| Side | Description |
|------|-------------|
| `left` | Left side of top bar |
| `right` | Right side of top bar |

### Active State

Navigation items are marked active when `page.url` contains the link URL.

---

## services.yml

### Purpose

Footer service links (About, Contact, etc.).

### Structure

```yaml
- name: Display Name
  url: /path/
  title: Tooltip/Title attribute
```

### Example

```yaml
- name: About
  url: /about/
  title: About the theme

- name: Contact
  url: /contact/
  title: Get in touch

- name: Documentation
  url: /documentation/
  title: View documentation

- name: Changelog
  url: /changelog/
  title: Version history
```

### Usage in Templates

```liquid
{% for service in site.data.services %}
  <a href="{{ service.url }}" title="{{ service.title }}">
    {{ service.name }}
  </a>
{% endfor %}
```

---

## network.yml

### Purpose

Footer network/credit links (platform attributions).

### Structure

```yaml
- name: Display Name
  url: https://external-site.com/
  class: icon-class
  title: Tooltip/Title attribute
```

### Example

```yaml
- name: Jekyll
  url: https://jekyllrb.com/
  class: icon-jekyll
  title: Powered by Jekyll

- name: GitHub
  url: https://github.com/
  class: icon-github
  title: Fork me on GitHub

- name: Foundation
  url: https://foundation.zurb.com/
  class: icon-foundation
  title: Built with Foundation
```

### Usage in Templates

```liquid
{% for network in site.data.network %}
  <a href="{{ network.url }}" 
     class="{{ network.class }}" 
     title="{{ network.title }}">
    {{ network.name }}
  </a>
{% endfor %}
```

---

## socialmedia.yml

### Purpose

Social media profile links for footer/header.

### Structure

```yaml
- name: Platform Name
  url: https://platform.com/username
  class: icon-class
  title: Tooltip/Title attribute
```

### Example

```yaml
- name: Twitter
  url: https://twitter.com/username
  class: icon-twitter
  title: Follow on Twitter

- name: GitHub
  url: https://github.com/username
  class: icon-github
  title: View on GitHub

- name: LinkedIn
  url: https://linkedin.com/in/username
  class: icon-linkedin
  title: Connect on LinkedIn

- name: Facebook
  url: https://facebook.com/username
  class: icon-facebook
  title: Like on Facebook

- name: Instagram
  url: https://instagram.com/username
  class: icon-instagram
  title: Follow on Instagram
```

### Usage in Templates

```liquid
{% for social in site.data.socialmedia %}
  <a href="{{ social.url }}" 
     class="{{ social.class }}" 
     title="{{ social.title }}"
     rel="me">
    {{ social.name }}
  </a>
{% endfor %}
```

### rel="me"

The `rel="me"` attribute is used for:
- Webmention verification
- Social profile verification
- SEO benefits

---

## Data Access Patterns

### Direct Access

```liquid
{{ site.data.authors.moritz.name }}
```

### Dynamic Access

```liquid
{% assign author = site.data.authors[page.author] %}
{{ author.name }}
```

### Iteration

```liquid
{% for item in site.data.services %}
  {{ item.name }}
{% endfor %}
```

### Nested Data

```liquid
{% for link in site.data.navigation %}
  {% if link.dropdown %}
    {% for subitem in link.dropdown %}
      {{ subitem.title }}
    {% endfor %}
  {% endif %}
{% endfor %}
```

### Filtering

```liquid
{% assign left_nav = site.data.navigation | where: "side", "left" %}
```

### Size Check

```liquid
{% if site.data.socialmedia.size > 0 %}
  <!-- Show social links -->
{% endif %}
```

---

## Creating New Data Files

### Step 1: Create File

Create `_data/mydata.yml`:

```yaml
- name: Item 1
  value: 100
  
- name: Item 2
  value: 200
```

### Step 2: Access in Templates

```liquid
{% for item in site.data.mydata %}
  {{ item.name }}: {{ item.value }}
{% endfor %}
```

---

## Best Practices

### 1. Use Descriptive Keys

```yaml
# Good
author_key:
  name: John Doe

# Bad
jd:
  n: John Doe
```

### 2. Keep Structure Consistent

All items in a data file should have the same structure.

### 3. Use Comments

```yaml
# Navigation - Left side
- title: Home
  url: /
  side: left

# Navigation - Right side
- title: Search
  url: /search/
  side: right
```

### 4. Validate YAML

```bash
ruby -ryaml -e "puts YAML.load_file('_data/navigation.yml')"
```

### 5. Document Structure

Keep a reference of data file structures (this document).

---

## Troubleshooting

### Issue: Data Not Loading

**Cause:** File not in `_data/` or invalid YAML

**Solution:** Check location and validate syntax

### Issue: Key Not Found

**Cause:** Typo in key name

**Solution:** Verify key exists in data file

### Issue: Nested Data Not Accessing

**Cause:** Wrong access pattern

**Solution:** Use hash iteration for nested structures

---

## Related Documents

- **Configuration:** [`configuration.md`](configuration.md)
- **Data Files:** `../02-jekyll-fundamentals/data-files.md`
- **Navigation:** `../05-components/navigation.md`
