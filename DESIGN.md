---
version: alpha
name: toub.es — Luis Toubes
description: Editorial route timeline. Olive on warm paper, serif display, mono metadata. Calm, fast, no template slop.
colors:
  primary: "#4A5D23"
  primary-deep: "#3B4A1E"
  ink: "#1E2420"
  muted: "#57604F"
  paper: "#FAF7F0"
  card: "#FFFFFF"
  line: "#D8DCCB"
  chip: "#E4E7D8"
typography:
  display-name:
    fontFamily: Fraunces
    fontSize: 54px
    fontWeight: 700
    lineHeight: 1.02
  heading:
    fontFamily: Fraunces
    fontSize: 20px
    fontWeight: 700
    lineHeight: 1.25
  body:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: 400
    lineHeight: 1.58
  meta:
    fontFamily: JetBrains Mono
    fontSize: 13px
    fontWeight: 600
    lineHeight: 1.4
rounded:
  sm: 4px
  md: 8px
  pill: 999px
spacing:
  xs: 6px
  sm: 10px
  md: 18px
  lg: 34px
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "#FFFFFF"
    rounded: "{rounded.md}"
    padding: 10px 18px
    height: 44px
  button-primary-hover:
    backgroundColor: "{colors.primary-deep}"
    textColor: "#FFFFFF"
    rounded: "{rounded.md}"
    padding: 10px 18px
    height: 44px
  button-ghost:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.primary-deep}"
    rounded: "{rounded.md}"
    padding: 10px 18px
    height: 44px
  button-ghost-hover:
    backgroundColor: "{colors.chip}"
    textColor: "{colors.primary-deep}"
    rounded: "{rounded.md}"
    padding: 10px 18px
    height: 44px
  chip:
    backgroundColor: "{colors.chip}"
    textColor: "{colors.primary-deep}"
    typography: "{typography.meta}"
    rounded: "{rounded.pill}"
    padding: 5px 11px
---

## Overview

One-page personal site for a senior frontend/product engineer. The page *is* the
timeline: hero (role, contact, meta), capabilities, then a vertical route from
Munich (2014–2017) to Barcelona (2018–2025) to today. Audience: tech recruiter
with 10 seconds to classify, 45 seconds to decide. Everything serves that scan.

Tone: dry, senior, a little wry. Proof over adjectives. No consultant speak,
no growth-marketing percentages, no invented metrics.

## Colors

Olive-brown (`#4A5D23`) is the single accent; deep olive (`#3B4A1E`) for
hover/filled states. Warm paper (`#FAF7F0`) is the page ground; ink (`#1E2420`)
is body text; muted (`#57604F`) is secondary text and company names.

Verified contrast (WCAG AA, all pass): ink on paper 14.78:1, muted on paper
6.15:1, olive on paper 6.81:1, deep olive on paper 8.99:1, white on olive
7.29:1, deep olive on chip 7.66:1. Never put text below 4.5:1 on its background.

## Typography

- **Fraunces** (serif, 700): name and job titles only. Editorial warmth.
- **Inter** (body/UI): everything else. Chosen system, not a default.
- **JetBrains Mono**: dates, cities, chips, meta labels. Metadata voice.

Role in bold + company in muted regular weight:
`Lead Software Engineer · Gartner` (company = `.company`, never bold).

Dates are always `MMM YYYY – MMM YYYY · CITY` (en dash with spaces), or
`YYYY – YYYY · CITY`. One pattern everywhere.

## Layout

Single column, max-width ~1120px board / 920px site shell. Left-aligned only;
never a centred hero. Sections: hero → meta row → chips → What I bring →
Experience (timeline) → footer contact line.

Timeline geometry (critical, do not freestyle):
- Track: 2px line at `left:7px` inside `.b-line` (`.timeline::before`),
  `padding-left:34px` gutter.
- Dot: 16px + 3px border, positioned with `left` computed so its centre sits
  on the track centre. In `mockup-b.html`: `calc(var(--track-x) - var(--gutter))`
  with `translateX(-50%)`, `--track-x:8px`, `--gutter:34px`.
- Progress: olive `.b-progress` height follows scroll; each dot fills
  (`.filled`: olive fill, deep-olive border) when the drawn thread reaches it.
- `prefers-reduced-motion: reduce`: full thread + all dots filled, no transition.

## Elevation & Depth

Flat. No drop shadows as hierarchy. Separation comes from hairlines
(`--line`), ground colour shifts (paper → white cards only where needed),
and type weight. One soft shadow maximum, never on cards in a grid.

## Shapes

Buttons: 8px radius (`--md`), min-height 44px (tap target). Chips: pill.
Timeline dots: circles. No glassmorphism, no gradient fills, no blurred blobs.

## Components

- **button-primary** (email): olive fill, white text, copy icon **right** of
  label. Click copies `toubes@gmail.com` to clipboard, label flashes
  `Copied` for 1.6s, `aria-live="polite"` status. Without JS it stays a
  `mailto:` link.
- **button-ghost** (CV, LinkedIn, GitHub): paper bg, olive border, deep-olive
  text; diagonal-arrow icon (↗) right; `target="_blank" rel="noopener"`.
- **chip**: mono, chip bg, deep-olive text. Stack keywords only; no logo wall.
- **meta row**: home icon + location, translation/globe icon + languages.
  Inline SVG, `currentColor`, 16px, `aria-hidden="true"`.
- **timeline node**: mono date line, role/company title, bullets for real
  roles (2–4), plain paragraph for one-line summaries. Never a 1-item
  `<ul>` disguised as bullets for a summary node (2026, Earlier experience).

## Do's and Don'ts

- ✅ Left-aligned, type-led hierarchy, one accent colour.
- ✅ Bullets for roles with several achievements; short paragraphs for summaries.
- ✅ Real scale only (e.g. "50+ developers"), never invented percentages.
- ✅ 44px targets, visible focus ring (`outline: 3px solid olive`), AA contrast.
- ❌ Purple/indigo gradients, glassmorphism, shadowed card grids, centred hero.
- ❌ Icon toppers, emoji in UI, logo walls, skill bars/percentages.
- ❌ Em dashes (`—`) as a crutch in visible prose. Use commas, colons, sentences.
- ❌ Animating anything except the timeline thread/dots; honour reduced motion.
- ❌ Repeating a joke twice (`even on Fridays` appears once, in the hero).
- ❌ Publishing "in progress" / coming-soon case studies without a live link.
