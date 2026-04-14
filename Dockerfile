# Stage 1: Build the React app
FROM node:20-alpine AS build
WORKDIR /app

COPY package.json package-lock.json* ./
COPY vite.config.js ./
COPY index.html ./
COPY src ./src

RUN npm install
RUN npm run build

# Stage 2: Serve with nginx
FROM nginx:stable-alpine AS production
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
