# Stage 1: Build React app
FROM node:18 AS build

WORKDIR /app

# Copy package.json trước để cache
COPY package*.json ./

RUN npm install

# Copy toàn bộ project
COPY . .

# Build
RUN npm run build

# Stage 2: Serve with Nginx
FROM nginx:alpine

# Copy build output từ Vite (dist) sang Nginx
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
