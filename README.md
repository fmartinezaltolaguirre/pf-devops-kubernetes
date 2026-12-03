# TechWave DevOps Platform

> Proyecto Final del programa DevOps de Tokio School. Plataforma Cloud Native basada en Node.js, Docker, Kubernetes, GitHub Actions y Terraform.

[![CI](https://img.shields.io/github/actions/workflow/status/fmartinezaltolaguirre/pf-devops-kubernetes/ci.yml?branch=main)](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions/workflows/ci.yml)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Declarative-blue)](https://kubernetes.io/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-purple)](https://www.terraform.io/)

## Descripción

TechWave DevOps Platform demuestra el ciclo completo de entrega de una aplicación Cloud Native: desarrollo, pruebas, construcción de contenedor, publicación de la imagen, despliegue Blue-Green en Kubernetes y observabilidad.

Este README distingue entre **implementado**, **documentado** y **pendiente**. La carpeta `terraform/` es una base académica en evolución y no representa actualmente una infraestructura AWS/EKS completa y desplegada.

## Índice

- [Arquitectura](#arquitectura)
- [Estado actual](#estado-actual)
- [Tecnologías](#tecnologías)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Inicio rápido](#inicio-rápido)
- [Aplicación y endpoints](#aplicación-y-endpoints)
- [Docker](#docker)
- [Kubernetes](#kubernetes)
- [Despliegue Blue-Green](#despliegue-blue-green)
- [CI/CD](#cicd)
- [Observabilidad](#observabilidad)
- [Seguridad](#seguridad)
- [Terraform y AWS](#terraform-y-aws)
- [Pruebas](#pruebas)
- [Troubleshooting](#troubleshooting)
- [Limitaciones y evolución](#limitaciones-y-evolución)
- [Documentación adicional](#documentación-adicional)
- [Autor](#autor)
- [Licencia](#licencia)

## Arquitectura

```text
Developer
   │ Git push / Pull request
   ▼
GitHub ──► GitHub Actions
             ├── Tests y validación
             ├── Escaneo de seguridad
             └── Construcción de imagen
                        │
                        ▼
                       GHCR
                        │
                        ▼
               Kubernetes Cluster
             ┌──────────┴──────────┐
             ▼                     ▼
       TechWave Blue         TechWave Green
             └──────────┬──────────┘
                        ▼
                  Service activo
                        │
                        ▼
                     Usuarios

Prometheus ─► Grafana
Promtail ───► Loki
Alertmanager ◄── Prometheus
OpenTelemetry ─► Collector ─► Prometheus
```

El entorno principal documentado es un clúster local con Docker Desktop o Minikube. AWS EKS/ECR aparece como arquitectura objetivo, no como infraestructura desplegada actualmente.

## Estado actual

| Componente | Estado | Evidencia en el repositorio |
|---|---|---|
| Aplicación Node.js/Express | Implementada | `app/src/`, `app/tests/` |
| Tests Jest/Supertest | Implementados | `app/package.json` |
| Docker | Implementado | `app/Dockerfile`, `app/.dockerignore` |
| Namespace, Deployments y Services | Implementados | `app/k8s/` |
| Probes y límites de recursos | Implementados | Deployments Blue/Green |
| Hardening de contenedores | Implementado | Usuario 1001, `runAsNonRoot`, capacidades eliminadas |
| Blue-Green mediante selector | Configurado | `techwave-active` y workflow Blue-Green |
| Workflows GitHub Actions | Implementados | `.github/workflows/` |
| Prometheus, Grafana y Loki | Manifiestos disponibles | `monitoring/` |
| OpenTelemetry | Manifiestos disponibles | `monitoring/opentelemetry/` |
| Terraform networking/ECR | Implementación parcial | `terraform/` |
| Terraform EKS/IAM/Routing | Incompleto o pendiente | Marcadores de posición y módulos sin recursos |
| Despliegue AWS validado | No disponible | No existe evidencia de `terraform apply` |

Las ejecuciones locales, las pruebas de pipelines y el estado de un clúster real deben verificarse antes de presentar el sistema como operativo en producción.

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
| Infraestructura | Terraform, AWS, HCL |
| Observabilidad | Prometheus, Grafana, Loki, Promtail, Alertmanager |
| Trazas | OpenTelemetry Collector |

## Estructura del proyecto

```text
pf-devops-kubernetes/
├── app/
│   ├── src/                   # Aplicación Express
│   ├── tests/                 # Pruebas Jest/Supertest
│   ├── k8s/                   # Namespace, ConfigMap, Secret y despliegues
│   ├── Dockerfile
│   ├── package.json
│   └── package-lock.json
├── monitoring/                # Stack Kubernetes de observabilidad
├── k8s/servicemonitor.yaml    # Descubrimiento de métricas
├── terraform/                 # Infraestructura AWS en evolución
├── docs/                      # Guía y documentación del proyecto
├── .github/workflows/         # CI, seguridad y Blue-Green
└── README.md
```

La carpeta `app/node_modules/` está presente en el repositorio y debería eliminarse y quedar excluida mediante `.gitignore`/`.dockerignore`.

## Inicio rápido

### Requisitos

- Git
- Node.js 22 y npm
- Docker Engine o Docker Desktop
- Kubernetes local y `kubectl`
- Terraform 1.8+ y AWS CLI para IaC

Comprueba las herramientas:

```bash
git --version
node --version
npm --version
docker version
kubectl version --client
terraform version
```

### Ejecutar localmente

```bash
git clone https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes.git
cd pf-devops-kubernetes/app
npm ci
npm test
npm start
```

La aplicación queda disponible en `http://localhost:3000`.

```bash
curl http://localhost:3000/health
curl http://localhost:3000/version
curl http://localhost:3000/metrics
```

### Desplegar en Kubernetes local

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

Comprueba los recursos:

```bash
kubectl get deployments,pods,services,endpoints -n techwave
kubectl get servicemonitor -A
kubectl describe deployment/techwave-blue -n techwave
```

Acceso local:

```bash
kubectl port-forward -n techwave service/techwave-active 8080:80
```

Abre `http://localhost:8080`.

## Aplicación y endpoints

| Método | Ruta | Propósito |
|---|---|---|
| `GET` | `/` | Página principal |
| `GET` | `/health` | Health check |
| `GET` | `/version` | Versión de la aplicación |
| `GET` | `/metrics` | Métricas compatibles con Prometheus |

Ejemplos:

```bash
curl -s http://localhost:3000/health
curl -s http://localhost:3000/version
```

El conjunto exacto de métricas expuestas depende de la implementación de `prom-client` y puede ampliarse en futuras versiones.

## Docker

La imagen usa Node.js 22 Alpine, construcción multietapa, usuario no root y un health check interno.

```bash
cd app
docker build -t techwave-app:1.0.0 .
docker run --rm -p 3000:3000 -e NODE_ENV=production techwave-app:1.0.0
docker ps
```

El contexto excluye dependencias y archivos innecesarios mediante `app/.dockerignore`. Antes de una publicación pública conviene añadir análisis de vulnerabilidades y fijar/actualizar explícitamente las versiones de las imágenes base.

## Kubernetes

Los recursos actuales incluyen:

- Namespace `techwave`.
- Deployments `techwave-blue` y `techwave-green` con dos réplicas.
- Services `techwave-blue`, `techwave-green` y `techwave-active`.
- ConfigMap y Secret de configuración.
- Ingress opcional.
- Startup, readiness y liveness probes sobre `/health`.
- Recursos mínimos y límites de CPU/memoria.
- Contextos de seguridad no root y sin escalado de privilegios.
- ServiceMonitor para Prometheus Operator.

Comprobaciones útiles:

```bash
kubectl get all -n techwave
kubectl get pods -n techwave -o wide
kubectl get svc,endpoints -n techwave
kubectl logs -f deployment/techwave-blue -n techwave
kubectl get events -n techwave --sort-by='.lastTimestamp'
```

> Los secrets de Kubernetes almacenados directamente en el manifiesto deben reemplazarse por `kubectl`/Kubernetes Secrets o por un gestor externo antes de usar el proyecto fuera de una demostración aislada.

## Despliegue Blue-Green

El Service `techwave-active` selecciona inicialmente la versión Blue. Para cambiar el tráfico:

```bash
kubectl patch svc techwave-active -n techwave \
  -p '{"spec":{"selector":{"app":"techwave","version":"green"}}}'

kubectl get endpoints -n techwave
```

Validación previa recomendada:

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

Procedimiento completo:

1. Desplegar la nueva imagen en el entorno inactivo.
2. Esperar a que las startup/readiness probes sean correctas.
3. Ejecutar smoke tests directamente sobre el candidato.
4. Cambiar el selector del Service activo.
5. Supervisar métricas y logs.
6. Confirmar el despliegue o volver al entorno estable.

## CI/CD

Los workflows existentes son:

| Workflow | Responsabilidad |
|---|---|
| `ci.yml` | Instalación, tests y validaciones de integración |
| `k8s-validation.yml` | Validación de manifiestos Kubernetes |
| `security.yml` | Comprobaciones de seguridad y dependencias |
| `blue-green.yml` | Despliegue Blue-Green, activación y rollback |

Consulta el estado real de las ejecuciones en:

- [GitHub Actions](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions)
- [Workflow CI](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions/workflows/ci.yml)

Para ejecutar el flujo de Blue-Green se necesita un clúster accesible y los secrets/credenciales configurados en el repositorio o entorno. El workflow no debe considerarse probado hasta disponer de una ejecución registrada con éxito.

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

Interfaces:

- Prometheus: <http://localhost:9090>
- Grafana: <http://localhost:3000>
- Alertmanager: <http://localhost:9093>

Ejemplos de comprobación:

- Prometheus Targets: `http://localhost:9090/targets`
- Prometheus Alerts: `http://localhost:9090/alerts`
- Endpoint de aplicación: `http://localhost:3000/metrics`

Consulta completa: [Monitoring README](./monitoring/README.md).

## Seguridad

Controles presentes o configurados:

- Dockerfile multietapa.
- Ejecución con usuario no root `1001`.
- `allowPrivilegeEscalation: false`.
- `readOnlyRootFilesystem: true`.
- Linux capabilities eliminadas mediante `drop: [ALL]`.
- Solicitudes y límites de recursos.
- Health checks y probes.
- Escaneo de dependencias e imágenes previsto en GitHub Actions.
- `.dockerignore` para excluir contenido innecesario.

Controles pendientes:

- Eliminar `app/node_modules/` del control de versiones.
- Sustituir secretos del manifiesto por Kubernetes Secrets o un gestor externo.
- Rotar credenciales y establecer RBAC mínimo.
- Añadir NetworkPolicies y TLS.
- Fijar políticas de dependabot o actualización periódica.
- Restringir permisos de ejecución de GitHub Actions mediante `permissions`.
- Añadir políticas de admisión, auditoría y escaneo continuo.

Ejemplo de contexto de seguridad:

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

## Terraform y AWS

Estado real:

- Terraform usa backend local.
- Está configurado el provider AWS para `eu-west-1`.
- Existe una VPC básica y dos subredes públicas y dos privadas.
- Existe un repositorio ECR llamado `techwave-app` con escaneo al hacer push.
- Los módulos EKS, IAM, Security, Monitoring y Route53 están incompletos o usan marcadores de posición.
- No existe evidencia validada de un despliegue con `terraform apply`.
- Solo existe el entorno `dev`.

Validación:

```bash
cd terraform
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var-file="environments/dev/terraform.tfvars"
```

Antes de aplicar:

```bash
terraform plan -var-file="environments/dev/terraform.tfvars" -out=tfplan
terraform show tfplan
terraform apply tfplan
```

`terraform apply` y `terraform destroy` pueden crear o eliminar recursos facturables. Revisar siempre cuenta, región, variables y plan antes de ejecutarlos.

Detalles: [Terraform README](./terraform/README.md).

## Pruebas

```bash
cd app
npm ci
npm test
```

La suite debe cubrir al menos:

- Página principal.
- `/health`.
- `/version`.
- Códigos de estado.
- Formato JSON de las respuestas.
- Accesibilidad de `/metrics`.

Comprobación opcional de cobertura:

```bash
npm test -- --coverage
```

Los resultados deben incorporarse a CI y documentarse con una ejecución reciente antes de declarar que las pruebas pasan de forma continua.

## Troubleshooting

### Kubernetes no responde

```bash
kubectl cluster-info
kubectl get nodes
```

En Docker Desktop puede requerirse reiniciar el clúster desde Settings → Kubernetes.

### Pod en `ImagePullBackOff`

```bash
kubectl describe pod POD_NAME -n techwave
kubectl get events -n techwave --sort-by='.lastTimestamp'
docker pull ghcr.io/fmartinezaltolaguirre/techwave-app:latest
```

Comprueba existencia de la imagen, etiqueta, credenciales GHCR y `imagePullSecrets` si el registro requiere acceso privado.

### Pod en `CrashLoopBackOff`

```bash
kubectl logs POD_NAME -n techwave
kubectl logs POD_NAME -n techwave --previous
kubectl describe pod POD_NAME -n techwave
kubectl get events -n techwave --sort-by='.lastTimestamp'
```

Revisa configuración, variables de entorno, permisos y lectura/escritura del filesystem.

### Readiness probe fallida

```bash
kubectl port-forward pod/POD_NAME -n techwave 3000:3000
curl http://localhost:3000/health
```

Comprueba que el puerto 3000 esté expuesto y que `/health` responda HTTP 200.

### El tráfico no cambia

```bash
kubectl describe service techwave-active -n techwave
kubectl get endpoints -n techwave
```

Verifica que los labels coincidan:

```bash
kubectl get pods -n techwave --show-labels
```

### Métricas no disponibles

```bash
curl http://localhost:3000/metrics
kubectl get servicemonitor -A
kubectl get endpoints -n techwave
kubectl get pods -n monitoring
```

Comprueba que Prometheus esté instalado y que el endpoint, el puerto y los selectores coincidan.

## Limitaciones y evolución

- Completar EKS, IAM, routing, Security Groups y node groups en Terraform.
- Migrar el backend local a un backend remoto seguro con bloqueo de estado.
- Añadir entornos `pre` y `prod` cuando existan.
- Implementar HPA y políticas de escalado.
- Completar CI/CD con pruebas, escaneo, publicación, despliegue y evidencias reproducibles.
- Añadir NetworkPolicies, certificados y renovación automática.
- Reemplazar credenciales almacenadas por Secrets externos.
- Añadir dashboards, alertas persistentes y pruebas de carga.
- Incorporar GitOps con ArgoCD.
- Implementar Canary, SLI/SLO, FinOps y prácticas SRE.
- Añadir multi-región y recuperación ante desastres.

## Indicadores objetivo

| KPI | Objetivo | Estado |
|---|---:|---|
| Disponibilidad | > 99,5 % | En progreso |
| MTTR | < 15 min | En progreso |
| Tiempo de despliegue | < 10 min | En progreso |
| Automatización CI/CD | > 95 % | No medido |
| Cobertura de observabilidad | 100 % | En progreso |
| Vulnerabilidades críticas | 0 | Objetivo pendiente de escaneos continuos |

Los indicadores son objetivos académicos, no garantías ni datos SLA medidos.

## Documentación adicional

- [Guía de despliegue Kubernetes](./docs/KUBERNETES_DEPLOYMENT_GUIDE.md)
- [Terraform](./terraform/README.md)
- [Observabilidad](./monitoring/README.md)
- [Memoria PDF](./docs/PF_DevOps_Fernando_Martinez_Altolaguirre.pdf)
- [Memoria DOCX](./docs/PF_DevOps_Fernando_Martinez_Altolaguirre.docx)
- [Documentación de Kubernetes](https://kubernetes.io/docs/)
- [Documentación de Docker](https://docs.docker.com/)
- [GitHub Actions](https://docs.github.com/actions)
- [Prometheus](https://prometheus.io/docs/)
- [Terraform](https://developer.hashicorp.com/terraform/docs)

## Autor

**Fernando Martínez Altolaguirre**

Proyecto Final del programa DevOps de Tokio School.

- GitHub: [@fmartinezaltolaguirre](https://github.com/fmartinezaltolaguirre)
- Repositorio: [pf-devops-kubernetes](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes)

## Licencia

La aplicación declara licencia ISC en `app/package.json`, pero el repositorio no contiene actualmente un archivo de licencia propio. Antes de distribuirlo públicamente, se debe decidir y añadir una licencia válida, por ejemplo MIT, Apache-2.0 o ISC.
