FROM node:22-alpine

WORKDIR /app

COPY fuente/servicio/package.json ./

RUN npm install

COPY fuente/servicio/ .

EXPOSE 3000

CMD ["node", "index.js"]
