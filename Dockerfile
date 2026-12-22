FROM node:26-slim@sha256:0266f6c9d930c7e62881a56f737231ea23fc02b0e96703da0784a09032f71389 AS build
WORKDIR /app

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

# keep in sync with packageManager in package.json
RUN npm install -g pnpm@12.21.0 \
 && pnpm install --frozen-lockfile

COPY . ./
RUN pnpm run build

FROM nginx:1.31.11-alpine3.24-slim@sha256:16e1ee2677b0d3bd86f318c5d92e53e77fd84ee60a51313f712b805367059865
COPY --from=build /app/dist /usr/share/nginx/html
