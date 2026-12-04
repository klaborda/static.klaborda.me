# klaborda.me

Kevin Laborda's personal site, built with [Hugo](https://gohugo.io/) and the
[Terminal](https://github.com/panr/hugo-theme-terminal) theme.

## Prerequisites

- Hugo 0.171.0 or newer: `hugo version`
- After cloning, initialize the theme submodule:
  ```bash
  git submodule update --init --recursive
  ```

## Adding a post

1. Create `content/blog/<slug>.md` with TOML front matter:
   ```markdown
   +++
   title = "My Post Title"
   date = 2026-12-03
   tags = ["software"]
   +++

   Your post body in Markdown. Do not start the body with a `#` heading —
   the title is already rendered by the theme.
   ```
2. Preview locally:
   ```bash
   hugo server
   ```
   and open http://localhost:1313. The server rebuilds and reloads on save.
3. The post goes live at `/blog/<slug>/` after you build and deploy (below).

The home page lists posts from `content/blog/` (configured via
`contentTypeName` in `config.toml`).

## Previewing other themes

Themes are git submodules under `themes/`. Currently installed: `Terminal`.

- Preview with any installed theme: `hugo server --theme <ThemeName>`
- Add a theme:
  ```bash
  git submodule add https://github.com/<owner>/<theme-repo>.git themes/<ThemeName>
  git submodule update --init --recursive
  ```
- Remove one:
  ```bash
  git submodule deinit -f themes/<ThemeName>
  git rm -f themes/<ThemeName>
  rm -rf "$(git rev-parse --git-common-dir)/modules/themes/<ThemeName>"
  ```
- Point the site at a theme with `theme = "<ThemeName>"` in `config.toml`.
  Note: each theme has its own param structure (Terminal uses
  `contentTypeName`, `logoText`, `readMore`; see the theme's README under
  `themes/<ThemeName>/`).

## Building and deploying

```bash
hugo --gc
```

This regenerates `public/`. The `public/` directory is committed and is what
gets deployed, so commit it along with content changes and push:

```bash
git add -A
git commit -m "publish: <what changed>"
git push
```

Hugo's scratch files (`.hugo_build.lock`, `resources/_gen/`) are gitignored.

## Site config quick reference (`config.toml`)

- `baseURL` — production URL; `hugo server` overrides it to localhost
- `[params] contentTypeName = "blog"` — which section the home page lists
- `[params.Logo] logoText` — banner text in the header
- `readMore` — label of the home-page "Read more" buttons
- `[[menu.main]]` entries — header links (Blog, About, Email, GitHub, LinkedIn)
- The Atom feed lives at `/atom.xml` (custom output format defined in
  `config.toml`, rendered by `layouts/atom.xml`)
