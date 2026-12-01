FROM node:lts-alpine@sha256:0b8e30cad39525bc7475b098af04fae90f37a981945a51bc129288087ec9129f

COPY website /website

WORKDIR /website
RUN npm ci

CMD ["npm", "run", "start", "--", "-h", "0.0.0.0"]
