# Stage 1: Build the React application
FROM node:18-alpine AS build

# Set the working directory to the required name
WORKDIR /still_taylor_site

# Copy package.json and package-lock.json from the React app directory
COPY ./my-react-app/package*.json ./

# Install dependencies
RUN npm install

# Copy all other project files from the React app directory
COPY ./my-react-app .

# Build the application for production
RUN npm run build

# Stage 2: Serve the application using Nginx
FROM nginx:alpine AS production

# Set the working directory for the Nginx server
WORKDIR /still_taylor_site

# Copy the build output from the first stage to the Nginx server's content directory
COPY --from=build /still_taylor_site/build /usr/share/nginx/html

# Copy custom nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose the required port
EXPOSE 7775

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]