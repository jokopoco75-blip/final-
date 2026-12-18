FROM node:22-alpine
WORKDIR /app
COPY package.json server.mjs index.html ./
COPY assets ./assets
ENV NODE_ENV=production PORT=3000 DATA_DIR=/data
VOLUME /data
EXPOSE 3000
CMD ["node", "server.mjs"]
