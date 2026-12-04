# Universal UI Layouts & Shapes Reference

> **Project:** Universal UI Themes — **Public UI Template of PT**  
> **Live Showcase & Blueprint Studio:** [https://north-abyss.github.io/ui-themes/](https://north-abyss.github.io/ui-themes/)  
> **Maintainer:** [@North-Abyss](https://github.com/North-Abyss) · [Portfolio](https://north-abyss.github.io/Portfolio)

All **14 Layout Shapes** consume `--theme-*` CSS custom properties exclusively. Switching between any of the **34 themes** or **11 famous palettes** automatically updates surfaces, borders, radii, blurs, shadows, and typography across every layout and viewport size.

---

## Quick Integration

### Single Unified Bundle (34 Themes + 14 Layouts)
```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/North-Abyss/ui-themes@main/dist/universal-ui.min.css">
<html data-theme="tokyo-night" data-layout="sidebar-shell">
```

### Layouts-Only Bundle
```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/North-Abyss/ui-themes@main/dist/universal-layouts.min.css">
```

### Sync via CLI (`sync-ui-themes.sh`)
```bash
./sync-ui-themes.sh --with-layouts
```

---

## Complete Layout Shapes Matrix (14 Templates)

### Part A — Shell & Navigation Shapes (`src/layouts/01_shell_layouts.css`)

| # | Layout Key | Name | Desktop Structure | Tablet / Mobile Behavior |
|---|---|---|---|---|
| **01** | `classic-stack` | **Classic Stack** | Centered `1040px` vertical editorial flow | Fluid `100%` stacked rhythm |
| **02** | `bento-grid` | **Bento Mosaic Grid** | 12-column asymmetric modular grid | 6-col tablet → 1-col mobile |
| **03** | `sidebar-shell` | **Sidebar Pro Workspace** | Persistent `224px` left nav rail + fluid workspace | Collapses into drawer / mobile header |
| **04** | `top-bar` | **Top Bar SaaS Pill** | Floating pill sub-nav ribbon + `1220px` bento grid | Horizontal scrollable pill ribbon |
| **05** | `bottom-bar` | **Floating Bottom Dock** | Edge-to-edge canvas + centered frosted bottom dock | Icon-only ergonomic thumb dock |
| **06** | `docs-portal` | **Docs 3-Column Wiki** | Left tree rail + center content + right sticky TOC | Stacks cleanly without side rails |
| **07** | `spatial-deck` | **Spatial visionOS Deck** | Floating glass orb rail + elevated hover depth cards | Compact bottom dock + single column |
| **08** | `split-timeline` | **Split Hero + Timeline** | Sticky `380px` left hero + right scrollable timeline | Stacks hero cleanly above timeline |

### Part B — Application Blueprints (`src/layouts/02_app_layouts.css`)

| # | Blueprint Key | CSS Class | Name | Structure |
|---|---|---|---|---|
| **09** | `google-search` | `.ui-tpl-google` | **Google Search & Knowledge Hub** | Sticky search bar + SERP snippets + sticky Knowledge Panel |
| **10** | `social-stream` | `.ui-tpl-social` | **Social Media 3-Col Feed** | Left nav rail + `600px` composer/feed + right Trends sidebar |
| **11** | `ai-chat` | `.ui-tpl-aichat` | **Futuristic AI Chat Hub** | History sidebar + grid canvas + centered prompt composer |
| **12** | `book-reader` | `.ui-tpl-reader` | **Book Reader Focus** | Top scroll progress bar + chapter TOC + `58ch–68ch` prose |
| **13** | `split-pane` | `.ui-tpl-split` | **Master-Detail Split Pane** | Scrollable thread list + active detail & reply composer |
| **14** | `kanban-board` | `.ui-tpl-kanban` | **Kanban Workflow Board** | Horizontal multi-column board (`Backlog` / `In Progress` / `Shipped`) |
