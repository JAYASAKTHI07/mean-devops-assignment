# backend/Dockerfile
FROM node:18-alpine

WORKDIR /usr/src/app

# copy package files and install first for caching
COPY package*.json ./
RUN npm ci

# copy source
COPY . .

# build step if needed (for transpile)
# RUN npm run build

ENV PORT=3000
EXPOSE 3000

CMD ["node", "server.js"]

