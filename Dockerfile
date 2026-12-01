FROM node:20 AS build

ARG VITE_BACKEND_URL=https://wcsvbp4r-3001.usw3.devtunnels.ms/api/v1
ARG VITE_GRAPHQL_URL

WORKDIR /build

COPY package.json .
COPY package-lock.json .
RUN npm install

COPY . .
RUN npm run build

EXPOSE 3000

# Start the SSR server
CMD ["npm", "start"]