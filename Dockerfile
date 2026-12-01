# Use Node base image
FROM node:18

# Set working directory inside container
WORKDIR /app

# Install exactly the locked production dependencies
COPY package*.json ./
RUN npm ci --omit=dev

# Copy the API source (see .dockerignore for what stays out)
COPY . .

# Expose port
EXPOSE 5000

# Start server
CMD ["npm", "start"]
