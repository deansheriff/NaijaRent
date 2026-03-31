FROM node:20-alpine

WORKDIR /app

# Ensure devDependencies install regardless of NODE_ENV
COPY package*.json ./
ENV NODE_ENV=development
RUN npm install
ENV NODE_ENV=production

COPY prisma ./prisma/
RUN npx prisma generate

COPY . .

EXPOSE 3000

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
