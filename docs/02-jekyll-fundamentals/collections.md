# Collections Guide

## Overview

Collections allow you to group related content in Jekyll beyond standard posts and pages. Examples include team members, tutorials, products, or documentation pages.

---

## Creating a Collection

### Step 1: Define in `_config.yml`

**Basic definition (no output):**
```yaml
collections:
  tutorials:
```

**With output (creates individual pages):**
```yaml
collections:
  tutorials:
    output: true
```

**With metadata:**
```yaml
collections:
  tutorials:
    output: true
    sort_by: lesson
    order:
      - introduction.md
      - basics.md
      - advanced.md
```

### Step 2: Create Directory

Create a folder with underscore prefix matching the collection name:

```
_tutorials/
```

### Step 3: Add Content Files

**`_tutorials/introduction.md`:**
```markdown
---
title: Introduction
lesson: 1
---

# Welcome to the Tutorial

Content here...
```

**Important:** Files need front matter to be processed by Jekyll.

---

## Accessing Collections

### Iterate Over Collection

```liquid
{% for tutorial in site.tutorials %}
  <h2>{{ tutorial.title }}</h2>
  <p>{{ tutorial.content | markdownify }}</p>
{% endfor %}
```

### With Links

```liquid
{% for tutorial in site.tutorials %}
  <article>
    <h2>
      <a href="{{ tutorial.url }}">
        {{ tutorial.title }}
      </a>
    </h2>
    {{ tutorial.excerpt }}
  </article>
{% endfor %}
```

### Access Collection Metadata

```liquid
{% for collection in site.collections %}
  {{ collection.label }}    {# Collection name #}
  {{ collection.docs }}     {# Array of documents #}
  {{ collection.output }}   {# Output enabled? #}
{% endfor %}
```

### Find Specific Collection

```liquid
{% assign tutorials = site.collections | where: "label", "tutorials" | first %}
```

---

## Document Attributes

| Attribute | Description |
|-----------|-------------|
| `content` | Unrendered content |
| `output` | Rendered output HTML |
| `path` | Full path to source file |
| `relative_path` | Path relative to site root |
| `url` | URL of rendered page |
| `collection` | Collection name |
| `date` | Document date (if set) |
| `title` | Title from front matter |

---

## Configuration Options

### Output Control

```yaml
collections:
  tutorials:
    output: true   # Creates individual pages
```

Without `output: true`, documents are accessible in templates but not rendered as pages.

### Custom Collections Directory

Store all collections in a custom directory:

```yaml
collections_dir: my_collections
```

Structure becomes:
```
my_collections/
├── _tutorials/
├── _recipes/
└── _books/
```

**Warning:** If using `collections_dir`, move `_drafts` and `_posts` into it too.

### Sorting

**By front matter key:**
```yaml
collections:
  tutorials:
    sort_by: lesson
```

**Manual ordering:**
```yaml
collections:
  tutorials:
    order:
      - introduction.md
      - basics.md
      - advanced/concepts.md
      - advanced/practice.md
```

**Note:** `order` takes precedence over `sort_by`.

---

## Feeling Responsive Collections

The theme uses collections for:

### Posts by Category

Posts are organized in category subdirectories:

```
_posts/
└── design/
    ├── 2014-07-09-post-left-sidebar.md
    ├── 2014-07-10-breadcrumb.md
    └── ...
```

Access by category:
```liquid
{% for post in site.categories.design %}
  {{ post.title }}
{% endfor %}
```

### Custom Include Collections

The theme provides includes for listing collections:

```liquid
{% include list-collection collection="tutorials" %}
```

---

## Common Patterns

### Table of Contents

```liquid
<nav class="toc">
  <h3>Contents</h3>
  <ol>
    {% for doc in site.tutorials %}
      <li>
        <a href="{{ doc.url }}" 
           class="{% if page.url == doc.url %}active{% endif %}">
          {{ doc.title }}
        </a>
      </li>
    {% endfor %}
  </ol>
</nav>
```

### Previous/Next Navigation

```liquid
{% assign current_index = 0 %}
{% for doc in site.tutorials %}
  {% if doc.url == page.url %}
    {% assign current_index = forloop.index0 %}
  {% endif %}
{% endfor %}

{% assign prev_index = current_index | minus: 1 %}
{% assign next_index = current_index | plus: 1 %}

{% if prev_index >= 0 %}
  {% assign prev_doc = site.tutorials[prev_index] %}
  <a href="{{ prev_doc.url }}">← {{ prev_doc.title }}</a>
{% endif %}

{% if next_index < site.tutorials.size %}
  {% assign next_doc = site.tutorials[next_index] %}
  <a href="{{ next_doc.url }}">{{ next_doc.title }} →</a>
{% endif %}
```

### Filter by Property

```liquid
{% assign beginner_tutorials = site.tutorials | where: "level", "beginner" %}
```

### Group by Category

```liquid
{% assign grouped = site.tutorials | group_by: "category" %}

{% for group in grouped %}
  <h2>{{ group.name }}</h2>
  {% for tutorial in group.items %}
    {{ tutorial.title }}
  {% endfor %}
{% endfor %}
```

---

## Use Cases

### Team Members

```yaml
# _config.yml
collections:
  team:
    output: true
```

```
_team/
├── john.md
├── jane.md
└── bob.md
```

```markdown
---
# _team/john.md
title: John Doe
role: Developer
avatar: john.jpg
---

Bio and details...
```

### Documentation

```yaml
# _config.yml
collections:
  docs:
    output: true
    sort_by: order
```

```
_docs/
├── 01-getting-started.md
├── 02-installation.md
├── 03-configuration.md
└── 04-deployment.md
```

### Products

```yaml
# _config.yml
collections:
  products:
    output: true
```

```
_products/
├── product-a.md
├── product-b.md
└── product-c.md
```

### Events

```yaml
# _config.yml
collections:
  events:
    output: true
    sort_by: date
```

```
_events/
├── 2024-03-15-conference.md
├── 2024-04-20-workshop.md
└── 2024-05-10-meetup.md
```

---

## Permalinks for Collections

### Default Structure

Collections use: `/:collection/:name/`

Example: `/tutorials/introduction/`

### Custom Permalink

**In collection config:**
```yaml
collections:
  tutorials:
    output: true
    permalink: /learn/:name/
```

**In front matter:**
```markdown
---
title: Introduction
permalink: /custom-url/
---
```

---

## Drafts in Collections

Use `published: false` to prevent rendering:

```markdown
---
title: Work in Progress
published: false
---
```

---

## Future Dating

Future-dated documents only render if `site.future` is true (except for `posts` collection).

```markdown
---
title: Upcoming Tutorial
date: 2025-01-01
---
```

---

## Best Practices

### 1. Naming Conventions

```yaml
# Good - descriptive names
collections:
  team_members:
  documentation:
  products:

# Avoid - vague names
collections:
  stuff:
  items:
```

### 2. Always Include Front Matter

Files without front matter are treated as static files.

### 3. Use Output Sparingly

Set `output: true` only if you need individual pages.

### 4. Document Collection Structure

Keep a reference of collections and their purposes.

### 5. Filter Posts Collection

When iterating all collections, filter out `posts`:

```liquid
{% for collection in site.collections %}
  {% if collection.label != "posts" %}
    {{ collection.label }}
  {% endif %}
{% endfor %}
```

---

## Common Issues

### Issue: Collection Not Rendering

**Cause:** `output: true` not set or missing front matter

**Solution:** Add `output: true` and ensure front matter exists

### Issue: Wrong Directory Name

**Cause:** Directory name doesn't match collection name

**Solution:** Ensure `_collectionname/` matches `collectionname:` in config

### Issue: Sorting Not Working

**Cause:** Front matter key doesn't exist or typo

**Solution:** Verify key exists in all documents

---

## Related Documents

- **Core Concepts:** [`core-concepts.md`](core-concepts.md)
- **Data Files:** [`data-files.md`](data-files.md)
- **Posts:** `../07-content-management/posts.md`

---

## External Resources

- [Jekyll Collections Docs](https://jekyllrb.com/docs/collections/)
