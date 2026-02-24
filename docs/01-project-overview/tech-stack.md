# Technology Stack

## Core Technologies

### Ruby & Jekyll

| Technology | Version | Purpose |
|------------|---------|---------|
| **Ruby** | 3.0.6+ | Runtime environment |
| **Jekyll** | Latest (3.x/4.x) | Static site generator |
| **Bundler** | Latest | Dependency management |

**Configuration Files:**
- `.ruby-version` - Specifies Ruby version (3.0.6)
- `Gemfile` - Ruby dependencies
- `Gemfile.lock` - Locked dependency versions
- `_config.yml` - Jekyll configuration

---

## Jekyll Plugins

### Official Plugins Used

| Plugin | Purpose | Usage |
|--------|---------|-------|
| `jekyll-paginate` | Blog pagination | `{% for post in paginator.posts %}` |
| `jekyll-gist` | GitHub Gist embedding | `{% gist username/gist_id %}` |
| `jekyll-asciidoc` | AsciiDoc markup support | `.adoc` files |

### Additional Dependencies

| Gem | Version | Purpose |
|-----|---------|---------|
| `asciidoctor` | ~> 1.5.4 | AsciiDoc processor |
| `coderay` | 1.1.1 | Syntax highlighting backend |

---

## Frontend Framework

### Foundation 5

| Component | Version | Purpose |
|-----------|---------|---------|
| **Foundation** | 5.x | CSS/JS framework |
| **jQuery** | 2.1.3+ | DOM manipulation |
| **Modernizr** | Latest | Feature detection |
| **FastClick** | Latest | Touch optimization |

**Foundation Components Included:**
- Grid system (5 breakpoints)
- Top Bar navigation
- Dropdown menus
- Accordion
- Alert boxes
- Breadcrumbs
- Buttons & Button Groups
- Clearing (lightbox)
- Flex Video (responsive embeds)
- Forms
- Icon Bar
- Labels
- Off-canvas
- Orbit (slider)
- Pagination
- Panels
- Progress Bars
- Reveal (modals)
- Side Nav
- Tables
- Tabs
- Tooltips
- Visibility classes

**Source:** `_sass/foundation-components/` (33 component files)

---

## JavaScript Libraries

### Included Libraries

| Library | File | Purpose |
|---------|------|---------|
| **jQuery** | CDN/local | DOM manipulation, Foundation dependency |
| **Foundation** | `assets/js/javascript.js` | UI components |
| **Modernizr** | `assets/js/modernizr.js` | Feature detection |
| **Backstretch.js** | Included | Background image scaling |
| **FastClick** | Included | Remove tap delay on touch devices |
| **MediaElement.js** | `assets/mediaelement_js/` | HTML5 video/audio player |

### Custom JavaScript

| File | Purpose |
|------|---------|
| `assets/js/javascript.js` | Foundation initialization, custom behaviors |
| `assets/js/javascript.min.js` | Minified production version |

---

## Fonts

### Google Fonts

| Font | Weights | Usage |
|------|---------|-------|
| **Lato** | 400, 700, 400italic | Body text, headings |
| **Volkhov** | Regular, Italic | Quotes, decorative text |

**Loading:** WebFont Loader 1.5.18 for async loading

### Icon Fonts

| Font | Purpose |
|------|---------|
| **Font Awesome** | 4.6.0 (AsciiDoc only) |
| **Custom Icon Font** | 36 custom icons (social, navigation, UI) |

**Custom Icons Include:**
- Social media: GitHub, Twitter, Facebook, LinkedIn, etc.
- Navigation: chevrons, arrows
- UI: calendar, camera, edit, link, mail, etc.

**Source:** `assets/fonts/svg-files-for-custom-font/`

---

## Styling Pipeline

### Sass Configuration

| Setting | Development | Production |
|---------|-------------|------------|
| **Style** | `:expanded` | `:compressed` |
| **Line Numbers** | Enabled | Disabled |
| **Source Maps** | Yes | No |

**Configuration:**
- `_config.yml` - Production settings
- `_config_dev.yml` - Development overrides

### Sass Structure

```
_sass/
├── _functions.scss                      # Helper functions
├── _01_settings_colors.scss             # Color variables
├── _02_settings_typography.scss         # Typography variables
├── _03_settings_mixins_media_queries.scss  # Mixins & breakpoints
├── _04_settings_global.scss             # Foundation settings
├── _05_normalize.scss                   # CSS normalize
├── _06_typography.scss                  # Typography styles
├── _07_layout.scss                      # Layout styles
├── _09_elements.scss                    # UI elements
├── _10_asciidoc.scss                    # AsciiDoc styles
├── _11_syntax-highlighting.scss         # Code highlighting
└── foundation-components/               # 33 Foundation components
```

---

## Markup Languages

### Supported Formats

| Format | Extension | Processor |
|--------|-----------|-----------|
| **Markdown** | `.md`, `.markdown` | Kramdown (default) |
| **HTML** | `.html`, `.htm` | Liquid |
| **AsciiDoc** | `.adoc`, `.asciidoc` | Asciidoctor |
| **Textile** | `.textile` | RedCloth (if installed) |

### Markdown Flavor: Kramdown

**Features:**
- GitHub Flavored Markdown compatible
- Table of contents generation
- Footnotes
- Definition lists
- Syntax highlighting with CodeRay/Rouge
- Math support (MathJax)
- HTML5 support

**Configuration in `_config.yml`:**
```yaml
markdown: kramdown
kramdown:
  input: GFM
  auto_ids: true
  footnote_nr: 1
  entity_output: as_char
  toc_levels: 1..6
  enable_coderay: true
```

---

## Templating

### Liquid

| Component | Version | Purpose |
|-----------|---------|---------|
| **Liquid** | Built-in | Template engine |
| **Layouts** | Custom | Page templates |
| **Includes** | Custom | Reusable components |

**Liquid Features Used:**
- Template tags (`{% %}`)
- Filters (`{{ | filter }}`)
- Objects (`site`, `page`, `post`)
- Control flow (`if`, `for`, `case`)
- Variable assignment (`assign`, `capture`)

### Layout System

| Layout | Purpose |
|--------|---------|
| `compress.html` | HTML minification |
| `default.html` | Base layout |
| `page.html` | Standard page/post |
| `blog.html` | Blog index |
| `frontpage.html` | Homepage |
| `page-fullwidth.html` | Full-width layout |
| `video.html` | Video-focused layout |
| `redirect.html` | Redirect page |
| `xml-style.xsl` | XSLT for feeds |

---

## Data Handling

### Data Files

| Format | Location | Access |
|--------|----------|--------|
| YAML | `_data/*.yml` | `site.data.filename` |
| JSON | `_data/*.json` | `site.data.filename` |
| CSV | `_data/*.csv` | `site.data.filename` |

**Data Files Used:**
- `authors.yml` - Author information
- `language.yml` - English translations
- `language_de.yml` - German translations
- `navigation.yml` - Site navigation
- `services.yml` - Footer services
- `network.yml` - Footer network links
- `socialmedia.yml` - Social media profiles

---

## Build Tools

### Development

| Tool | Purpose |
|------|---------|
| **Jekyll Serve** | Local development server |
| **Sass Watch** | Automatic CSS compilation |
| **Live Reload** | Browser refresh on changes |

### Production

| Tool | Purpose |
|------|---------|
| **Jekyll Build** | Static site generation |
| **HTML Compression** | jekyll-compress-html |
| **Asset Minification** | CSS/JS minification |

---

## Containerization

### Docker

| Component | Version | Purpose |
|-----------|---------|---------|
| **Base Image** | `ruby:3.1-slim` | Debian-based Ruby environment |
| **Docker Compose** | Latest | Multi-container orchestration |
| **Volumes** | Named volume | Persistent dependencies |

**Configuration:**
- `Dockerfile` - Container definition
- `docker-compose.yml` - Service orchestration
- `build.sh` - Build script
- `.dockerignore` - Excluded files

**Features:**
- Multi-platform support (x86_64, aarch64)
- Persistent bundle volume
- Force polling for file watching
- Host binding for external access

---

## Third-Party Services

### Optional Integrations

| Service | Purpose | Configuration |
|---------|---------|---------------|
| **Disqus** | Comments | `disqus_shortname` in `_config.yml` |
| **Tawk.to** | Live chat | `tawkto: true` in front matter |
| **Google Analytics** | Analytics | Tracking ID in `_config.yml` |
| **Google Search** | Site search | Custom search engine ID |
| **GitHub** | Edit links | Repository URL in `_config.yml` |

### CDN Resources

| Resource | URL | Purpose |
|----------|-----|---------|
| Google Fonts | `https://fonts.googleapis.com` | Web fonts |
| Font Awesome | CDN | Icons (AsciiDoc) |
| jQuery | CDN or local | JavaScript library |

---

## Browser Support

### Supported Browsers

| Browser | Minimum Version |
|---------|-----------------|
| Chrome | Latest -1 |
| Firefox | Latest -1 |
| Safari | Latest -1 |
| Edge | Latest -1 |
| Internet Explorer | 10+ (graceful degradation) |

### Mobile Support

| Platform | Support |
|----------|---------|
| iOS Safari | Latest |
| Chrome for Android | Latest |
| Samsung Internet | Latest |

---

## Development Tools

### Required

| Tool | Purpose |
|------|---------|
| **Docker** | Containerized development (runs Ruby, Jekyll, all dependencies) |
| **Docker Compose** | Multi-container orchestration |
| **Git** | Version control |
| **Text Editor** | VS Code, Sublime, etc. |

**Note:** No Ruby or Bundler installation needed on host system. Everything runs in Docker.

### Editor Extensions

| Extension | Purpose |
|-----------|---------|
| Liquid syntax support | Template highlighting |
| Markdown preview | Content editing |
| Docker | Docker Compose support |

---

## Related Documents

- **Project Overview:** [`README.md`](README.md)
- **File Structure:** [`file-structure.md`](file-structure.md)
- **Configuration:** `../03-architecture/configuration.md`
- **Development Workflow:** `../04-development-workflow/`
