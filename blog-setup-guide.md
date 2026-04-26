# blog.forty2.co Hugo Setup Guide

This document provides the complete setup guide for the forty2.co blog, a Hugo-based static site that matches the main landing page's visual identity.

## Overview

- **Domain:** blog.forty2.co
- **Framework:** Hugo
- **Theme:** PaperMod (customized)
- **Hosting:** GitHub Pages
- **DNS:** Cloudflare

## Color Palette (matching forty2.co)

```css
--primary: #6C63FF       /* Soft purple accent */
--secondary: #F5F3FF     /* Light lavender background */
--accent: #A78BFA        /* Lighter purple for hover */
--neutral: #1F2937       /* Dark text */
--base-100: #FAFAFA      /* Page background (near-white) */
--base-200: #F3F4F6      /* Footer/card background */
--base-content: #374151  /* Body text */
```

## Project Structure

```
blog.forty2.co/
├── config.toml           # Site config
├── content/
│   └── posts/            # Blog posts in markdown
├── static/
│   ├── favicon.ico
│   └── logo.svg          # Same logo as main site
├── assets/
│   └── css/
│       └── extended/
│           └── custom.css  # Color overrides
├── layouts/
│   └── partials/
│       └── extend_head.html  # Google Fonts (Inter)
├── themes/
│   └── PaperMod/         # git submodule
├── .github/
│   └── workflows/
│       └── deploy.yml    # GitHub Pages deploy
├── CNAME                 # blog.forty2.co
└── Makefile              # install, dev, build, deploy
```

## Setup Steps

### 1. Create the repo and initialize Hugo

```bash
# Create new repo on GitHub: forty2co/blog.forty2.co
git clone git@github.com:forty2co/blog.forty2.co.git
cd blog.forty2.co

# Initialize Hugo site
hugo new site . --force

# Add PaperMod theme as submodule
git submodule add --depth=1 https://github.com/adityatelange/hugo-PaperMod.git themes/PaperMod
```

### 2. Create config.toml

```toml
baseURL = "https://blog.forty2.co/"
languageCode = "en-us"
title = "forty2.co Blog"
theme = "PaperMod"
paginate = 10

enableRobotsTXT = true
buildDrafts = false
buildFuture = false
buildExpired = false

[minify]
  disableXML = true
  minifyOutput = true

[params]
  env = "production"
  defaultTheme = "light"
  disableThemeToggle = true
  ShowReadingTime = true
  ShowShareButtons = false
  ShowPostNavLinks = true
  ShowBreadCrumbs = false
  ShowCodeCopyButtons = true
  ShowWordCount = false
  ShowRssButtonInSectionTermList = true
  UseHugoToc = true
  disableSpecial1stPost = false
  disableScrollToTop = false
  comments = false
  hidemeta = false
  hideSummary = false
  showtoc = false
  tocopen = false

  [params.homeInfoParams]
    Title = "forty2.co Blog"
    Content = "Thoughts on building, shipping, and the indie hacker journey."

  [params.profileMode]
    enabled = false

  [[params.socialIcons]]
    name = "github"
    url = "https://github.com/forty2co"

[params.cover]
  hidden = true
  hiddenInList = true
  hiddenInSingle = true

[params.fuseOpts]
  isCaseSensitive = false
  shouldSort = true
  location = 0
  distance = 1000
  threshold = 0.4
  minMatchCharLength = 0
  keys = ["title", "permalink", "summary", "content"]

[[menu.main]]
  name = "Home"
  url = "https://forty2.co"
  weight = 1

[[menu.main]]
  name = "Posts"
  url = "/posts/"
  weight = 2

[[menu.main]]
  name = "Archive"
  url = "/archives/"
  weight = 3

[[menu.main]]
  name = "Search"
  url = "/search/"
  weight = 4

[outputs]
  home = ["HTML", "RSS", "JSON"]
```

### 3. Create custom CSS (assets/css/extended/custom.css)

```css
:root {
  --primary: #6C63FF;
  --secondary: #F5F3FF;
  --accent: #A78BFA;
  --content: #374151;
  --background: #FAFAFA;
  --code-bg: #F3F4F6;
  --border: #E5E7EB;
}

body {
  font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  background-color: var(--background);
  color: var(--content);
}

a {
  color: var(--primary);
}

a:hover {
  color: var(--accent);
}

.post-content {
  line-height: 1.75;
}

.post-title {
  color: var(--content);
}

.post-title:hover {
  color: var(--primary);
}

code {
  background-color: var(--code-bg);
  border-radius: 6px;
  padding: 2px 6px;
  font-size: 0.9em;
}

pre {
  background-color: var(--code-bg) !important;
  border-radius: 8px;
  padding: 1rem;
}

.nav {
  background-color: rgba(250, 250, 250, 0.8);
  backdrop-filter: blur(8px);
}

#menu a {
  color: var(--content);
  border-radius: 8px;
}

#menu a:hover {
  background-color: var(--secondary);
  color: var(--primary);
}

.post-entry {
  border: 1px solid var(--border);
  border-radius: 12px;
  margin-bottom: 1rem;
}

.post-entry:hover {
  border-color: var(--primary);
  transform: translateY(-2px);
  transition: all 0.2s ease;
}

.pagination a {
  border-radius: 8px;
}

.pagination a:hover {
  background-color: var(--secondary);
}

footer {
  border-top: 1px solid var(--border);
}

/* Button styles */
.btn, button {
  border-radius: 8px;
}
```

### 4. Add Google Fonts (layouts/partials/extend_head.html)

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
```

### 5. Create archive page (content/archives.md)

```markdown
---
title: "Archive"
layout: "archives"
url: "/archives/"
summary: archives
---
```

### 6. Create search page (content/search.md)

```markdown
---
title: "Search"
layout: "search"
url: "/search/"
summary: search
placeholder: "Search posts..."
---
```

### 7. Create CNAME file

```
blog.forty2.co
```

### 8. Create Makefile

```makefile
.PHONY: install dev build clean deploy

install:
	@echo "Hugo uses git submodules for themes. Run: git submodule update --init --recursive"

dev:
	hugo server -D

build:
	hugo --minify

clean:
	rm -rf public resources

deploy: build
	@echo "Deploy handled by GitHub Actions"
```

### 9. Create GitHub Actions workflow (.github/workflows/deploy.yml)

```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches:
      - main

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: pages
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v5
        with:
          submodules: recursive
          fetch-depth: 0

      - name: Setup Hugo
        uses: peaceiris/actions-hugo@v3
        with:
          hugo-version: 'latest'
          extended: true

      - name: Build
        run: hugo --minify

      - name: Setup Pages
        uses: actions/configure-pages@v5

      - name: Upload artifact
        uses: actions/upload-pages-artifact@v4
        with:
          path: ./public

  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    needs: build
    steps:
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v5
```

### 10. Create a sample post (content/posts/hello-world.md)

```markdown
---
title: "Hello World"
date: 2026-04-26
draft: false
tags: ["announcement"]
summary: "Welcome to the forty2.co blog — where I share thoughts on building, shipping, and the indie hacker journey."
---

Welcome to the forty2.co blog.

This is where I'll share thoughts on:

- Building products
- Shipping fast
- The indie hacker journey
- Technical deep dives

Stay tuned for more.
```

## Cloudflare DNS Setup

1. Log into Cloudflare → select forty2.co domain
2. Go to DNS → Records
3. Add a CNAME record:
   - Type: `CNAME`
   - Name: `blog`
   - Target: `forty2co.github.io`
   - Proxy status: DNS only (grey cloud) initially
4. SSL/TLS → Overview → Set to "Full"

## GitHub Pages Setup

1. Go to repo Settings → Pages
2. Source: GitHub Actions
3. Custom domain: `blog.forty2.co`
4. Wait for DNS check to pass
5. Enable "Enforce HTTPS"

## Copy Assets from Main Site

Copy these files from the main forty2.co repo to the blog:

- `public/favicon.ico` → `static/favicon.ico`
- `public/logo.svg` → `static/logo.svg`

## Design Principles

1. **Minimal** — No clutter, focus on content
2. **Fast** — Hugo generates static HTML, no JS bloat
3. **Consistent** — Same colors, fonts, and feel as the main site
4. **Readable** — Good typography, generous line height
5. **Accessible** — Semantic HTML, proper contrast ratios
