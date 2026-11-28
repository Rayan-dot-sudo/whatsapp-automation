FROM node:20-slim

ENV PORT=7860

WORKDIR /app

# Copy dependency configs
COPY package*.json ./
RUN npm install

# Copy application files
COPY . .

EXPOSE 7860

CMD ["node", "bot.js"]
