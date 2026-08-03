# ============={ Base Image }=============
ARG NODE_VERSION=22-alpine
FROM node:${NODE_VERSION} AS base

WORKDIR /app

# ============={ Dependencies }=============
FROM base AS deps

COPY package*.json ./
RUN npm ci --only=production

# ============={ Final Runner }=============
FROM base AS runner

ENV NODE_ENV=production

USER node

COPY --from=deps /app/node_modules ./node_modules

COPY package*.json ./
COPY index.js ./

EXPOSE 3000

CMD ["node", "index.js"]