FROM node:26-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e AS build
WORKDIR /app

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

# keep in sync with packageManager in package.json
RUN npm install -g pnpm@12.21.0 \
 && pnpm install --frozen-lockfile

COPY . ./
RUN pnpm run build

FROM nginx:1.31.11-alpine3.24-slim@sha256:16e1ee2677b0d3bd86f318c5d92e53e77fd84ee60a51313f712b805367059865
COPY --from=build /app/dist /usr/share/nginx/html
