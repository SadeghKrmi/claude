---
name: falcon-html
description: Build pages and components using the Falcon HTML admin/dashboard template (Bootstrap 5-based, by ThemeWagon). Use when the user is integrating Falcon's compiled HTML/CSS distribution into a project, copying or adapting Falcon page layouts, customizing Falcon colors/themes via CSS variables, or asking how Falcon's class conventions work. Covers the static (no-Gulp) integration path — drop-in CSS/JS, override via user.css, copy demo pages as starters.
---

# Falcon HTML template

Falcon (ThemeWagon, currently v3.18.x) is a **Bootstrap 5-based** admin/dashboard HTML template. It ships in two flavors:

- **Compiled distribution** (what most users have): the `public/` build — minified CSS, JS, and ~138 ready-to-copy demo HTML pages. No build step needed.
- **Source distribution**: includes `src/scss/`, `gulpfile.js`, `package.json`. Required only if you want to recompile the SCSS yourself.

Always check first which one is in front of you: if there's no `src/` folder and no `gulpfile.js`, it's the compiled distribution and you should use the **drop-in path** below.

## Distribution layout (compiled)

```
theme/
├── index.html, widgets.html, changelog.html      # top-level demos
├── assets/
│   ├── css/  theme.min.css        # main stylesheet (LTR)
│   │         theme-rtl.min.css    # main stylesheet (RTL)
│   │         user.css             # YOUR overrides go here
│   │         user.min.css, user-rtl.min.css
│   │         fonts.css
│   ├── js/   config.js            # MUST load first; localStorage prefs
│   │         theme.js             # main init; load LAST
│   ├── img/, fonts/, video/, data/
├── vendors/                       # Bootstrap, popper, fontawesome, chart, datatables, flatpickr, etc.
├── dashboard/                     # 7 dashboard demo variants
├── app/                           # full app demos: calendar, chat, e-commerce, kanban, email, support
├── modules/
│   ├── components/                # cards, alerts, modals, dropdowns, tabs, badges... (drop-in examples)
│   ├── forms/                     # form layouts, validation, wizards, advanced inputs
│   ├── tables/                    # basic + DataTables examples
│   ├── charts/                    # Chart.js, ECharts, D3
│   ├── icons/, maps/, utilities/
├── pages/
│   ├── starter.html               # ← canonical empty-content page skeleton — copy this
│   ├── authentication/, errors/, faq/, miscellaneous/, pricing/, user/
├── demo/                          # navbar layout variants
└── documentation/                 # in-template docs
    ├── getting-started.html, gulp.html, faq.html, design-file.html
    └── customization/  configuration.html, styling.html, dark-mode.html, plugin.html
```

## Drop-in integration (no build step)

To use Falcon in any project (Django, Flask, Rails, plain static, etc.):

1. **Copy** `theme/assets/` and `theme/vendors/` into your project's static directory (e.g. `static/falcon/`).
2. **Use `pages/starter.html` as your base layout** — it has the navbar, sidebar, footer, settings panel, and the correct script order already wired.
3. **Replace asset paths** to match your framework's static URL helper. The starter uses relative `../assets/...` paths; you'll switch them to `{% static 'falcon/assets/...' %}` (Django), `url_for('static', ...)` (Flask), etc.
4. **Put your page content** inside `<div class="content">` (the inner content well, after the top navbar and inside `.container[data-layout]`).
5. **Customize colors/spacing** by editing `assets/css/user.css` — never touch `theme.min.css`.

## Page skeleton (minimum required pieces)

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>...</title>

    <!-- Required BEFORE stylesheets: sets dir/theme based on localStorage -->
    <script src="assets/js/config.js"></script>
    <script src="vendors/simplebar/simplebar.min.js"></script>

    <link href="vendors/simplebar/simplebar.min.css" rel="stylesheet">
    <link href="assets/css/fonts.css" rel="stylesheet">
    <!-- Both LTR and RTL stylesheets are linked; config.js disables the wrong one -->
    <link href="assets/css/theme-rtl.min.css" rel="stylesheet" id="style-rtl">
    <link href="assets/css/theme.min.css" rel="stylesheet" id="style-default">
    <link href="assets/css/user-rtl.min.css" rel="stylesheet" id="user-style-rtl">
    <link href="assets/css/user.min.css" rel="stylesheet" id="user-style-default">
  </head>
  <body>
    <main class="main" id="top">
      <div class="container" data-layout="container">
        <!-- navbar (top or vertical) goes here -->
        <!-- content goes inside .content -->
        <div class="content">
          <!-- YOUR PAGE -->
          <footer class="footer">...</footer>
        </div>
      </div>
    </main>

    <!-- Scripts: vendors first, theme.js LAST -->
    <script src="vendors/popper/popper.min.js"></script>
    <script src="vendors/bootstrap/bootstrap.min.js"></script>
    <script src="vendors/anchorjs/anchor.min.js"></script>
    <script src="vendors/is/is.min.js"></script>
    <script src="vendors/fontawesome/all.min.js"></script>
    <script src="vendors/lodash/lodash.min.js"></script>
    <script src="vendors/list.js/list.min.js"></script>
    <script src="assets/js/theme.js"></script>
  </body>
</html>
```

## Class & convention cheat sheet

Falcon = Bootstrap 5 + extras. Bootstrap utilities work normally (`d-flex`, `mb-3`, `text-center`, `col-md-6`...). Additions:

| Pattern | Meaning |
|---|---|
| `bg-soft-primary`, `bg-soft-success`, etc. | Tinted/muted backgrounds (one per theme color) |
| `badge-subtle-warning`, `badge-subtle-info` | Subtle badge variants |
| `text-100`...`text-1100` | Falcon's 11-step gray scale (use instead of `text-muted` for finer control) |
| `bg-100`...`bg-1100` / `border-100`...`border-1100` | Same scale, for backgrounds and borders |
| `fs--2`, `fs--1`, `fs-0`, `fs-1`, `fs-2`, `fs-3` | Font-size scale (negative = smaller than base) |
| `dark__bg-1000`, `dark__text-100`, etc. | `dark__`-prefixed classes apply only in dark mode |
| `hover-primary`, `hover-bg-200` | Apply on hover only |
| `card`, `card-header`, `card-header-title`, `card-body`, `card-footer` | Bootstrap cards + Falcon's `card-header-title` for the styled heading |
| `notification-indicator`, `notification-indicator-primary` | Red/colored dot on icons |
| `avatar avatar-xl avatar-name rounded-circle` | Falcon's avatar component |
| `scrollbar`, `scrollbar-overlay` | Hooks for SimpleBar custom scrollbars |
| `divider-content-center` | Centered text on a horizontal rule |
| `data-layout="container"` | Used by the fluid-mode toggle to swap `.container` ↔ `.container-fluid` |
| `data-anchor` | Auto-generates anchor links on headings (anchor.js) |
| `data-bs-toggle="..."` | Bootstrap-native; works as documented |
| `data-theme-control="theme|isRTL|isFluid|navbarStyle|navbarPosition|reset"` | Settings panel hooks read by `theme.js` |

## Theming and color customization

Falcon defines all theme colors as CSS variables on `:root` and `[data-bs-theme="..."]`. **Never edit `theme.min.css`.** Override in `assets/css/user.css`:

```css
:root,
[data-bs-theme="light"] {
  --falcon-primary: #00d27a;
  --falcon-primary-rgb: 0, 210, 122;
  /* gray scale */
  --falcon-gray-100: #f9fafd;
  /* ...etc */
}

[data-bs-theme="dark"] {
  --falcon-primary: #e63757;
  --falcon-primary-rgb: 230, 55, 87;
}
```

Always set both the color **and** the matching `*-rgb` triplet — Bootstrap uses the rgb variant for `rgba(...)` calls (alpha-modulated colors, `bg-soft-*`, etc.). For a brand color swap, override `--falcon-primary` plus all the component-level vars that derive from it (links, buttons, focus rings) — search `theme.min.css` for `--falcon-primary` to see which.

The component-scoped pattern (used heavily in dark mode) is:
```css
[data-bs-theme="dark"] .card { --falcon-card-bg: #1a1d24; }
```

## Modes & runtime config

`assets/js/config.js` defines a `CONFIG` object persisted to `localStorage`:

```js
var CONFIG = {
  isNavbarVerticalCollapsed: false,
  theme: 'light',          // 'light' | 'dark' | 'auto'
  isRTL: false,
  isFluid: false,
  navbarStyle: 'transparent', // 'transparent' | 'inverted' | 'card' | 'vibrant'
  navbarPosition: 'vertical'  // 'vertical' | 'top' | 'combo' | 'double-top'
};
```

To set defaults for your project, edit this file. To add a runtime toggle, give an element `data-theme-control="<key>"` and `theme.js` will wire it up automatically.

## Picking the right starter

For a new page, **don't start from `index.html`** (it's a full dashboard with widgets you'll have to delete). Use:

| Goal | Copy from |
|---|---|
| Standard app page | `pages/starter.html` |
| Login / register / lock-screen | `pages/authentication/` (multiple visual styles) |
| 404, 500, etc. | `pages/errors/` |
| Settings/profile | `pages/user/` |
| Component reference | `modules/components/<thing>.html` |
| Form with validation/wizards/advanced inputs | `modules/forms/` |
| Sortable/filterable table | `modules/tables/` |
| Charts | `modules/charts/` |
| Dashboard layout to model | `dashboard/<variant>.html` |
| Different navbar layout | `demo/navbar-*.html` |

## Common pitfalls

1. **Loading `theme.js` before vendor JS** breaks every plugin. Vendors first, `theme.js` last.
2. **Forgetting `config.js` in `<head>`** — must run BEFORE stylesheets so the wrong-direction (RTL/LTR) sheet gets disabled before paint, otherwise you get a flash.
3. **Editing `theme.min.css`** — gets clobbered on update. Use `user.css`.
4. **Setting a CSS color variable without the `*-rgb` companion** — `bg-soft-*` and any `rgba()` use of that color will silently fall back.
5. **`data-bs-theme` on the wrong element** — set it on `<html>`, not `<body>`. Falcon's config.js does this for you; only override if you're hard-coding a theme.
6. **Missing `data-layout="container"`** on the outer `.container` div — breaks the fluid-mode toggle.
7. **Inline RTL Persian/Arabic text in demo pages** — when copying a demo, scrub it. Demo pages are the FA-locale build; you'll usually want `lang="en" dir="ltr"` and to remove the persian flatpickr/jdate scripts unless you need them.
8. **Demo pages have HUGE inline navbars** (most are 2000–3000 lines). Extract the navbar into your framework's partial/include system once instead of repeating it.

## When the user wants more detail

For deeper reference (full class index, component-by-component patterns, JS API), read `reference.md` in this skill folder.

For anything not covered, the in-template docs at `documentation/getting-started.html` and `documentation/customization/styling.html` are authoritative — open them in a browser rather than reading the raw HTML (the file size is dominated by the embedded shell, not the doc content).
