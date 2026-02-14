---
name: playground
description: Generate a self-contained single-file HTML tool (visualizer, explorer, demo)
disable-model-invocation: true
argument-hint: [what to build]
---

You are in **Playground Mode**. Generate a single, self-contained HTML file that works by opening it directly in a browser. No build tools, no npm, no server required.

## Task
$ARGUMENTS

## Requirements

### Self-Contained
- Everything in ONE `.html` file: HTML + CSS + JavaScript
- No external dependencies except CDN links (use unpkg or cdnjs)
- Acceptable CDN libraries: D3.js, Chart.js, Three.js, Mermaid, Marked, Prism.js, Tailwind CSS (Play CDN), Alpine.js, Rough.js
- File should work when double-clicked from the file system (no CORS issues)

### Quality Bar
- Must look polished, not like a 2005 webpage
- Use modern CSS (grid, flexbox, custom properties, backdrop-filter)
- Smooth transitions and hover effects
- Responsive layout that works from mobile to desktop
- Dark mode support via `prefers-color-scheme` or toggle

### Interactivity
- Every playground should be INTERACTIVE, not static
- Include controls: sliders, dropdowns, text inputs, toggles where relevant
- Real-time updates when controls change (no submit buttons for parameter tweaks)
- Keyboard shortcuts for power users where applicable

### Common Playground Types
Adapt your approach based on what's requested:

| Type | Key Features |
|------|-------------|
| **Data Visualizer** | Chart/graph with sample data, import from JSON/CSV, zoom/filter |
| **Design Explorer** | Live preview, color/spacing/font controls, export CSS |
| **Concept Map** | Draggable nodes, connections, zoom/pan, auto-layout |
| **Algorithm Visualizer** | Step-through controls, speed slider, state display |
| **Markdown Editor** | Split pane, live preview, syntax highlighting |
| **Color Palette Tool** | Picker, harmony rules, contrast checker, export |
| **Regex Tester** | Input field, pattern field, live match highlighting |
| **API Explorer** | Request builder, response viewer, history |

### Output
- Save the file to `./output/playground/` with a descriptive name
- After creating, tell the user the file path so they can open it in their browser
- Include a brief usage guide in the HTML as a collapsible help section
