# Navigation System

## Overview

Feeling Responsive uses a flexible navigation system powered by YAML data files and Foundation's Top Bar component.

---

## Configuration

### Data File

**Location:** `_data/navigation.yml`

**Structure:**
```yaml
- title: Menu Text
  url: /path/
  side: left  # or right
  dropdown:  # Optional
    - title: Submenu Item
      url: /subpath/
```

---

## Navigation Structure

### Basic Navigation

```yaml
- title: Start
  url: "/"
  side: left

- title: Blog
  url: "/blog/"
  side: left

- title: About
  url: "/about/"
  side: right
```

### Navigation with Dropdowns

```yaml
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

- title: Documentation
  url: "/documentation/"
  side: left
  dropdown:
    - title: Getting Started
      url: "/docs/getting-started/"
    - title: Configuration
      url: "/docs/configuration/"
```

### Navigation Sides

| Side | Description |
|------|-------------|
| `left` | Left side of top bar (primary navigation) |
| `right` | Right side of top bar (secondary actions) |

---

## Implementation

### Include File

**Location:** `_includes/_navigation.html`

**Key Components:**
1. Foundation Top Bar structure
2. Left navigation loop
3. Right navigation loop
4. Mobile hamburger menu
5. Dropdown menu support

### Template Code

```liquid
<nav class="top-bar" data-topbar>
  <ul class="title-area">
    <li class="name">
      <h1><a href="{{ site.url }}">Site Title</a></h1>
    </li>
    <li class="toggle-topbar menu-icon">
      <a href="#"><span>Menu</span></a>
    </li>
  </ul>

  <section class="top-bar-section">
    {# Left Navigation #}
    <ul class="left">
      {% for link in site.data.navigation %}
        {% if link.side == "left" %}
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
        {% endif %}
      {% endfor %}
    </ul>

    {# Right Navigation #}
    <ul class="right">
      {% for link in site.data.navigation %}
        {% if link.side == "right" %}
          <li class="{% if page.url contains link.url %}active{% endif %}">
            <a href="{{ link.url }}">{{ link.title }}</a>
          </li>
        {% endif %}
      {% endfor %}
    </ul>
  </section>
</nav>
```

---

## Active State

### How It Works

Navigation items are marked `active` when the current page URL contains the link URL:

```liquid
class="{% if page.url contains link.url %}active{% endif %}"
```

### Examples

| Current Page | Link URL | Active? |
|--------------|----------|---------|
| `/design/grid/` | `/design/` | Yes |
| `/blog/page2/` | `/blog/` | Yes |
| `/about/` | `/blog/` | No |
| `/` | `/` | Yes |

### Styling Active State

```scss
// _top-bar.scss
.top-bar-section li.active {
  > a {
    background: $ci-1;
    color: #fff;
  }
}
```

---

## Mobile Navigation

### Hamburger Menu

On mobile devices, navigation collapses to a hamburger menu:

```
┌─────────────────────────────┐
│ Site Title          [Menu] │
└─────────────────────────────┘
```

### Mobile Behavior

1. Tap hamburger icon
2. Menu slides down
3. All navigation items shown
4. Dropdowns expand inline

### Mobile Configuration

```scss
// Breakpoint for mobile
$topbar-breakpoint: 64.063rem !default; // 1025px
```

---

## Dropdown Menus

### Structure

```yaml
- title: Parent
  url: /parent/
  dropdown:
    - title: Child 1
      url: /parent/child-1/
    - title: Child 2
      url: /parent/child-2/
```

### Behavior

- **Desktop:** Hover to show dropdown
- **Mobile:** Tap to expand

### Styling

```scss
// Dropdown styles
.top-bar-section .dropdown {
  background: #fff;
  border-top: 1px solid #ddd;
  
  li {
    a {
      padding: 10px 20px;
      
      &:hover {
        background: $ci-1;
      }
    }
  }
}
```

---

## Customization

### Adding New Items

1. Edit `_data/navigation.yml`
2. Add new entry:
   ```yaml
   - title: New Page
     url: /new-page/
     side: left
   ```
3. Save file
4. Refresh browser

### Reordering Items

Change order in YAML file:

```yaml
- title: First
  url: /first/

- title: Second
  url: /second/

- title: Third
  url: /third/
```

### Removing Items

Comment out or delete entries:

```yaml
# - title: Old Page
#   url: /old-page/
```

---

## Special Navigation Items

### Search

```yaml
- title: Search
  url: /search/
  side: right
```

**Implementation:** Links to search page with Google Custom Search

### External Links

```yaml
- title: GitHub
  url: https://github.com/username/repo
  side: right
```

**Note:** External links open in same tab (add `target="_blank"` in template if needed)

### Divider

Not directly supported, but can be added with custom HTML:

```yaml
- title: "---"
  url: "#"
  side: left
```

Then style in CSS:
```scss
.top-bar-section li:has(a[href="#"]) {
  border-top: 1px solid #ddd;
}
```

---

## Best Practices

### 1. Keep Navigation Shallow

Limit dropdown depth to 1 level for usability.

### 2. Use Descriptive Labels

```yaml
# Good
- title: Documentation
  url: /docs/

# Bad
- title: Stuff
  url: /stuff/
```

### 3. Group Related Items

```yaml
- title: Design
  dropdown:
    - title: Grid
    - title: Typography
    - title: Colors

- title: Development
  dropdown:
    - title: Setup
    - title: Configuration
    - title: Deployment
```

### 4. Limit Items

- **Left side:** 5-7 items max
- **Right side:** 2-4 items max
- **Dropdowns:** 3-7 items each

### 5. Consistent URL Structure

```yaml
# Good - consistent
- url: /blog/
- url: /blog/archive/

# Bad - inconsistent
- url: /blog/
- url: /archive/
```

---

## Troubleshooting

### Issue: Navigation Not Showing

**Solutions:**

1. Check data file exists:
   ```bash
   ls _data/navigation.yml
   ```

2. Validate YAML:
   ```bash
   ruby -ryaml -e "puts YAML.load_file('_data/navigation.yml')"
   ```

3. Check include in layout:
   ```liquid
   {% include _navigation.html %}
   ```

### Issue: Dropdowns Not Working

**Solutions:**

1. Check Foundation JS loaded:
   ```html
   <script src="/assets/js/javascript.js"></script>
   ```

2. Check proper indentation in YAML:
   ```yaml
   # Correct
   dropdown:
     - title: Item
   
   # Wrong
   dropdown:
   - title: Item
   ```

### Issue: Active State Not Working

**Solutions:**

1. Check URL matching logic
2. Verify trailing slashes match
3. Check CSS for active state styling

---

## Related Documents

- **Data Model:** `../03-architecture/data-model.md`
- **Masthead:** [`masthead.md`](masthead.md)
- **Footer:** [`footer.md`](footer.md)

---

## External Resources

- [Foundation Top Bar](https://foundation.zurb.com/sites/docs/v/5.5.3/components/topbar.html)
