# Inventory API

**Name:** Eman Fatima Nisar
**Student ID:** SP23-BSE-053

A small Node.js and Express API that calculates remaining stock. It runs on port 3000.

| Method | Path | Purpose |
|---|---|---|
| GET | `/health` | Reports that the application is running |
| POST | `/stock` | Returns `quantity - sold`, or HTTP 400 for invalid input |

## Run locally

```bash
npm ci
npm test
npm start
```

## Run with Docker

```bash
docker build -t inventory-api .
docker run -d --name inventory-api -p 3000:3000 inventory-api
curl http://localhost:3000/health
```
