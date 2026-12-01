# TechWave Monitoring Stack

Observability platform for the TechWave DevOps Platform. This directory contains Kubernetes manifests to collect metrics and logs, visualize operational data, receive alerts, and monitor application, container, node, and cluster infrastructure health.

## Stack overview

| Component | Purpose | Exposure |
|---|---|---|
| Prometheus | Scrapes and stores metrics and evaluates alert rules | `9090` |
| Grafana | Visualizes metrics and logs through provisioned dashboards | `3000` |
| Loki | Stores and queries centralized logs | `3100` |
| Promtail | Discovers Kubernetes pods and forwards container logs to Loki | — |
| Alertmanager | Receives and routes Prometheus alerts | `9093` |
| OpenTelemetry Collector | Receives OTLP telemetry and exports metrics to Prometheus | OTLP `4317`/`4318`, Prometheus `8889` |
| Node Exporter | Exposes host-level metrics | `9100` |
| cAdvisor | Exposes container and resource metrics | `8080` |

All workloads are intended for the `monitoring` namespace.

## Architecture

```mermaid
flowchart LR
    APP[TechWave application] -->|OTLP metrics| OTEL[OpenTelemetry Collector]
    APP -->|/metrics| PROM[Prometheus]

    OTEL -->|Prometheus exporter| PROM
    NODE[Node Exporter] -->|Host metrics| PROM
    CAD[cAdvisor] -->|Container metrics| PROM

    PROM -->|Data source| GRAF[Grafana]
    PROM -->|Alerts| AM[Alertmanager]

    PODS[Kubernetes pod logs] -->|DaemonSet| PT[Promtail]
    PT -->|Push API| LOKI[Loki]
    LOKI -->|Data source| GRAF
```

Grafana is provisioned with Prometheus and Loki as data sources. Prometheus scrapes application, Node Exporter, cAdvisor, OpenTelemetry, and self-monitoring targets according to `prometheus/configmap.yaml`.

## Directory structure

```text
monitoring/
├── kustomization.yaml
├── alertmanager/
├── cadvisor/
├── grafana/
│   └── dashboard/
├── loki/
├── node-exporter/
├── opentelemetry/
├── prometheus/
└── promtail/
```

Each component has a local `kustomization.yaml` where applicable. Grafana dashboards are automatically loaded through ConfigMaps:

- `application-dashboard.json`
- `kubernetes-dashboard.json`
- `infrastructure-dashboard.json`
- `executive-dashboard.json`

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured for the target cluster
- Kustomize support enabled in `kubectl`
- The TechWave application available in the `techwave` namespace

Create the namespace before applying the manifests:

```bash
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
```

> Note: the repository-level manifest currently references `namespace.yaml`, but no `monitoring/namespace.yaml` is present. The namespace can still be created explicitly with the command above.

## Deployment

Deploy the monitoring stack:

```bash
kubectl apply -k monitoring
```

Check resource status:

```bash
kubectl get all -n monitoring
kubectl get pods -n monitoring
kubectl get configmaps -n monitoring
```

Wait for the components to become ready:

```bash
kubectl wait --for=condition=Ready pods --all -n monitoring --timeout=300s
```

## Accessing services

The components are exposed as `ClusterIP` services. Use port forwarding for local access:

```bash
kubectl port-forward -n monitoring service/grafana 3000:3000
kubectl port-forward -n monitoring service/prometheus 9090:9090
kubectl port-forward -n monitoring service/alertmanager 9093:9093
```

Open the interfaces:

- Grafana: <http://localhost:3000>
- Prometheus: <http://localhost:9090>
- Alertmanager: <http://localhost:9093>

### Grafana credentials

The current development manifest uses basic administrator credentials:

- **User:** `admin`
- **Password:** `admin123`

These credentials are stored directly in `grafana/deployment.yaml`. Replace them with a Kubernetes Secret before using this deployment outside an isolated development environment.

## Useful checks

View Prometheus targets:

```bash
kubectl port-forward -n monitoring service/prometheus 9090:9090
```

Then open `http://localhost:9090/targets`.

View Grafana, Loki, or Promtail logs:

```bash
kubectl logs -n monitoring deployment/grafana
kubectl logs -n monitoring deployment/loki
kubectl logs -n monitoring daemonset/promtail
```

View Prometheus alert status:

```bash
kubectl port-forward -n monitoring service/prometheus 9090:9090
```

Then open `http://localhost:9090/alerts`.

## Removal

To remove the monitoring workloads:

```bash
kubectl delete -k monitoring
```

To remove the namespace and all resources associated with it:

```bash
kubectl delete namespace monitoring
```

## Security considerations

- Do not use the default Grafana password in production.
- Store credentials and webhook URLs in Kubernetes Secrets.
- Configure the Alertmanager receiver before relying on notifications.
- Add network policies and TLS where required by the environment.
- Persist Prometheus, Loki, and Grafana data for production durability; the provided manifests use a development-oriented single-node configuration.
