# Color System

## Overview

Feeling Responsive uses a distinctive 6-color corporate identity palette plus neutral grays for a cohesive visual design.

---

## Corporate Identity Colors

### Primary Palette

| Variable | Color | Hex | Usage |
|----------|-------|-----|-------|
| `$ci-1` | Dark Turquoise | `#334D5C` | Primary, headers, footer |
| `$ci-2` | Turquoise | `#45B29D` | Links, accents, buttons |
| `$ci-3` | Yellow | `#EFC94C` | Highlights, warnings |
| `$ci-4` | Orange | `#E27A3F` | Warnings, CTAs |
| `$ci-5` | Red | `#DF4949` | Alerts, errors |
| `$ci-6` | Green | `#A1D044` | Success, positive actions |

### Color Relationships

```
Primary:     $ci-1 (Dark Turquoise) - Main brand color
Secondary:   $ci-2 (Turquoise) - Complementary accent
Highlights:  $ci-3 (Yellow) - Attention grabber
Warnings:    $ci-4 (Orange) - Caution indicators
Errors:      $ci-5 (Red) - Critical alerts
Success:     $ci-6 (Green) - Positive feedback
```

---

## Foundation Color Mapping

The CI colors are mapped to Foundation's color variables:

```scss
// _01_settings_colors.scss
$primary-color: $ci-1;      // Dark Turquoise
$secondary-color: $ci-2;    // Turquoise
$alert-color: $ci-5;        // Red
$success-color: $ci-6;      // Green
$warning-color: $ci-4;      // Orange
$info-color: $ci-1;         // Dark Turquoise
```

### Component Colors

| Component | Default Color |
|-----------|---------------|
| Primary buttons | `$ci-1` |
| Secondary buttons | `$ci-2` |
| Alert boxes | `$ci-5` |
| Success messages | `$ci-6` |
| Warning messages | `$ci-4` |
| Info messages | `$ci-1` |

---

## Gray Scale

### Neutral Colors

| Variable | Hex | Usage |
|----------|-----|-------|
| `$white` | `#FFFFFF` | Backgrounds, text on dark |
| `$off-white` | `#F8F8F8` | Alternate backgrounds |
| `$light-gray` | `#DDDDDD` | Borders, subtle dividers |
| `$medium-gray` | `#999999` | Secondary text |
| `$dark-gray` | `#666666` | Primary text |
| `$black` | `#000000` | Headings, strong text |

### Usage Examples

```scss
// Backgrounds
body {
  background: $white;
}

.alternate-section {
  background: $off-white;
}

// Text
body {
  color: $dark-gray;
}

.secondary-text {
  color: $medium-gray;
}

// Borders
hr {
  border-color: $light-gray;
}
```

---

## Color Applications

### Navigation

```scss
// Top bar
$topbar-bg: $ci-1;              // Dark Turquoise background
$topbar-link-color: $white;     // White text
$topbar-link-bg-hover: darken($ci-1, 10%);  // Darker on hover
```

### Links

```scss
a {
  color: $ci-2;  // Turquoise
  
  &:hover {
    color: darken($ci-2, 15%);
  }
}
```

### Buttons

```scss
.button {
  &.primary {
    background: $ci-1;  // Dark Turquoise
  }
  
  &.secondary {
    background: $ci-2;  // Turquoise
  }
  
  &.success {
    background: $ci-6;  // Green
  }
  
  &.alert {
    background: $ci-5;  // Red
  }
  
  &.warning {
    background: $ci-4;  // Orange
  }
}
```

### Alert Boxes

```scss
.alert-box {
  &.info {
    background: $ci-1;  // Dark Turquoise
    color: $white;
  }
  
  &.success {
    background: $ci-6;  // Green
    color: $white;
  }
  
  &.warning {
    background: $ci-4;  // Orange
    color: $white;
  }
  
  &.alert {
    background: $ci-5;  // Red
    color: $white;
  }
}
```

### Headers

```scss
.header {
  background: $ci-1;  // Dark Turquoise
  
  h1, h2, h3 {
    color: $white;
  }
}
```

### Footer

```scss
footer {
  background: $ci-1;  // Dark Turquoise
  color: $white;
  
  a {
    color: $white;
    
    &:hover {
      color: $ci-2;  // Turquoise
    }
  }
}
```

---

## Accessibility

### Contrast Ratios

| Combination | Ratio | WCAG Level |
|-------------|-------|------------|
| `$ci-1` on `$white` | 8.5:1 | AAA |
| `$white` on `$ci-1` | 8.5:1 | AAA |
| `$ci-2` on `$white` | 3.5:1 | AA |
| `$ci-5` on `$white` | 4.5:1 | AA |
| `$ci-6` on `$white` | 2.5:1 | Fail |

### Best Practices

1. **Use white text on CI colors** for best contrast
2. **Avoid CI-2 (Turquoise) for small text** on white
3. **Test with color blindness simulators**
4. **Don't rely solely on color** for information

---

## Customization

### Changing Primary Color

```scss
// _sass/_custom_colors.scss
$ci-1: #0066cc;  // New primary blue
$primary-color: $ci-1;
$info-color: $ci-1;
$topbar-bg: $ci-1;
```

### Changing Accent Color

```scss
$ci-2: #00aa00;  // New accent green
$secondary-color: $ci-2;
```

### Complete Theme Override

```scss
// Custom color scheme
$ci-1: #1a5490;  // Navy
$ci-2: #4caf50;  // Green
$ci-3: #ff9800;  // Orange
$ci-4: #f44336;  // Red
$ci-5: #9c27b0;  // Purple
$ci-6: #00bcd4;  // Cyan
```

---

## Color Psychology

### Current Palette Meaning

| Color | Emotion | Usage |
|-------|---------|-------|
| Dark Turquoise | Trust, professionalism | Primary branding |
| Turquoise | Balance, calm | Links, actions |
| Yellow | Optimism, energy | Highlights |
| Orange | Enthusiasm, creativity | Warnings, CTAs |
| Red | Urgency, importance | Alerts, errors |
| Green | Success, growth | Positive feedback |

### Brand Alignment

The current palette suggests:
- **Professional** (dark turquoise)
- **Friendly** (turquoise, yellow)
- **Clear communication** (distinct alert colors)

---

## Usage Guidelines

### Do's

✅ Use `$ci-1` as the dominant brand color  
✅ Use `$ci-2` for interactive elements  
✅ Use semantic colors (success, warning, alert) appropriately  
✅ Maintain contrast ratios  
✅ Use grays for text and borders  

### Don'ts

❌ Don't use alert colors for decorative purposes  
❌ Don't mix too many colors in one component  
❌ Don't use low contrast combinations  
❌ Don't override semantic color meanings  

---

## Color Tools

### Sass Functions

```scss
// Lighten a color
lighten($ci-1, 20%)

// Darken a color
darken($ci-2, 10%)

// Mix two colors
mix($ci-1, $white, 50%)

// Get transparency
rgba($ci-1, 0.5)
```

### Online Tools

- [Coolors](https://coolors.co/) - Color palette generator
- [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/) - Accessibility
- [Color Hunt](https://colorhunt.co/) - Color inspiration

---

## Examples

### Gradient Background

```scss
.gradient-bg {
  background: linear-gradient(135deg, $ci-1, $ci-2);
}
```

### Colored Border

```scss
.accent-border {
  border-left: 3px solid $ci-2;
}
```

### Hover Effect

```scss
.card {
  background: $white;
  
  &:hover {
    box-shadow: 0 4px 8px rgba($ci-1, 0.3);
  }
}
```

### Status Indicator

```scss
.status {
  &.success {
    background: $ci-6;
  }
  
  &.warning {
    background: $ci-4;
  }
  
  &.error {
    background: $ci-5;
  }
}
```

---

## Related Documents

- **Sass Structure:** [`sass-structure.md`](sass-structure.md)
- **Typography:** [`typography.md`](typography.md)
- **Foundation:** [`foundation.md`](foundation.md)
