FROM node:16-alpine

WORKDIR /app

COPY ./package.json ./package.json
COPY ./package-lock.json ./package-lock.json
COPY prisma ./prisma/

RUN npm install 

COPY . .

RUN npx prisma generate

# build the ts file 
RUN npx tsc -b 

EXPOSE 3000

# Run the project 
CMD ["node", "dist/index.js"]