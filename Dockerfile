# syntax=docker/dockerfile:1

# ---- Build: Astro static output ----
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
# `base` in astro.config.mjs is for GitHub Pages project path.
# Local Docker serves at the domain root, so build without base.
RUN npm run build -- --base /

# ---- Serve: nginx static ----
FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
