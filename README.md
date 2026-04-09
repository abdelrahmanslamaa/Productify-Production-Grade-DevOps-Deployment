# Productify – Production-Grade DevOps Deployment

Source Code: [https://github.com/burakorkmez/productify.git](https://github.com/burakorkmez/productify.git)

---

## 📌 Project Overview

Productify is a full-stack cloud-native application deployed on **Azure Kubernetes Service (AKS)** using a complete DevOps pipeline and infrastructure-as-code approach.

This project demonstrates production-ready DevOps practices including:

* Infrastructure provisioning with Terraform
* CI/CD automation with Jenkins
* Docker containerization
* Helm-based Kubernetes deployments
* Azure Container Registry (ACR)
* Azure PostgreSQL with Azure AD authentication
* Managed Identity / Workload Identity
* Secure secret management with Azure Key Vault
* Ingress routing using AKS Web App Routing
* Monitoring with Prometheus & Grafana

---

## 🏗️ Architecture

![architecture.png](architecture.png)

### Deployment Flow

1. Developer pushes code to GitHub
2. Jenkins pipeline builds Docker images
3. Images are tagged using Git commit SHA
4. Images are pushed to Azure Container Registry (ACR)
5. Helm deploys the application to AKS
6. Ingress exposes frontend and backend services
7. Backend securely connects to Azure PostgreSQL using Managed Identity
8. Prometheus scrapes metrics
9. Grafana visualizes cluster and application metrics

---

## 🛠️ Tech Stack

* Azure Kubernetes Service (AKS)
* Terraform
* Azure PostgreSQL (Flexible Server)
* Azure Key Vault
* Azure Storage
* Docker
* Jenkins
* Helm
* Azure Container Registry (ACR)
* AKS Web App Routing (Ingress)
* Prometheus & Grafana

---

## ☸️ Kubernetes Design

* Separate frontend and backend Deployments
* ClusterIP services for internal communication
* Ingress with path-based routing:

  * `/api` → backend service
  * `/` → frontend service
* Resource requests and limits configured
* Readiness and liveness probes enabled
* Non-root containers enforced via securityContext
* Environment variables injected securely

---

## 🔄 CI/CD Pipeline

The Jenkins pipeline includes the following stages:

1. Source code checkout
2. Docker image build
3. Image tagging using Git commit SHA
4. Push image to Azure Container Registry
5. Helm upgrade --install deployment to AKS

This ensures automated, repeatable, and versioned deployments.

---

## 🗄️ Database & Identity Configuration

### Overview

The application uses Azure PostgreSQL with Azure Active Directory authentication instead of static passwords.

Authentication strategy:

* Azure AD Service Principal configured as PostgreSQL AD Admin
* Application uses Managed Identity
* OAuth2 token-based database authentication
* No hardcoded credentials inside the application

---

### Authenticate as PostgreSQL AD Admin

```bash
az login --service-principal \
  -u "<CLIENT_ID>" \
  -p "<CLIENT_SECRET>" \
  --tenant "<TENANT_ID>"
```

Generate temporary OAuth2 token:

```bash
export SP_TOKEN=$(az account get-access-token \
  --resource-type oss-rdbms \
  --query accessToken -o tsv)
```

---

### Connect to PostgreSQL from Kubernetes

A temporary Postgres client pod is launched inside the cluster:

```bash
kubectl run db-admin -n production --rm -it \
  --image=postgres:16 \
  --restart=Never -- \
psql "host=<postgres-host> \
user=<service-principal-name> \
dbname=postgres \
password=$SP_TOKEN \
sslmode=require"
```

---

### Register Managed Identity as Database Principal

```sql
SELECT * FROM pgaadauth_create_principal('productify-app-id', false, false);

GRANT ALL PRIVILEGES ON DATABASE productify TO "productify-app-id";

GRANT USAGE ON SCHEMA public TO "productify-app-id";
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "productify-app-id";
```

This allows the AKS workload identity to securely access the database.

---

## 🔐 Security Practices Implemented

* Azure AD authentication for PostgreSQL
* Managed Identity instead of static credentials
* Secrets stored in Azure Key Vault
* OAuth2 token-based DB authentication
* TLS enforced for database connections
* No credentials stored in GitHub
* Resource limits enforced in Kubernetes

---

## 📊 Monitoring & Observability

* Prometheus deployed via Helm
* Metrics scraped from Kubernetes cluster
* Grafana dashboards for:

  * Pod health
  * Resource utilization
  * Application metrics

---

## 🚀 Project Goals

The objective of this project was to simulate a real-world production environment and implement secure, automated, and scalable DevOps practices using Azure cloud-native services.

---

## ⚠️ Security Notice

All credentials shown in this documentation are placeholders. No secrets, passwords, or private keys are stored in this repository.
