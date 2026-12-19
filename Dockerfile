FROM node:lts-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

COPY website /website

WORKDIR /website
RUN npm ci

CMD ["npm", "run", "start", "--", "-h", "0.0.0.0"]
