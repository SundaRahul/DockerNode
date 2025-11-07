# Hello Docker - Node.js

A minimal Express app that returns **Hello Docker!**

## Run locally

```bash
npm install
npm start
# open http://localhost:3000
```

## Docker

```bash
# build (replace <dockerhub-username> with yours)
docker build -t <dockerhub-username>/hello-docker:1.0.0 .

# run
docker run -d -p 3000:3000 --name hello-docker <dockerhub-username>/hello-docker:1.0.0

# verify
curl http://localhost:3000

# show images and containers (for screenshot)
docker images | head -n 20
docker ps

# login and push
docker login
docker push <dockerhub-username>/hello-docker:1.0.0
```
