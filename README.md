# 🚀 TechWave DevOps Platform

> Plataforma Cloud Native desarrollada como Proyecto Final del programa DevOps de Tokio School. Integra una aplicación Node.js, contenedores Docker, Kubernetes, automatización CI/CD, Blue-Green Deployment, Terraform y observabilidad.

[![CI](https://img.shields.io/github/actions/workflow/status/fmartinezaltolaguirre/pf-devops-kubernetes/ci.yml?branch=main)](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Ready-blue)](https://kubernetes.io/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-purple)](https://www.terraform.io/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

## 📋 Resumen ejecutivo

TechWave DevOps Platform es un proyecto académico cuyo objetivo es demostrar la implantación de una plataforma moderna basada en principios DevOps. La solución aborda el despliegue de nuevas versiones minimizando el riesgo operativo y facilitando la continuidad del servicio mediante automatización, validaciones y rollback.

La plataforma contempla Docker para contenerización, Kubernetes para orquestación, GitHub Actions para CI/CD, GitHub Container Registry (GHCR) para imágenes, Terraform como Infraestructura como Código (IaC), una estrategia Blue-Green y herramientas Cloud Native de observabilidad. La arquitectura puede probarse localmente y está diseñada para evolucionar hacia AWS EKS.

## 📑 Tabla de contenidos

- [Objetivos](#-objetivos)
- [Arquitectura](#️-arquitectura)
- [Tecnologías](#️-tecnologías)
- [Entornos](#-entornos)
- [Estructura del proyecto](#-estructura-del-proyecto)
- [Instalación y puesta en marcha](#-instalación-y-puesta-en-marcha)
- [Aplicación y endpoints](#-aplicación-y-endpoints)
- [Docker](#-docker)
- [Kubernetes](#-kubernetes)
- [Blue-Green Deployment](#-blue-green-deployment)
- [CI/CD](#-cicd)
- [Observabilidad](#-observabilidad)
- [Seguridad](#-seguridad)
- [Terraform e infraestructura AWS](#-terraform-e-infraestructura-aws)
- [Estado del proyecto](#-estado-del-proyecto)
- [Resultados y aprendizajes](#-resultados-y-aprendizajes)
- [Decisiones técnicas](#️-decisiones-técnicas)
- [Limitaciones y evolución futura](#️-limitaciones-y-evolución-futura)
- [Demostración y defensa](#-demostración-y-defensa-del-proyecto)
- [Pruebas](#-pruebas)
- [Indicadores objetivo](#-indicadores-objetivo-kpis)
- [Troubleshooting](#-troubleshooting)
- [Documentación adicional](#-documentación-adicional)
- [Autor y contacto](#-autor-y-contacto)
- [Licencia](#-licencia)
- [Agradecimientos](#-agradecimientos)

## 🎯 Objetivos

### Objetivo principal

Diseñar e implementar una plataforma DevOps capaz de automatizar el ciclo de vida de una aplicación Cloud Native, desde su construcción y validación hasta su despliegue y monitorización.

### Objetivos específicos

- Aplicar Infraestructura como Código mediante Terraform.
- Automatizar procesos CI/CD mediante GitHub Actions.
- Desplegar aplicaciones sobre Kubernetes.
- Implementar una estrategia Blue-Green y facilitar el rollback.
- Incorporar monitorización, métricas y prácticas de observabilidad.
- Aplicar controles básicos de seguridad y hardening.
- Reducir el tiempo y el riesgo de despliegue.
- Documentar la arquitectura y las decisiones técnicas adoptadas.

| Objetivo | Enfoque |
|---|---|
| Reducir el Time to Market | Automatizar la entrega de cambios |
| Automatizar el ciclo de vida | Pipeline CI/CD repetible |
| Incrementar la disponibilidad | Despliegues Blue-Green y recuperación |
| Facilitar el escalado | Preparación para Kubernetes y HPA |
| Mejorar la trazabilidad | Métricas, logs, eventos y health checks |
| Preparar para Cloud | IaC y arquitectura objetivo en AWS |

## 🏗️ Arquitectura

```text
Developer
   │ Git push / Pull request
   ▼
GitHub Repository ──► GitHub Actions
                         ├── Validación y tests
                         ├── Escaneo de seguridad
                         └── Construcción de imagen
                                  │
                                  ▼
                                 GHCR
                                  │
                                  ▼
                         Kubernetes Cluster
                     ┌────────────┴────────────┐
                     ▼                         ▼
               TechWave Blue             TechWave Green
                     └────────────┬────────────┘
                                  ▼
                           techwave-active
                                  │
                                  ▼
                              Usuarios

       Métricas ──► Prometheus ──► Grafana
       Logs ──────► Promtail ────► Loki
       Trazas ────► OpenTelemetry (línea de evolución)
```

El clúster local sirve para desarrollo y demostración. La arquitectura objetivo contempla AWS EKS, ECR, IAM, VPC, Security Groups y Route 53 gestionados mediante Terraform.

## ⚙️ Tecnologías

| Categoría | Tecnología | Uso / situación documentada |
|---|---|---|
| Aplicación | Node.js, Express | Servicio web y endpoints |
| Tests | Jest, Supertest | Pruebas de aplicación |
| Contenedores | Docker, Docker Compose | Construcción y ejecución local |
| Orquestación | Kubernetes, kubectl | Despliegues declarativos |
| CI/CD | GitHub Actions | Automatización del ciclo de entrega |
| Registro de imágenes | GitHub Container Registry (GHCR) | Almacenamiento de imágenes |
| Seguridad de imágenes | Trivy | Escaneo en pipeline |
| IaC | Terraform, HCL | Infraestructura objetivo en AWS |
| Métricas | Prometheus | Scraping de métricas de aplicación y clúster |
| Dashboards | Grafana | Visualización de métricas |
| Logs | Loki, Promtail | Agregación y envío de logs |
| Trazas | OpenTelemetry | Evolución de observabilidad distribuida |
| Alertas | Alertmanager | Gestión de alertas |
| Cloud objetivo | AWS EKS / ECR | Plataforma objetivo |

## 🌍 Entornos

### Desarrollo y demostración

- Docker Desktop o Docker Engine.
- Kubernetes local disponible en Docker Desktop o Minikube.
- `kubectl` configurado para el clúster.
- GitHub Actions y GHCR para automatización e imágenes.

### Arquitectura objetivo

La evolución a AWS contempla Amazon EKS y ECR, IAM, VPC, Security Groups, Route 53 y Terraform. La configuración de AWS requiere credenciales y recursos válidos; revisa los módulos y variables del directorio `terraform/` antes de aplicar cambios.

## 📂 Estructura del proyecto

Estructura de referencia documentada para el repositorio (los componentes de observabilidad e infraestructura pueden encontrarse en distintos niveles de madurez):

```text
pf-devops-kubernetes/
├── app/
│   ├── src/                         # Aplicación Node.js
│   ├── tests/                       # Pruebas
│   ├── k8s/                         # Manifiestos de la aplicación
│   │   ├── namespace.yaml
│   │   ├── configmap.yaml
│   │   ├── secret.yaml
│   │   ├── deployment-blue.yaml
│   │   ├── deployment-green.yaml
│   │   ├── service.yaml
│   │   └── ingress.yaml
│   ├── Dockerfile
│   ├── package.json
│   └── package-lock.json
├── terraform/                       # IaC para AWS
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   ├── backend.tf
│   ├── environments/
│   └── modules/                     # Networking, ECR, EKS, IAM, etc.
├── k8s/                             # Recursos Kubernetes compartidos
│   └── servicemonitor.yaml
├── monitoring/                      # Prometheus y stack de observabilidad
├── .github/workflows/               # Automatizaciones
└── README.md
```

## 🛠️ Instalación y puesta en marcha

### Requisitos previos

- Git
- Docker Desktop / Docker Engine
- Node.js y npm
- Kubernetes local y `kubectl` (si se va a desplegar en Kubernetes)
- Terraform y AWS CLI (solo para la infraestructura AWS)

Comprueba las herramientas instaladas:

```bash
git --version
docker version
kubectl version --client
node --version
npm --version
```

### Clonar y probar la aplicación

```bash
git clone https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes.git
cd pf-devops-kubernetes/app
npm ci
npm test
npm start
```

La aplicación queda disponible en `http://localhost:3000`.

### Desplegar en Kubernetes local

Desde la raíz del repositorio y con el contexto del clúster correcto:

```bash
kubectl cluster-info
kubectl get nodes
kubectl apply -f app/k8s/namespace.yaml
kubectl apply -f app/k8s/configmap.yaml
kubectl apply -f app/k8s/secret.yaml
kubectl apply -f app/k8s/deployment-blue.yaml
kubectl apply -f app/k8s/deployment-green.yaml
kubectl apply -f app/k8s/service.yaml
```

Aplica Ingress únicamente si el controlador requerido está instalado y configurado:

```bash
kubectl apply -f app/k8s/ingress.yaml
```

Comprueba los recursos:

```bash
kubectl get deployments,pods,services -n techwave
kubectl get endpoints -n techwave
```

Acceso local mediante port-forward, si el Service expone el puerto esperado:

```bash
kubectl port-forward svc/techwave-active -n techwave 8080:80
```

Abre `http://localhost:8080`. Para eliminar los recursos de demostración:

```bash
kubectl delete namespace techwave
```

> Los nombres de recursos y puertos indicados reflejan los manifiestos documentados. Verifica los manifiestos de la rama que estés utilizando antes de ejecutar los comandos.

## 🌐 Aplicación y endpoints

La aplicación Node.js + Express proporciona una interfaz web y endpoints para salud, versión y métricas:

| Método y ruta | Propósito |
|---|---|
| `GET /` | Página principal / dashboard |
| `GET /health` | Health check para Kubernetes |
| `GET /version` | Versión de la aplicación |
| `GET /metrics` | Métricas en formato compatible con Prometheus |

Ejemplo de respuesta de salud:

```json
{
  "status": "UP"
}
```

Ejemplo de respuesta de versión:

```json
{
  "version": "1.0.0"
}
```

El endpoint `/metrics` puede exponer métricas del proceso y HTTP, como contadores de solicitudes, latencia, consumo de memoria, CPU y estadísticas del event loop. El conjunto exacto depende de la instrumentación de la versión desplegada.

## 🐳 Docker

Construye y ejecuta la imagen desde el directorio `app/`:

```bash
cd app
docker build -t techwave-app:1.0.0 .
docker run --rm -p 3000:3000 -e NODE_ENV=production techwave-app:1.0.0
```

Verifica el servicio:

```bash
curl http://localhost:3000/health
curl http://localhost:3000/metrics
docker ps
```

El proyecto documenta una imagen basada en Node.js Alpine y la ejecución con usuario no root. Revisa el `Dockerfile` actual para confirmar su configuración efectiva; las medidas de seguridad de Kubernetes deben comprobarse igualmente en los manifiestos.

## ☸️ Kubernetes

Los manifiestos siguen un enfoque declarativo e incluyen los recursos de aplicación descritos en el proyecto:

- Namespace `techwave`.
- Deployments `techwave-blue` y `techwave-green`.
- Services para las versiones y un Service activo para dirigir el tráfico.
- ConfigMap y Secret como recursos de configuración.
- Ingress opcional, dependiendo del controlador instalado.
- Probes de startup, readiness y liveness, y límites/solicitudes de recursos cuando estén configurados en los manifiestos.
- ServiceMonitor para integración con Prometheus Operator, si está instalado.

Comandos útiles:

```bash
kubectl get all -n techwave
kubectl get pods -n techwave -o wide
kubectl get svc,endpoints -n techwave
kubectl logs -f deployment/techwave-blue -n techwave
```

## 🔵🟢 Blue-Green Deployment

La estrategia mantiene dos despliegues: una versión estable (Blue) y una candidata (Green). El Service activo selecciona qué conjunto de Pods recibe tráfico.

1. Desplegar la versión candidata en el entorno inactivo.
2. Esperar a que los Pods estén listos y ejecutar validaciones / smoke tests.
3. Cambiar el selector del Service para dirigir el tráfico a la candidata.
4. Si se detectan problemas, volver a seleccionar la versión estable.

Ejemplo de cambio de selector, acorde con las etiquetas del manifiesto documentado:

```bash
# Cambiar tráfico a Green
kubectl patch svc techwave-active -n techwave \\
  -p '{"spec":{"selector":{"app":"techwave","version":"green"}}}'

# Verificar endpoints
kubectl get endpoints -n techwave

# Rollback a Blue
kubectl patch svc techwave-active -n techwave \\
  -p '{"spec":{"selector":{"app":"techwave","version":"blue"}}}'
```

Beneficios esperados: reducir la interrupción durante el cambio, validar antes de exponer la nueva versión, simplificar el rollback y reducir el riesgo operativo. El resultado depende de la compatibilidad de la aplicación, la configuración de los Services y el estado de los Pods.

## 🔄 CI/CD

GitHub Actions automatiza validaciones y tareas del ciclo de entrega. Las versiones previas del proyecto documentan workflows para:

| Workflow | Responsabilidades descritas |
|---|---|
| `.github/workflows/ci.yml` | Dependencias, validación, tests y construcción de imagen |
| `.github/workflows/k8s-validation.yml` | Validación de manifiestos Kubernetes |
| `.github/workflows/security.yml` | Comprobaciones de seguridad y dependencias |
| `.github/workflows/blue-green.yml` | Despliegue Blue-Green, cambio de tráfico y rollback |

El flujo objetivo incluye tests, construcción de imagen, escaneo con Trivy, publicación en GHCR, despliegue, smoke tests y rollback ante fallos. La disponibilidad de cada etapa depende de los workflows, secretos y permisos configurados actualmente en el repositorio. Consulta `.github/workflows/` para conocer la implementación efectiva.

## 📈 Observabilidad

La plataforma contempla observabilidad de métricas, logs y trazas:

- **Prometheus:** scraping de `/metrics`, métricas de aplicación y del clúster.
- **Grafana:** dashboards de salud, Kubernetes y aplicación.
- **Loki y Promtail:** centralización y envío de logs.
- **OpenTelemetry:** instrumentación y trazas distribuidas como evolución prevista.
- **Alertmanager:** gestión de alertas.
- **Node Exporter y cAdvisor:** métricas de nodo y contenedores.
- **ServiceMonitor:** descubrimiento de endpoints cuando se utiliza Prometheus Operator.

Las métricas consideradas incluyen CPU, memoria, Pods, Deployments, estado de servicios, disponibilidad, número de solicitudes y latencia. El repositorio documenta distintos niveles de implementación; consulta el directorio `monitoring/` y los manifiestos antes de asumir que cada componente está desplegado.

## 🔐 Seguridad

Las medidas de hardening documentadas incluyen:

- Ejecutar la aplicación con usuario no root.
- Deshabilitar la escalada de privilegios.
- Usar sistema de archivos raíz de solo lectura cuando la aplicación lo permita.
- Eliminar Linux capabilities no necesarias.
- Definir límites y solicitudes de recursos.
- Aplicar escaneo de imágenes y dependencias con Trivy en CI.
- No guardar credenciales reales en el repositorio; utilizar placeholders y mecanismos de secretos adecuados.
- Aplicar RBAC y el principio de mínimo privilegio donde corresponda.

Ejemplo de `securityContext` de referencia (ajustar al manifiesto y a las necesidades de escritura de la aplicación):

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

Para producción se recomienda integrar un gestor de secretos como AWS Secrets Manager, HashiCorp Vault, External Secrets Operator o Azure Key Vault, además de revisar RBAC, auditoría, políticas de red y gestión de certificados.

## 🏗️ Terraform e infraestructura AWS

El directorio `terraform/` contiene o está destinado a contener la infraestructura como código para la arquitectura AWS. Las áreas documentadas incluyen networking (VPC y subnets), ECR, EKS, IAM, seguridad, monitorización y Route 53. Comprueba los módulos existentes y los valores requeridos antes de inicializar o aplicar.

Comandos de validación y planificación:

```bash
cd terraform
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

`terraform apply` y `terraform destroy` modifican o eliminan recursos de nube y pueden generar costes. Ejecútalos solo tras revisar el plan, la cuenta, la región, el backend de estado y las variables:

```bash
terraform apply
# terraform destroy  # Elimina infraestructura; requiere revisión explícita
```

La infraestructura objetivo puede incluir EKS, ECR, IAM, VPC, Security Groups y DNS. La estructura IaC se describe como base evolutiva; no se debe asumir que todos los módulos están completos o listos para producción.
# 🔧 Troubleshooting

Esta sección recopila los problemas más habituales encontrados durante el despliegue y operación de la plataforma.

---

## Kubernetes no responde

### Síntoma

```bash
kubectl get nodes
```

Devuelve:

```text
The connection to the server was refused
```

### Diagnóstico

Verificar estado del clúster:

```bash
kubectl cluster-info
```

### Solución

Reiniciar Kubernetes en Docker Desktop:

```text
Docker Desktop
→ Settings
→ Kubernetes
→ Reset Kubernetes Cluster
```

---

## Pods en estado ImagePullBackOff

### Síntoma

```bash
kubectl get pods -n techwave
```

Salida:

```text
ImagePullBackOff
```

### Diagnóstico

```bash
kubectl describe pod <pod-name> -n techwave
```

### Solución

Verificar acceso a GHCR:

```bash
docker pull ghcr.io/fmartinezaltolaguirre/techwave-app:latest
```

Comprobar que la imagen existe y es accesible.

---

## Pods en estado CrashLoopBackOff

### Diagnóstico

```bash
kubectl logs <pod-name> -n techwave
```

```bash
kubectl describe pod <pod-name> -n techwave
```

### Posibles causas

- Configuración incorrecta.
- Variables de entorno ausentes.
- Error de aplicación.
- Problemas de permisos.

---

## Readiness Probe Fallida

### Diagnóstico

```bash
kubectl describe pod <pod-name> -n techwave
```

### Comprobación

```bash
kubectl exec -it <pod-name> -n techwave -- curl localhost:3000/health
```

### Solución

Verificar que el endpoint:

```text
/health
```

responde correctamente.

---

## El Service no cambia a Green

### Diagnóstico

```bash
kubectl describe svc techwave-active -n techwave
```

### Verificación

```bash
kubectl get endpoints -n techwave
```

### Solución

Actualizar manualmente el selector:

```bash
kubectl patch svc techwave-active \
-n techwave \
-p '{"spec":{"selector":{"app":"techwave","version":"green"}}}'
```

---

## Rollback de Emergencia

Volver a la versión estable:

```bash
kubectl patch svc techwave-active \
-n techwave \
-p '{"spec":{"selector":{"app":"techwave","version":"blue"}}}'
```

Validar:

```bash
kubectl get endpoints -n techwave
```

---

## ✅ Estado del proyecto

El proyecto ha documentado varias etapas y distintos niveles de madurez. La siguiente tabla resume el estado descrito en las versiones anteriores sin presentar como desplegados los componentes que allí figuraban como diseño o roadmap:

| Componente | Estado documentado |
|---|---|
| Aplicación Node.js / Express | Implementada |
| Docker | Implementado |
| Manifiestos Kubernetes | Implementados |
| Blue-Green y rollback | Implementados / demostrables |
| Endpoints `/health`, `/version` y `/metrics` | Implementados en la aplicación documentada |
| GitHub Actions | Base de CI/CD documentada; verificar workflows actuales |
| Validación de Kubernetes y escaneo de seguridad | Documentados en workflows anteriores; verificar estado actual |
| Prometheus | Endpoint e integración base documentados |
| Grafana, Loki, Promtail y OpenTelemetry | Disponibilidad variable; parte figura como diseñado o roadmap |
| Terraform para AWS EKS | Base de infraestructura en evolución |
| Preparación enterprise-ready | Requiere hardening, validación y operación adicionales |

Las etiquetas de estado describen documentación histórica, no sustituyen una comprobación del clúster, pipelines o infraestructura activa.

## 📊 Resultados y aprendizajes

### Resultados obtenidos

- Automatizar partes del proceso CI/CD mediante GitHub Actions.
- Desplegar una aplicación containerizada sobre Kubernetes.
- Implementar y demostrar una estrategia Blue-Green.
- Incorporar monitorización basada en Prometheus.
- Aplicar hardening básico de contenedores.
- Integrar validaciones automáticas de Kubernetes.
- Preparar una arquitectura reutilizable con Terraform y AWS EKS.
- Disponer de una ruta de rollback ante incidencias.

### Aprendizajes obtenidos

El desarrollo permitió consolidar conocimientos sobre Docker, Kubernetes, GitHub Actions, Terraform, observabilidad, seguridad Cloud Native, despliegues Blue-Green, troubleshooting de Kubernetes y automatización CI/CD. El aprendizaje principal es que una plataforma DevOps no consiste únicamente en desplegar aplicaciones: también debe facilitar automatización, observabilidad, seguridad y capacidad de recuperación.

## ⚖️ Decisiones técnicas

- **Kubernetes:** ofrece orquestación, despliegues declarativos, resiliencia y escalabilidad.
- **Blue-Green:** permite validar una versión antes de cambiar el tráfico y facilita el rollback mediante Services y Selectors.
- **GitHub Actions:** integra la automatización directamente con el repositorio y sus eventos.
- **Terraform:** permite versionar y reproducir la infraestructura como código.
- **Prometheus:** proporciona un modelo de scraping de métricas adecuado para cargas Cloud Native.

En las decisiones arquitectónicas documentadas se prefirió Blue-Green frente a Rolling Update cuando el requisito era un cambio rápido y reversible; Prometheus junto a Grafana frente a depender únicamente de logs; y Terraform frente a configuración manual para disponer de infraestructura versionable.

## ⚠️ Limitaciones y evolución futura

Áreas identificadas en las versiones previas como limitaciones o siguientes pasos:

- GitOps mediante ArgoCD.
- Gestión avanzada de secretos y certificados automáticos con cert-manager.
- Escalado automático mediante HPA.
- Canary Deployment y validación progresiva.
- Multi-región y Disaster Recovery avanzado.
- Pruebas de carga automatizadas y prácticas SRE con SLI/SLO.
- Dashboards Grafana, agregación de logs con Loki y alertas con Alertmanager.
- Observabilidad distribuida avanzada con OpenTelemetry.
- DevSecOps avanzado, FinOps y análisis de costes.
- Kubernetes multi-clúster e inteligencia operacional basada en métricas y eventos.
- Evolución de la infraestructura Terraform hacia entornos de producción reproducibles.

## 🎤 Demostración y defensa del proyecto

La demostración puede realizarse en Kubernetes local (por ejemplo, Docker Desktop), reproduciendo el comportamiento previsto para la arquitectura objetivo de AWS EKS. Los aspectos demostrables incluyen:

- Despliegue de la aplicación sobre Kubernetes.
- Cambio Blue-Green del tráfico mediante Services y Selectors.
- Comprobación de endpoints y salud de la aplicación.
- Rollback a la versión estable.
- Hardening básico de contenedores.
- Integración de CI/CD con GitHub Actions.
- Infraestructura como Código con Terraform.

## ✅ Pruebas

Ejecutar pruebas locales:

```bash
cd app
npm ci
npm test
```

Las pruebas documentadas cubren la ruta principal, el health check, la versión, códigos de estado y formato de respuestas. Para probar endpoints desde un clúster, utiliza el Service o un port-forward configurado:

```bash
curl http://localhost:3000/health
curl http://localhost:3000/version
curl http://localhost:3000/metrics
```

## 📈 Indicadores objetivo (KPIs)

Los siguientes valores fueron propuestos como objetivos del proyecto, no como garantías de SLA medidas en producción:

| KPI | Objetivo histórico | Situación documentada |
|---|---:|---|
| Disponibilidad | > 99,5 % | En progreso |
| MTTR | < 15 min | En progreso |
| Tiempo de despliegue | < 10 min | En progreso |
| Automatización CI/CD | > 95 % | Marcado como logrado en una versión previa |
| Cobertura de observabilidad | 100 % | En progreso |
| Vulnerabilidades críticas | 0 | Objetivo de seguridad; verificar escaneos actuales |

## 🆘 Troubleshooting

### Un Pod no inicia

```bash
kubectl describe pod POD_NAME -n techwave
kubectl logs POD_NAME -n techwave
kubectl get events -n techwave --sort-by='.lastTimestamp'
```

### Falla el health check

```bash
kubectl port-forward pod/POD_NAME -n techwave 3000:3000
curl http://localhost:3000/health
```

Revisa también el puerto de contenedor y las rutas configuradas en las probes.

### No se recopilan métricas

```bash
curl http://localhost:3000/metrics
kubectl get servicemonitor -A
kubectl get endpoints -n techwave
```

Verifica que Prometheus esté instalado, que pueda alcanzar el endpoint y que las etiquetas/seletores coincidan con el ServiceMonitor y el Service.

### Revisar o revertir un rollout

```bash
kubectl rollout status deployment/techwave-blue -n techwave
kubectl rollout history deployment/techwave-blue -n techwave
kubectl rollout undo deployment/techwave-blue -n techwave
```

## 📚 Documentación adicional

- [Terraform README](./terraform/README.md), si está disponible en la rama: detalles de IaC.
- [Monitoring README](./monitoring/README): stack de observabilidad, si está disponible.
- [Documentación de Kubernetes](https://kubernetes.io/es/docs/)
- [Documentación de Docker](https://docs.docker.com/)
- [GitHub Actions](https://docs.github.com/actions)
- [Prometheus](https://prometheus.io/docs/)
- [Terraform](https://developer.hashicorp.com/terraform/docs)

## 👨‍💻 Autor y contacto

**Fernando Martínez Altolaguirre**  
Proyecto Final del programa DevOps de Tokio School.

- GitHub: [@fmartinezaltolaguirre](https://github.com/fmartinezaltolaguirre)
- Repositorio: [pf-devops-kubernetes](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes)

## 📄 Licencia

El proyecto se distribuye bajo licencia MIT. Consulta el archivo [`LICENSE`](./LICENSE) para los términos completos.

## 🙏 Agradecimientos

Proyecto desarrollado con fines académicos y formativos, combinando prácticas DevOps, tecnologías Cloud Native, despliegues seguros y observabilidad. Agradecimientos a las comunidades de Docker, Kubernetes, Terraform, GitHub, Prometheus y al ecosistema Open Source.
