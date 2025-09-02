# 1. Build stage
FROM node:18 AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build

# 2. Production stage (Nginx to serve static files)
FROM nginx:stable-alpine

# Copiază fișierele build-uite în root-ul Nginx
COPY --from=builder /app/dist /usr/share/nginx/html

# Copiază fișierul de configurare default (opțional)
COPY --from=builder /app/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
