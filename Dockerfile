# Use a small official Node image
FROM node:20-alpine

# Create app directory
WORKDIR /app

# Install production dependencies
COPY package*.json ./
RUN npm ci --omit=dev

# Bundle app source
COPY . .

# Expose port
EXPOSE 3000

# Run the app
CMD ["npm", "start"]
