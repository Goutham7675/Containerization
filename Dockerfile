# Stage 1: Build
FROM node:22-slim AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY index.js .

# Stage 2: Production
FROM node:22-slim AS runner

WORKDIR /app

ENV NODE_ENV=production

COPY package*.json ./

RUN npm ci --omit=dev

COPY --from=build /app/index.js .

EXPOSE 3000

CMD ["node", "index.js"]