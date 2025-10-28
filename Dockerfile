FROM node:alpine as build
WORKDIR /app
COPY package*.json ./ 
RUN npm install
COPY . .
RUN npm run build
FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
# This Dockerfile creates a multi-stage build for a Node.js application.
# The first stage uses the Node.js Alpine image to build the application.
# The second stage uses the Nginx Alpine image to serve the built application.

