# blog.forty2.co

Hugo-based blog for forty2.co, using the PaperMod theme with custom styling to match the main site.

## Quick Start

```bash
# Clone with submodules
git clone --recurse-submodules git@github.com:forty2co/blog.forty2.co.git
cd blog.forty2.co

# Or if already cloned, init submodules
make install

# Run local dev server (includes drafts)
make dev
```

Visit `http://localhost:1313`

## Project Structure

```
├── config.toml                 # Site configuration
├── content/
│   ├── posts/                  # Blog posts (markdown)
│   ├── archives.md             # Archive page
│   └── search.md               # Search page
├── assets/css/extended/
│   └── custom.css              # Custom styles (forty2.co colors)
├── layouts/partials/
│   └── extend_head.html        # Google Fonts (Inter)
├── static/                     # Static assets (favicon, logo)
├── themes/PaperMod/            # Theme (git submodule)
├── CNAME                       # Custom domain
└── .github/workflows/
    └── deploy.yml              # GitHub Pages deployment
```

## Writing Posts

Create a new post in `content/posts/`:

```markdown
---
title: "My Post Title"
date: 2026-04-26
draft: false
tags: ["tag1", "tag2"]
summary: "Brief description for the post list."
---

Your content here...
```

Set `draft: true` to preview locally without publishing.

## Commands

| Command | Description |
|---------|-------------|
| `make install` | Initialize git submodules (PaperMod theme) |
| `make dev` | Run local server with drafts at localhost:1313 |
| `make build` | Build production site to `public/` |
| `make clean` | Remove build artifacts |

## Deployment

Push to `main` branch triggers GitHub Actions → deploys to GitHub Pages.

### First-time Setup

1. **GitHub repo settings:**
   - Settings → Pages → Source: GitHub Actions
   - Custom domain: `blog.forty2.co`
   - Enable "Enforce HTTPS"

2. **Cloudflare DNS:**
   - Add CNAME record: `blog` → `forty2co.github.io`
   - SSL/TLS: Full

## Color Palette

Matches forty2.co main site:

| Variable | Value | Usage |
|----------|-------|-------|
| `--primary` | `#6C63FF` | Links, accents |
| `--secondary` | `#F5F3FF` | Hover backgrounds |
| `--accent` | `#A78BFA` | Hover states |
| `--content` | `#374151` | Body text |
| `--background` | `#FAFAFA` | Page background |

## License

Content © forty2.co. Theme: [PaperMod](https://github.com/adityatelange/hugo-PaperMod) (MIT).
