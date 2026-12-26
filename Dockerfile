FROM node:22-alpine3.25 AS build

ENV NPM_CONFIG_UPDATE_NOTIFIER=false
ENV NPM_CONFIG_FUND=false

WORKDIR /app

COPY package*.json tsconfig.json ./
COPY src ./src

RUN npm ci && \
    npm run build && \
    npm prune --production

FROM node:22-alpine3.25

ENV NODE_ENV=production

WORKDIR /app

COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
COPY --from=build /app/package.json ./

RUN apk add --update --no-cache postgresql17-client

CMD pg_isready --dbname="$BACKUP_DATABASE_URL" && \
    pg_dump --version && \
    node dist/index.js
