FROM node:lts-alpine@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e

COPY website /website

WORKDIR /website
RUN npm ci

CMD ["npm", "run", "start", "--", "-h", "0.0.0.0"]
