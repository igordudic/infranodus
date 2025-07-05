FROM node:16-alpine

# Install dependencies for canvas
RUN apk add --no-cache \
    python3 \
    g++ \
    make \
    cairo-dev \
    jpeg-dev \
    pango-dev \
    giflib-dev

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy the rest of the application
COPY . .

# Build the application
RUN npm run build || true

# Expose port
EXPOSE 3001

# Start the application
CMD ["npm", "start"]
