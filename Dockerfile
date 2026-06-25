#Auther Prakash Mahajan
#step 1 bring the base image
FROM node:24

#step 2 creae a folder where code can stay

WORKDIR /app

#step copy the cde form host machine to the continer

COPY . .

#step 4 install required dependency

RUN npm install 

#steo 5 expose the port number for documentation

EXPOSE 5173

#step 6 run the application 

CMD ["npm","run","dev","--","--host","0.0.0.0","--port","5173"]
