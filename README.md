# Roomi Designs

Static showcase site for Roomi Designs (abayas / modest fashion).

## Run locally with Docker

```bash
docker compose up --build
```

Then open http://localhost:8081

## Run with plain Docker

```bash
docker build -t roomi-designs .
docker run -p 8081:8081 roomi-designs
```

## CI/CD

`.github/workflows/ci-cd.yml` builds the image, smoke-tests it on port 8081,
and (on pushes to `main`) publishes it to GitHub Container Registry (GHCR)
as `ghcr.io/<owner>/roomi-designs`.
