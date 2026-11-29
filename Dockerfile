# Use official lightweight Node.js Alpine image (No Nginx needed)
FROM node:20-alpine

WORKDIR /app

# Copy package dependency manifests
COPY package*.json ./

# Install all dependencies
RUN npm ci

# Copy the rest of the source files
COPY . .

# Build the project for production
RUN npm run build

# Expose Vite preview port
EXPOSE 3000

# Serve the built application using Vite's built-in preview server
CMD ["npm", "run", "preview", "--", "--host", "0.0.0.0", "--port", "3000"]
