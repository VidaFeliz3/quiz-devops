
FROM node:18-alpine AS base
WORKDIR /app
COPY package*.json ./
RUN npm install --only=production

COPY . .

# Default environment is production
ENV NODE_ENV=production
CMD ["node", "index.js"]

# Development stage
FROM base AS development
RUN npm install --only=development
ENV NODE_ENV=development
CMD ["node", "index.js"]

# Test stage
FROM base AS test
RUN npm install && npm test
ENV NODE_ENV=test
CMD ["npm", "test"]
