# 🚀 TechWave DevOps Platform

[![CI](https://img.shields.io/github/actions/workflow/status/fmartinezaltolaguirre/pf-devops-kubernetes/ci.yml?branch=main)](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Ready-blue)](https://kubernetes.io/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-purple)](https://www.terraform.io/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

# 📋 Resumen Ejecutivo

TechWave DevOps Platform es el Proyecto Final del Máster DevOps y Cloud Computing, desarrollado con el objetivo de demostrar la implantación de una plataforma moderna basada en principios DevOps y tecnologías Cloud Native.

La solución aborda uno de los principales retos de los entornos productivos actuales: desplegar nuevas versiones de una aplicación minimizando el riesgo operativo, garantizando la continuidad del servicio y permitiendo una recuperación inmediata ante fallos.

La plataforma integra:

- Docker para contenerización.
- Kubernetes para orquestación.
- GitHub Actions para CI/CD.
- Terraform para Infraestructura como Código (IaC).
- GitHub Container Registry (GHCR) como repositorio de imágenes.
- Estrategia Blue-Green Deployment para despliegues seguros.
- Prometheus, Grafana, Loki y OpenTelemetry para observabilidad.
- Buenas prácticas de seguridad y hardening de contenedores.

El resultado es una arquitectura reproducible, automatizada y preparada para evolucionar hacia entornos empresariales de producción.

---
# 📑 Tabla de Contenidos

- [📋 Resumen Ejecutivo](#-resumen-ejecutivo)
- [🎯 Objetivos del Proyecto](#-objetivos-del-proyecto)
- [🏗️ Arquitectura de la Solución](#️-arquitectura-de-la-solución)
- [⚙️ Tecnologías Utilizadas](#️-tecnologías-utilizadas)
- [🌍 Entornos](#-entornos)
- [🛠️ Instalación y Puesta en Marcha](#️-instalación-y-puesta-en-marcha)
- [🚀 Kubernetes](#-kubernetes)
- [🔄 Estrategia Blue-Green](#-estrategia-blue-green)
- [🎬 Demostración Blue-Green](#-demostración-blue-green)
- [📈 Observabilidad](#-observabilidad)
- [🔐 Seguridad](#-seguridad)
- [🔄 CI/CD](#-cicd)
- [⚖️ Decisiones Técnicas](#️-decisiones-técnicas)
- [⚠️ Limitaciones Actuales](#️-limitaciones-actuales)
- [🎓 Aprendizajes Obtenidos](#-aprendizajes-obtenidos)
- [🚀 Evolución Futura](#-evolución-futura)
- [👨‍💻 Autor](#-autor)
- [📄 Licencia](#-licencia)
---
# 🛠️ Instalación y Puesta en Marcha

## Requisitos Previos

Para ejecutar la solución es necesario disponer de:

### Herramientas

- Git
- Docker Desktop
- Kubernetes
- kubectl
- Node.js 20+
- Docker Engine 29+
- GitHub Account

### Verificación

```bash
git --version
docker version
kubectl version --client
node --version
```

---

## Clonación del Repositorio

```bash
git clone https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes.git

cd pf-devops-kubernetes
```

---

## Construcción de la Aplicación

Acceder al directorio de la aplicación:

```bash
cd app
```

Instalar dependencias:

```bash
npm install
```

Ejecutar pruebas:

```bash
npm test
```

Arrancar la aplicación localmente:

```bash
npm start
```

La aplicación quedará disponible en:

```text
http://localhost:3000
```

---

## Construcción de la Imagen Docker

```bash
docker build -t techwave-app .
```

Verificar imagen:

```bash
docker images
```

Ejecutar contenedor:

```bash
docker run -d -p 3000:3000 techwave-app
```

Comprobar acceso:

```text
http://localhost:3000
```

---

## Configuración de Kubernetes

Verificar clúster:

```bash
kubectl cluster-info
```

Verificar nodos:

```bash
kubectl get nodes
```

---

## Creación del Namespace

```bash
kubectl apply -f app/k8s/namespace.yaml
```

Validar:

```bash
kubectl get namespaces
```

---

## Despliegue de Configuración

```bash
kubectl apply -f app/k8s/configmap.yaml
kubectl apply -f app/k8s/secret.yaml
```

---

## Despliegue Blue-Green

```bash
kubectl apply -f app/k8s/deployment-blue.yaml

kubectl apply -f app/k8s/deployment-green.yaml

kubectl apply -f app/k8s/service.yaml
```

---

## Verificación del Despliegue

Comprobar Deployments:

```bash
kubectl get deployments -n techwave
```

Comprobar Pods:

```bash
kubectl get pods -n techwave
```

Resultado esperado:

```text
techwave-blue     2/2 Ready
techwave-green    2/2 Ready
```

Comprobar Servicios:

```bash
kubectl get svc -n techwave
```

Comprobar Endpoints:

```bash
kubectl get endpoints -n techwave
```

---

## Acceso a la Aplicación

Port Forward del servicio activo:

```bash
kubectl port-forward svc/techwave-active \
-n techwave 8080:80
```

Acceso desde navegador:

```text
http://localhost:8080
```

---

## Desinstalación

Eliminar recursos desplegados:

```bash
kubectl delete namespace techwave
```

Comprobación:

```bash
kubectl get namespaces
```

El namespace `techwave` ya no deberá aparecer en la lista.
---

# 🎯 Objetivos del Proyecto

## Objetivo Principal

Diseñar e implementar una plataforma DevOps completa capaz de automatizar el ciclo de vida de una aplicación Cloud Native desde la construcción hasta su despliegue y monitorización.

## Objetivos Específicos

- Aplicar Infraestructura como Código mediante Terraform.
- Automatizar procesos CI/CD mediante GitHub Actions.
- Desplegar aplicaciones sobre Kubernetes.
- Implementar una estrategia Blue-Green Deployment.
- Incorporar monitorización y observabilidad.
- Aplicar controles básicos de seguridad.
- Reducir el riesgo de despliegue mediante rollback inmediato.
- Documentar la arquitectura y las decisiones técnicas adoptadas.

---

# 🏗️ Arquitectura de la Solución

```text
                    Developer
                        │
                        ▼
                 GitHub Repository
                        │
                        ▼
                 GitHub Actions
         ┌──────────────┼───────────────┐
         │              │               │
         ▼              ▼               ▼
     Unit Tests    Security Scan    Build Image
                                      │
                                      ▼
                                   GHCR
                                      │
                                      ▼
                           Kubernetes Cluster
                                      │
                      ┌───────────────┼───────────────┐
                      ▼                               ▼
                TechWave Blue                  TechWave Green
                      │                               │
                      └───────────────┬───────────────┘
                                      ▼
                              techwave-active
                                      │
                                      ▼
                                 End Users

                                      │
                                      ▼
                                 Prometheus
                                      │
                                      ▼
                                   Grafana
```

---

# ⚙️ Tecnologías Utilizadas

| Categoría | Tecnología |
|------------|------------|
| Lenguaje | Node.js |
| Contenerización | Docker |
| Orquestación | Kubernetes |
| CI/CD | GitHub Actions |
| Registro de Imágenes | GitHub Container Registry |
| Infraestructura como Código | Terraform |
| Cloud Objetivo | AWS |
| Monitorización |oki |
| Telemetría | OpenTelemetry |
| Alertas | Alertmanager |
| Control de Versiones | Git |

---

# 🌍 Entornos

## Entorno de Desarrollo y Demostración

- Docker Desktop
- Kubernetes Local
- GitHub Actions
- GitHub Container Registry

## Arquitectura Objetivo

La arquitectura objetivo del proyecto está diseñada para ejecutarse sobre AWS utilizando:

- Amazon EKS
- Amazon ECR
- IAM
- VPC
- Security Groups
- Route53
- Terraform

Esto permite evolucionar la solución desde un laboratorio local hacia un entorno empresarial gestionado.

---

# 🚀 Kubernetes

La solución se despliega sobre Kubernetes mediante recursos declarativos.

## Recursos Kubernetes

### Namespace

```yaml
Namespace: techwave
```

### Deployments

```text
techwave-blue
techwave-green
```

### Services

```text
techwave-blue
techwave-green
techwave-active
```

### Configuración

```text
ConfigMap
Secret
Ingress
```

---

# 🔄 Estrategia Blue-Green

La plataforma utiliza una estrategia Blue-Green Deployment para minimizar el riesgo asociado a la liberación de nuevas versiones.

## Componentes

| Componente | Función |
|------------|----------|
| techwave-blue | Versión estable |
| techwave-green | Nueva versión candidata |
| techwave-active | Punto único de acceso para usuarios |

## Funcionamiento

### Situación Inicial

```text
Usuarios
    │
    ▼
techwave-active
    │
    ▼
techwave-blue
```

### Cambio de Versión

```text
Usuarios
    │
    ▼
techwave-active
    │
    ▼
techwave-green
```

### Rollback

```text
Usuarios
    │
    ▼
techwave-active
    │
    ▼
techwave-blue
```

## Beneficios

- Despliegues sin interrupción.
- Rollback inmediato.
- Reducción del riesgo operativo.
- Validación previa antes de exponer la nueva versión.
- Recuperación rápida ante incidencias.

---

# 🎬 Demostración Blue-Green

## Estado Inicial

```bash
kubectl get deployments -n techwave
kubectl get pods -n techwave
kubectl get svc -n techwave
kubectl get endpoints -n techwave
```

## Cambio Blue → Green

```bash
kubectl patch svc techwave-active \
-n techwave \
-p '{"spec":{"selector":{"app":"techwave","version":"green"}}}'
```

## Validación

```bash
kubectl get endpoints -n techwave
```

## Rollback Green → Blue

```bash
kubectl patch svc techwave-active \
-n techwave \
-p '{"spec":{"selector":{"app":"techwave","version":"blue"}}}'
```

## Verificación

```bash
kubectl get endpoints -n techwave
```

---

# 📈 Observabilidad

La solución incorpora una arquitectura de observabilidad basada en estándares Cloud Native.

## Componentes

- Prometheus
- Grafana
- Loki
- Promtail
- Alertmanager
- OpenTelemetry
- Node Exporter
- cAdvisor

## Capacidades

### Métricas

- CPU
- Memoria
- Pods
- Deployments
- Estado de servicios
- Disponibilidad

### Logging

- Centralización de logs
- Correlación de eventos
- Análisis de incidencias

### Dashboards

- Salud de la plataforma
- Estado de Kubernetes
- Métricas de aplicación

### Alertas

- Recursos saturados
- Aplicaciones no disponibles
- Fallos de despliegue
- Eventos críticos

---

# 🔐 Seguridad

La solución incorpora medidas básicas de hardening alineadas con buenas prácticas Kubernetes.

## Hardening de Contenedores

```yaml
runAsNonRoot: true
runAsUser: 1001
allowPrivilegeEscalation: false
readOnlyRootFilesystem: true
capabilities:
  drop:
    - ALL
```

## Gestión de Secretos

Las credenciales y datos sensibles no se almacenan en el repositorio.

El proyecto incluye únicamente plantillas y placeholders.

En producción se recomienda:

- AWS Secrets Manager
- HashiCorp Vault
- External Secrets Operator
- Azure Key Vault

---

# 🔄 CI/CD

La plataforma incorpora automatización mediante GitHub Actions.

## Workflows

### Continuous Integration

```text
.github/workflows/ci.yml
```

Funciones:

- Instalación de dependencias.
- Validación de código.
- Ejecución de tests.
- Construcción de imágenes.

### Kubernetes Validation

```text
.github/workflows/k8s-validation.yml
```

Funciones:

- Validación de manifiestos Kubernetes.
- Verificación previa al despliegue.

### Security Scan

```text
.github/workflows/security.yml
```

Funciones:

- Validaciones de seguridad.
- Verificación de dependencias.

### Blue-Green Deployment

```text
.github/workflows/blue-green.yml
```

Funciones:

- Automatización del despliegue.
- Cambio de tráfico.
- Soporte para rollback.

---

# ⚖️ Decisiones Técnicas

## ¿Por qué Kubernetes?

Permite escalabilidad, resiliencia, despliegues declarativos y desacopla la aplicación de la infraestructura.

## ¿Por qué Blue-Green?

Permite rollback inmediato y elimina el riesgo de versiones parcialmente desplegadas.

## ¿Por qué GitHub Actions?

Ofrece integración nativa con GitHub y simplifica la automatización CI/CD.

## ¿Por qué Terraform?

Permite describir la infraestructura mediante código versionado, reutilizable y reproducible.

## ¿Por qué Prometheus?

Es el estándar de facto para monitorización en entornos Kubernetes.

---

# ⚠️ Limitaciones Actuales

La plataforma constituye una base técnica funcional y demostrable, aunque todavía existen áreas susceptibles de mejora:

- GitOps mediante ArgoCD.
- Gestión avanzada de secretos.
- Certificados automáticos mediante cert-manager.
- Escalado horizontal automático (HPA).
- Canary Deployment.
- Multi-región.
- Disaster Recovery avanzado.
- Pruebas de carga automatizadas.
- Estrategia SRE basada en SLI/SLO.

---

# 🎓 Aprendizajes Obtenidos

Durante el desarrollo del proyecto se han consolidado conocimientos sobre:

- Docker.
- Kubernetes.
- GitHub Actions.
- Terraform.
- Observabilidad.
- Seguridad Cloud Native.
- Despliegues Blue-Green.
- Troubleshooting Kubernetes.
- Automatización CI/CD.

El principal aprendizaje obtenido ha sido comprender que una plataforma DevOps moderna no consiste únicamente en desplegar aplicaciones, sino en garantizar automatización, observabilidad, seguridad y capacidad de recuperación ante fallos.

---

# 🚀 Evolución Futura

Las líneas de evolución previstas para la plataforma son:

- GitOps con ArgoCD.
- Service Mesh mediante Istio.
- Observabilidad avanzada con OpenTelemetry.
- FinOps y análisis de costes.
- DevSecOps avanzado.
- Kubernetes multi-clúster.
- Inteligencia operacional basada en métricas y eventos.

---

# 👨‍💻 Autor

**Fernando Martínez Altolaguirre**

Proyecto Final de Máster DevOps y Cloud Computing.

---

# 📄 Licencia

Este proyecto se distribuye bajo licencia MIT.
