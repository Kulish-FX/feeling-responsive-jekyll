# Liquid Templating Guide

## Overview

Liquid is the templating language used by Jekyll. It allows you to create dynamic content in your templates while keeping the template logic separate from content.

---

## Syntax

### Output Tags

Print variable values:

```liquid
{{ variable }}
{{ page.title }}
{{ site.data.authors[0].name }}
```

### Logic Tags

Control flow and logic:

```liquid
{% if condition %}
  Content
{% endif %}

{% for item in collection %}
  {{ item }}
{% endfor %}
```

### Comments

```liquid
{# This is a comment #}
```

---

## Objects

### Site Object

| Object | Description |
|--------|-------------|
| `site.title` | Site title from config |
| `site.url` | Site URL from config |
| `site.baseurl` | Base URL (subdirectory) |
| `site.posts` | All blog posts |
| `site.pages` | All pages |
| `site.categories.CATEGORY` | Posts in category |
| `site.tags.TAG` | Posts with tag |
| `site.data.FILENAME` | Data file contents |
| `site.collections` | All collections |
| `site.time` | Current time |

### Page Object

| Object | Description |
|--------|-------------|
| `page.title` | Page title |
| `page.content` | Rendered content |
| `page.excerpt` | Page excerpt |
| `page.url` | Page URL |
| `page.path` | Source file path |
| `page.date` | Page date |
| `page.layout` | Layout name |
| `page.categories` | Categories |
| `page.tags` | Tags |

### Post Object

Same as page object, plus:

| Object | Description |
|--------|-------------|
| `post.next` | Next post |
| `post.previous` | Previous post |
| `post.categories` | Post categories |
| `post.tags` | Post tags |

### Content Object

| Object | Description |
|--------|-------------|
| `content` | Rendered page content (in layouts) |
| `content | strip_html` | Content without HTML |

---

## Filters

### String Filters

| Filter | Example | Output |
|--------|---------|--------|
| `upcase` | `{{ "hello" \| upcase }}` | HELLO |
| `downcase` | `{{ "HELLO" \| downcase }}` | hello |
| `capitalize` | `{{ "hello" \| capitalize }}` | Hello |
| `truncate` | `{{ text \| truncate: 50 }}` | First 50 chars + ... |
| `truncatewords` | `{{ text \| truncatewords: 10 }}` | First 10 words |
| `strip` | `{{ text \| strip }}` | Remove whitespace |
| `strip_html` | `{{ html \| strip_html }}` | Remove HTML tags |
| `escape` | `{{ "<br>" \| escape }}` | &lt;br&gt; |
| `replace` | `{{ text \| replace: "a", "b" }}` | Replace all |
| `replace_first` | `{{ text \| replace_first: "a", "b" }}` | Replace first |
| `remove` | `{{ text \| remove: " " }}` | Remove all |
| `remove_first` | `{{ text \| remove_first: " " }}` | Remove first |
| `split` | `{{ text \| split: "," }}` | Split into array |
| `append` | `{{ "a" \| append: "b" }}` | ab |
| `prepend` | `{{ "b" \| prepend: "a" }}` | ab |

### Array Filters

| Filter | Example | Output |
|--------|---------|--------|
| `size` | `{{ array \| size }}` | Array length |
| `first` | `{{ array \| first }}` | First element |
| `last` | `{{ array \| last }}` | Last element |
| `join` | `{{ array \| join: ", " }}` | Join with separator |
| `sort` | `{{ array \| sort }}` | Sort alphabetically |
| `sort_natural` | `{{ array \| sort_natural }}` | Case-insensitive sort |
| `uniq` | `{{ array \| uniq }}` | Remove duplicates |
| `reverse` | `{{ array \| reverse }}` | Reverse order |
| `map` | `{{ posts \| map: "title" }}` | Extract property |
| `where` | `{{ posts \| where: "draft", false }}` | Filter |
| `where_exp` | `{{ posts \| where_exp: "p", "p.draft" }}` | Filter with expression |

### Date Filters

| Filter | Example | Output |
|--------|---------|--------|
| `date` | `{{ post.date \| date: "%B %d, %Y" }}` | January 15, 2024 |
| `date_to_xmlschema` | `{{ post.date \| date_to_xmlschema }}` | ISO 8601 |
| `date_to_rfc822` | `{{ post.date \| date_to_rfc822 }}` | RFC 822 |
| `date_to_string` | `{{ post.date \| date_to_string }}` | 15 Jan 2024 |
| `date_to_long_string` | `{{ post.date \| date_to_long_string }}` | 15 January 2024 |

### Math Filters

| Filter | Example | Output |
|--------|---------|--------|
| `plus` | `{{ 5 \| plus: 3 }}` | 8 |
| `minus` | `{{ 5 \| minus: 3 }}` | 2 |
| `times` | `{{ 5 \| times: 3 }}` | 15 |
| `divided_by` | `{{ 6 \| divided_by: 2 }}` | 3 |
| `modulo` | `{{ 7 \| modulo: 3 }}` | 1 |
| `abs` | `{{ -5 \| abs }}` | 5 |
| `ceil` | `{{ 4.2 \| ceil }}` | 5 |
| `floor` | `{{ 4.8 \| floor }}` | 4 |
| `round` | `{{ 4.5 \| round }}` | 5 |

### URL Filters

| Filter | Example | Output |
|--------|---------|--------|
| `url_encode` | `{{ "a b" \| url_encode }}` | a%20b |
| `url_decode` | `{{ "a%20b" \| url_decode }}` | a b |
| `cgi_escape` | `{{ "a b" \| cgi_escape }}` | a%20b |
| `uri_escape` | `{{ "a b" \| uri_escape }}` | a%20b |
| `slugify` | `{{ "Hello World" \| slugify }}` | hello-world |
| `relative_url` | `{{ "/css/main.css" \| relative_url }}` | Relative URL |
| `absolute_url` | `{{ "/css/main.css" \| absolute_url }}` | Full URL |

### Markdown & Syntax

| Filter | Example | Output |
|--------|---------|--------|
| `markdownify` | `{{ "**bold**" \| markdownify }}` | **bold** |
| `highlight` | `{{ code \| highlight: "ruby" }}` | Syntax highlighted |

---

## Tags

### Control Flow

#### if / else

```liquid
{% if condition %}
  Content
{% elsif other_condition %}
  Other content
{% else %}
  Default content
{% endif %}
```

#### Operators

```liquid
==  # Equal
!=  # Not equal
>   # Greater than
<   # Less than
>=  # Greater or equal
<=  # Less or equal
or  # Logical OR
and # Logical AND
contains  # Array/string contains
```

#### case / when

```liquid
{% case template %}
  {% when "layout1" %}
    Layout 1
  {% when "layout2" %}
    Layout 2
  {% else %}
    Default
{% endcase %}
```

### Loops

#### for

```liquid
{% for post in site.posts %}
  <h2>{{ post.title }}</h2>
{% endfor %}
```

#### Loop Properties

```liquid
{% for item in array %}
  {{ forloop.index }}      {# Current iteration (1-based) #}
  {{ forloop.index0 }}     {# Current iteration (0-based) #}
  {{ forloop.first }}      {# Is first iteration? #}
  {{ forloop.last }}       {# Is last iteration? #}
  {{ forloop.length }}     {# Total items #}
{% endfor %}
```

#### Loop Modifiers

```liquid
{# Limit iterations #}
{% for post in site.posts limit: 5 %}

{# Skip first iterations #}
{% for post in site.posts offset: 3 %}

{# Reverse order #}
{% for post in site.posts reversed %}

{# Combined #}
{% for post in site.posts limit: 5 offset: 2 reversed %}
```

#### Nested Loops

```liquid
{% for category in site.categories %}
  <h2>{{ category[0] }}</h2>
  {% for post in category[1] %}
    {{ post.title }}
  {% endfor %}
{% endfor %}
```

#### Break and Continue

```liquid
{% for post in site.posts %}
  {% if post.draft %}
    {% continue %}
  {% endif %}
  
  {% if post.title == "Stop" %}
    {% break %}
  {% endif %}
{% endfor %}
```

### Variables

#### assign

```liquid
{% assign name = "John" %}
{{ name }}  {# John #}
```

#### capture

```liquid
{% capture greeting %}Hello, {{ name }}!{% endcapture %}
{{ greeting }}
```

#### increment / decrement

```liquid
{% increment my_counter %}  {# 0 #}
{% increment my_counter %}  {# 1 #}
{% decrement my_counter %}  {# 0 #}
```

### Includes

```liquid
{# Basic include #}
{% include footer.html %}

{# With parameters #}
{% include alert warning="Important!" %}

{# With variable parameters #}
{% include my-include.html title=page.title author="John" %}
```

### Comments

```liquid
{# This is a comment and won't appear in output #}
```

---

## Common Patterns

### List Recent Posts

```liquid
{% for post in site.posts limit: 5 %}
  <article>
    <h2><a href="{{ post.url }}">{{ post.title }}</a></h2>
    <time>{{ post.date | date: "%B %d, %Y" }}</time>
    {{ post.excerpt }}
  </article>
{% endfor %}
```

### Filter by Category

```liquid
{% for post in site.categories.design %}
  {{ post.title }}
{% endfor %}
```

### Filter by Tag

```liquid
{% for post in site.tags.jekyll %}
  {{ post.title }}
{% endfor %}
```

### Group by Year

```liquid
{% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" %}

{% for year in posts_by_year %}
  <h2>{{ year.name }}</h2>
  {% for post in year.items %}
    {{ post.title }}
  {% endfor %}
{% endfor %}
```

### Conditional Include

```liquid
{% if page.sidebar %}
  {% include sidebar.html %}
{% endif %}
```

### Check if Array Contains

```liquid
{% if page.categories contains "tech" %}
  Tech post
{% endif %}
```

### String Manipulation

```liquid
{# Truncate for excerpt #}
{{ post.content | strip_html | truncatewords: 30 }}

{# Create slug #}
{{ page.title | slugify }}

{# Replace characters #}
{{ page.title | replace: " ", "-" | downcase }}
```

### Date Formatting

```liquid
{# Full date #}
{{ post.date | date: "%B %d, %Y" }}

{# Short date #}
{{ post.date | date: "%Y-%m-%d" }}

{# Time #}
{{ post.date | date: "%H:%M" }}
```

### Pagination

```liquid
{% for post in paginator.posts %}
  {{ post.title }}
{% endfor %}

{# Pagination links #}
{% if paginator.previous_page %}
  <a href="{{ paginator.previous_page_path }}">Previous</a>
{% endif %}

{% if paginator.next_page %}
  <a href="{{ paginator.next_page_path }}">Next</a>
{% endif %}
```

### Access Data Files

```liquid
{# Simple array #}
{% for member in site.data.members %}
  {{ member.name }}
{% endfor %}

{# Keyed data #}
{% assign author = site.data.authors[page.author_key] %}
{{ author.name }}
```

### Nested Data

```liquid
{% for org_hash in site.data.orgs %}
  {% assign org = org_hash[1] %}
  {{ org.name }}
{% endfor %}
```

---

## Feeling Responsive Specific Patterns

### Navigation Active State

```liquid
{% if page.url contains '/design/' %}
  <li class="active">
{% endif %}
```

### Breadcrumb

```liquid
{% include _breadcrumb.html %}
```

### Post Metadata

```liquid
{% include _meta_information.html %}
```

### Gallery

```liquid
{% include gallery %}
```

### Alert Box

```liquid
{% include alert warning="Warning message" %}
{% include alert info="Info message" %}
{% include alert success="Success message" %}
```

### List Posts

```liquid
{% include list-posts entries=5 category="design" %}
```

### Next/Previous Post

```liquid
{% include next-previous-post-in-category %}
```

---

## Best Practices

### 1. Use Filters for Formatting

```liquid
{# Good #}
{{ post.date | date: "%B %d, %Y" }}

{# Bad - don't format in config #}
```

### 2. Limit Loop Iterations

```liquid
{# Good - limit for performance #}
{% for post in site.posts limit: 10 %}

{# Bad - could be slow #}
{% for post in site.posts %}
```

### 3. Use where Filter

```liquid
{# Good #}
{% assign published_posts = site.posts | where: "published", true %}

{# Bad #}
{% for post in site.posts %}
  {% if post.published %}
  {% endif %}
{% endfor %}
```

### 4. Escape User Content

```liquid
{{ page.title | escape }}
```

### 5. Use Comments for Complex Logic

```liquid
{# Calculate read time #}
{% assign words = content | number_of_words %}
{% assign minutes = words | divided_by: 200 %}
```

---

## Debugging

### Print Variable

```liquid
<pre>{{ my_variable | jsonify }}</pre>
```

### Print All Site Data

```liquid
<pre>{{ site | jsonify }}</pre>
```

### Check Variable Exists

```liquid
{% if my_variable %}
  Exists
{% else %}
  Doesn't exist
{% endif %}
```

---

## Related Documents

- **Core Concepts:** [`core-concepts.md`](core-concepts.md)
- **Front Matter:** [`front-matter.md`](front-matter.md)
- **Cookbook:** `../99-references/liquid-cookbook.md`

---

## External Resources

- [Liquid Documentation](https://shopify.github.io/liquid/)
- [Jekyll Liquid Reference](https://jekyllrb.com/docs/liquid/)
