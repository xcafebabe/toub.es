# toub.es

Luis Toubes — Senior Frontend & Product Engineer (IC), based in Barcelona (Remote EU).

Astro static site deployed to GitHub Pages. Source of truth for the v1 one-page site (based on the approved mockup B).

## Develop

```bash
npm install
npm run dev    # http://localhost:4321
npm run build  # outputs to dist/
```

## Run locally with Docker

The `Dockerfile` builds the Astro site and serves `dist/` with nginx.
It overrides the GitHub Pages `base` (`--base /`) so the local site
serves at the domain root.

```bash
docker compose up -d --build   # build + start (detached)
curl -I http://127.0.0.1:8080/ # expect HTTP 200
docker compose logs -f         # follow logs
docker compose down            # stop and remove the container
```

- Compose maps `127.0.0.1:8080` (host) → `80` (nginx in container).
  Loopback only by default; change the bind in `docker-compose.yml` to
  expose it on the LAN.
- Limits in compose: `cpus: "0.5"`, `mem_limit: 256m`,
  `restart: unless-stopped`.
- Rebuild after content changes: `docker compose up -d --build`.
- Quick check without compose: `docker build -t toub-es:local . &&
  docker run --rm -p 127.0.0.1:8080:80 toub-es:local`

## Deploy

Push to `main` triggers `.github/workflows/deploy.yml` (GitHub Actions → Pages).

- `public/cv.pdf` is served at `/cv.pdf` and linked from the hero/footer buttons. Replace it when `resume-latex` is updated (point 4, pending).
- Custom domain `toub.es`: DNS is switched separately after the Pages build is verified; the repo `CNAME` file is added at that step.

Contact: toubes@gmail.com · https://www.linkedin.com/in/toubes/ · https://github.com/xcafebabe
