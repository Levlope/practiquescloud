# Pràctica Pt1.5 — Infraestructura AWS amb Terraform

Desplegament d'una arquitectura de xarxa i còmput a AWS mitjançant Infrastructure as Code (IaC) amb Terraform, incloent-hi VPC, subxarxes públiques i privades creades dinàmicament, Internet Gateway, taula de rutes, Security Group, instàncies EC2, bucket S3 condicional i outputs.

## Estructura del projecte

- `provider.tf`: configuració del proveïdor `aws` utilitzant `var.region`.
- `variables.tf`: definició de les 9 variables d'entrada (`region`, `project_name`, `instance_count`, `subnet_count`, `instance_type`, `instance_ami`, `create_s3_bucket`, `vpc_cidr` i `my_ip`).
- `main.tf`: definició dels recursos de xarxa, seguretat, instàncies EC2 i bucket S3 condicional.
- `outputs.tf`: sortides amb els IDs, IPs públiques i IPs privades de les instàncies EC2 i el nom del bucket S3 (si s'ha creat).
- `README.md`: explicació de l'exercici i guia pas a pas d'execució.
- `assets/`: carpeta per a captures de pantalla, diagrames o evidències del desplegament (`captura1` i `captura2`).

## Arquitectura desplegada

- **Xarxa i subxarxes**: una VPC amb el rang definit a `vpc_cidr` (`10.0.0.0/16` per defecte) i `subnet_count` subxarxes públiques i `subnet_count` subxarxes privades generades dinàmicament amb `count` i `cidrsubnet` sense solapament.
- **Connectivitat pública**: Internet Gateway associat a la VPC, taula de rutes pública amb ruta `0.0.0.0/0` cap a l'IGW i associació a les subxarxes públiques.
- **Seguretat (`Security Group`)**: permet tràfic HTTP (port `80`) des de `0.0.0.0/0`, SSH (port `22`) des de `var.my_ip`, ICMP intern des de `var.vpc_cidr` i tot el tràfic de sortida (`-1`) cap a `0.0.0.0/0`.
- **Instàncies EC2**: instàncies públiques (amb IP pública) i privades (sense IP pública) creades dinàmicament amb `count` segons `subnet_count` i `instance_count`.
- **Bucket S3 condicional**: es crea únicament quan `create_s3_bucket = true`, utilitzant `var.project_name` en minúscules.

## Instruccions pas a pas

1. **Carregar les credencials d'AWS** a la terminal local (en cas d'utilitzar AWS Academy Learner Lab, exportar `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY` i `AWS_SESSION_TOKEN` de la sessió activa).

2. **Inicialitzar Terraform** dins de la carpeta `pt1-5`:
   ```bash
   terraform init

### Bucket S3
![Bucket S3](./assets/captura1.jpg)

### Instàncies EC2
![Instàncies EC2](./assets/captura2.jpg)