# Use a tiny version of Node.js to make the build fast
FROM node:18-slim

# Set the folder inside the container
WORKDIR /app

# Copy dependency files and install
COPY package*.json ./
RUN npm install

# Copy the rest of the code
COPY . .

# Expose the port Express uses
EXPOSE 3000

# Start the app
CMD ["npm", "start"]