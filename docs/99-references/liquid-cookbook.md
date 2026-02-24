# Liquid Cookbook

## Common Patterns and Solutions

---

## Working with Posts

### List Recent Posts

```liquid
{% for post in site.posts limit: 5 %}
  <article>
    <h2><a href="{{ post.url }}">{{ post.title }}</a></h2>
    <time>{{ post.date | date: "%B %d, %Y" }}</time>
  </article>
{% endfor %}
```

### List Posts by Category

```liquid
{% for post in site.categories.design %}
  <a href="{{ post.url }}">{{ post.title }}</a>
{% endfor %}
```

### List Posts by Tag

```liquid
{% for post in site.tags.jekyll %}
  <a href="{{ post.url }}">{{ post.title }}</a>
{% endfor %}
```

### Exclude Current Post

```liquid
{% for post in site.posts %}
  {% unless post.url == page.url %}
    {{ post.title }}
  {% endunless %}
{% endfor %}
```

### Posts with Specific Tag

```liquid
{% assign tagged_posts = site.posts | where: "tags", "jekyll" %}
```

### Count Posts

```liquid
Total posts: {{ site.posts.size }}
Posts in category: {{ site.categories.design.size }}
Posts with tag: {{ site.tags.jekyll.size }}
```

---

## Date Formatting

### Common Formats

```liquid
<!-- January 15, 2024 -->
{{ post.date | date: "%B %d, %Y" }}

<!-- 15 Jan 2024 -->
{{ post.date | date: "%d %b %Y" }}

<!-- 2024-01-15 -->
{{ post.date | date: "%Y-%m-%d" }}

<!-- Jan 15, 2024 -->
{{ post.date | date: "%b %d, %Y" }}

<!-- 15/01/2024 -->
{{ post.date | date: "%d/%m/%Y" }}

<!-- Full weekday name -->
{{ post.date | date: "%A" }}

<!-- Abbreviated weekday -->
{{ post.date | date: "%a" }}

<!-- Month name -->
{{ post.date | date: "%B" }}

<!-- Year only -->
{{ post.date | date: "%Y" }}
```

### Time Ago

```liquid
{% assign seconds_ago = site.time | date: '%s' | minus: post.date | date: '%s' %}
{% assign days_ago = seconds_ago | divided_by: 86400 %}

{% if days_ago < 1 %}
  Today
{% elsif days_ago < 7 %}
  {{ days_ago }} days ago
{% else %}
  {{ post.date | date: "%B %d, %Y" }}
{% endif %}
```

---

## String Manipulation

### Truncate Text

```liquid
<!-- Truncate to 100 characters -->
{{ post.content | truncate: 100 }}

<!-- Truncate with custom ellipsis -->
{{ post.content | truncate: 100, '... read more' }}

<!-- Truncate words -->
{{ post.content | truncatewords: 30 }}
```

### Strip HTML

```liquid
{{ post.content | strip_html }}
```

### Create Slug

```liquid
{{ page.title | slugify }}
<!-- "My Title" → "my-title" -->

{{ page.title | slugify: "pretty" }}
<!-- "My Title" → "my-title" (with special chars) -->
```

### Replace Text

```liquid
{{ content | replace: "old", "new" }}
{{ content | replace_first: "old", "new" }}
```

### Remove Text

```liquid
{{ content | remove: "unwanted" }}
{{ content | remove_first: "unwanted" }}
```

### Split and Join

```liquid
<!-- Split -->
{% assign words = content | split: " " %}

<!-- Join -->
{{ array | join: ", " }}
```

### Case Conversion

```liquid
{{ text | upcase }}
{{ text | downcase }}
{{ text | capitalize }}
```

---

## Arrays and Loops

### Loop with Index

```liquid
{% for item in array %}
  {{ forloop.index }}. {{ item }}
  {# 1-based index #}
{% endfor %}
```

### Loop Properties

```liquid
{% for post in site.posts %}
  Index: {{ forloop.index }}       {# 1, 2, 3... #}
  Index0: {{ forloop.index0 }}     {# 0, 1, 2... #}
  First: {{ forloop.first }}       {# true/false #}
  Last: {{ forloop.last }}         {# true/false #}
  Length: {{ forloop.length }}     {# Total items #}
{% endfor %}
```

### Limit and Offset

```liquid
{% for post in site.posts limit: 5 %}
  {# First 5 posts #}
{% endfor %}

{% for post in site.posts offset: 5 %}
  {# Skip first 5 posts #}
{% endfor %}

{% for post in site.posts limit: 5 offset: 5 %}
  {# Posts 6-10 #}
{% endfor %}
```

### Reverse Loop

```liquid
{% for post in site.posts reversed %}
  {{ post.title }}
{% endfor %}
```

### Nested Loops

```liquid
{% for category in site.categories %}
  <h2>{{ category[0] }}</h2>
  {% for post in category[1] %}
    {{ post.title }}
  {% endfor %}
{% endfor %}
```

### Break and Continue

```liquid
{% for post in site.posts %}
  {% if post.draft %}
    {% continue %}
  {% endif %}
  
  {% if post.title == "Stop" %}
    {% break %}
  {% endif %}
  
  {{ post.title }}
{% endfor %}
```

---

## Conditionals

### Basic If

```liquid
{% if page.sidebar %}
  {% include _sidebar.html %}
{% endif %}
```

### If/Else

```liquid
{% if page.comments %}
  {% include _comments.html %}
{% else %}
  <p>Comments disabled</p>
{% endif %}
```

### Elsif

```liquid
{% if post.featured %}
  <span class="featured">Featured</span>
{% elsif post.categories contains "news" %}
  <span class="news">News</span>
{% else %}
  <span class="regular">Regular</span>
{% endif %}
```

### Multiple Conditions

```liquid
{% if page.show_meta and page.categories contains "design" %}
  {% include _meta_information.html %}
{% endif %}

{% if page.tags contains "jekyll" or page.tags contains "ruby" %}
  <span class="relevant">Relevant</span>
{% endif %}
```

### Contains

```liquid
{% if page.categories contains "tutorial" %}
  Tutorial post
{% endif %}

{% if page.url contains "/blog/" %}
  Blog page
{% endif %}
```

### Case/When

```liquid
{% case page.layout %}
  {% when "post" %}
    <article class="post">
  {% when "page" %}
    <article class="page">
  {% else %}
    <article>
{% endcase %}
```

---

## Variables

### Assign

```liquid
{% assign name = "John" %}
{{ name }}  {# John #}

{% assign count = 5 %}
{{ count | plus: 3 }}  {# 8 #}
```

### Capture

```liquid
{% capture greeting %}Hello, {{ author.name }}!{% endcapture %}
{{ greeting }}
```

### Capture Multiline

```liquid
{% capture bio %}
# About {{ author.name }}

{{ author.bio }}

**Contact:** {{ author.email }}
{% endcapture %}

{{ bio | markdownify }}
```

### Increment/Decrement

```liquid
{% increment my_counter %}  {# 0 #}
{% increment my_counter %}  {# 1 #}
{% increment my_counter %}  {# 2 #}

{% decrement my_counter %}  {# 1 #}
```

---

## Filters

### Map

```liquid
<!-- Get all titles -->
{% assign titles = site.posts | map: "title" %}

<!-- Get all URLs -->
{% assign urls = site.posts | map: "url" %}
```

### Where

```liquid
<!-- Filter by value -->
{% assign published = site.posts | where: "published", true %}

<!-- Filter by category -->
{% assign design_posts = site.posts | where: "categories", "design" %}
```

### Where_exp

```liquid
{% assign future_posts = site.posts | where_exp: "post", "post.date > site.time" %}
```

### Sort

```liquid
{% assign sorted = site.posts | sort: "date" %}
{% assign sorted_alpha = site.posts | sort: "title" %}
{% assign sorted_natural = site.posts | sort_natural: "title" %}
```

### Group_by

```liquid
{% assign grouped = site.posts | group_by: "categories" %}
{% for group in grouped %}
  <h2>{{ group.name }}</h2>
  {% for item in group.items %}
    {{ item.title }}
  {% endfor %}
{% endfor %}
```

### Group_by_exp

```liquid
{% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" %}
```

### First/Last

```liquid
{{ site.posts | first.title }}
{{ site.posts | last.title }}
```

### Size

```liquid
{{ site.posts.size }}
{{ page.tags.size }}
```

### Reverse

```liquid
{% for post in site.posts reversed %}
  {{ post.title }}
{% endfor %}
```

### Uniq

```liquid
{% assign unique_tags = site.posts | map: "tags" | join: "," | split: "," | uniq %}
```

---

## Math Operations

### Basic Math

```liquid
{{ 5 | plus: 3 }}      {# 8 #}
{{ 10 | minus: 4 }}    {# 6 #}
{{ 6 | times: 7 }}     {# 42 #}
{{ 20 | divided_by: 4 }} {# 5 #}
{{ 10 | modulo: 3 }}   {# 1 #}
```

### Calculate Read Time

```liquid
{% assign words = content | number_of_words %}
{% assign minutes = words | divided_by: 200 %}

{% if minutes < 1 %}
  {% assign minutes = 1 %}
{% endif %}

<span>{{ minutes }} min read</span>
```

### Percentage

```liquid
{% assign percentage = part | times: 100 | divided_by: total %}
{{ percentage }}%
```

---

## URL Handling

### Absolute URL

```liquid
{{ "/css/main.css" | absolute_url }}
<!-- https://example.com/css/main.css -->
```

### Relative URL

```liquid
{{ "/css/main.css" | relative_url }}
<!-- /css/main.css -->
```

### URL Encode/Decode

```liquid
{{ "hello world" | url_encode }}
<!-- hello%20world -->

{{ "hello%20world" | url_decode }}
<!-- hello world -->
```

### Slugify

```liquid
{{ "Hello World!" | slugify }}
<!-- hello-world -->

{{ "Hello World!" | slugify: "pretty" }}
<!-- hello-world (preserves special chars) -->
```

---

## JSON

### Output as JSON

```liquid
<pre>{{ page | jsonify }}</pre>
<pre>{{ site.posts | jsonify }}</pre>
```

### Parse JSON (Jekyll 4+)

```liquid
{% assign data = '{"name": "John"}' | json %}
{{ data.name }}
```

---

## Markdown

### Convert Markdown to HTML

```liquid
{{ markdown_text | markdownify }}
```

### Example

```liquid
{% capture markdown_text %}
# Heading

**Bold** and *italic*
{% endcapture %}

{{ markdown_text | markdownify }}
```

---

## Includes

### Basic Include

```liquid
{% include footer.html %}
```

### Include with Parameter

```liquid
{% include alert warning="Important!" %}
```

### Include with Multiple Parameters

```liquid
{% include my-include.html 
   title=page.title 
   author="John" 
   date=site.time %}
```

### Conditional Include

```liquid
{% if page.comments %}
  {% include _comments.html %}
{% endif %}
```

---

## Comments

```liquid
{# This is a comment and won't appear in output #}

{% comment %}
This is a multi-line comment.
It can span multiple lines.
{% endcomment %}
```

---

## Related Documents

- **Liquid Guide:** `../02-jekyll-fundamentals/liquid.md`
- **Front Matter Examples:** [`front-matter-examples.md`](front-matter-examples.md)

---

## External Resources

- [Liquid Documentation](https://shopify.github.io/liquid/)
- [Jekyll Liquid Reference](https://jekyllrb.com/docs/liquid/)
