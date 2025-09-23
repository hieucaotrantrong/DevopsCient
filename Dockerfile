# Stage 1: Build frontend
FROM node:22 AS build

WORKDIR /app

# Copy package.json và package-lock.json
COPY package*.json ./

# Cài dependencies
RUN npm install

# Copy toàn bộ source code
COPY . .

# Build
RUN npm run build

# Stage 2: Serve với Nginx
FROM nginx:alpine

# React tạo ra build/, Vite tạo ra dist/
# Nếu Vite:
# COPY --from=build /app/dist /usr/share/nginx/html
# Nếu CRA:
COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
