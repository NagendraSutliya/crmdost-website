# Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Accept build argument for service URL
ARG REACT_APP_ADMIN_URL
ENV REACT_APP_ADMIN_URL=$REACT_APP_ADMIN_URL

# Install yarn
RUN yarn --version || npm install -g yarn

# Copy package files
COPY package*.json ./
COPY yarn.lock ./

# Install dependencies with optimizations
RUN yarn install --frozen-lockfile --network-timeout 100000

# Copy source code
COPY . .

# Build the application with increased memory
ENV NODE_OPTIONS="--max-old-space-size=4096"
RUN yarn build

# Production stage
FROM nginx:alpine

# Copy built files from builder stage
COPY --from=builder /app/build /usr/share/nginx/html

# Create a simple nginx config for React SPA
RUN echo 'server { \
    listen 80; \
    server_name localhost; \
    root /usr/share/nginx/html; \
    index index.html; \
    location / { \
    try_files $uri $uri/ /index.html; \
    } \
    }' > /etc/nginx/conf.d/default.conf

# Expose port
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]