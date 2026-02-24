# File Structure

## Root Directory

```
feeling-responsive/
├── _config.yml                          # Main Jekyll configuration
├── _config_dev.yml                      # Development overrides
├── Gemfile                              # Ruby dependencies
├── Gemfile.lock                         # Locked dependency versions
├── jekyll-theme-feeling-responsive.gemspec  # Gem specification
├── Dockerfile                           # Docker container definition
├── docker-compose.yml                   # Docker Compose configuration
├── build.sh                             # Build script
├── .ruby-version                        # Ruby version (3.0.6)
├── .gitignore                           # Git ignore patterns
├── .dockerignore                        # Docker ignore patterns
├── LICENSE                              # MIT License
├── README.md                            # Project documentation
└── docs/                                # This documentation
```

### Configuration Files

| File | Purpose | Edit Frequency |
|------|---------|----------------|
| `_config.yml` | Site-wide configuration | Initial setup, occasional updates |
| `_config_dev.yml` | Development-specific settings | Rarely |
| `Gemfile` | Ruby gem dependencies | When adding plugins |
| `.ruby-version` | Ruby version specification | Never (project standard) |

---

## Special Jekyll Directories

### `_data/` - Structured Data

```
_data/
├── authors.yml                      # Author profiles
├── language.yml                     # English UI translations
├── language_de.yml                  # German UI translations
├── navigation.yml                   # Site navigation structure
├── network.yml                      # Footer network links
├── services.yml                     # Footer service links
└── socialmedia.yml                  # Social media profiles
```

**Access in templates:** `site.data.filename`

**Example:**
```liquid
{% for author in site.data.authors %}
  {{ author.name }}
{% endfor %}
```

**Documentation:** `../03-architecture/data-model.md`

---

### `_drafts/` - Unpublished Posts

```
_drafts/
├── gallery.md
├── page_all_frontmatter.md
├── page_simple.md
├── page_with_image.md
├── page_with_table_of_contents.md
├── page_without_image.md
├── post_with_image.md
├── post_without_image.md
└── video.md
```

**File naming:** `title.MARKUP` (no date prefix)

**Preview:** `jekyll serve --drafts`

---

### `_includes/` - Reusable Components

```
_includes/
├── __INSTRUCTIONS.md                # Usage guide for includes
├── _breadcrumb.html                 # Breadcrumb navigation
├── _comments.html                   # Disqus comments
├── _favicon.html                    # Favicon & touch icons
├── _footer.html                     # Site footer
├── _footer_scripts.html             # Footer JavaScript
├── _frontpage-widget.html           # Homepage widget
├── _google_search.html              # Google search form
├── _head.html                       # HTML head section
├── _improve_content.html            # GitHub edit link
├── _masthead.html                   # Header variants
├── _meta_information.html           # Post metadata
├── _navigation.html                 # Top navigation
├── _pagination.html                 # Blog pagination
├── _sidebar.html                    # Sidebar component
├── alert                            # Alert box include
├── gallery                          # Gallery include
├── list-collection                  # Collection listing
├── list-posts                       # Post listing
├── next-previous-post-in-category   # Post navigation
└── sitemap_collection.xml           # Sitemap helper
```

**Usage:** `{% include filename %}`

**Documentation:** `../03-architecture/includes.md`, `../05-components/`

---

### `_layouts/` - Page Templates

```
_layouts/
├── compress.html                    # HTML minification
├── default.html                     # Base layout
├── blog.html                        # Blog index
├── frontpage.html                   # Homepage
├── page.html                        # Standard page/post
├── page-fullwidth.html              # Full-width layout
├── video.html                       # Video-focused layout
├── redirect.html                    # Redirect page
└── xml-style.xsl                    # XSLT for feeds
```

**Layout Hierarchy:**
```
compress.html
└── default.html
    ├── page.html
    ├── blog.html
    ├── frontpage.html
    ├── page-fullwidth.html
    ├── video.html
    └── redirect.html
```

**Documentation:** `../03-architecture/layouts.md`

---

### `_posts/` - Blog Posts

```
_posts/
└── design/                          # Category subdirectory
    ├── 2014-07-09-post-left-sidebar.md
    ├── 2014-07-10-breadcrumb.md
    ├── 2014-07-10-page.md
    ├── 2014-07-10-post-right-sidebar.md
    ├── 2014-08-19-page-fullwidth.md
    ├── 2014-09-09-portfolio.md
    ├── 2014-09-13-grid.md
    ├── 2014-09-14-video.md
    ├── 2014-09-15-gallery.md
    ├── 2014-10-08-header-image-pattern.md
    ├── 2014-10-09-header-full-width-image.md
    ├── 2014-10-09-header-image-color.md
    ├── 2014-10-09-header-logo-only.md
    ├── 2015-02-10-header-with-text.md
    ├── 2015-03-12-no-header-but-image.md
    ├── 2015-08-15-comments.md
    ├── 2015-08-15-typography.md
    └── 2015-10-15-mediaelement_js.md
```

**File naming:** `YEAR-MONTH-DAY-title.MARKUP`

**Organization:** Can use subdirectories by category

**Documentation:** `../07-content-management/posts.md`

---

### `_sass/` - Stylesheets

```
_sass/
├── _functions.scss                              # Sass helper functions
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
    └── _top-bar.scss
    └── _type.scss
    └── _visibility.scss
```

**Documentation:** `../06-styling/`

---

## Content Directories

### `pages/` - Static Pages

```
pages/
├── pages-root-folder/
│   ├── 404.md                       # 404 error page
│   ├── atom.xml                     # Atom feed
│   ├── feed.xml                     # RSS feed
│   ├── humans.txt                   # Staff information
│   ├── index.md                     # Homepage
│   ├── robots.txt                   # Crawler permissions
│   └── sitemap.xml                  # XML sitemap
├── changelog.md
├── contact.md
├── design.md
├── documentation.md
├── getting-started.md
├── headers.md
├── info.md
├── redirected_page.md
├── roadmap.md
└── search.md
```

**Documentation:** `../07-content-management/pages.md`

---

### `blog/` - Blog Pages

```
blog/
├── archive.html                     # Blog archive
└── index.html                       # Blog index
```

---

## Asset Directories

### `assets/` - Static Resources

```
assets/
├── css/                             # Compiled CSS (output)
├── js/
│   ├── javascript.js                # Foundation + custom JS
│   ├── javascript.min.js            # Minified version
│   ├── modernizr.js                 # Feature detection
│   └── modernizr.min.js             # Minified version
├── img/
│   ├── logo.png                     # Site logo
│   ├── favicon-32x32.png            # Favicon
│   ├── touch-icon-192x192.png       # Android icon
│   ├── apple-touch-icon-*.png       # iOS icons (multiple sizes)
│   └── msapplication_tileimage.png  # Windows tile
├── fonts/
│   └── svg-files-for-custom-font/   # Custom icon SVGs
├── mediaelement_js/                 # MediaElement.js player
└── xslt/
    ├── atom.xslt                    # Atom feed styling
    └── rss.xslt                     # RSS feed styling
```

---

### `images/` - Content Images

```
images/
└── (content images referenced in posts/pages)
```

---

## Generated Directories

### `_site/` - Build Output

```
_site/
└── (Generated static site - DO NOT EDIT)
```

**Purpose:** Output directory for built site

**Action:** Add to `.gitignore`, deploy from here

---

### `.jekyll-cache/` - Build Cache

```
.jekyll-cache/
└── Jekyll/Cache/
```

**Purpose:** Caches for faster rebuilds

**Action:** Add to `.gitignore`, safe to delete

---

### `.jekyll-metadata` - Incremental Build Metadata

```
.jekyll-metadata
```

**Purpose:** Tracks changes for incremental builds

**Action:** Add to `.gitignore`

---

## GitHub Directory

### `.github/` - GitHub Configuration

```
.github/
└── FUNDING.yml                      # Sponsorship platforms
```

---

## File Type Reference

### Markdown Files (`.md`, `.markdown`)
- **Location:** `_posts/`, `pages/`, `_drafts/`
- **Processor:** Kramdown
- **Requires:** Front matter for Jekyll processing

### HTML Files (`.html`)
- **Location:** `_layouts/`, `_includes/`, `blog/`
- **Processor:** Liquid
- **Requires:** Front matter for layouts/includes

### Sass Files (`.scss`)
- **Location:** `_sass/`
- **Processor:** Sass/SCSS
- **Output:** `assets/css/`

### YAML Files (`.yml`, `.yaml`)
- **Location:** `_data/`, root
- **Purpose:** Configuration and data
- **Access:** `site.data.filename` or `site.variable`

### Liquid Templates (`.html`, `.xml`, `.xsl`)
- **Location:** `_layouts/`, `_includes/`
- **Processor:** Liquid
- **Syntax:** `{% tag %}`, `{{ variable }}`

---

## File Naming Conventions

### Posts
```
YEAR-MONTH-DAY-title.md
Example: 2024-01-15-my-awesome-post.md
```

### Partials/Includes
```
_name.html
Example: _header.html, _footer.html
```

### Sass Partials
```
_name.scss
Example: _colors.scss, _typography.scss
```

### Layouts
```
name.html
Example: default.html, page.html
```

### Data Files
```
name.yml
Example: authors.yml, navigation.yml
```

---

## Excluded Files

Jekyll automatically excludes files/directories starting with:
- `.` (dot) - except special Jekyll directories
- `_` (underscore) - except special Jekyll directories
- `#` (hash)
- `~` (tilde)

**To include excluded paths**, add to `_config.yml`:
```yaml
include:
  - _pages
  - .htaccess
```

---

## Related Documents

- **Project Overview:** [`README.md`](README.md)
- **Technology Stack:** [`tech-stack.md`](tech-stack.md)
- **Architecture:** `../03-architecture/`
- **Jekyll Structure Reference:** `../02-jekyll-fundamentals/core-concepts.md`
