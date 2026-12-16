FROM node:lts-alpine@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3

COPY website /website

WORKDIR /website
RUN npm ci

CMD ["npm", "run", "start", "--", "-h", "0.0.0.0"]
