# Footer System

## Overview

The footer contains site-wide information, navigation links, and social media connections. It's built from three data files for easy customization.

---

## Footer Structure

```
┌─────────────────────────────────────────────┐
│  Services Section                           │
│  - About                                    │
│  - Contact                                  │
│  - Documentation                            │
├─────────────────────────────────────────────┤
│  Network Section                            │
│  - Jekyll                                   │
│  - GitHub                                   │
│  - Foundation                               │
├─────────────────────────────────────────────┤
│  Social Media Section                       │
│  - Twitter    - GitHub    - LinkedIn        │
├─────────────────────────────────────────────┤
│  Copyright & Credits                        │
└─────────────────────────────────────────────┘
```

---

## Configuration

### Data Files

| File | Section | Purpose |
|------|---------|---------|
| `_data/services.yml` | Services | Internal navigation |
| `_data/network.yml` | Network | Platform attributions |
| `_data/socialmedia.yml` | Social | Social media profiles |

---

## Services Section

### Purpose

Links to important internal pages (About, Contact, etc.).

### Configuration

**File:** `_data/services.yml`

**Structure:**
```yaml
- name: Display Name
  url: /path/
  title: Tooltip text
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

- name: Roadmap
  url: /roadmap/
  title: Future plans
```

### Implementation

```liquid
<div class="footer-services">
  {% for service in site.data.services %}
    <a href="{{ service.url }}" title="{{ service.title }}">
      {{ service.name }}
    </a>
  {% endfor %}
</div>
```

---

## Network Section

### Purpose

Credits and links to platforms/technologies used.

### Configuration

**File:** `_data/network.yml`

**Structure:**
```yaml
- name: Platform Name
  url: https://platform.com/
  class: icon-class
  title: Tooltip text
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

- name: Font Awesome
  url: https://fontawesome.com/
  class: icon-font-awesome
  title: Icons by Font Awesome
```

### Implementation

```liquid
<div class="footer-network">
  {% for network in site.data.network %}
    <a href="{{ network.url }}" 
       class="{{ network.class }}" 
       title="{{ network.title }}">
      {{ network.name }}
    </a>
  {% endfor %}
</div>
```

---

## Social Media Section

### Purpose

Links to social media profiles.

### Configuration

**File:** `_data/socialmedia.yml`

**Structure:**
```yaml
- name: Platform Name
  url: https://platform.com/username
  class: icon-class
  title: Tooltip text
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

- name: YouTube
  url: https://youtube.com/c/channel
  class: icon-youtube
  title: Subscribe on YouTube
```

### Implementation

```liquid
<div class="footer-social">
  {% for social in site.data.socialmedia %}
    <a href="{{ social.url }}" 
       class="{{ social.class }}" 
       title="{{ social.title }}"
       rel="me">
      {{ social.name }}
    </a>
  {% endfor %}
</div>
```

### rel="me"

The `rel="me"` attribute provides:
- Webmention verification
- Social profile verification
- SEO benefits
- Indication of ownership

---

## Copyright Section

### Purpose

Display copyright notice and credits.

### Configuration

**File:** `_includes/_footer.html`

### Example

```liquid
<div class="footer-copyright">
  <p>
    &copy; {{ site.time | date: '%Y' }} {{ site.title }}.
    Made with <a href="https://jekyllrb.com/">Jekyll</a> and
    <a href="https://phlow.de/">Feeling Responsive</a>.
  </p>
</div>
```

### Dynamic Year

```liquid
{{ site.time | date: '%Y' }}
```

Automatically updates year.

---

## Implementation

### Include File

**Location:** `_includes/_footer.html`

### Structure

```liquid
<footer>
  <div class="row">
    <div class="small-12 columns">
      
      {# Services #}
      <div class="footer-services">
        {% for service in site.data.services %}
          <a href="{{ service.url }}">{{ service.name }}</a>
        {% endfor %}
      </div>
      
      {# Network #}
      <div class="footer-network">
        {% for network in site.data.network %}
          <a href="{{ network.url }}" class="{{ network.class }}">
            {{ network.name }}
          </a>
        {% endfor %}
      </div>
      
      {# Social Media #}
      <div class="footer-social">
        {% for social in site.data.socialmedia %}
          <a href="{{ social.url }}" class="{{ social.class }}">
            {{ social.name }}
          </a>
        {% endfor %}
      </div>
      
      {# Copyright #}
      <div class="footer-copyright">
        <p>&copy; {{ site.time | date: '%Y' }} {{ site.title }}</p>
      </div>
      
    </div>
  </div>
</footer>
```

---

## Styling

### SCSS Structure

**File:** `_sass/_07_layout.scss`

### Footer Styles

```scss
footer {
  background: $ci-1;
  color: #fff;
  padding: 40px 0;
  margin-top: 60px;
  
  a {
    color: #fff;
    text-decoration: none;
    
    &:hover {
      text-decoration: underline;
    }
  }
}

.footer-services {
  text-align: center;
  margin-bottom: 20px;
  
  a {
    margin: 0 15px;
    display: inline-block;
  }
}

.footer-network {
  text-align: center;
  margin-bottom: 20px;
  
  a {
    margin: 0 10px;
  }
}

.footer-social {
  text-align: center;
  margin-bottom: 20px;
  
  a {
    font-size: 24px;
    margin: 0 10px;
  }
}

.footer-copyright {
  text-align: center;
  padding-top: 20px;
  border-top: 1px solid rgba(255,255,255,0.2);
}
```

---

## Icon Fonts

### Custom Icons

The theme includes custom icon fonts for platforms.

### Available Icons

| Class | Platform |
|-------|----------|
| `icon-twitter` | Twitter |
| `icon-github` | GitHub |
| `icon-facebook` | Facebook |
| `icon-linkedin` | LinkedIn |
| `icon-instagram` | Instagram |
| `icon-youtube` | YouTube |
| `icon-jekyll` | Jekyll |
| `icon-foundation` | Foundation |

### Adding New Icons

1. Add SVG to `assets/fonts/svg-files-for-custom-font/`
2. Generate font (use font generator)
3. Update CSS with new icon class
4. Add to data file

---

## Customization

### Adding New Service Link

1. Edit `_data/services.yml`
2. Add entry:
   ```yaml
   - name: FAQ
     url: /faq/
     title: Frequently Asked Questions
   ```
3. Save and refresh

### Removing Section

Comment out in `_includes/_footer.html`:

```liquid
{#
<div class="footer-network">
  ...
</div>
#}
```

### Reordering Sections

Change order in `_includes/_footer.html`.

### Custom Footer Content

Add custom HTML:

```liquid
<div class="footer-custom">
  <p>Custom content here</p>
</div>
```

---

## Best Practices

### 1. Keep Services Concise

Limit to 5-7 important links.

### 2. Use Descriptive Tooltips

```yaml
# Good
- name: Contact
  title: Get in touch with us

# Bad
- name: Contact
  title: Contact
```

### 3. Verify All Links

Regularly check footer links work.

### 4. Consistent Social Profiles

Use same username across platforms when possible.

### 5. Mobile-Friendly

Test footer on mobile devices.

---

## Troubleshooting

### Issue: Icons Not Showing

**Solutions:**

1. Check icon font loaded:
   ```html
   <!-- In _head.html -->
   <link rel="stylesheet" href="/assets/css/icon-font.css">
   ```

2. Verify class name:
   ```yaml
   class: icon-twitter  # Exact match required
   ```

3. Check CSS:
   ```scss
   .icon-twitter::before {
     content: "\e801";
   }
   ```

### Issue: Links Not Working

**Solutions:**

1. Check URL format:
   ```yaml
   # Correct
   url: https://twitter.com/username
   
   # Wrong - missing protocol
   url: twitter.com/username
   ```

2. Verify YAML syntax

### Issue: Layout Broken

**Solutions:**

1. Check Foundation grid classes
2. Verify row/column structure
3. Check for unclosed tags

---

## Related Documents

- **Navigation:** [`navigation.md`](navigation.md)
- **Data Model:** `../03-architecture/data-model.md`
- **Styling:** `../06-styling/sass-structure.md`
