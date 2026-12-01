# <Project name>

**Built by <your name>** · Coraxshift DevOps Academy capstone

## What it does
One paragraph a non-engineer can follow.

## Architecture
See [docs/architecture.md](docs/architecture.md).

## Run it locally
```bash
docker compose up --build
```
Expected: `Health check: PASS`, app on http://localhost:8080

## Deploy it
```bash
kubectl apply -k k8s/
kubectl get pods -n <namespace>
```

## Prove it works
- CI run: <link>
- Dashboard screenshot: <link>
- Health check output: <paste>

## Rollback
```bash
kubectl rollout undo deployment/<name> -n <namespace>
```

## Cost
Runs on the free tier. Teardown: `kind delete cluster`
