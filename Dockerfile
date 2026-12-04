# Use an official Node.js runtime as a parent image
FROM node:20

# Set the working directory in the container
WORKDIR /mydockerapp

# Copy package.json and package-lock.json to the working directory which is /mydockerapp
COPY . .

# Install dependencies
RUN npm install

# Expose the port the app runs on
EXPOSE 3000

# Start the application in the container
CMD ["npm", "start"]