# 🚀 TechWave DevOps Platform

[![Build Status](https://img.shields.io/github/actions/workflow/status/fmartinezaltolaguirre/pf-devops-kubernetes/ci.yml?branch=main)](https://github.com/fmartinezaltolaguirre/pf-devops-kubernetes/actions)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Ready-blue)
![Terraform](https://img.shields.io/badge/Terraform-IaC-purple)
![License](https://img.shields.io/badge/License-MIT-green)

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

# ✅ Estado Actual del Proyecto

| Componente | Estado |
|------------|---------|
| Aplicación Node.js | ✅ Operativo |
| Docker | ✅ Operativo |
| Kubernetes | ✅ Operativo |
| Blue-Green Deployment | ✅ Operativo |
| Rollback | ✅ Operativo |
| GitHub Actions | ✅ Operativo |
| Validación Kubernetes | ✅ Operativo |
| Escaneo de Seguridad | ✅ Operativo |
| Prometheus | ✅ Operativo |
| Grafana | ✅ Disponible |
| Loki | ✅ Disponible |
| OpenTelemetry | ✅ Disponible |
| Terraform AWS | ✅ Disponible |

---

# 📑 Tabla de Contenidos

- [Resumen Ejecutivo](#-resumen-ejecutivo)
- [Estado Actual del Proyecto](#-estado-actual-del-proyecto)
- [Objetivos del Proyecto](#-objetivos-del-proyecto)
- [Arquitectura de la Solución](#️-arquitectura-de-la-solución)
- [Tecnologías Utilizadas](#️-tecnologías-utilizadas)
- [Entornos](#-entornos)
- [Instalación y Puesta en Marcha](#️-instalación-y-puesta-en-marcha)
- [Kubernetes](#-kubernetes)
- [Estrategia Blue-Green](#-estrategia-blue-green)
- [Demostración Blue-Green](#-demostración-blue-green)
- [Observabilidad](#-observabilidad)
- [Seguridad](#-seguridad)
- [CI/CD](#-cicd)
- [Decisiones Técnicas](#️-decisiones-técnicas)
- [Limitaciones Actuales](#️-limitaciones-actuales)
- [Resultados Obtenidos](#-resultados-obtenidos)
- [Aprendizajes Obtenidos](#-aprendizajes-obtenidos)
- [Evolución Futura](#-evolución-futura)
- [Defensa del Proyecto](#-defensa-del-proyecto)
- [Autor](#-autor)
- [Licencia](#-licencia)

---
# 📊 Resultados Obtenidos

Durante el proyecto se consiguió:

- Automatizar CI/CD mediante GitHub Actions.
- Desplegar una aplicación containerizada sobre Kubernetes.
- Implementar una estrategia Blue-Green funcional.
- Incorporar monitorización basada en Prometheus.
- Aplicar hardening básico de contenedores.
- Integrar validaciones automáticas de Kubernetes.
- Preparar una arquitectura reutilizable basada en Terraform y AWS EKS.
- Disponer de capacidad de rollback inmediato ante incidencias.

---

# 🎓 Aprendizajes Obtenidos

Durante el desarrollo del proyecto se consolidaron conocimientos sobre:

- Docker.
- Kubernetes.
- GitHub Actions.
- Terraform.
- Observabilidad.
- Seguridad Cloud Native.
- Despliegues Blue-Green.
- Troubleshooting Kubernetes.
- Automatización CI/CD.

El aprendizaje principal ha sido comprender que una plataforma DevOps moderna no consiste únicamente en desplegar aplicaciones, sino en garantizar automatización, observabilidad, seguridad y capacidad de recuperación ante fallos.

---

# 🚀 Evolución Futura

- GitOps con ArgoCD.
- Service Mesh con Istio.
- Observabilidad avanzada con OpenTelemetry.
- FinOps y análisis de costes.
- DevSecOps avanzado.
- Kubernetes multi-clúster.
- Inteligencia operacional basada en métricas y eventos.

---

# 🎤 Defensa del Proyecto

Aspectos demostrados durante la presentación:

- Despliegue sobre Kubernetes.
- Estrategia Blue-Green.
- Cambio dinámico de tráfico mediante Services y Selectors.
- Validación mediante Endpoints.
- Rollback inmediato.
- Hardening de contenedores.
- Integración CI/CD mediante GitHub Actions.
- Infraestructura como Código mediante Terraform.

La demostración se realiza sobre Kubernetes local en Docker Desktop reproduciendo el mismo comportamiento definido para la arquitectura objetivo basada en AWS EKS.

---

# 👨‍💻 Autor

**Fernando Martínez Altolaguirre**

Proyecto Final de Máster DevOps y Cloud Computing.

---

# 📄 Licencia

Este proyecto se distribuye bajo licencia MIT.
