# klaborda.me

Source for [https://klaborda.me](https://klaborda.me) — Kevin Laborda's
personal blog and homepage. Built with [Hugo](https://gohugo.io/) (a static site generator) and the [Terminal](https://github.com/panr/hugo-theme-terminal) theme.

## Quick commands

| Task                             | Command                                                           |
| -------------------------------- | ----------------------------------------------------------------- |
| Serve locally (with live reload) | `hugo server` → <http://localhost:1313>                           |
| Build the site                   | `hugo --gc --cleanDestinationDir`                                 |
| Deploy                           | build, commit `public/`, `git push` (see [Deploying](#deploying)) |

## Prerequisites

- Hugo 0.171.0 or newer: check with `hugo version`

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

   and open <http://localhost:1313>. The server rebuilds and reloads on save.

3. Publish (below) and the post goes live at `/blog/<slug>/`.

The home page lists posts from `content/blog/` (configured via
`contentTypeName` in `config.toml`).

## Deploying

There is no CI or auto-deploy — you build and publish by hand:

1. Build:

   ```bash
   hugo --gc --cleanDestinationDir
   ```

   This wipes and regenerates `public/`, the committed build output.
   `--cleanDestinationDir` removes pages whose source posts were deleted or
   renamed, so they don't linger in the deployed site.

2. Review and commit the build output along with any content changes:

   ```bash
   git add -A
   git commit -m "publish: <what changed>"
   ```

3. Push to GitHub:

   ```bash
   git push origin main
   ```

4. Point your hosting at the repo's `public/` directory. Since the built
   site is committed, any static host works — GitHub Pages (serve from the
   `public/` directory, e.g. via an Actions workflow or the `/docs` setting
   after renaming), Cloudflare Pages (build command: none, output dir:
   `public`), Netlify, or a plain nginx root. If you switch hosts later,
   `public/` is always the artifact to serve.

After pushing, verify <https://klaborda.me> and, if the host needs a DNS or
Pages-setting change, do that once in the provider's dashboard.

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

## Site config quick reference (`config.toml`)

- `baseURL` — production URL; `hugo server` overrides it to localhost
- `[params] contentTypeName = "blog"` — which section the home page lists
- `[params.Logo] logoText` — banner text in the header
- `readMore` — label of the home-page "Read more" buttons
- `[[menu.main]]` entries — header links (Blog, About, Email, GitHub, LinkedIn)
- The Atom feed lives at `/atom.xml` (custom output format defined in
  `config.toml`, rendered by `layouts/atom.xml`)

## Layout of this repo

- `config.toml` — site configuration
- `content/` — Markdown source (blog posts, about page)
- `layouts/` — small custom additions on top of the theme (Atom feed, feed
  autodiscovery link)
- `themes/Terminal/` — theme (git submodule)
- `public/` — committed build output; this is what gets served in production
