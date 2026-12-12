# toub.es

Luis Toubes — Senior Frontend & Product Engineer (IC), based in Barcelona (Remote EU).

Astro static site deployed to GitHub Pages. Source of truth for the v1 one-page site (based on the approved mockup B).

## Develop

```bash
npm install
npm run dev    # http://localhost:4321
npm run build  # outputs to dist/
```

## Deploy

Push to `main` triggers `.github/workflows/deploy.yml` (GitHub Actions → Pages).

- `public/cv.pdf` is served at `/cv.pdf` and linked from the hero/footer buttons. Replace it when `resume-latex` is updated (point 4, pending).
- Custom domain `toub.es`: DNS is switched separately after the Pages build is verified; the repo `CNAME` file is added at that step.

Contact: toubes@gmail.com · https://www.linkedin.com/in/toubes/ · https://github.com/xcafebabe
