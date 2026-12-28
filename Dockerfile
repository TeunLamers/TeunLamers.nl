# syntax=docker/dockerfile:1
# Production image: build the static site with Astro, serve it with nginx.

# --- build ---
FROM node:22-alpine AS build
WORKDIR /app
ENV ASTRO_TELEMETRY_DISABLED=1
# Dependencies first, so this layer stays cached while only the source changes.
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
# nginx runs as another user: make sure it can read everything it serves.
RUN npm run build && chmod -R a+rX dist

# --- runtime: nginx as a non-root user on port 8080, no Node.js ---
FROM nginxinc/nginx-unprivileged:1.30-alpine AS runtime
COPY --chmod=644 nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --chmod=644 nginx/headers.conf /etc/nginx/headers.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
