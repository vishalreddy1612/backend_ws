# ── Docker image for Express backend ──────────────────────────────────────
FROM node:18-alpine

# Set working directory inside container
WORKDIR /app

# Copy package files first (Docker layer caching — rebuilds only if deps change)
COPY package.json package-lock.json ./

# Install only production dependencies
RUN npm ci --only=production

# Copy application source
COPY src/ ./src/

# Ensure data directory exists (for JSON file storage)
RUN mkdir -p src/data

# Expose the port Express listens on
EXPOSE 5000

# Start the server
CMD ["node", "src/index.js"]
