# TechWave DevOps Platform

> Proyecto Final del programa DevOps de Tokio School. Plataforma Cloud Native basada en Node.js, Docker, Kubernetes y GitHub Actions.

[![CI](https://img.shields.io/github/actions/workflow/status/fmartinezaltolaguirre/pf-devops-kubernetes/ci.yml?branch=main)](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions/workflows/ci.yml)
[![Security](https://img.shields.io/badge/security-enabled-green)](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions/workflows/security.yml)
[![Docker](https://img.shields.io/badge/Docker-Container-blue)](https://www.docker.com/)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Declarative-blue)](https://kubernetes.io/)

## Descripción

TechWave DevOps Platform demuestra el ciclo completo de entrega de una aplicación Cloud Native:

- Desarrollo con Node.js y Express.
- Pruebas automatizadas con Jest y Supertest.
- Construcción y publicación de una imagen Docker.
- Despliegue Blue-Green en Kubernetes.
- Integración y seguridad mediante GitHub Actions.
- Observabilidad con Prometheus, Grafana, Loki y OpenTelemetry.

Este README distingue entre funcionalidad implementada y trabajo pendiente. Las ejecuciones locales y el estado de un clúster real deben verificarse antes de presentarlo como operativo en producción.

## Índice

- [Estado actual](#estado-actual)
- [Tecnologías](#tecnologías)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Inicio rápido](#inicio-rápido)
- [Aplicación](#aplicación)
- [Docker](#docker)
- [Kubernetes](#kubernetes)
- [Despliegue Blue-Green](#despliegue-blue-green)
- [CI/CD](#cicd)
- [Observabilidad](#observabilidad)
- [Seguridad](#seguridad)
- [Pruebas](#pruebas)
- [Troubleshooting](#troubleshooting)
- [Limitaciones y evolución](#limitaciones-y-evolución)
- [Autor](#autor)
- [Licencia](#licencia)

## Estado actual

| Componente | Estado | Evidencia |
|---|---|---|
| Aplicación Node.js/Express | Implementada | `app/src/`, `app/tests/` |
| Tests Jest/Supertest | Implementados | `app/package.json` |
| Docker | Implementado | `app/Dockerfile`, `app/.dockerignore` |
| Namespace, Deployments y Services | Implementados | `app/k8s/` |
| Probes y límites de recursos | Implementados | Deployments Blue/Green |
| Hardening de contenedores | Implementado | Usuario no root, capabilities eliminadas |
| Blue-Green mediante selector | Configurado | `techwave-active` y workflow |
| Workflows GitHub Actions | Implementados | `.github/workflows/` |
| Prometheus, Grafana y Loki | Manifiestos disponibles | `monitoring/` |
| OpenTelemetry | Manifiestos disponibles | `monitoring/opentelemetry/` |
| Helm | Ejemplos disponibles | `helm/` |
| Entorno local validado | Debe comprobarse en cada equipo | Docker Desktop o Minikube |
| Despliegue real en producción | No disponible | Falta proporcionar un clúster validado |

## Tecnologías

| Área | Tecnologías |
|---|---|
| Aplicación | Node.js 22, Express 5 |
| Tests | Jest 30, Supertest 7 |
| Contenedores | Docker, Dockerfile multietapa |
| Orquestación | Kubernetes, kubectl |
| CI/CD | GitHub Actions |
| Registro | GitHub Container Registry |
| Seguridad de imágenes | Trivy |
| Observabilidad | Prometheus, Grafana, Loki, Promtail, Alertmanager |
| Trazas | OpenTelemetry Collector |

## Estructura del proyecto

```text
pf-devops-kubernetes/
├── app/
│   ├── src/                   # Aplicación Express
│   ├── tests/                 # Pruebas Jest/Supertest
│   ├── k8s/                   # Manifiestos Kubernetes
│   ├── Dockerfile
│   ├── package.json
│   └── package-lock.json
├── monitoring/                # Stack de observabilidad
├── k8s/                       # ServiceMonitor
├── helm/                      # Chart y configuración Helm
├── environments/             # Configuración por entorno
├── scripts/                   # Scripts de automatización
├── docs/                      # Documentación del proyecto
├── .github/workflows/         # CI, seguridad y despliegue
└── README.md
```

Los directorios `node_modules/` y `app/node_modules/` no deben añadirse al repositorio. Están excluidos mediante `.gitignore` y `app/.dockerignore`.

## Inicio rápido

### Requisitos

- Git
- Node.js 22 y npm
- Docker Engine o Docker Desktop
- Kubernetes local y `kubectl`

Comprueba las herramientas:

```bash
git --version
node --version
npm --version
docker version
kubectl version --client
```

### Ejecutar localmente

```bash
git clone https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes.git
cd pf-devops-kubernetes/app
npm ci
npm test
npm start
```

La aplicación estará disponible en `http://localhost:3000`.

```bash
curl http://localhost:3000/health
curl http://localhost:3000/version
curl http://localhost:3000/metrics
```

## Aplicación

| Método | Ruta | Propósito |
|---|---|---|
| `GET` | `/` | Página principal |
| `GET` | `/health` | Health check |
| `GET` | `/version` | Versión de la aplicación |
| `GET` | `/metrics` | Métricas compatibles con Prometheus |

El conjunto exacto de métricas expuestas depende de la implementación de `prom-client`.

## Docker

La imagen utiliza Node.js 22 Alpine, una construcción multietapa y un usuario no root.

```bash
cd app
docker build -t techwave-app:1.0.0 .
docker run --rm -p 3000:3000 -e NODE_ENV=production techwave-app:1.0.0
docker ps
```

El contexto excluye dependencias y archivos innecesarios mediante `app/.dockerignore`. Antes de publicar una imagen conviene fijar versiones explícitas y ejecutar análisis continuos de vulnerabilidades.

## Kubernetes

Los recursos actuales incluyen:

- Namespace `techwave`.
- Deployments `techwave-blue` y `techwave-green` con dos réplicas.
- Services `techwave-blue`, `techwave-green` y `techwave-active`.
- ConfigMap y Secret de configuración.
- Ingress opcional.
- Startup, readiness y liveness probes sobre `/health`.
- Solicitudes y límites de CPU/memoria.
- Contextos de seguridad no root y sin escalado de privilegios.
- ServiceMonitor para Prometheus Operator.

Despliegue local:

```bash
kubectl cluster-info
kubectl apply -f app/k8s/namespace.yaml
kubectl apply -f app/k8s/configmap.yaml
kubectl apply -f app/k8s/secret.yaml
kubectl apply -f app/k8s/deployment-blue.yaml
kubectl apply -f app/k8s/deployment-green.yaml
kubectl apply -f app/k8s/service.yaml
kubectl apply -f k8s/servicemonitor.yaml
```

Aplica Ingress solamente si existe un controlador compatible:

```bash
kubectl apply -f app/k8s/ingress.yaml
```

Comprobaciones:

```bash
kubectl get deployments,pods,services,endpoints -n techwave
kubectl describe deployment/techwave-blue -n techwave
kubectl get events -n techwave --sort-by='.lastTimestamp'
```

Acceso local:

```bash
kubectl port-forward -n techwave service/techwave-active 8080:80
```

Abre `http://localhost:8080`.

> Los secretos almacenados directamente en los manifiestos deben reemplazarse por Kubernetes Secrets o por un gestor externo antes de utilizar el proyecto fuera de una demostración local.

## Despliegue Blue-Green

El Service `techwave-active` selecciona inicialmente la versión Blue.

Cambiar a Green:

```bash
kubectl patch svc techwave-active -n techwave \
  -p '{"spec":{"selector":{"app":"techwave","version":"green"}}}'

kubectl get endpoints -n techwave
```

Validación previa:

```bash
kubectl port-forward -n techwave service/techwave-green 8081:80
curl http://localhost:8081/health
curl http://localhost:8081/version
curl http://localhost:8081/metrics
```

Rollback:

```bash
kubectl patch svc techwave-active -n techwave \
  -p '{"spec":{"selector":{"app":"techwave","version":"blue"}}}'

kubectl get endpoints -n techwave
```

Procedimiento:

1. Desplegar la nueva imagen en el entorno inactivo.
2. Esperar a que las startup/readiness probes sean correctas.
3. Ejecutar smoke tests sobre el candidato.
4. Cambiar el selector del Service activo.
5. Supervisar métricas y logs.
6. Confirmar el despliegue o volver al entorno estable.

## CI/CD

| Workflow | Responsabilidad |
|---|---|
| `ci.yml` | Instalación, tests y validaciones de integración |
| `k8s-validation.yml` | Validación de manifiestos Kubernetes |
| `security.yml` | Dependencias y escaneos de seguridad |
| `blue-green.yml` | Activación Blue-Green y rollback |

Consulta las ejecuciones en:

- [GitHub Actions](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions)
- [Workflow CI](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions/workflows/ci.yml)

El workflow Blue-Green requiere un clúster accesible y credenciales configuradas. No debe considerarse probado hasta disponer de una ejecución reproducible contra un entorno real.

## Observabilidad

La carpeta `monitoring/` contiene manifiestos para:

- Prometheus: `9090`
- Grafana: `3000`
- Loki: `3100`
- Alertmanager: `9093`
- Promtail
- Node Exporter
- cAdvisor
- OpenTelemetry Collector

Despliegue:

```bash
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -k monitoring
kubectl wait --for=condition=Ready pods --all -n monitoring --timeout=300s
```

Acceso local:

```bash
kubectl port-forward -n monitoring service/prometheus 9090:9090
kubectl port-forward -n monitoring service/grafana 3000:3000
kubectl port-forward -n monitoring service/alertmanager 9093:9093
```

- Prometheus: <http://localhost:9090>
- Grafana: <http://localhost:3000>
- Alertmanager: <http://localhost:9093>

## Seguridad

Controles presentes:

- Dockerfile multietapa.
- Ejecución con usuario no root `1001`.
- `allowPrivilegeEscalation: false`.
- `readOnlyRootFilesystem: true`.
- Capabilities eliminadas mediante `drop: [ALL]`.
- Solicitudes y límites de recursos.
- Health checks y probes.
- Escaneos de dependencias e imágenes en GitHub Actions.
- `.gitignore` y `.dockerignore` para excluir contenido innecesario.

Controles pendientes:

- Eliminar `app/node_modules/` del historial Git si aún aparece.
- Sustituir secretos del manifiesto por Kubernetes Secrets o un gestor externo.
- Añadir RBAC mínimo y rotación de credenciales.
- Añadir NetworkPolicies y TLS.
- Restringir permisos de GitHub Actions mediante `permissions`.
- Añadir políticas de admisión y escaneo continuo.

Ejemplo:

```yaml
securityContext:
  runAsNonRoot: true
  runAsUser: 1001
  allowPrivilegeEscalation: false
  readOnlyRootFilesystem: true
  capabilities:
    drop:
      - ALL
```

## Pruebas

```bash
cd app
npm ci
npm test
npm test -- --coverage
```

La suite debe cubrir:

- Página principal.
- `/health`.
- `/version`.
- Códigos de estado.
- Respuestas JSON.
- Accesibilidad de `/metrics`.

## Troubleshooting

### Kubernetes no responde

```bash
kubectl cluster-info
kubectl get nodes
```

### Pod en `ImagePullBackOff`

```bash
kubectl describe pod POD_NAME -n techwave
kubectl get events -n techwave --sort-by='.lastTimestamp'
docker pull ghcr.io/fmartinezaltolaguirre/techwave-app:latest
```

Comprueba la existencia de la imagen, su etiqueta y las credenciales del registro.

### Pod en `CrashLoopBackOff`

```bash
kubectl logs POD_NAME -n techwave
kubectl logs POD_NAME -n techwave --previous
kubectl describe pod POD_NAME -n techwave
```

Revisa configuración, variables de entorno y permisos de lectura/escritura.

### Readiness probe fallida

```bash
kubectl port-forward pod/POD_NAME -n techwave 3000:3000
curl http://localhost:3000/health
```

### El tráfico no cambia

```bash
kubectl describe service techwave-active -n techwave
kubectl get endpoints -n techwave
kubectl get pods -n techwave --show-labels
```

### Métricas no disponibles

```bash
curl http://localhost:3000/metrics
kubectl get servicemonitor -A
kubectl get endpoints -n techwave
kubectl get pods -n monitoring
```

## Limitaciones y evolución

- Validar despliegues reales con Kubernetes.
- Implementar HPA y políticas de escalado.
- Completar CI/CD con evidencia reproducible.
- Añadir NetworkPolicies, certificados y renovación automática.
- Reemplazar credenciales almacenadas por Secrets externos.
- Añadir dashboards, alertas persistentes y pruebas de carga.
- Incorporar GitOps.
- Implementar Canary, SLI/SLO y prácticas SRE.
- Añadir recuperación ante desastres y entornos adicionales.

## Autor

**Fernando Martínez Altolaguirre**

Proyecto Final del programa DevOps de Tokio School.

- GitHub: [@fmartinezaltolaguirre](https://github.com/fmartinezaltolaguirre)
- Repositorio: [pf-devops-kubernetes](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes)

## Licencia

La aplicación declara licencia ISC en `app/package.json`, pero el repositorio no contiene actualmente un archivo de licencia propio. Antes de distribuirlo públicamente, se debe decidir y añadir una licencia apropiada.
