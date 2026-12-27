# [BASE IMAGE]
FROM node:24-alpine

ENV NODE_ENV=production
WORKDIR /app

# [DEPENDENCIES] Copied first so this layer is cached until the package files change.
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# [SOURCE CODE]
COPY src ./src

# [RUNTIME] Run as the non-root user included in the image.
USER node
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s CMD wget -qO- http://127.0.0.1:3000/health || exit 1
CMD ["node", "src/server.js"]
