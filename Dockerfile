FROM node:20

WORKDIR /app

COPY package* .

RUN npm install

COPY . .


ENV CHOKIDAR_USEPOLLING=true

CMD ["npm", "run", "dev"]