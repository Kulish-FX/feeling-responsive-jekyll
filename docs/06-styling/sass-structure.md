# Sass Structure

## Overview

Feeling Responsive uses Sass/SCSS for styling, organized into settings, components, and utilities.

---

## Directory Structure

```
_sass/
├── _functions.scss                              # Helper functions
├── _01_settings_colors.scss                     # Color variables
├── _02_settings_typography.scss                 # Typography variables
├── _03_settings_mixins_media_queries.scss       # Mixins & breakpoints
├── _04_settings_global.scss                     # Foundation settings
├── _05_normalize.scss                           # CSS normalize
├── _06_typography.scss                          # Typography styles
├── _07_layout.scss                              # Layout styles
├── _09_elements.scss                            # UI elements
├── _10_asciidoc.scss                            # AsciiDoc styles
├── _11_syntax-highlighting.scss                 # Code highlighting
└── foundation-components/                       # Foundation components
    ├── _accordion.scss
    ├── _alert-boxes.scss
    ├── _block-grid.scss
    ├── _breadcrumbs.scss
    ├── _button-groups.scss
    ├── _buttons.scss
    ├── _clearing.scss
    ├── _dropdown-buttons.scss
    ├── _dropdown.scss
    ├── _flex-video.scss
    ├── _forms.scss
    ├── _global.scss
    ├── _grid.scss
    ├── _icon-bar.scss
    ├── _inline-lists.scss
    ├── _joyride.scss
    ├── _keystrokes.scss
    ├── _labels.scss
    ├── _magellan.scss
    ├── _offcanvas.scss
    ├── _orbit.scss
    ├── _pagination.scss
    ├── _panels.scss
    ├── _pricing-tables.scss
    ├── _progress-bars.scss
    ├── _range-slider.scss
    ├── _reveal.scss
    ├── _side-nav.scss
    ├── _split-buttons.scss
    ├── _sub-nav.scss
    ├── _switches.scss
    ├── _tables.scss
    ├── _tabs.scss
    ├── _thumbs.scss
    ├── _toolbar.scss
    ├── _tooltips.scss
    ├── _top-bar.scss
    ├── _type.scss
    └── _visibility.scss
```

---

## File Numbering System

Files are numbered to control compilation order:

| Range | Purpose |
|-------|---------|
| 01-04 | Settings (variables, mixins) |
| 05 | Normalize |
| 06-07 | Core styles (typography, layout) |
| 09-11 | Elements and features |

**Note:** 08 is skipped intentionally.

---

## Settings Files

### _functions.scss

**Purpose:** Sass helper functions

**Functions:**
```scss
// Convert pixels to rems
@function rem-calc($values) { ... }

// Get lower bound of range
@function lower-bound($range) { ... }

// Get upper bound of range
@function upper-bound($range) { ... }
```

**Usage:**
```scss
font-size: rem-calc(16);  // 1rem
```

---

### _01_settings_colors.scss

**Purpose:** Color palette definition

**Corporate Identity Colors:**
```scss
$ci-1: #334D5C;  // Dark turquoise (primary)
$ci-2: #45B29D;  // Turquoise
$ci-3: #EFC94C;  // Yellow
$ci-4: #E27A3F;  // Orange
$ci-5: #DF4949;  // Red
$ci-6: #A1D044;  // Green
```

**Foundation Colors:**
```scss
$primary-color: $ci-1;
$secondary-color: $ci-2;
$alert-color: $ci-5;
$success-color: $ci-6;
$warning-color: $ci-4;
$info-color: $ci-1;
```

**Gray Scale:**
```scss
$white: #FFFFFF;
$off-white: #F8F8F8;
$light-gray: #DDDDDD;
$medium-gray: #999999;
$dark-gray: #666666;
$black: #000000;
```

---

### _02_settings_typography.scss

**Purpose:** Typography variables

**Font Families:**
```scss
$body-font-family: 'Lato', sans-serif;
$header-font-family: 'Lato', sans-serif;
$accent-font-family: 'Volkhov', serif;
```

**Font Sizes:**
```scss
$font-size-base: rem-calc(16);
$font-size-large: rem-calc(18);
$font-size-small: rem-calc(14);
```

**Headings:**
```scss
$h1-size: rem-calc(36);
$h2-size: rem-calc(30);
$h3-size: rem-calc(24);
$h4-size: rem-calc(20);
$h5-size: rem-calc(18);
$h6-size: rem-calc(16);
```

---

### _03_settings_mixins_media_queries.scss

**Purpose:** Mixins and media query breakpoints

**Breakpoints:**
```scss
$small-breakpoint: em-calc(0);
$medium-breakpoint: em-calc(640);
$large-breakpoint: em-calc(1024);
$xlarge-breakpoint: em-calc(1200);
$xxlarge-breakpoint: em-calc(1440);
```

**Media Query Mixins:**
```scss
// Mobile first
@mixin medium-up {
  @media (min-width: $medium-breakpoint) { @content; }
}

@mixin large-up {
  @media (min-width: $large-breakpoint) { @content; }
}

// Mobile only
@mixin medium-down {
  @media (max-width: $medium-breakpoint - 1) { @content; }
}

// Range
@mixin medium-to-large {
  @media (min-width: $medium-breakpoint) and (max-width: $large-breakpoint - 1) { @content; }
}
```

**Usage:**
```scss
.container {
  padding: 10px;
  
  @include medium-up {
    padding: 20px;
  }
}
```

---

### _04_settings_global.scss

**Purpose:** Foundation framework settings

**Grid:**
```scss
$row-width: rem-calc(1200);
$column-gutter: rem-calc(30);
$total-columns: 12;
```

**Navigation:**
```scss
$topbar-bg: $ci-1;
$topbar-link-color: #fff;
$topbar-link-bg-hover: darken($ci-1, 10%);
```

**Buttons:**
```scss
$button-bg: $primary-color;
$button-radius: 3px;
```

---

## Core Styles

### _05_normalize.scss

**Purpose:** CSS normalize for cross-browser consistency

**Includes:**
- HTML5 display fixes
- Form element normalization
- Table normalization
- Code block normalization

---

### _06_typography.scss

**Purpose:** Base typography styles

**Styles:**
```scss
// Links
a {
  color: $ci-2;
  text-decoration: none;
  
  &:hover {
    text-decoration: underline;
  }
}

// Headings
h1, h2, h3, h4, h5, h6 {
  font-family: $header-font-family;
  font-weight: 700;
  line-height: 1.2;
}

// Lists
ul, ol {
  margin-left: rem-calc(20);
}

// Quotes
blockquote {
  font-family: $accent-font-family;
  font-style: italic;
  border-left: 3px solid $ci-1;
  padding-left: rem-calc(20);
}

// Code
code {
  font-family: monospace;
  background: $light-gray;
  padding: 2px 5px;
}
```

---

### _07_layout.scss

**Purpose:** Site layout structure

**Components:**
- Navigation bar
- Masthead/Header
- Breadcrumbs
- Footer
- Main content area
- Sidebars

**Example:**
```scss
// Header
.header {
  background-size: cover;
  background-position: center;
  height: 350px;
  
  @include medium-down {
    height: 200px;
  }
}

// Footer
footer {
  background: $ci-1;
  color: #fff;
  padding: 40px 0;
  margin-top: 60px;
}
```

---

### _09_elements.scss

**Purpose:** UI elements

**Elements:**
- Buttons
- Alert boxes
- Panels
- Labels
- Progress bars

**Example:**
```scss
.alert-box {
  padding: 1rem;
  margin: 1rem 0;
  border-radius: 3px;
  
  &.warning {
    background: $warning-color;
    color: #fff;
  }
}
```

---

## Feature Styles

### _10_asciidoc.scss

**Purpose:** AsciiDoc markup styling

**Styles:**
- Admonition blocks
- Listing blocks
- Literal blocks
- Tables

---

### _11_syntax-highlighting.scss

**Purpose:** Code syntax highlighting (CodeRay/Rouge)

**Styles:**
```scss
.highlight {
  background: #f8f8f8;
  border: 1px solid #ddd;
  border-radius: 3px;
  padding: 1rem;
  
  code {
    background: transparent;
    padding: 0;
  }
  
  .c { color: #998; }  // Comment
  .k { color: #000; }  // Keyword
  .s { color: #d14; }  // String
  .n { color: #008; }  // Name
}
```

---

## Foundation Components

All 33 Foundation components are included:

### Navigation
- `_top-bar.scss` - Top navigation
- `_breadcrumbs.scss` - Breadcrumbs
- `_side-nav.scss` - Side navigation
- `_sub-nav.scss` - Sub-navigation

### Content
- `_type.scss` - Typography
- `_tables.scss` - Tables
- `_panels.scss` - Panels
- `_labels.scss` - Labels

### Forms
- `_forms.scss` - Form elements
- `_button-groups.scss` - Button groups
- `_buttons.scss` - Buttons
- `_split-buttons.scss` - Split buttons
- `_dropdown-buttons.scss` - Dropdown buttons

### Media
- `_clearing.scss` - Lightbox
- `_flex-video.scss` - Responsive embeds
- `_orbit.scss` - Slider
- `_thumbs.scss` - Thumbnails

### Interactive
- `_accordion.scss` - Accordion
- `_tabs.scss` - Tabs
- `_reveal.scss` - Modals
- `_tooltips.scss` - Tooltips
- `_dropdown.scss` - Dropdowns

### Utilities
- `_grid.scss` - Grid system
- `_global.scss` - Global styles
- `_visibility.scss` - Visibility classes
- `_offcanvas.scss` - Off-canvas

---

## Main Sass File

### Compilation Entry

**Location:** Typically `assets/css/main.scss`

**Structure:**
```scss
---
# Front matter for Jekyll processing
---

@import "functions";
@import "01_settings_colors";
@import "02_settings_typography";
@import "03_settings_mixins_media_queries";
@import "04_settings_global";
@import "05_normalize";
@import "06_typography";
@import "07_layout";
@import "09_elements";
@import "10_asciidoc";
@import "11_syntax-highlighting";

// Foundation components
@import "foundation-components/global";
@import "foundation-components/grid";
@import "foundation-components/top-bar";
// ... other components
```

---

## Customization

### Override Variables

Create custom settings file:

```scss
// _sass/_custom_settings.scss
$ci-1: #0066cc;  // Change primary color
$primary-color: $ci-1;
```

Import before other files:

```scss
@import "custom_settings";
@import "01_settings_colors";
```

### Add Custom Styles

Create new file:

```scss
// _sass/_12_custom.scss
.custom-component {
  // Your styles
}
```

Import at end:

```scss
@import "12_custom";
```

---

## Build Configuration

### Production

```yaml
# _config.yml
sass:
  sass_dir: _sass
  style: :compressed
```

### Development

```yaml
# _config_dev.yml
sass:
  style: :expanded
  line_numbers: true
```

---

## Best Practices

### 1. Use Variables

```scss
// Good
color: $primary-color;

// Bad
color: #334D5C;
```

### 2. Use Mixins

```scss
// Good
@include medium-up { ... }

// Bad
@media (min-width: 640px) { ... }
```

### 3. Organize by Component

Keep related styles together.

### 4. Comment Complex Code

```scss
// Calculate responsive padding
// Based on container width
$padding: $column-gutter / 2;
```

### 5. Test Changes

Check all breakpoints after modifications.

---

## Related Documents

- **Color System:** [`color-system.md`](color-system.md)
- **Typography:** [`typography.md`](typography.md)
- **Foundation:** [`foundation.md`](foundation.md)
