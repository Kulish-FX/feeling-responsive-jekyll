# Data Files Guide

## Overview

Jekyll allows you to store structured data in the `_data/` directory and access it via Liquid templates through `site.data`.

---

## Supported Formats

| Format | Extension | Use Case |
|--------|-----------|----------|
| **YAML** | `.yml`, `.yaml` | Most common, human-readable |
| **JSON** | `.json` | API data, programmatic |
| **CSV** | `.csv` | Tabular data, spreadsheets |
| **TSV** | `.tsv` | Tabular data, tab-separated |

---

## Creating Data Files

### Basic Data File

Create a file in `_data/`:

**`_data/members.yml`:**
```yaml
- name: Eric Mill
  github: konklone
  role: Developer

- name: Parker Moore
  github: parkr
  role: Designer
```

**Access in templates:**
```liquid
{% for member in site.data.members %}
  <li>
    <a href="https://github.com/{{ member.github }}">
      {{ member.name }} ({{ member.role }})
    </a>
  </li>
{% endfor %}
```

### Equivalent CSV

**`_data/members.csv`:**
```csv
name,github,role
Eric Mill,konklone,Developer
Parker Moore,parkr,Designer
```

---

## Nested Data (Subfolders)

Organize data in subfolders. Each folder becomes part of the namespace:

```
_data/
└── orgs/
    ├── jekyll.yml
    └── doeorg.yml
```

**`_data/orgs/jekyll.yml`:**
```yaml
username: jekyll
name: Jekyll
members:
  - name: Tom Preston-Werner
    github: mojombo
  - name: Parker Moore
    github: parkr
```

**Access:**
```liquid
{% for org_hash in site.data.orgs %}
  {% assign org = org_hash[1] %}
  <li>
    <a href="https://github.com/{{ org.username }}">
      {{ org.name }}
    </a>
    ({{ org.members | size }} members)
  </li>
{% endfor %}
```

---

## Keyed Data Files

For lookup by key (useful for authors, settings):

**`_data/people.yml`:**
```yaml
dave:
  name: David Smith
  twitter: DavidSilvaSmith
  bio: Developer and writer

john:
  name: John Doe
  twitter: johndoe
  bio: Designer
```

**Access:**
```liquid
{% assign author = site.data.people[page.author_key] %}
<a rel="author" href="https://twitter.com/{{ author.twitter }}">
  {{ author.name }}
</a>
```

---

## Feeling Responsive Data Files

### authors.yml

Author profiles for blog posts:

```yaml
moritz:
  name: Moritz Sauer
  siterole: Developer
  uri: https://phlow.de/
  twitter: phlow
  avatar: moritz.jpg

oleksii:
  name: Oleksii Shkurpela
  siterole: Contributor
  twitter: user_handle
```

**Usage:**
```liquid
{% assign author = site.data.authors[page.author] %}
{% if author %}
  <p>By {{ author.name }} (@{{ author.twitter }})</p>
{% endif %}
```

---

### language.yml / language_de.yml

UI translations:

```yaml
# English (language.yml)
read_more: "Read more"
share: "Share"
next: "Next"
previous: "Previous"

# German (language_de.yml)
read_more: "Mehr lesen"
share: "Teilen"
next: "Weiter"
previous: "Zurück"
```

**Usage:**
```liquid
<a href="{{ post.url }}">{{ site.data.language.read_more }}</a>
```

---

### navigation.yml

Site navigation structure:

```yaml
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

- title: Blog
  url: "/blog/"
  side: left

- title: Search
  url: "/search/"
  side: right
```

**Usage:**
```liquid
{% for link in site.data.navigation %}
  <li class="{% if page.url contains link.url %}active{% endif %}">
    <a href="{{ link.url }}">{{ link.title }}</a>
    {% if link.dropdown %}
      <ul class="dropdown">
        {% for dropdown_item in link.dropdown %}
          <li>
            <a href="{{ dropdown_item.url }}">{{ dropdown_item.title }}</a>
          </li>
        {% endfor %}
      </ul>
    {% endif %}
  </li>
{% endfor %}
```

---

### services.yml

Footer service links:

```yaml
- name: About
  url: /about/
  title: About the theme

- name: Contact
  url: /contact/
  title: Get in touch
```

**Usage:**
```liquid
{% for service in site.data.services %}
  <a href="{{ service.url }}" title="{{ service.title }}">
    {{ service.name }}
  </a>
{% endfor %}
```

---

### network.yml

Footer network/credit links:

```yaml
- name: Jekyll
  url: https://jekyllrb.com/
  class: icon-jekyll
  title: Powered by Jekyll

- name: GitHub
  url: https://github.com/
  class: icon-github
  title: Fork me on GitHub
```

**Usage:**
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

### socialmedia.yml

Social media profile links:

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
```

**Usage:**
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

---

## CSV/TSV Configuration

Configure CSV/TSV parsing in `_config.yml`:

```yaml
csv_reader:
  converters:
    - numeric
    - datetime
  headers: true
  encoding: utf-8

tsv_reader:
  converters:
    - all
  headers: false
```

### Converter Options

| Converter | Description |
|-----------|-------------|
| `integer` | Convert to integers |
| `float` | Convert to floats |
| `numeric` | Convert to numbers |
| `date` | Convert to dates |
| `date_time` | Convert to datetimes |
| `all` | Apply all converters |

---

## Common Patterns

### Lookup by Key

```liquid
{% assign author = site.data.authors[page.author] %}
{% if author %}
  <span class="author">{{ author.name }}</span>
{% endif %}
```

### Filter Data

```liquid
{% assign developers = site.data.team | where: "role", "developer" %}
```

### Nested Iteration

```liquid
{% for org_hash in site.data.orgs %}
  {% assign org = org_hash[1] %}
  <h2>{{ org.name }}</h2>
  <ul>
    {% for member in org.members %}
      <li>{{ member.name }}</li>
    {% endfor %}
  </ul>
{% endfor %}
```

### Join with External Data

```liquid
{% for post in site.posts %}
  {% assign author = site.data.authors[post.author] %}
  <article>
    <h2>{{ post.title }}</h2>
    <p>By {{ author.name }}</p>
  </article>
{% endfor %}
```

### Conditional Display

```liquid
{% if site.data.featured_products.size > 0 %}
  <section class="featured">
    {% for product in site.data.featured_products %}
      {{ product.name }}
    {% endfor %}
  </section>
{% endif %}
```

---

## Use Cases

### Team/Member Lists

```yaml
# _data/team.yml
- name: John Doe
  role: Developer
  avatar: john.jpg
  bio: Full-stack developer
  social:
    twitter: johndoe
    github: johndoe
```

### Navigation Menus

```yaml
# _data/navigation.yml
- title: Documentation
  url: /docs/
  dropdown:
    - title: Getting Started
      url: /docs/getting-started/
    - title: Configuration
      url: /docs/configuration/
```

### Product Catalogs

```yaml
# _data/products.yml
- name: Product A
  price: 99.99
  category: software
  features:
    - Feature 1
    - Feature 2
```

### Testimonials

```yaml
# _data/testimonials.yml
- name: Jane Smith
  company: Acme Inc
  quote: "Great product!"
  avatar: jane.jpg
```

### FAQ

```yaml
# _data/faq.yml
- question: How do I install?
  answer: Run `bundle install`
  category: installation

- question: How do I deploy?
  answer: Use `jekyll build`
  category: deployment
```

---

## Best Practices

### 1. Use Descriptive Filenames

```yaml
# Good
_data/team_members.yml
_data/navigation_main.yml

# Unclear
_data/data1.yml
_data/stuff.yml
```

### 2. Organize with Subfolders

```
_data/
├── navigation/
│   ├── main.yml
│   └── footer.yml
├── team/
│   ├── developers.yml
│   └── designers.yml
└── content/
    ├── faq.yml
    └── testimonials.yml
```

### 3. Avoid Duplicate Basenames

Don't have `members.yml` and `members.json` in the same directory.

### 4. Validate YAML

Use a YAML linter to catch syntax errors:

```bash
ruby -ryaml -e "puts YAML.load_file('_data/members.yml')"
```

### 5. Use Comments in YAML

```yaml
# Navigation structure
# Updated: 2024-01-15
- title: Home
  url: /
```

---

## Common Issues

### Issue: Data Not Loading

**Cause:** File not in `_data/` or invalid YAML

**Solution:** Check file location and validate YAML syntax

### Issue: Wrong Variable Names

**Cause:** Typo in data file or template

**Solution:** Double-check key names match exactly

### Issue: CSV Not Parsing

**Cause:** Missing headers or wrong encoding

**Solution:** Ensure first row is headers, check encoding

---

## Related Documents

- **Core Concepts:** [`core-concepts.md`](core-concepts.md)
- **Liquid:** [`liquid.md`](liquid.md)
- **Theme Data:** `../03-architecture/data-model.md`

---

## External Resources

- [Jekyll Data Files Docs](https://jekyllrb.com/docs/datafiles/)
