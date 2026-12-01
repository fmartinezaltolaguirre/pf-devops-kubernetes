# Infraestructura como Código con Terraform

## Estado actual

El directorio `terraform/` contiene una estructura modular de Terraform orientada a AWS y preparada como base para una plataforma basada en EKS.

Actualmente **no debe considerarse una infraestructura desplegable o validada de extremo a extremo**. Solo la composición raíz y algunos recursos están definidos; varios módulos son marcadores de posición y existen referencias que impiden tratar el proyecto como producción real.

### Implementado parcialmente

- Provider AWS con región configurable y etiquetas por defecto.
- Versión mínima de Terraform y restricción del proveedor AWS.
- Backend local.
- VPC y cuatro subredes: dos públicas y dos privadas.
- Repositorio ECR `techwave-app` con inmutabilidad de tags y escaneo al hacer push.
- Variables y outputs de composición.
- Archivo de variables para el entorno `dev`.

### Pendiente o incompleto

- El módulo EKS contiene un cluster con `role_arn = "REPLACE_ROLE_ARN"` y `subnet_ids = []`.
- El módulo IAM no define roles o políticas.
- Los módulos security, monitoring y route53 no despliegan recursos reales.
- Networking crea subredes, pero no Internet Gateway, tablas de rutas, NAT Gateway ni asociaciones documentadas.
- No existen directorios ni archivos `terraform.tfvars` de `pre` o `prod`; solo existe `environments/dev`.
- `kms_key_arn`, `hosted_zone_id` y algunos valores de salida son marcadores de posición.
- No se aporta evidencia de un `terraform apply` validado contra AWS.

## Estructura real

```text
terraform/
├── README.md
├── backend.tf
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── environments/
│   └── dev/
│       └── terraform.tfvars
└── modules/
    ├── networking/
    ├── ecr/
    ├── eks/
    ├── iam/
    ├── security/
    ├── monitoring/
    └── route53/
```

También pueden existir directorios o archivos auxiliares dentro de `modules/`. Se debe considerar la implementación real de cada módulo, no sus nombres o comentarios, como fuente de verdad.

## Archivos raíz

### `versions.tf`

Requiere Terraform `>= 1.8` y el proveedor AWS de HashiCorp con restricción `~> 5.0`.

### `provider.tf`

Configura la región mediante `var.aws_region`, cuyo valor predeterminado es `eu-west-1`, y aplica etiquetas comunes:

- `Project = var.project_name`
- `Environment = var.environment`
- `ManagedBy = "Terraform"`

El nombre de proyecto predeterminado es `techwave`.

### `backend.tf`

El estado utiliza el backend local:

```hcl
terraform {
  backend "local" {}
}
```

No hay configuración de S3 ni DynamoDB. Para trabajo en equipo o producción sería necesario configurar un backend remoto con bloqueo y control de acceso.

### `variables.tf`

Las variables globales son:

- `project_name`
- `environment`
- `aws_region`
- `vpc_cidr`
- `public_subnet_a_cidr`
- `public_subnet_b_cidr`
- `private_subnet_a_cidr`
- `private_subnet_b_cidr`
- `availability_zone_a`
- `availability_zone_b`

`environment`, las CIDR y las zonas de disponibilidad no tienen valores predeterminados y deben proporcionarse.

### `main.tf`

Invoca los módulos:

- `networking`
- `ecr`
- `eks`
- `iam`
- `security`
- `monitoring`
- `route53`

Solo se pasan variables al módulo `networking`. Los demás módulos no reciben actualmente variables ni referencias reales a los recursos creados por otros módulos.

### `outputs.tf`

Expone:

- ID de la VPC.
- URL del repositorio ECR.
- Nombre y endpoint del cluster EKS.
- ARN KMS de marcador de posición.
- ID de zona Route 53 de marcador de posición.

Los nombres del EKS y de los repositorios son configuraciones previstas en los módulos, no evidencias de recursos ya creados.

## Entorno `dev`

El archivo `terraform/environments/dev/terraform.tfvars` define:

```hcl
environment = "dev"
aws_region  = "eu-west-1"

vpc_cidr = "10.0.0.0/16"

public_subnet_a_cidr  = "10.0.1.0/24"
public_subnet_b_cidr  = "10.0.2.0/24"
private_subnet_a_cidr = "10.0.10.0/24"
private_subnet_b_cidr = "10.0.20.0/24"

availability_zone_a = "eu-west-1a"
availability_zone_b = "eu-west-1b"
```

Solo existe este conjunto de valores. No se debe afirmar que existan entornos separados `pre` o `prod`.

## Módulos

### Networking

Crea:

- Una VPC con el bloque CIDR recibido.
- Dos subredes públicas en las zonas `a` y `b`.
- Dos subredes privadas en las mismas zonas.
- Salidas con los IDs de VPC y subredes.

No crea todavía Internet Gateway, NAT Gateway, tablas de rutas ni reglas de routing. Por ello no ofrece por sí solo una red pública/privada funcional completa.

### ECR

Crea el repositorio `techwave-app` con:

- Mutabilidad de tags inmuta (`IMMUTABLE`).
- Escaneo de imágenes al hacer push.
- Salidas para nombre, URL y ARN del repositorio.

### EKS

Contiene un recurso `aws_eks_cluster` de ejemplo o esqueleto:

- Nombre fijo: `eks-techwave`.
- ARN de rol reemplazable: `REPLACE_ROLE_ARN`.
- Lista de subredes vacía.

El módulo no está listo para aplicar sin completar primero el IAM, las subredes y la conexión con el módulo networking.

### IAM

El módulo no contiene recursos IAM reales, solo comentarios y la definición de sus archivos base.

### Security

El módulo no crea actualmente KMS, Secrets Manager ni otros recursos. Su output `kms_key_arn` devuelve un texto de marcador de posición.

### Monitoring

El módulo no crea Prometheus, Grafana, CloudWatch ni recursos de AWS. Su output describe una evolución futura mediante texto.

### Route 53

El módulo no crea zonas ni registros DNS. Su output devuelve `future-route53-zone` como marcador de posición.

## Uso previsto

Desde la raíz de `terraform/`:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var-file="environments/dev/terraform.tfvars"
```

Para revisar cambios antes de aplicarlos:

```bash
terraform apply -var-file="environments/dev/terraform.tfvars"
```

`terraform apply` puede crear recursos facturables o modificar infraestructura. Antes de ejecutarlo, deben completarse al menos el módulo EKS, los roles IAM, las subredes disponibles y los módulos dependientes.

Los comandos `terraform destroy` y `terraform apply` requieren credenciales AWS válidas y una revisión previa del plan.

## Próximos pasos necesarios

Antes de considerar el despliegue funcional se requiere:

1. Completar IAM y proporcionar un rol válido al cluster EKS.
2. Conectar EKS con las subredes del módulo networking.
3. Añadir Internet Gateway, rutas, NAT Gateway y asociaciones si las subredes públicas y privadas se van a usar como tal.
4. Añadir node groups o Fargate profiles si se pretende ejecutar cargas de trabajo.
5. Implementar security, monitoring y Route 53 o retirar los módulos/placeholders que no aporten recursos reales.
6. Sustituir los outputs de marcador de posición por valores reales.
7. Crear configuraciones separadas solo para los entornos que existan realmente.
8. Migrar el estado a un backend remoto seguro para trabajo colaborativo.
9. Integrar `terraform fmt`, `terraform validate` y validaciones de seguridad en CI.
10. Ejecutar un plan completo y documentar las limitaciones o costes del despliegue.

## Conclusión

`terraform/` constituye una estructura académica inicial y modular para AWS, con una VPC básica y un repositorio ECR reales en HCL. La definición de EKS todavía contiene placeholders y los módulos IAM, security, monitoring y Route 53 no están implementados.

Por tanto, la carpeta representa una **base en evolución**, no una infraestructura AWS/EKS completa ni un despliegue comprobado en producción.
