FROM node:22-alpine
WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY src/ ./src/
COPY public/ ./public/
COPY openapi.yaml QUICKSTART.md ./

RUN mkdir -p data/audio

ENV NODE_ENV=production
EXPOSE 3000

CMD ["node", "src/index.js"]
