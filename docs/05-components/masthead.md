# Masthead / Header System

## Overview

Feeling Responsive supports 7 different header variants, configurable via front matter. The masthead is the top section of each page, below the navigation bar.

---

## Header Variants

| Type | Description | Configuration |
|------|-------------|---------------|
| 1. Full-width image | Background image covering entire header | `header.image_fullwidth` |
| 2. Image with pattern | Image with overlay pattern | `header.pattern` |
| 3. Image with color | Image with color overlay | `header.background-color` |
| 4. Logo only | Simple logo header | `header.image` |
| 5. Text header | Text-based header | `header.title` |
| 6. No header | Hidden header | Omit header config |
| 7. No header but image | Hidden header with title image | `image.title` |

---

## Configuration

### Front Matter

All header configuration is done in page/post front matter:

```yaml
---
layout: page
title: My Page
header:
  image_fullwidth: header.jpg
---
```

---

## Header Type 1: Full-Width Image

### Configuration

```yaml
---
header:
  image_fullwidth: header-image.jpg
---
```

### Features

- Image spans full width of viewport
- Responsive scaling
- Optional caption

### With Caption

```yaml
---
header:
  image_fullwidth: header-image.jpg
  caption: "Photo by John Doe"
  caption_url: https://example.com
---
```

### Best Practices

- Use images at least 1920px wide
- Optimize file size (under 500KB)
- Consider focal point for mobile cropping

---

## Header Type 2: Image with Pattern

### Configuration

```yaml
---
header:
  image_fullwidth: header-image.jpg
  pattern: pattern.png
---
```

### Features

- Pattern overlay adds texture
- Can reduce image banding
- Creates visual interest

### Pattern File

**Location:** `images/pattern.png`

**Recommended:**
- Seamless tile
- Low opacity (10-30%)
- Subtle design

### CSS

```scss
.header-with-pattern {
  background-image: url('/images/pattern.png'), 
                    url('/images/header-image.jpg');
  background-blend-mode: overlay;
}
```

---

## Header Type 3: Image with Color Overlay

### Configuration

```yaml
---
header:
  image_fullwidth: header-image.jpg
  background-color: "#334D5C"
---
```

### Features

- Color tint over image
- Improves text readability
- Branding consistency

### Color Values

```yaml
# Hex
background-color: "#334D5C"

# RGB
background-color: "rgb(51, 77, 92)"

# Named (limited support)
background-color: "navy"
```

### Opacity Control

For semi-transparent overlay:

```scss
// Custom CSS
.header-color-overlay::before {
  background: rgba(51, 77, 92, 0.5);
}
```

---

## Header Type 4: Logo Only

### Configuration

```yaml
---
header:
  image: logo.png
---
```

### Features

- Simple, clean header
- Brand logo display
- Minimal distraction

### Logo Specifications

| Property | Recommendation |
|----------|----------------|
| Width | 200-400px |
| Height | 50-150px |
| Format | PNG (transparent) |
| Resolution | 2x for retina |

### Centering

```scss
.header-logo-only {
  text-align: center;
  
  img {
    max-width: 300px;
    height: auto;
  }
}
```

---

## Header Type 5: Text Header

### Configuration

```yaml
---
header:
  title: "Welcome to My Site"
---
```

### Features

- No image required
- Fast loading
- SEO-friendly

### Styling

```scss
.header-text {
  background: $ci-1;
  color: #fff;
  padding: 60px 20px;
  text-align: center;
  
  h1 {
    font-size: 2.5rem;
    margin: 0;
  }
}
```

### With Subtitle

```yaml
---
header:
  title: "Welcome"
  subtitle: "This is my awesome site"
---
```

---

## Header Type 6: No Header

### Configuration

```yaml
---
# No header configuration
---
```

### Use Cases

- Landing pages
- Full-screen content
- Alternative header implementations

### Result

Masthead include renders empty/nothing.

---

## Header Type 7: No Header But Image

### Configuration

```yaml
---
image:
  title: title-image.jpg
# No header: configuration
---
```

### Features

- Header hidden
- Title image shown in content
- Useful for blog posts

### Difference from Type 1

| Type 1 | Type 7 |
|--------|--------|
| Header visible | Header hidden |
| Image in masthead | Image in content |
| Full-width | Content width |

---

## Implementation

### Include File

**Location:** `_includes/_masthead.html`

### Logic Flow

```liquid
{% if page.header.image_fullwidth %}
  {# Type 1, 2, or 3 #}
  <div class="header" style="background-image: url('{{ page.header.image_fullwidth }}')">
    {% if page.header.pattern %}
      {# Add pattern overlay #}
    {% endif %}
    {% if page.header.background-color %}
      {# Add color overlay #}
    {% endif %}
  </div>
{% elsif page.header.image %}
  {# Type 4 - Logo only #}
  <div class="header-logo">
    <img src="{{ page.header.image }}" alt="Logo">
  </div>
{% elsif page.header.title %}
  {# Type 5 - Text header #}
  <div class="header-text">
    <h1>{{ page.header.title }}</h1>
  </div>
{% elsif page.image.title %}
  {# Type 7 - Title image in content #}
  {# Handled in content, not header #}
{% else %}
  {# Type 6 - No header #}
{% endif %}
```

---

## Responsive Behavior

### Breakpoints

| Breakpoint | Width | Behavior |
|------------|-------|----------|
| Small | < 640px | Mobile header |
| Medium | 640-1024px | Tablet header |
| Large | > 1024px | Desktop header |

### Image Scaling

```scss
.header-image {
  background-size: cover;
  background-position: center;
  
  @include medium-down {
    background-position: center top;
  }
}
```

### Mobile Considerations

- Use smaller images for mobile
- Consider focal point
- Test on actual devices

---

## Styling

### SCSS Variables

```scss
// _07_layout.scss
$header-height: 350px;
$header-height-mobile: 200px;
$header-overlay: rgba(0, 0, 0, 0.3);
```

### Header Heights

| Type | Desktop | Mobile |
|------|---------|--------|
| Full-width image | 350px | 200px |
| Logo only | Auto | Auto |
| Text header | Auto | Auto |

### Custom Heights

```scss
.header-custom {
  height: 500px;
  
  @include medium-down {
    height: 300px;
  }
}
```

---

## Best Practices

### 1. Consistent Header Style

Use same header type across related pages.

### 2. Optimize Images

```bash
# Compress header images
jpegoptim --max=80 header.jpg
```

### 3. Consider Accessibility

- Provide alt text
- Ensure text contrast
- Don't rely solely on images

### 4. Test on Multiple Devices

- Desktop
- Tablet
- Mobile
- Different browsers

### 5. Use Child Pages Consistently

```yaml
# _config.yml
defaults:
  - scope:
      path: "_posts/design/"
    values:
      header:
        image_fullwidth: design-header.jpg
```

---

## Examples

### Blog Post with Image

```yaml
---
layout: post
title: My Blog Post
header:
  image_fullwidth: blog-post-header.jpg
  caption: "Unsplash"
  caption_url: https://unsplash.com
---
```

### About Page with Logo

```yaml
---
layout: page
title: About Us
header:
  image: company-logo.png
---
```

### Landing Page without Header

```yaml
---
layout: page-fullwidth
title: Landing Page
# No header configuration
---
```

### Documentation with Text

```yaml
---
layout: page
title: Documentation
header:
  title: "Documentation"
---
```

---

## Troubleshooting

### Issue: Header Not Showing

**Solutions:**

1. Check front matter syntax
2. Verify image file exists
3. Check image path is correct
4. Clear browser cache

### Issue: Image Distorted

**Solutions:**

1. Use `background-size: cover`
2. Check image aspect ratio
3. Consider focal point

### Issue: Text Hard to Read

**Solutions:**

1. Add color overlay
2. Use pattern overlay
3. Increase text size
4. Add text shadow

---

## Related Documents

- **Navigation:** [`navigation.md`](navigation.md)
- **Content Management:** `../07-content-management/front-matter-vars.md`
- **Styling:** `../06-styling/sass-structure.md`
