# Project Overview

## Summary

**Feeling Responsive** is a flexible, responsive Jekyll theme built on the Foundation 5 framework. It is designed for company websites, portfolios, and blogs, emphasizing beautiful typography, a bright color palette, and extensive customization options.

## Key Information

| Attribute | Value |
|-----------|-------|
| **Author** | Moritz "mo." Sauer (@phlow) |
| **License** | MIT License |
| **Current Version** | 1.1 |
| **Repository** | https://github.com/Phlow/feeling-responsive |
| **Framework** | Foundation 5 |
| **Ruby Version** | 3.0.6+ |

---

## Core Features

### 1. Responsive Design
- Mobile-first approach using Foundation 5
- Five breakpoints: small, medium, large, xlarge, xxlarge
- Adaptive navigation with hamburger menu for mobile

### 2. Header Variants (7 Types)
| Type | Description | Configuration |
|------|-------------|---------------|
| Full-width image | Background image covering entire header | `header.image_fullwidth` |
| Image with pattern | Image with overlay pattern | `header.pattern` |
| Image with color | Image with color overlay | `header.background-color` |
| Logo only | Simple logo header | `header.title` with logo |
| Text header | Text-based header | `header.title` |
| No header | Hidden header | Omit header config |
| No header but image | Hidden header with title image | `image.title` |

### 3. Navigation System
- Sticky top bar navigation
- Left and right menu sections
- Dropdown menu support
- Active state highlighting
- Mobile-responsive hamburger menu

### 4. Blog Features
- Pagination (5 posts per page default)
- Blog archive with accordion
- Category and tag support
- Next/previous post navigation
- RSS and Atom feeds
- Disqus comments integration
- Multiple sidebar options

### 5. Content Features
- Breadcrumb navigation
- Table of contents generation (Kramdown)
- Syntax highlighting (CodeRay/Rouge)
- Responsive image galleries (Foundation Clearing)
- Responsive video embeds (Flex Video)
- Alert boxes (5 types + custom)
- Quotes with decorative elements
- Footnotes support

### 6. SEO & Meta
- Meta descriptions
- Open Graph tags (Facebook)
- Twitter Card support
- XML sitemap generation
- robots.txt configuration
- Google/Bing/Yandex verification
- Canonical URLs
- Schema.org microdata

### 7. Internationalization
- English and German translations included
- Language data files for UI strings
- HTML `lang` attribute support

### 8. Performance
- HTML compression (jekyll-compress-html)
- Minified CSS and JavaScript
- Modernizr for feature detection
- Lazy font loading (WebFont Loader)

### 9. Developer Experience
- GitHub edit links for content improvement
- Draft posts support
- Collections support
- Docker development environment
- Well-documented code with instructions

### 10. Third-Party Integrations
- **Disqus** - Comments system
- **Tawk.to** - Live chat (optional)
- **Google Analytics** - Tracking (optional)
- **Google Search** - Site search
- **GitHub Gists** - Code embedding

---

## Target Use Cases

1. **Company Websites** - Professional presentation with services, team, contact
2. **Portfolios** - Showcase work with galleries and projects
3. **Blogs** - Full-featured blogging with categories and tags
4. **Documentation Sites** - Structured content with navigation
5. **Personal Websites** - Customizable personal branding

---

## Design Philosophy

### Typography
- Primary font: **Lato** (Google Fonts) - 400, 700, 400italic
- Accent font: **Volkhov** (Google Fonts) - For quotes and highlights
- Emphasis on readability and beautiful text presentation

### Color Palette
The theme uses a distinctive 6-color corporate identity palette:

| Variable | Color | Usage |
|----------|-------|-------|
| `$ci-1` | #334D5C (Dark Turquoise) | Primary color, headers |
| `$ci-2` | #45B29D (Turquoise) | Links, accents |
| `$ci-3` | #EFC94C (Yellow) | Highlights, warnings |
| `$ci-4` | #E27A3F (Orange) | Warnings, CTAs |
| `$ci-5` | #DF4949 (Red) | Alerts, errors |
| `$ci-6` | #A1D044 (Green) | Success, positive actions |

### Layout Principles
- Clean, spacious layouts
- Clear visual hierarchy
- Generous whitespace
- Flexible content widths
- Consistent spacing system

---

## File Organization Philosophy

The theme follows Jekyll conventions with clear separation of concerns:

```
_config.yml          → Site configuration
_data/               → Structured data (navigation, authors, translations)
_includes/           → Reusable components
_layouts/            → Page templates
_sass/               → Stylesheets (Sass/SCSS)
_posts/              → Blog posts
pages/               → Static pages
assets/              → Static resources (CSS, JS, images)
```

---

## Related Documents

- **Technology Stack:** [`tech-stack.md`](tech-stack.md)
- **File Structure:** [`file-structure.md`](file-structure.md)
- **Configuration:** `../03-architecture/configuration.md`
- **Components:** `../05-components/`
- **Styling:** `../06-styling/`

---

## Quick Start

### Development (Docker Required)

```bash
# Clone repository
git clone https://github.com/Phlow/feeling-responsive.git
cd feeling-responsive

# Start development server
docker-compose up

# Access at: http://localhost:4000
```

### Production Build

```bash
# Build static site
./build.sh

# Output in _site/ directory
```

### Key Commands

| Purpose | Command |
|---------|---------|
| Start development | `docker-compose up` |
| Stop development | `docker-compose down` |
| View logs | `docker-compose logs -f` |
| Build production | `./build.sh` |
| Shell access | `docker-compose run --rm jekyll sh` |

**Note:** All commands run through Docker containers. Do not run `bundle exec` directly.

For detailed setup instructions, see [`../04-development-workflow/docker.md`](../04-development-workflow/docker.md).
