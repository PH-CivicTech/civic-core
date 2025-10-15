FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev || npm i
COPY . .
EXPOSE 3020
CMD ["npm","run","dev"]
