# AGENTS.md — toub.es

Personal site of Luis Toubes (Astro, static, GitHub Pages).
Read `DESIGN.md` before any visual change. It is normative for colours,
type, spacing and component patterns.

## How Luis wants you to behave

- **Plan first, execute second.** For file, config or remote changes: state
  briefly what you will touch and wait for an explicit OK. Never execute and
  explain afterwards.
- **Challenge, don't rubber-stamp.** If a proposal is suboptimal, say so with
  evidence. Correct factual errors with a source, or say plainly you cannot
  source it. Exactness over agreement.
- **No invented facts.** No metrics, percentages, team sizes, product names or
  dates unless Luis or his CV (`resume-latex/main.tex`) confirms them.
  A gap is honest; a fabrication is not.
- **One decision per turn.** Small verifiable steps. Verify by reading back
  the exact target (deployed HTML, computed styles, API) before claiming
  success. A green build is not a styled page.
- **Stop on unrelated oddities.** Report them, do not fix silently.
- **Match the ask.** Short question, short answer. Finished work: what
  changed, what is verified, what is left. No filler.
- **Spanish with Luis, English on the site.** Published copy in English,
  British spelling (modernising, optimising, containerised).

## Positioning (do not drift)

- Today: **Senior Frontend & Product Engineer (IC)**. Historical titles
  (Senior/Lead Software Engineer) stay in the timeline; they are history,
  not the target. Never retitle past roles as IC, never retitle the
  headline as Lead, Manager, PM or Scrum.
- Value proposition: modernise legacy products without a big-bang rewrite;
  tests/CI/automation so deployment is calm. "Even on Fridays" appears
  once, in the hero.
- 2026 = career break, personal platform & AI tooling projects. Never
  present it as employment, freelance, or a case study until there is a
  live link and a real result. Do not mention the electricity course
  on the public site (plan B, not IT positioning).
- Location, remote mode and languages live in the hero meta row, not buried
  in a footer.

## Copy rules

- Bullets for real roles; one short paragraph for summary nodes
  (2026, Earlier experience). No 1-item lists disguised for summaries.
- Scale figures only when real and impressive (Storybook "50+ developers").
  Small numbers that shrink a promotion stay out; describe scope instead.
- Product context beats tool lists. Never repeat the same tool trio
  verbatim across roles.
- No em dashes in visible prose. Dry, senior, concrete. No consultant speak.
- Email visible and copyable; no phone number on the public site.
- `CV (PDF)` points to `/cv.pdf` served by this site, never a GitHub blob
  viewer. Refresh `public/cv.pdf` from `resume-latex` only on request.

## Stack and workflow

- Astro static, one page (`src/pages/index.astro`), one CSS block.
  **Keep `<style is:global>`**: scoped styles break `:root`/`body` and the
  page silently loses all styles. This already happened once.
- `astro.config.mjs`: `site: 'https://toub.es'`, `base: '/toub.es'` while
  Pages serves a project path. Revisit `base` when the custom domain serves
  the root; favicons use `import.meta.env.BASE_URL`.
- Deploy: push to `main` -> `.github/workflows/deploy.yml` ->
  `upload-pages-artifact` with `path: dist` (Astro output, not `_site/`).
- DNS for `toub.es` is separate: show exact records, get OK, add `CNAME`,
  verify HTTPS, only then archive old GitLab Hexo (copy it first).
- Preserve old repos, never delete blindly: `toub-es-recipes-archive`.

## Timeline geometry (do not freestyle)

- Track 2px at `left:7px` inside `.timeline`, gutter `padding-left:34px`.
- Dot centre must sit on track centre. In `mockup-b.html`:
  `calc(var(--track-x) - var(--gutter))` + `translateX(-50%)`,
  `--track-x:8px`, `--gutter:34px` (measured offset 0px).
- Olive progress follows scroll; dot fills (`.filled`) when thread reaches it.
- `prefers-reduced-motion`: full thread, all dots filled, no transition.

## Verification before saying done

```bash
npm run build
gh run watch <id> --repo xcafebabe/toub.es --exit-status
npx -y @google/design.md lint DESIGN.md
```

- Deployed HTML: CSS href contains `/toub.es/_astro/` (project URL) or
  `/_astro/` (domain root), HTTP 200. 404 CSS = unstyled page.
- Browser computed styles: body bg `rgb(250,247,240)`, display font Fraunces,
  no horizontal scroll.
- Buttons: email copies + flashes "Copied"; external links show the
  diagonal arrow and open new tab (`target="_blank" rel="noopener"`).

## Commands

```bash
npm install && npm run dev
npm run build
```
