FROM node:18-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build --prod

FROM nginx:stable-alpine
COPY --from=build /app/dist /usr/share/nginx/html
# Note: nginx.conf for the public reverse-proxy is provided by infra/nginx/nginx.conf
# and mounted by docker-compose; we don't copy it here to keep the build context valid.
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
