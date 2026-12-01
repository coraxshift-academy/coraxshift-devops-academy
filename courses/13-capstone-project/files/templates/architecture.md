# Architecture: <project name>

```mermaid
flowchart LR
    User[Browser] -->|HTTPS| Ingress[Ingress / Load balancer]
    Ingress --> App[App pods]
    App --> DB[(Database)]
    App -->|/metrics| Prom[Prometheus]
    Prom --> Graf[Grafana]
    Graf -->|alerts| Alert[Alertmanager]
    CI[GitHub Actions] -->|image| Registry[(Container registry)]
    Registry --> App
```

## What each box does
- **Ingress**: the front door. Terminates TLS, routes by path.
- **App**: runs the container image built by CI.
- **Database**: stores the data. Named volume or managed service.
- **Prometheus**: scrapes `/metrics` every 15 seconds.
- **Grafana**: draws the dashboard you will show in the demo.

## The path of one request
1. Browser asks for the page.
2. Ingress forwards to a healthy pod.
3. App answers, and increments a request counter.
4. Prometheus records the counter.
5. Grafana shows the line move.
