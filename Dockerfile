FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY . .

# Create data directory for SQLite
RUN mkdir -p /app/data

# Set environment variables
ENV NODE_ENV=production
ENV DB_PATH=/app/data/diabetes_monitor.db
ENV JWT_SECRET=your-super-secure-jwt-secret-key-change-in-production

# Build the app
RUN npm run build

# Expose port
EXPOSE 3001

# Start the application
CMD ["npm", "run", "server:start"]