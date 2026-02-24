# Foundation Framework

## Overview

Feeling Responsive is built on Foundation 5, a responsive front-end framework providing grid system, components, and JavaScript plugins.

---

## Version

**Foundation:** 5.5.3  
**Documentation:** https://foundation.zurb.com/sites/docs/v/5.5.3/

---

## Grid System

### 12-Column Grid

```html
<div class="row">
  <div class="small-12 medium-6 large-4 columns">
    <!-- Content -->
  </div>
  <div class="small-12 medium-6 large-8 columns">
    <!-- Content -->
  </div>
</div>
```

### Breakpoints

| Breakpoint | Class Prefix | Width |
|------------|--------------|-------|
| Small | `small-` | 0-640px |
| Medium | `medium-` | 640-1024px |
| Large | `large-` | 1024px+ |

### Column Classes

```
small-1  to  small-12   (mobile)
medium-1 to  medium-12  (tablet)
large-1  to  large-12   (desktop)
```

### Example Layouts

#### Two Columns

```html
<div class="row">
  <div class="medium-8 columns">
    <!-- Main content (66%) -->
  </div>
  <div class="medium-4 columns">
    <!-- Sidebar (33%) -->
  </div>
</div>
```

#### Three Equal Columns

```html
<div class="row">
  <div class="medium-4 columns">Column 1</div>
  <div class="medium-4 columns">Column 2</div>
  <div class="medium-4 columns">Column 3</div>
</div>
```

#### Offset Columns

```html
<div class="row">
  <div class="medium-6 medium-offset-3 columns">
    <!-- Centered column -->
  </div>
</div>
```

---

## Components Used

### Navigation

#### Top Bar

```html
<nav class="top-bar" data-topbar>
  <ul class="title-area">
    <li class="name">
      <h1><a href="/">Site Title</a></h1>
    </li>
    <li class="toggle-topbar menu-icon">
      <a href="#"><span>Menu</span></a>
    </li>
  </ul>
  <section class="top-bar-section">
    <!-- Navigation items -->
  </section>
</nav>
```

**Documentation:** `_sass/foundation-components/_top-bar.scss`

#### Breadcrumbs

```html
<ul class="breadcrumbs">
  <li><a href="/">Home</a></li>
  <li><a href="/category/">Category</a></li>
  <li class="current">Current Page</li>
</ul>
```

**Documentation:** `_sass/foundation-components/_breadcrumbs.scss`

#### Side Nav

```html
<ul class="side-nav">
  <li class="active"><a href="#">Active Link</a></li>
  <li><a href="#">Regular Link</a></li>
  <li class="divider"></li>
  <li class="nav-header">Header</li>
</ul>
```

**Documentation:** `_sass/foundation-components/_side-nav.scss`

---

### Content

#### Typography

```html
<h1>Heading 1</h1>
<h2>Heading 2</h2>
<p class="lead">Lead paragraph</p>
<p>Regular paragraph</p>
```

**Documentation:** `_sass/foundation-components/_type.scss`

#### Tables

```html
<table>
  <thead>
    <tr>
      <th>Header</th>
      <th>Header</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Data</td>
      <td>Data</td>
    </tr>
  </tbody>
</table>
```

**Table Classes:**
- `table` - Base table
- `table-scrollable` - Horizontal scroll
- `table-striped` - Striped rows

**Documentation:** `_sass/foundation-components/_tables.scss`

#### Panels

```html
<div class="panel">
  <h3>Panel Title</h3>
  <p>Panel content</p>
</div>

<div class="panel callout">
  <p>Callout panel</p>
</div>
```

**Documentation:** `_sass/foundation-components/_panels.scss`

#### Labels

```html
<span class="label">Default</span>
<span class="label primary">Primary</span>
<span class="label success">Success</span>
<span class="label alert">Alert</span>
```

**Documentation:** `_sass/foundation-components/_labels.scss`

---

### Forms

#### Basic Form

```html
<form>
  <label>Label
    <input type="text" placeholder="Placeholder">
  </label>
  <label>
    Select
    <select>
      <option>Option 1</option>
      <option>Option 2</option>
    </select>
  </label>
  <input type="submit" class="button" value="Submit">
</form>
```

**Documentation:** `_sass/foundation-components/_forms.scss`

#### Error States

```html
<label class="error">
  <input type="text" class="error">
  <small class="error">Error message</small>
</label>
```

---

### Buttons

#### Basic Buttons

```html
<a href="#" class="button">Default</a>
<a href="#" class="button primary">Primary</a>
<a href="#" class="button secondary">Secondary</a>
<a href="#" class="button success">Success</a>
<a href="#" class="button alert">Alert</a>
<a href="#" class="button warning">Warning</a>
```

#### Button Sizes

```html
<a href="#" class="button tiny">Tiny</a>
<a href="#" class="button small">Small</a>
<a href="#" class="button">Default</a>
<a href="#" class="button large">Large</a>
```

#### Button Styles

```html
<a href="#" class="button expanded">Expanded</a>
<a href="#" class="button radius">Radius</a>
<a href="#" class="button round">Round</a>
<a href="#" class="button disabled">Disabled</a>
```

**Documentation:** `_sass/foundation-components/_buttons.scss`

---

### Media

#### Flex Video (Responsive Embeds)

```html
<div class="flex-video">
  <iframe src="https://youtube.com/embed/VIDEO_ID"></iframe>
</div>
```

**Supports:** YouTube, Vimeo, other video platforms

**Documentation:** `_sass/foundation-components/_flex-video.scss`

#### Clearing Lightbox

```html
<ul class="clearing-thumbs" data-clearing>
  <li>
    <a href="large-image-1.jpg">
      <img src="thumb-1.jpg">
    </a>
  </li>
  <li>
    <a href="large-image-2.jpg">
      <img src="thumb-2.jpg">
    </a>
  </li>
</ul>
```

**Documentation:** `_sass/foundation-components/_clearing.scss`

#### Thumbnails

```html
<div class="row">
  <div class="small-4 columns">
    <a href="#" class="thumbnail">
      <img src="image.jpg">
    </a>
  </div>
</div>
```

**Documentation:** `_sass/foundation-components/_thumbs.scss`

---

### Interactive

#### Accordion

```html
<ul class="accordion" data-accordion>
  <li class="accordion-navigation active">
    <a href="#panel1">Panel 1</a>
    <div id="panel1" class="content">
      Panel 1 content
    </div>
  </li>
  <li class="accordion-navigation">
    <a href="#panel2">Panel 2</a>
    <div id="panel2" class="content">
      Panel 2 content
    </div>
  </li>
</ul>
```

**Documentation:** `_sass/foundation-components/_accordion.scss`

#### Tabs

```html
<ul class="tabs" data-tab>
  <li class="active"><a href="#panel1">Tab 1</a></li>
  <li><a href="#panel2">Tab 2</a></li>
</ul>
<div class="tabs-content">
  <div class="content active" id="panel1">
    Panel 1 content
  </div>
  <div class="content" id="panel2">
    Panel 2 content
  </div>
</div>
```

**Documentation:** `_sass/foundation-components/_tabs.scss`

#### Reveal Modal

```html
<a href="#" data-reveal-id="myModal">Open Modal</a>

<div id="myModal" class="reveal-modal" data-reveal>
  <h2>Modal Title</h2>
  <p>Modal content</p>
  <a class="close-reveal-modal">&#215;</a>
</div>
```

**Documentation:** `_sass/foundation-components/_reveal.scss`

#### Tooltips

```html
<span data-tooltip title="Tooltip text">
  Hover for tooltip
</span>
```

**Documentation:** `_sass/foundation-components/_tooltips.scss`

---

### Alerts & Notifications

#### Alert Boxes

```html
<div class="alert-box">
  Default alert
  <a href="" class="close">&times;</a>
</div>

<div class="alert-box success">Success!</div>
<div class="alert-box alert">Error!</div>
<div class="alert-box warning">Warning!</div>
<div class="alert-box info">Info</div>
```

**Documentation:** `_sass/foundation-components/_alert-boxes.scss`

---

## JavaScript Initialization

### Foundation Init

```javascript
$(document).foundation();
```

### Location

`assets/js/javascript.js`

### Components Requiring JS

| Component | JavaScript Required |
|-----------|---------------------|
| Top Bar | Yes |
| Accordion | Yes |
| Tabs | Yes |
| Reveal | Yes |
| Clearing | Yes |
| Tooltips | Yes |
| Dropdowns | Yes |

---

## Customization

### Sass Variables

Override Foundation variables before importing:

```scss
// _04_settings_global.scss
$row-width: rem-calc(1200);
$column-gutter: rem-calc(30);
$total-columns: 12;

$topbar-bg: $ci-1;
$topbar-link-color: #fff;
```

### Component Selection

Only include needed components:

```scss
@import "foundation-components/global";
@import "foundation-components/grid";
@import "foundation-components/top-bar";
// ... only what you need
```

---

## Responsive Utilities

### Visibility Classes

```html
<!-- Show/hide by breakpoint -->
<div class="show-for-small-only">Small only</div>
<div class="show-for-medium-up">Medium and up</div>
<div class="show-for-large-only">Large only</div>

<div class="hide-for-small">Hidden on small</div>
<div class="hide-for-medium-up">Hidden on medium and up</div>
```

### Text Alignment

```html
<p class="text-left">Left aligned</p>
<p class="text-center">Center aligned</p>
<p class="text-right">Right aligned</p>

<!-- Responsive alignment -->
<p class="text-center small-text-left">
  Center on small, left on larger
</p>
```

---

## Best Practices

### Grid

✅ Use `row` wrapper for columns  
✅ Ensure columns add up to 12  
✅ Use mobile-first approach  
✅ Nest rows inside columns for nested grids  

❌ Don't put columns directly in body  
❌ Don't exceed 12 columns per row  
❌ Don't forget to close divs  

### Components

✅ Initialize JavaScript components  
✅ Use semantic colors  
✅ Include accessibility attributes  
✅ Test on multiple devices  

❌ Don't use components without JS when required  
❌ Don't override Foundation CSS unnecessarily  

---

## Related Documents

- **Sass Structure:** [`sass-structure.md`](sass-structure.md)
- **Navigation:** `../05-components/navigation.md`
- **Content Blocks:** `../05-components/content-blocks.md`

---

## External Resources

- [Foundation 5 Documentation](https://foundation.zurb.com/sites/docs/v/5.5.3/)
- [Foundation Components](https://foundation.zurb.com/sites/docs/v/5.5.3/components.html)
