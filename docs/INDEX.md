# Feeling Responsive - AI Agent Documentation Index

## Documentation Structure

This documentation is organized to minimize context loading for AI agents working on specific tasks. Each section is self-contained and focused on a specific domain.

---

## ⚠️ Docker-First Workflow

**All commands must run through Docker:**

| Purpose | Command |
|---------|---------|
| **Development** | `docker-compose up` |
| **Production Build** | `./build.sh` |
| **Shell Access** | `docker-compose run --rm jekyll sh` |
| **View Logs** | `docker-compose logs -f` |
| **Clean Build** | `docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"` |

**Do NOT run `bundle exec` directly** - always use Docker containers.

---

## Quick Reference

| Task | Go To | Docker Command |
|------|-------|----------------|
| Start development | `04-development-workflow/docker.md` | `docker-compose up` |
| Build production | `08-deployment/static-export.md` | `./build.sh` |
| Add new page/post | `07-content-management/` | Create file, auto-rebuilds |
| Modify layout | `03-architecture/layouts.md` | Create/edit file in `_layouts/` |
| Add component | `05-components/` | Create/edit file in `_includes/` |
| Change styles | `06-styling/` | Edit `_sass/`, auto-rebuilds |
| Fix build issue | `04-development-workflow/troubleshooting.md` | `docker-compose logs -f` |
| Deploy | `08-deployment/` | `./build.sh` then deploy `_site/` |
| Understand Jekyll | `02-jekyll-fundamentals/` | N/A (concepts) |

---

## Document Index

### 01 Project Overview
- [`01-project-overview/README.md`](01-project-overview/README.md) - Project summary, purpose, key features
- [`01-project-overview/tech-stack.md`](01-project-overview/tech-stack.md) - Complete technology stack
- [`01-project-overview/file-structure.md`](01-project-overview/file-structure.md) - Annotated file tree

### 02 Jekyll Fundamentals
- [`02-jekyll-fundamentals/core-concepts.md`](02-jekyll-fundamentals/core-concepts.md) - How Jekyll works
- [`02-jekyll-fundamentals/front-matter.md`](02-jekyll-fundamentals/front-matter.md) - Front matter reference
- [`02-jekyll-fundamentals/liquid.md`](02-jekyll-fundamentals/liquid.md) - Liquid templating guide
- [`02-jekyll-fundamentals/data-files.md`](02-jekyll-fundamentals/data-files.md) - Data files usage
- [`02-jekyll-fundamentals/collections.md`](02-jekyll-fundamentals/collections.md) - Custom collections

### 03 Architecture
- [`03-architecture/layouts.md`](03-architecture/layouts.md) - Layout hierarchy and templates
- [`03-architecture/includes.md`](03-architecture/includes.md) - Reusable components
- [`03-architecture/configuration.md`](03-architecture/configuration.md) - Configuration files
- [`03-architecture/data-model.md`](03-architecture/data-model.md) - Data files structure

### 04 Development Workflow
- [`04-development-workflow/docker.md`](04-development-workflow/docker.md) - **PRIMARY:** Docker development
- [`04-development-workflow/build-process.md`](04-development-workflow/build-process.md) - Build pipeline
- [`04-development-workflow/troubleshooting.md`](04-development-workflow/troubleshooting.md) - Common issues

### 05 Components
- [`05-components/navigation.md`](05-components/navigation.md) - Navigation system
- [`05-components/masthead.md`](05-components/masthead.md) - Header variants
- [`05-components/footer.md`](05-components/footer.md) - Footer components
- [`05-components/blog.md`](05-components/blog.md) - Blog features
- [`05-components/content-blocks.md`](05-components/content-blocks.md) - Reusable content includes

### 06 Styling
- [`06-styling/sass-structure.md`](06-styling/sass-structure.md) - Sass organization
- [`06-styling/color-system.md`](06-styling/color-system.md) - Color palette
- [`06-styling/typography.md`](06-styling/typography.md) - Typography system
- [`06-styling/foundation.md`](06-styling/foundation.md) - Foundation framework

### 07 Content Management
- [`07-content-management/pages.md`](07-content-management/pages.md) - Creating pages
- [`07-content-management/posts.md`](07-content-management/posts.md) - Creating posts
- [`07-content-management/front-matter-vars.md`](07-content-management/front-matter-vars.md) - Theme-specific variables
- [`07-content-management/media.md`](07-content-management/media.md) - Images and galleries

### 08 Deployment
- [`08-deployment/static-export.md`](08-deployment/static-export.md) - Static site export
- [`08-deployment/docker.md`](08-deployment/docker.md) - Docker deployment
- [`08-deployment/configuration.md`](08-deployment/configuration.md) - Production configuration

### 99 References
- [`99-references/liquid-cookbook.md`](99-references/liquid-cookbook.md) - Common Liquid patterns
- [`99-references/front-matter-examples.md`](99-references/front-matter-examples.md) - Front matter templates
- [`99-references/glossary.md`](99-references/glossary.md) - Terminology

---

## Cross-Reference Index

### By Feature

#### Navigation
- `05-components/navigation.md` - Implementation
- `03-architecture/data-model.md` - Data structure (`navigation.yml`)
- `06-styling/sass-structure.md` - Styling (`_top-bar.scss`)

#### Blog
- `05-components/blog.md` - Features
- `03-architecture/layouts.md` - `blog.html` layout
- `07-content-management/posts.md` - Creating posts

#### Headers/Mastheads
- `05-components/masthead.md` - All variants
- `07-content-management/front-matter-vars.md` - Configuration
- `06-styling/sass-structure.md` - Styling

#### Styling
- `06-styling/` - Complete styling documentation
- `03-architecture/configuration.md` - Sass settings in `_config.yml`

### By File Type

#### YAML Files
- `03-architecture/configuration.md` - `_config.yml`
- `03-architecture/data-model.md` - `_data/` files
- `07-content-management/front-matter-vars.md` - Front matter

#### Liquid Templates
- `03-architecture/layouts.md` - `_layouts/`
- `03-architecture/includes.md` - `_includes/`
- `99-references/liquid-cookbook.md` - Patterns

#### Sass Files
- `06-styling/sass-structure.md` - Structure
- `06-styling/color-system.md` - Colors
- `06-styling/typography.md` - Typography

---

## Docker Commands Quick Reference

### Daily Development

```bash
# Start development server (primary command)
docker-compose up

# Start in background
docker-compose up -d

# Stop server
docker-compose down

# View logs (for debugging)
docker-compose logs -f

# Restart server
docker-compose restart
```

### Building

```bash
# Build production site (uses build.sh)
./build.sh

# Build with drafts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --drafts"

# Build with future posts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --future"
```

### Shell & Direct Commands

```bash
# Open interactive shell
docker-compose run --rm jekyll sh

# Run any Jekyll command
docker-compose run --rm jekyll sh -c "bundle exec jekyll <command>"

# Examples:
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"
docker-compose run --rm jekyll sh -c "bundle exec jekyll doctor"
docker-compose run --rm jekyll sh -c "bundle update"
```

### Maintenance

```bash
# Clean build cache
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Update Ruby dependencies
docker-compose run --rm jekyll sh -c "bundle update"

# Rebuild container (if Dockerfile changes)
docker-compose build

# Clean up volumes
docker-compose down -v
```

---

## For AI Agents

### Context Minimization Strategy

1. **Identify the task domain** (styling, content, layout, etc.)
2. **Load only the relevant section** from this index
3. **Cross-reference** using the tables above if needed
4. **Consult references** (`99-references/`) for patterns

### Example Workflows

**Task: "Add a new blog post"**
→ Load: `07-content-management/posts.md` + `07-content-management/front-matter-vars.md`
→ Action: Create file in `_posts/`, Docker auto-rebuilds

**Task: "Change the color scheme"**
→ Load: `06-styling/color-system.md` + `06-styling/sass-structure.md`
→ Action: Edit `_sass/_01_settings_colors.scss`, Docker auto-rebuilds

**Task: "Modify the navigation"**
→ Load: `05-components/navigation.md` + `03-architecture/data-model.md`
→ Action: Edit `_data/navigation.yml`, Docker auto-rebuilds

**Task: "Create a new page template"**
→ Load: `03-architecture/layouts.md` + `03-architecture/includes.md`
→ Action: Create file in `_layouts/`, Docker auto-rebuilds

**Task: "Build for production"**
→ Load: `08-deployment/static-export.md`
→ Action: Run `./build.sh`, deploy `_site/`

---

## Version Information

- **Theme Version:** 1.1
- **Jekyll:** Latest (compatible with 3.x and 4.x)
- **Ruby:** 3.1 (in Docker container)
- **Foundation:** 5.x
- **Docker:** Latest required
- **Documentation Generated:** 2026-02-24

---

## External Resources

- [Jekyll Documentation](https://jekyllrb.com/docs/)
- [Liquid Documentation](https://shopify.github.io/liquid/)
- [Foundation 5 Documentation](https://foundation.zurb.com/sites/docs/v/5.5.3/)
- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
