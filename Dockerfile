# Build stage
FROM node:alpine as builder
WORKDIR /app
COPY package.json .
RUN npm install
COPY . .
RUN npm run build


# Nginx stage
FROM nginx:alpine
COPY --from=builder /app/build /usr/share/nginx/html

