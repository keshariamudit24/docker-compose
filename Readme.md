## manual installation
-  install node.js locally
- clone the repo
- npm install 
- change .env database url (locally via docker or neon.tech)
- npx prisma migrate dev
- npx prisma generate 
- npm run build ("build" : "tsc -b" in package.json)
- npm run start ("start" : "node dist/index.js" in package.json)

## docker setup 
- clone the project
- running postgres
 - run postegres via docker by making own database url (network concept required)
 - use neon.tech (used in this project)

- running docker image
 - `docker build -t my-first-img .` to build an image
 - `docker run --env-file .env -p 3000:3000 my-first-img` to run the image as a container by loading the db url from then .env  

## docker compose 
- clone the project 
- run `docker-compose up`