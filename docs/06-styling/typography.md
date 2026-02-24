# Typography System

## Overview

Feeling Responsive uses a carefully chosen font pairing for excellent readability and visual appeal.

---

## Font Families

### Primary Font: Lato

**Source:** Google Fonts  
**Usage:** Body text, headings, navigation  
**Weights:** 400 (Regular), 700 (Bold), 400italic (Regular Italic)

```scss
$body-font-family: 'Lato', sans-serif;
$header-font-family: 'Lato', sans-serif;
```

**Characteristics:**
- Humanist sans-serif
- Warm and friendly
- Highly readable
- Professional appearance

### Accent Font: Volkhov

**Source:** Google Fonts  
**Usage:** Quotes, decorative text  
**Weights:** Regular, Italic

```scss
$accent-font-family: 'Volkhov', serif;
```

**Characteristics:**
- Transitional serif
- Elegant and sophisticated
- Perfect for quotes
- Adds visual interest

---

## Font Loading

### WebFont Loader

```html
<script src="https://ajax.googleapis.com/ajax/libs/webfont/1.5.18/webfont.js"></script>
<script>
  WebFont.load({
    google: {
      families: ['Lato:400,700,400italic:latin', 'Volkhov:400,400italic:latin']
    }
  });
</script>
```

### Benefits

- Async loading (no render blocking)
- Font event callbacks
- Fallback handling
- Performance optimization

---

## Font Sizes

### Base Sizes

```scss
$font-size-base: rem-calc(16);      // 16px body text
$font-size-large: rem-calc(18);     // 18px large text
$font-size-small: rem-calc(14);     // 14px small text
```

### Heading Sizes

```scss
$h1-size: rem-calc(36);   // 36px
$h2-size: rem-calc(30);   // 30px
$h3-size: rem-calc(24);   // 24px
$h4-size: rem-calc(20);   // 20px
$h5-size: rem-calc(18);   // 18px
$h6-size: rem-calc(16);   // 16px
```

### Responsive Scaling

```scss
h1 {
  font-size: $h1-size;
  
  @include medium-down {
    font-size: rem-calc(28);
  }
}
```

---

## Line Heights

```scss
$body-line-height: 1.6;      // Body text
$header-line-height: 1.2;    // Headings
$copy-line-height: 1.5;      // Long-form content
```

### Usage

```scss
body {
  line-height: $body-line-height;
}

h1, h2, h3, h4, h5, h6 {
  line-height: $header-line-height;
}

article {
  line-height: $copy-line-height;
}
```

---

## Typography Styles

### Body Text

```scss
body {
  font-family: $body-font-family;
  font-size: $font-size-base;
  line-height: $body-line-height;
  color: $dark-gray;
}
```

### Headings

```scss
h1, h2, h3, h4, h5, h6 {
  font-family: $header-font-family;
  font-weight: 700;
  line-height: $header-line-height;
  color: $black;
  margin-top: 1.5em;
  margin-bottom: 0.5em;
}

h1 { font-size: $h1-size; }
h2 { font-size: $h2-size; }
h3 { font-size: $h3-size; }
h4 { font-size: $h4-size; }
h5 { font-size: $h5-size; }
h6 { font-size: $h6-size; }
```

### Links

```scss
a {
  color: $ci-2;  // Turquoise
  text-decoration: none;
  
  &:hover {
    text-decoration: underline;
    color: darken($ci-2, 15%);
  }
  
  &:visited {
    color: darken($ci-2, 10%);
  }
}
```

### Lists

```scss
ul, ol {
  margin-left: rem-calc(20);
  margin-bottom: rem-calc(20);
  
  li {
    margin-bottom: rem-calc(5);
  }
}

// Definition lists
dl {
  dt {
    font-weight: 700;
  }
  
  dd {
    margin-left: rem-calc(20);
    margin-bottom: rem-calc(10);
  }
}
```

### Blockquotes

```scss
blockquote {
  font-family: $accent-font-family;
  font-style: italic;
  font-size: rem-calc(20);
  line-height: 1.6;
  color: $dark-gray;
  border-left: 3px solid $ci-1;
  padding-left: rem-calc(20);
  margin: rem-calc(30) 0;
  
  cite {
    display: block;
    margin-top: rem-calc(10);
    font-size: rem-calc(14);
    color: $medium-gray;
    font-style: normal;
    
    &:before {
      content: "— ";
    }
  }
}
```

### Code

```scss
// Inline code
code {
  font-family: monospace;
  font-size: 90%;
  background: $light-gray;
  padding: rem-calc(2) rem-calc(5);
  border-radius: 3px;
  color: $dark-gray;
}

// Code blocks
pre {
  background: $off-white;
  border: 1px solid $light-gray;
  border-radius: 3px;
  padding: rem-calc(15);
  overflow-x: auto;
  
  code {
    background: transparent;
    padding: 0;
  }
}
```

---

## Responsive Typography

### Mobile Adjustments

```scss
@include medium-down {
  body {
    font-size: rem-calc(15);
  }
  
  h1 {
    font-size: rem-calc(28);
  }
  
  h2 {
    font-size: rem-calc(24);
  }
}
```

### Large Screen Adjustments

```scss
@include large-up {
  body {
    font-size: rem-calc(17);
  }
  
  h1 {
    font-size: rem-calc(42);
  }
}
```

---

## Special Typography

### Lead Paragraph

```scss
.lead {
  font-size: rem-calc(20);
  line-height: 1.6;
  color: $dark-gray;
}
```

### Small Text

```scss
.small {
  font-size: $font-size-small;
}
```

### Large Text

```scss
.large {
  font-size: $font-size-large;
}
```

### Text Alignment

```scss
.text-left {
  text-align: left;
}

.text-center {
  text-align: center;
}

.text-right {
  text-align: right;
}
```

---

## Vertical Rhythm

### Spacing System

```scss
$base-spacing: rem-calc(20);

p, ul, ol, dl, blockquote, pre {
  margin-bottom: $base-spacing;
}

h1, h2, h3, h4, h5, h6 {
  margin-top: ($base-spacing * 1.5);
  margin-bottom: ($base-spacing * 0.5);
}
```

### Consistent Spacing

```scss
// Section spacing
section {
  padding: ($base-spacing * 2) 0;
}

// Article spacing
article {
  > * {
    margin-bottom: $base-spacing;
  }
}
```

---

## Accessibility

### Font Size Guidelines

- **Minimum body size:** 16px
- **Minimum contrast:** 4.5:1 for normal text
- **Maximum line length:** 75 characters

### Best Practices

✅ Use relative units (rem, em)  
✅ Maintain sufficient contrast  
✅ Allow text resizing  
✅ Use readable line heights  
✅ Limit line length  

❌ Don't use font sizes below 14px  
❌ Don't use light gray text  
❌ Don't justify text (creates rivers)  
❌ Don't use all caps for long text  

---

## Customization

### Changing Fonts

```scss
// New font from Google Fonts
$body-font-family: 'Open Sans', sans-serif;
$header-font-family: 'Montserrat', sans-serif;
$accent-font-family: 'Merriweather', serif;
```

### Adjusting Sizes

```scss
// Larger base size
$font-size-base: rem-calc(18);

// Different heading scale
$h1-size: rem-calc(42);
$h2-size: rem-calc(34);
$h3-size: rem-calc(28);
```

### Custom Line Heights

```scss
// More spacious
$body-line-height: 1.7;
$copy-line-height: 1.6;
```

---

## Examples

### Article Typography

```scss
article {
  h1 {
    font-size: $h1-size;
    margin-bottom: rem-calc(30);
  }
  
  h2 {
    font-size: $h2-size;
    border-bottom: 2px solid $ci-2;
    padding-bottom: rem-calc(10);
  }
  
  p {
    margin-bottom: rem-calc(20);
  }
  
  .lead {
    font-size: rem-calc(20);
    color: $dark-gray;
  }
}
```

### Quote Styles

```scss
// Pull quote
.pull-quote {
  font-family: $accent-font-family;
  font-size: rem-calc(24);
  font-style: italic;
  text-align: center;
  padding: rem-calc(30);
  border-top: 2px solid $ci-2;
  border-bottom: 2px solid $ci-2;
  margin: rem-calc(40) 0;
}

// Blockquote variant
blockquote.fancy {
  background: $off-white;
  padding: rem-calc(20);
  border-left: 4px solid $ci-2;
  border-radius: 0 3px 3px 0;
}
```

---

## Related Documents

- **Sass Structure:** [`sass-structure.md`](sass-structure.md)
- **Color System:** [`color-system.md`](color-system.md)
- **Foundation:** [`foundation.md`](foundation.md)
