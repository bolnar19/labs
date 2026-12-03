# ☁️ Equivalencias AWS ↔ Azure ↔ GCP

## Redes

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Red Virtual | VPC | Virtual Network (VNet) | VPC Network |
| Subred | Subnet | Subnet | Subnet |
| Firewall | Security Group / NACL | Network Security Group (NSG) | Firewall Rules |
| Balanceador de carga | Elastic Load Balancer (ELB) | Load Balancer | Cloud Load Balancing |
| DNS | Route 53 | Azure DNS | Cloud DNS |
| NAT Gateway | NAT Gateway | NAT Gateway | Cloud NAT |

---

## Máquinas Virtuales

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Máquina Virtual | EC2 | Virtual Machine | Compute Engine |
| Spot Instances | EC2 Spot | Azure Spot VM | Spot VM |
| Auto Scaling | EC2 Auto Scaling | Virtual Machine Scale Sets (VMSS) | Managed Instance Groups |
| Servidor Dedicado | Dedicated Host | Azure Dedicated Host | Sole-Tenant Nodes |
| Imágenes | AMI | Azure Image | Machine Images |

---

## Contenedores y Kubernetes

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Kubernetes Gestionado | EKS | AKS | GKE |
| Registro de Imágenes | ECR | Azure Container Registry (ACR) | Artifact Registry / Container Registry |
| Contenedores Serverless | ECS Fargate | Azure Container Apps | Cloud Run |
| Orquestador de Contenedores | ECS | AKS | GKE |
| Construcción de Imágenes | CodeBuild | Azure Container Registry Tasks | Cloud Build |

---

## Serverless

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Funciones | Lambda | Azure Functions | Cloud Functions |
| Workflows | Step Functions | Logic Apps | Workflows |
| API Gateway | API Gateway | API Management | API Gateway |

---

## Almacenamiento

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Almacenamiento de Objetos | S3 | Blob Storage | Cloud Storage |
| Compartición de Archivos | EFS | Azure Files | Filestore |
| Block Storage | EBS | Managed Disk | Persistent Disk |
| Data Lake | S3 + Lake Formation | Data Lake Storage Gen2 | Cloud Storage + Dataplex |
| Backup | AWS Backup | Azure Backup | Backup and DR |

---

## Bases de Datos

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Base de Datos Relacional | RDS | Azure SQL Database | Cloud SQL |
| PostgreSQL Gestionado | RDS PostgreSQL | Azure Database for PostgreSQL | Cloud SQL PostgreSQL |
| MySQL Gestionado | RDS MySQL | Azure Database for MySQL | Cloud SQL MySQL |
| NoSQL | DynamoDB | Cosmos DB | Firestore / Bigtable |
| Data Warehouse | Redshift | Synapse Analytics | BigQuery |

---

## Seguridad

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Gestión de Secretos | Secrets Manager | Key Vault | Secret Manager |
| Gestión de Claves | KMS | Azure Key Vault | Cloud KMS |
| Gestión de Identidades | IAM | Microsoft Entra ID (Azure AD) | Cloud IAM |
| Certificados | ACM | Key Vault Certificates | Certificate Manager |

---

## Observabilidad

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Logs | CloudWatch Logs | Azure Monitor Logs | Cloud Logging |
| Métricas | CloudWatch Metrics | Azure Monitor Metrics | Cloud Monitoring |
| Trazabilidad | X-Ray | Application Insights | Cloud Trace |
| Auditoría | CloudTrail | Activity Log | Cloud Audit Logs |

---

## DevOps e Infraestructura

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| CI/CD | CodePipeline | Azure DevOps Pipelines | Cloud Build |
| Repositorio Git | CodeCommit | Azure Repos | Cloud Source Repositories |
| Infraestructura como Código | CloudFormation | ARM / Bicep | Deployment Manager |
| IaC Multicloud | Terraform | Terraform | Terraform |

---

## Costos y Gobierno

| Funcionalidad | AWS | Azure | GCP |
|---------------|------|--------|------|
| Gestión de Costos | Cost Explorer | Cost Management | Billing Reports |
| Recomendaciones | Compute Optimizer | Azure Advisor | Recommender |
| Presupuestos | AWS Budgets | Azure Budgets | Budgets & Alerts |
| Gobernanza | Organizations | Management Groups | Resource Manager Folders |

---

## Equivalencias Terraform Más Comunes

| Azure | AWS |
|---------|---------|
| azurerm_resource_group | No existe equivalente directo |
| azurerm_virtual_network | aws_vpc |
| azurerm_subnet | aws_subnet |
| azurerm_network_security_group | aws_security_group |
| azurerm_public_ip | aws_eip |
| azurerm_lb | aws_lb |
| azurerm_linux_virtual_machine | aws_instance |
| azurerm_storage_account | aws_s3_bucket* |
| azurerm_storage_container | aws_s3_bucket / prefijo |
| azurerm_key_vault | aws_secretsmanager_secret |
| azurerm_user_assigned_identity | aws_iam_role |
| azurerm_kubernetes_cluster | aws_eks_cluster |
| azurerm_container_registry | aws_ecr_repository |
| azurerm_postgresql_flexible_server | aws_db_instance |
| azurerm_cosmosdb_account | aws_dynamodb_table |

> *`azurerm_storage_account` no tiene un equivalente exacto en AWS. Dependiendo del uso puede corresponder a S3, EFS, DynamoDB o SQS.
