FROM node:20-slim AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --ignore-scripts
COPY . .
RUN npx vite build --config vite.mcp.config.ts

FROM node:20-slim
COPY --from=build /app/out/mcp/bridge.js /app/bridge.js
ENTRYPOINT ["node", "/app/bridge.js"]
