# spinstabilized.github.io

Source for my personal site, <https://spinstabilized.github.io>: amateur radio as N3BMC, Tronbyt apps, and STEM teaching
resources.

The site is built with [Jekyll][jekyll] and the [Minimal Mistakes][minimal-mistakes] theme, then deployed to GitHub
Pages by GitHub Actions.

## Running Locally

You need Ruby 4.0 and Bundler.

```bash
git clone https://github.com/SpinStabilized/spinstabilized.github.io.git
cd spinstabilized.github.io
bundle install
bundle exec jekyll serve
```

The site is then at <http://localhost:4000>. Pages rebuild when you save them, but changes to `_config.yml` or
`_plugins` need a restart.

To run the same kind of build that GitHub Actions does:

```bash
JEKYLL_ENV=production bundle exec jekyll build
```

Building needs a network connection, because some pages pull in content from other repositories. See
[Remote READMEs](#remote-readmes).

Run `make` to list shortcuts for these and other common tasks. `make check` runs the linter, the spell checker, and a
production build, which is worth doing before a push. The linter and spell checker need Node.

## Layout

| Path                           | Contents                                           |
| ------------------------------ | -------------------------------------------------- |
| `_config.yml`                  | Site settings, theme skin, author profile, plugins |
| `_data/navigation.yml`         | Main menu                                          |
| `_includes/social-share.html`  | Share buttons, overriding the theme's version      |
| `_pages/`                      | Site pages, including the home page                |
| `_plugins/remote_include.rb`   | The `remote_include` tag                           |
| `_posts/`                      | Blog posts, by year and month                      |
| `assets/images/`               | Images                                             |
| `.github/workflows/jekyll.yml` | Build and deployment                               |
| `cspell.json`                  | Spell checker settings and word list               |
| `.markdownlint.jsonc`          | Markdown linter settings                           |
| `Makefile`                     | Shortcuts for common tasks                         |

The page at `_pages/stem/md_mesa_pd_2026.markdown` is left out of the menu on purpose. Teachers are given a direct link
to it.

## Remote READMEs

The Tronbyt app pages show the README from each app's own repository, using a small custom tag:

```liquid
{% remote_include https://raw.githubusercontent.com/user/repo/main/README.md %}
```

- READMEs are fetched when the site is built. After changing one, rebuild the site to pick it up.
- If a README can't be fetched, the build stops with an error and the live site stays as it was.
- Images in those READMEs need absolute URLs. Relative paths work on GitHub but not on this site.

## Deployment

Every push to `main` builds and deploys the site. To rebuild without a push, open the **Actions** tab, choose **Deploy
Jekyll site to Pages**, and select **Run workflow**.

## Updating Dependencies

```bash
bundle update --all
```

The theme is pinned to a release tag in the `Gemfile`, so change the tag there first to update it. Check the site
locally, then commit `Gemfile.lock` with the rest of the changes.

[jekyll]: https://jekyllrb.com/ "Jekyll"
[minimal-mistakes]: https://mmistakes.github.io/minimal-mistakes/ "Minimal Mistakes"
