# The build output is static files, so build once on the runner's own
# platform; only the nginx stage is per-architecture. Building under QEMU
# for arm64 ran for hours.
FROM --platform=$BUILDPLATFORM node:21-alpine AS build

WORKDIR /app

COPY . .
RUN npm ci
RUN npm run build

FROM nginx:latest

COPY --from=build /app/dist/ /usr/share/nginx/html
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf
