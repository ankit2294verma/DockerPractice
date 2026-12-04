
# base image from docker hub
FROM node:20 AS builder

# Stage 1: Build the application
WORKDIR /app

# Copy package.json and package-lock.json to the working directory
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code to the working directory
COPY . .

# Build the application in github action
RUN npm run build


# Stage 2: Serve using Nginx
FROM nginx:stable-alpine3.24-perl

# Copy the built application from the builder stage to the Nginx HTML directory
COPY --from=builder /app/build /usr/share/nginx/html

# Remove the default Nginx configuration file
EXPOSE 80

# Start Nginx when the container launches
CMD ["nginx", "-g", "daemon off;"]
