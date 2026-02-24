# Feeling Responsive Documentation

## Comprehensive Guide for AI Agents and Developers

This documentation provides complete coverage of the Feeling Responsive Jekyll theme, organized for efficient context loading and task-specific reference.

---

## Quick Start

### Development (Docker)

```bash
# Start development server
docker-compose up

# Access at: http://localhost:4000
```

### Build Production Site

```bash
# Build static site
./build.sh

# Output in _site/ directory
```

---

## For AI Agents

1. **Identify your task domain** (styling, content, layout, etc.)
2. **Navigate to the relevant section** using the index below
3. **Cross-reference** as needed using linked documents
4. **Consult references** for patterns and examples

**All commands run through Docker** - see [`04-development-workflow/docker.md`](04-development-workflow/docker.md) for details.

---

## Documentation Index

### 01 Project Overview
Foundation and context for the entire project.

| Document | Description |
|----------|-------------|
| [`README.md`](01-project-overview/README.md) | Project summary, purpose, key features |
| [`tech-stack.md`](01-project-overview/tech-stack.md) | Complete technology stack and dependencies |
| [`file-structure.md`](01-project-overview/file-structure.md) | Annotated file tree and organization |

**Start here if:** You're new to the project or need context.

---

### 02 Jekyll Fundamentals
Core Jekyll concepts applicable to any Jekyll project.

| Document | Description |
|----------|-------------|
| [`core-concepts.md`](02-jekyll-fundamentals/core-concepts.md) | How Jekyll works, build process |
| [`front-matter.md`](02-jekyll-fundamentals/front-matter.md) | Front matter syntax and variables |
| [`liquid.md`](02-jekyll-fundamentals/liquid.md) | Liquid templating language |
| [`data-files.md`](02-jekyll-fundamentals/data-files.md) | Working with data files |
| [`collections.md`](02-jekyll-fundamentals/collections.md) | Custom collections |

**Start here if:** You need to understand Jekyll basics.

---

### 03 Architecture
Theme-specific implementation details.

| Document | Description |
|----------|-------------|
| [`layouts.md`](03-architecture/layouts.md) | Layout hierarchy and templates |
| [`includes.md`](03-architecture/includes.md) | Reusable components |
| [`configuration.md`](03-architecture/configuration.md) | Configuration files and settings |
| [`data-model.md`](03-architecture/data-model.md) | Data files structure |

**Start here if:** You're modifying templates or structure.

---

### 04 Development Workflow
Setting up and running development environment.

| Document | Description |
|----------|-------------|
| [`docker.md`](04-development-workflow/docker.md) | **Primary:** Docker development workflow |
| [`build-process.md`](04-development-workflow/build-process.md) | Build pipeline and commands |
| [`troubleshooting.md`](04-development-workflow/troubleshooting.md) | Common issues and solutions |

**Start here if:** You're setting up or debugging. **All development uses Docker.**

---

### 05 Components
Reusable UI components and features.

| Document | Description |
|----------|-------------|
| [`navigation.md`](05-components/navigation.md) | Navigation system |
| [`masthead.md`](05-components/masthead.md) | Header variants |
| [`footer.md`](05-components/footer.md) | Footer components |
| [`blog.md`](05-components/blog.md) | Blog features |
| [`content-blocks.md`](05-components/content-blocks.md) | Reusable content includes |

**Start here if:** You're working on UI components.

---

### 06 Styling
CSS/Sass styling and design system.

| Document | Description |
|----------|-------------|
| [`sass-structure.md`](06-styling/sass-structure.md) | Sass organization |
| [`color-system.md`](06-styling/color-system.md) | Color palette |
| [`typography.md`](06-styling/typography.md) | Typography system |
| [`foundation.md`](06-styling/foundation.md) | Foundation framework |

**Start here if:** You're changing styles or design.

---

### 07 Content Management
Creating and managing content.

| Document | Description |
|----------|-------------|
| [`pages.md`](07-content-management/pages.md) | Creating pages |
| [`posts.md`](07-content-management/posts.md) | Creating posts |
| [`front-matter-vars.md`](07-content-management/front-matter-vars.md) | Theme-specific variables |
| [`media.md`](07-content-management/media.md) | Images and galleries |

**Start here if:** You're adding or editing content.

---

### 08 Deployment
Deploying to production.

| Document | Description |
|----------|-------------|
| [`static-export.md`](08-deployment/static-export.md) | Static site deployment |
| [`docker.md`](08-deployment/docker.md) | Docker deployment |
| [`configuration.md`](08-deployment/configuration.md) | Production configuration |

**Start here if:** You're deploying the site.

---

### 99 References
Quick reference and examples.

| Document | Description |
|----------|-------------|
| [`liquid-cookbook.md`](99-references/liquid-cookbook.md) | Common Liquid patterns |
| [`front-matter-examples.md`](99-references/front-matter-examples.md) | Front matter templates |
| [`glossary.md`](99-references/glossary.md) | Terminology |

**Start here if:** You need quick examples or definitions.

---

## Task-Based Navigation

### Common Tasks

| Task | Documents to Read | Docker Command |
|------|-------------------|----------------|
| Add a blog post | `07-content-management/posts.md` + `07-content-management/front-matter-vars.md` | Create file, auto-rebuilds |
| Change colors | `06-styling/color-system.md` + `06-styling/sass-structure.md` | Edit `_sass/`, auto-rebuilds |
| Modify navigation | `05-components/navigation.md` + `03-architecture/data-model.md` | Edit `_data/navigation.yml` |
| Create new layout | `03-architecture/layouts.md` + `03-architecture/includes.md` | Create file in `_layouts/` |
| Add new page | `07-content-management/pages.md` + `07-content-management/front-matter-vars.md` | Create file in `pages/` |
| Fix build error | `04-development-workflow/troubleshooting.md` | `docker-compose logs -f` |
| Build for production | `08-deployment/static-export.md` | `./build.sh` |
| Update styles | `06-styling/sass-structure.md` + `06-styling/foundation.md` | Edit `_sass/`, auto-rebuilds |
| Add gallery | `05-components/content-blocks.md` + `07-content-management/media.md` | Add front matter, use include |
| Configure SEO | `08-deployment/configuration.md` + `07-content-management/front-matter-vars.md` | Edit `_config.yml` |

---

## Docker Commands Reference

### Development

```bash
# Start development server
docker-compose up

# Start in background
docker-compose up -d

# View logs
docker-compose logs -f

# Stop server
docker-compose down

# Restart server
docker-compose restart
```

### Building

```bash
# Build production site
./build.sh

# Or directly
docker-compose run --rm jekyll sh -c "bundle exec jekyll build"

# Build with drafts
docker-compose run --rm jekyll sh -c "bundle exec jekyll build --drafts"
```

### Shell Access

```bash
# Open shell in container
docker-compose run --rm jekyll sh

# Exec into running container
docker-compose exec jekyll sh
```

### Maintenance

```bash
# Clean build
docker-compose run --rm jekyll sh -c "bundle exec jekyll clean"

# Update dependencies
docker-compose run --rm jekyll sh -c "bundle update"

# Check Jekyll version
docker-compose run --rm jekyll sh -c "jekyll --version"
```

---

## Version Information

| Component | Version |
|-----------|---------|
| Theme | 1.1 |
| Jekyll | Latest (3.x/4.x compatible) |
| Ruby | 3.0.6+ (in Docker: 3.1) |
| Foundation | 5.x |
| Docker | Latest |
| Documentation | 2026-02-24 |

---

## External Resources

- [Jekyll Documentation](https://jekyllrb.com/docs/)
- [Liquid Documentation](https://shopify.github.io/liquid/)
- [Foundation 5 Documentation](https://foundation.zurb.com/sites/docs/v/5.5.3/)
- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

---

## Contributing

To contribute to this documentation:

1. Find the relevant document
2. Make your changes
3. Validate links and references
4. Submit pull request

---

## License

This documentation is part of the Feeling Responsive theme and is licensed under the MIT License.

---

## Support

- **GitHub Issues:** https://github.com/Phlow/feeling-responsive/issues
- **Jekyll Talk:** https://talk.jekyllrb.com/
- **Stack Overflow:** https://stackoverflow.com/questions/tagged/jekyll
