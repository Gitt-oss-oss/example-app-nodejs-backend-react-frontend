FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npx webpack --mode development --entry ./src/client/index.js --output ./static/bundle.js

EXPOSE 3000

CMD ["npm", "start"]