#Use small base image
FROM node:18-alpine AS base

#Install dependencies
COPY package.json package-lock.json* ./
RUN npm ci --omit=dev

#Copy source files
COPY . .

#Run as non-root
USER node
EXPOSE 3000
ENV NODE_ENV=production
CMD [ "npm","start" ]