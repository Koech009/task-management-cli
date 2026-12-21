
# 1. Use Node.js as the base image
FROM node:22-bookworm-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy package files first
COPY package*.json ./

# 4. Install project dependencies
RUN npm ci

# 5. Copy application source code
COPY . .

# 6. Build the NestJS application
RUN npm run build

# 7. Document the application port
EXPOSE 3000

# 8. Start the compiled NestJS application
CMD ["npm", "run", "start:prod"]

