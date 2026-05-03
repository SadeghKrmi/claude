# Falcon HTML — extended reference

Load this when SKILL.md isn't enough — typically when you need the full class index, JS init details, or component-specific patterns.

## Vendor inventory (what's bundled)

`theme/vendors/` ships ~40 third-party libraries, all already loaded by demo pages. The big ones:

| Vendor | Folder | Use |
|---|---|---|
| Bootstrap 5 | `bootstrap/` | base framework |
| Popper | `popper/` | dropdown/tooltip positioning (required by Bootstrap) |
| Font Awesome 6 | `fontawesome/` | icons (`fas fa-...`, `far fa-...`, `fab fa-...`) |
| AnchorJS | `anchorjs/` | `data-anchor` heading links |
| SimpleBar | `simplebar/` | custom scrollbars (`.scrollbar`, `.scrollbar-overlay`) |
| List.js | `list.js/` | client-side sortable/filterable lists |
| Lodash | `lodash/` | utility functions used by theme.js |
| `is_js` | `is/` | feature/UA detection used by theme.js |
| Chart.js | `chart/` | dashboard charts |
| ECharts | `echarts/` + `echarts-countries-js/` | advanced charts/maps |
| D3 | `d3/` | custom viz |
| DataTables | `datatables.net*` | sortable tables (multiple plugin folders for fixed columns, etc.) |
| Choices | `choices/` | enhanced selects |
| Flatpickr | `flatpickr/` | date pickers |
| Inputmask | `inputmask/` | masked inputs |
| noUiSlider | `nouislider/` | range sliders |
| Dropzone | `dropzone/` | drag-and-drop uploads |
| FullCalendar | `fullcalendar/` | calendar app |
| GLightbox | `glightbox/` | lightboxes |
| Plyr | `plyr/` | media player |
| Leaflet | `leaflet/` + plugins | maps |
| Lottie | `lottie/` | After Effects animations |
| Draggable | `draggable/` | sortable kanban |
| CountUp | `countup/` | animated number counters |
| jQuery | `jquery/` | only loaded by jquery-component demos; you can usually skip it |
| dayjs | `dayjs/` | dates |

You generally only include the vendors a given page actually uses. Look at the bottom of the matching demo page to see which `<script>` tags it pulls in.

## Theme JS architecture

`assets/js/theme.js` is the orchestrator. It:

1. Reads `localStorage` (via the `CONFIG` object in `config.js`).
2. Initializes Bootstrap components (tooltips, popovers, toasts) — Bootstrap 5 doesn't auto-init these.
3. Wires up data-attribute hooks across the page:
   - `[data-theme-control]` — settings panel switches
   - `[data-bs-toggle]` extensions Falcon adds on top of Bootstrap (search, nav-collapse, kanban, chat, etc.)
   - `[data-list]` — List.js init with options as JSON
   - `[data-countup]` — CountUp init
   - `[data-chart]` — Chart.js / ECharts init
   - `[data-flatpickr]`, `[data-choices]`, `[data-dropzone]`, etc.
4. Dispatches the `navbarVerticalCollapsed` toggle, fluid-mode swap, theme switch, RTL switch.

If a Falcon UI element is "magically working," there's almost always a `data-*` attribute on it that `theme.js` discovered on `DOMContentLoaded`. If you copy markup and it doesn't behave, check that:
- `theme.js` is loaded
- The corresponding vendor JS is loaded BEFORE `theme.js`
- The `data-*` attribute is present and any JSON in it is valid

## CSS variable map (the most useful subset)

Falcon prefixes everything with `--falcon-`. The full set lives in `theme.min.css` on `:root` and `[data-bs-theme="dark"]`. Practical groupings:

**Brand colors:** `--falcon-primary`, `--falcon-secondary`, `--falcon-success`, `--falcon-info`, `--falcon-warning`, `--falcon-danger`, `--falcon-light`, `--falcon-dark` — each with a matching `*-rgb` triplet.

**Gray scale (11 steps):** `--falcon-gray-100` through `--falcon-gray-1100`. Lower = lighter in light mode, inverted in dark mode (the `--falcon-gray-*` definitions are different per theme).

**Body/surface:** `--falcon-body-bg`, `--falcon-body-color`, `--falcon-emphasis-color`, `--falcon-secondary-bg`, `--falcon-tertiary-bg`, `--falcon-quaternary-bg`.

**Borders:** `--falcon-border-color`, `--falcon-border-color-translucent`.

**Component-scoped:** Most components have their own vars: `--falcon-card-bg`, `--falcon-card-cap-bg`, `--falcon-navbar-bg`, `--falcon-dropdown-bg`, `--falcon-modal-bg`, `--falcon-table-bg`, etc. Override these for per-component theming without touching brand colors.

**Spacing/sizing utilities:** `--falcon-spacer-x` (where `x` is `0`–`5`) for the `m-*`/`p-*` scale.

To find which variable controls a specific visual: open DevTools, inspect the element, look at "Computed" → filter on `--falcon` — the cascade tells you exactly which var to override.

## Layout variants

Falcon supports five navbar layouts, switchable via `CONFIG.navbarPosition`:

| Value | What it shows | Demo file |
|---|---|---|
| `vertical` (default) | Left sidebar only | `index.html` |
| `top` | Top nav only | `demo/navbar-top.html` |
| `combo` | Top + collapsible sidebar | `demo/combo-nav.html` |
| `double-top` | Two-row top nav | `demo/navbar-double-top.html` |
| (sidebar style variants) | inverted / card / vibrant looks | `demo/navbar-vertical-*.html` |

When copying a demo as a starter, pick the layout demo first, THEN copy a content example into it. Layouts include hundreds of lines of nav markup that you'd otherwise have to assemble.

## Form patterns worth knowing

Falcon adds these form conventions on top of Bootstrap:

- **Floating labels:** standard Bootstrap `.form-floating > input + label`. Works as documented.
- **Validation:** `.was-validated` on the form, plus `.is-valid`/`.is-invalid` on inputs. Falcon doesn't change the API.
- **Choices selects:** `<select data-choices data-options='{"removeItemButton":true}'>`.
- **Flatpickr:** `<input data-flatpickr data-options='{"dateFormat":"Y-m-d"}'>`.
- **Inputmask:** `<input data-input-mask="999-999-9999">`.
- **noUiSlider:** `<div data-nouislider data-options='{...}'></div>`.
- **Wizard:** see `modules/forms/wizard.html` — uses `theme.js` wizard module + nav-tabs.

## Tables

Two tracks:

1. **Static styled tables:** plain `<table class="table table-striped table-hover">` — Bootstrap rules apply.
2. **DataTables-driven:** `<table data-list='{"valueNames":["name","email"]}'>` (List.js) or full DataTables.net (`<table id="example" class="table">` plus init via `$('#example').DataTable(...)`). Falcon prefers List.js for lightweight cases — it's already wired by `theme.js`.

For sortable tables in cards, follow `app/e-commerce/customers.html` — that's the canonical pattern (search box + filter dropdowns + List.js + pagination, all wired by `theme.js`).

## Dark mode mechanics

- Toggling `[data-bs-theme="dark"]` on `<html>` switches the entire palette via CSS variable cascading. No reload, no rebuild.
- For elements that need to look DIFFERENT in dark mode beyond what the auto-cascade gives, use the `dark__` prefix: `dark__bg-1000`, `dark__text-100`, `dark__border-700`. These are no-ops in light mode and apply only when `[data-bs-theme="dark"]` is set.
- Images can be swapped per mode: include both with `class="d-dark-none"` and `class="d-light-none"` — Falcon's CSS hides the wrong one.

## RTL

- The RTL build is a separate compiled stylesheet (`theme-rtl.min.css`, `user-rtl.min.css`).
- `config.js` disables whichever stylesheet doesn't match the current direction at load time, AND sets `<html dir>`.
- Logical properties (`me-*`/`ms-*` instead of `mr-*`/`ml-*`) are used throughout, so toggling RTL "just works" for utility classes.
- If you write custom CSS, prefer logical properties (`margin-inline-start`, `padding-inline-end`) so you don't need a separate RTL build.

## Integrating into a server-rendered framework (Django/Flask/Rails)

The recurring pattern, regardless of framework:

1. **Static-mount** `assets/` and `vendors/` under your static URL.
2. **Extract the page shell once** into a base template (`base.html` in Django, `layout.erb` in Rails). The shell = everything from `<!DOCTYPE>` through `<main class="main">`'s opening, plus the closing scripts. Demo pages have it inline; you want it once.
3. **Define a `{% block content %}`** (or framework equivalent) inside `<div class="content">`.
4. **Convert asset paths** with the static helper. Search-and-replace `../assets/` → `{% static 'falcon/assets/' %}` etc.
5. **Strip the demo locale** — Persian text, jdate, persian flatpickr scripts — unless you need them.
6. **Per-page vendor JS** — define a `{% block extra_js %}` after the core scripts so individual pages add only the vendors they need (chart.js, datatables, etc.) without polluting every page.

## File-size reality check

The demo HTML files are 200KB–800KB each because the entire navbar + sidebar + settings panel + footer are inlined. When extracting markup for a component, read only the relevant slice (use `grep -n` to locate `card-header` / heading anchors, then `Read` with `offset`/`limit`). Don't try to ingest a whole demo file into context.

## When to recommend the source distribution

If the user wants to:

- Recolor the entire palette deeply (more than a handful of CSS variables)
- Remove unused Bootstrap components for a smaller bundle
- Add new SCSS partials that participate in the theme cascade
- Override variables (not just CSS variables — actual SCSS `$primary` etc.)

…they need the **source distribution** with `src/scss/` and Gulp. The compiled distribution can only do CSS-variable overrides via `user.css`. The source distribution is a separate ZIP from ThemeWagon (often labeled `Falcon-vX.Y.Z-source` or similar).

## Quick "what file should I look at?" index

| Question | File in `theme/` |
|---|---|
| How does the sidebar navigation work? | `demo/navbar-vertical-card.html` (or any vertical layout demo) |
| How do I make a sortable customer table? | `app/e-commerce/customers.html` |
| How do I lay out a form with sections? | `modules/forms/layout/form-layout.html` |
| How do I do client-side validation? | `modules/forms/validation.html` |
| How do I do a multi-step form? | `modules/forms/wizard.html` |
| How do I render a chart? | `modules/charts/chartjs/` or `modules/charts/echarts/` |
| What's the modal markup? | `modules/components/modals.html` |
| How do I do toasts? | `modules/components/toasts.html` |
| What avatar sizes/styles exist? | `modules/components/pictures/avatar.html` |
| How does the kanban board work? | `app/kanban.html` |
| How does a chat UI look? | `app/chat.html` |
| How is the email app laid out? | `app/email/inbox.html` |
| How is auth (login/register) styled? | `pages/authentication/simple/`, `.../card/`, `.../split/` |
| How does the settings panel work? | Any demo — look for `#settings-offcanvas` |
| How do I customize colors? | `documentation/customization/styling.html` |
| How does dark mode work internally? | `documentation/customization/dark-mode.html` |
