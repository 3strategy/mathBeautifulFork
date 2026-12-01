# Math labs

Astro builds the Grade 9 algebra quest at `/labs/algebra-quest/`. The MDX page holds the exercises and alternative moves. `AlgebraQuest.astro` handles the countdown, comparison, and review. `MathFormula.astro` turns TeX into native MathML during the build.

From the repository root, with Node 24 and the Jekyll bundle installed:

```sh
npm --prefix astro ci
npm --prefix astro run build
bundle exec jekyll serve
```

Open `http://localhost:4000/labs/algebra-quest/`. For Astro-only development, run `npm --prefix astro run dev` and open `http://localhost:4321/labs/algebra-quest/`. The link back to Jekyll requires the combined site.

Astro writes generated files to the gitignored `labs/` directory before Jekyll runs. Jekyll copies it into `_site/labs/`. The Pages workflow supplies its origin and base path and uploads the combined `_site/` once.

To exercise the same build order with a project prefix:

```sh
PAGES_SITE=https://example.github.io PAGES_BASE=/math-preview npm --prefix astro run build
bundle exec jekyll serve --baseurl /math-preview
```

Open `http://localhost:4000/math-preview/labs/algebra-quest/`.
