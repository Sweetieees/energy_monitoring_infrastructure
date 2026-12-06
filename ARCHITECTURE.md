# EnergyCloud — Infrastructure Architecture

JUNIA ISEN Lille | Cloud Computing Project | Team 11 | December 2026

## 1. Overview

EnergyCloud combines containerized web applications, scheduled sensor ingestion and managed persistence on Microsoft Azure. The production environment is deployed in Austria East. Terraform manages the upgraded infrastructure; the existing PostgreSQL server and App Service Plan are reused to preserve data and reduce costs.

## 2. Logical architecture

```mermaid
flowchart TD
    U[User browser] -->|HTTPS| FE[Frontend App Service]
    U -->|HTTPS REST API| BE[Backend App Service]
    F[Azure Functions timer] -->|HTTPS + ingestion API key| BE
    subgraph VNET[Virtual network 10.10.0.0/16]
        APP[snet-app 10.10.1.0/24]
        PE[Private Endpoint 10.10.3.4]
        DATA[snet-data 10.10.2.0/24 - reserved]
        APP -->|TCP 5432| PE
    end
    BE -->|VNet integration| APP
    PE -->|Private Link| PG[PostgreSQL Flexible Server]
    DNS[Private DNS zone] -.-> PE
    BE -->|Managed identity| BLOB[CSV Blob Storage]
    F -->|Managed identity| FS[Function runtime storage]
    KV[Key Vault] -.->|Secret references| BE
    KV -.->|Secret reference| F
    GH[GitHub Actions] -->|OIDC / AcrPush| ACR[Container Registry]
    ACR -->|AcrPull| FE
    ACR -->|AcrPull| BE
    BE --> AI[Application Insights]
    F --> AI
    AI --> LAW[Log Analytics]
```

The browser, not the frontend web server, makes application API requests. The private database path shown is the configured design; runtime DNS and TCP validation from the backend remains pending. The existing PostgreSQL public endpoint remains enabled.

## 3. Azure resource inventory

| Resource | Name / configuration | Purpose |
|---|---|---|
| Resource group | `rg-energycloud-prod` | Upgraded production infrastructure |
| App Service Plan | `plan-energy-monitoring`, Linux B1, one instance | Shared hosting for frontend, backend and Function App |
| Frontend | `web-energy-6875cf3d9a` | React/TypeScript/Vite, Express, Docker v2 |
| Backend | `api-energy-6875cf3d9a` | Python/FastAPI, SQLAlchemy, Docker v2 |
| Function App | `func-energy-6875cf3d9a` | Python 3.12 timer-triggered ingestion |
| PostgreSQL | `energy-pg-g11`, Standard_B1ms, 32 GB | Buildings, readings and alerts |
| Container Registry | `acrenergy6875cf3d9a`, Basic | Versioned container images |
| Key Vault | `kvenergy6875cf3d9a` | Database and ingestion secrets |
| Report storage | `stenergy6875cf3d9a` | CSV files |
| Function storage | `stfuncenergy6875cf3d9a` | Runtime coordination |
| Log Analytics | `law-energycloud-prod` | Centralized logs |
| Application Insights | `appi-energycloud-prod` | Application telemetry |

The reused App Service Plan and PostgreSQL server belong to `rg-energy-monitoring`. Both web apps were verified running with Always On, HTTPS-only access, minimum TLS 1.2 and FTP/FTPS disabled. The Function App is enabled with Always On, HTTPS-only access and Python 3.12. Sharing one B1 instance reduces costs but limits performance isolation and availability.

## 4. Networking

The virtual network `vnet-energycloud-prod` uses `10.10.0.0/16`.

| Subnet | CIDR | Delegation | NSG / role |
|---|---|---|---|
| `snet-app` | `10.10.1.0/24` | Microsoft.Web/serverFarms | `nsg-energycloud-prod-app`; backend integration |
| `snet-data` | `10.10.2.0/24` | Microsoft.DBforPostgreSQL/flexibleServers | `nsg-energycloud-prod-data`; reserved for delegated database deployment |
| `snet-private-endpoints` | `10.10.3.0/24` | None | No NSG; PostgreSQL Private Endpoint |

Each /24 contains 251 Azure-usable addresses before resource allocation. The data subnet also has a Microsoft.Storage service endpoint, but neither storage account currently restricts access to this subnet.

### 4.1 Custom NSG rules

All listed rules are inbound; Azure default rules also apply.

| NSG | Priority | Source | Destination | Protocol/port | Action |
|---|---:|---|---|---|---|
| App | 100 | Internet | Any | Any | Deny |
| Data | 100 | 10.10.1.0/24 | 10.10.2.0/24 | TCP 5432 | Allow |
| Data | 110 | 10.10.2.0/24 | 10.10.2.0/24 | TCP 5432 | Allow |
| Data | 200 | Any | Any | Any | Deny |

The data NSG does not protect the actual Private Endpoint, which resides in a separate subnet with private endpoint network policies disabled. The application NSG does not control public App Service ingress: VNet integration provides outbound connectivity.

### 4.2 Private Link and DNS

`pe-energycloud-prod-postgres` has an approved connection to `energy-pg-g11` and dynamically allocated private IP `10.10.3.4`. The zone `privatelink.postgres.database.azure.com` contains the A record `energy-pg-g11` pointing to this address (TTL 10 seconds). Its VNet link is completed. A second linked zone, `energycloud.postgres.database.azure.com`, has no A records and is not used for the current Private Endpoint record.

Only the backend has VNet integration. The frontend and Function App use the public HTTPS backend endpoint. Public network access is enabled for all three apps, PostgreSQL, ACR and both storage accounts. Storage default network action is Allow. Identity-based authorization remains required for protected storage and registry operations. PostgreSQL firewall rules and actual backend private DNS resolution still require verification; exclusive private database access is not claimed.

## 5. Data and service communication

| Source | Destination | Mechanism |
|---|---|---|
| Browser | Frontend and backend | HTTPS 443 |
| Function | Backend | HTTPS with ingestion API key |
| Backend | PostgreSQL | TCP 5432, configured Private Link path |
| Backend | Report storage | HTTPS, managed identity |
| Function | Runtime storage | HTTPS, managed identity |
| Web apps | ACR | Authenticated image pull |
| Backend / Function | Key Vault | Managed identity and secret references |

The function generates one reading per building every five minutes (864 readings/day under continuous operation). The backend validates readings, applies thresholds and stores data. Reports are generated by the backend and uploaded to Blob Storage.

## 6. Identity and security

Separate user-assigned managed identities are used for application runtime access. Frontend and backend identities have AcrPull; the backend has authorized report storage access and access to required Key Vault secrets. The Function identity accesses its runtime storage and ingestion secret. Database authentication uses the connection string supplied through Key Vault rather than claiming passwordless PostgreSQL authentication.

The GitHub deployment identity uses OIDC federation scoped to the application repository main branch, with AcrPush on ACR and Website Contributor on the two web apps. ACR administrator credentials are disabled. Both storage accounts disable shared keys and anonymous blob access, enforce HTTPS and require TLS 1.2. Public endpoints are not equivalent to anonymous access.

## 7. Storage and resilience

Both application storage accounts use StorageV2, Standard_LRS and Hot tier. The report lifecycle rule `archive-old-reports` moves matching block blobs under `reports/` to Cool after more than 30 days since modification and deletes them after more than 365 days. No Archive tier transition is configured. PostgreSQL has seven-day backup retention, with high availability and geo-redundant backup disabled.

## 8. Infrastructure as Code

The infrastructure repository separates network, private endpoints, compute, security, storage, functions, monitoring and governance into domain-specific Terraform files. Remote state uses Azure Blob Storage with lease-based locking. Production variables are supplied through an uncommitted `environments/prod.tfvars` file. Existing resources are referenced rather than recreated.

Typical workflow (PowerShell):

```powershell
az login
terraform init
terraform fmt -recursive
terraform validate
terraform plan "-var-file=environments/prod.tfvars" "-out=prod.tfplan"
terraform apply prod.tfplan
terraform output
```

Remote state bootstrap, existing shared resources, required secrets and initial container images must be available before applying. Review the plan before applying; never commit state, plans or secret-bearing variable files. The deployment identity was created using Azure CLI because app registration permissions were unavailable. Some monitoring/budget configuration is outside Terraform; see MONITORING.md.

## 9. CI/CD

Infrastructure CI runs Terraform formatting, initialization without the remote backend and validation. Application CI runs backend tests, frontend build and Docker builds. The application production CD workflow uses GitHub OIDC to publish images and deploy the two web apps after integration into main. Terraform ignores application image changes managed by CD. CI has passed; first production CD execution remains pending confirmation. Function source code was deployed separately through ZIP remote build. Terraform apply is not automated by the current CI/CD workflow.

## 10. Limitations and next steps

- Verify backend DNS resolution and TCP connectivity before disabling PostgreSQL public access; preserve administrative access.
- Evaluate Private Endpoint subnet NSG policies and tighter storage network restrictions.
- Consider independent compute plans, autoscaling and stronger redundancy for a larger deployment.
- Validate first production CD execution and automate Function deployment if needed.
- Reconcile remaining manually configured resources with IaC and verify clean redeployment.

## 11. Repositories

- [Infrastructure](https://github.com/Sweetieees/energy_monitoring_infrastructure)
- [Application](https://github.com/Sweetieees/energy_monitoring_system)
