FROM node:24-bookworm-slim AS dependencies
WORKDIR /app
ENV NEXT_TELEMETRY_DISABLED=1
COPY package.json package-lock.json ./
RUN npm ci

FROM dependencies AS builder
COPY . ./
RUN npm run prisma:generate && npm run build

FROM node:24-bookworm-slim AS web
WORKDIR /app
ENV NODE_ENV=production
ENV NEXT_TELEMETRY_DISABLED=1
RUN groupadd --system --gid 1001 bundleboost && useradd --system --uid 1001 --gid bundleboost bundleboost
COPY --from=builder /app/public ./public
COPY --from=builder --chown=bundleboost:bundleboost /app/.next/standalone ./
COPY --from=builder --chown=bundleboost:bundleboost /app/.next/static ./.next/static
USER bundleboost
EXPOSE 3000
CMD ["node", "server.js"]

FROM dependencies AS worker
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/src ./src
COPY --from=builder /app/prisma ./prisma
COPY --from=builder /app/tsconfig.json ./
COPY --from=builder /app/node_modules ./node_modules
COPY package.json ./
RUN groupadd --system --gid 1001 bundleboost && useradd --system --uid 1001 --gid bundleboost bundleboost
USER bundleboost
CMD ["npm", "run", "worker"]
