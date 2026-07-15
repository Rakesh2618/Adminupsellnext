# Deployment

Deploy four independently monitored services: Next.js web, BullMQ worker, PostgreSQL, and Redis. Use `docker compose up --build` only for local validation; production uses managed PostgreSQL/Redis, TLS termination, secret management, centralized logs, and an error-monitoring provider.

1. Set production environment variables from `.env.example` in a secret manager.
2. Build the web target: `docker build --target web -t bundleboost-web .`.
3. Build the worker target: `docker build --target worker -t bundleboost-worker .`.
4. Run `npm run prisma:migrate` as a release job before web/worker rollout.
5. Deploy web and worker, verify `/api/health/live` and `/api/health/ready`, then deploy the Shopify configuration/extensions with `shopify app deploy` from `../upsell-bundle`.
6. Update `application_url`, callback URLs, and App Proxy target to the real HTTPS production URL. Never deploy a temporary tunnel URL.

The reverse proxy must pass HTTPS request details, enforce appropriate body limits, preserve Shopify webhook headers, and not cache authenticated/admin APIs. Graceful shutdown stops the worker before closing Prisma/Redis connections.
