# EnergyCloud — Azure Cloud Infrastructure

Infrastructure as Code for EnergyCloud, a cloud-native smart building energy monitoring and optimization platform deployed on Microsoft Azure.

This repository contains the Terraform configuration used to provision, configure, secure and monitor the cloud infrastructure supporting the EnergyCloud application.

**JUNIA ISEN Lille — Team 11**

## 1. Infrastructure Objectives

- Provision reproducible cloud infrastructure using Terraform.
- Deploy containerized applications on Azure.
- Automate application integration and deployment using GitHub Actions.
- Secure communication between application and data services.
- Implement managed identities and least-privilege access.
- Automate sensor data ingestion.
- Centralize monitoring and operational logging.
- Implement resource governance and cost management.

## 2. Cloud Architecture

```mermaid
flowchart TB
    USER[Users]

    subgraph AZURE[Microsoft Azure]
        ACR[Azure Container Registry]
        KV[Azure Key Vault]
        BLOB[Azure Blob Storage]
        AI[Application Insights]
        LAW[Log Analytics Workspace]
        ALERT[Azure Monitor Alert]
        BUDGET[Cost Management Budget]

        subgraph PLAN[Shared Linux App Service Plan]
            FRONT[Frontend App Service]
            BACK[Backend App Service]
            FUNC[Azure Function App]
        end

        subgraph VNET[Virtual Network]
            APP[Application Subnet]
            DATA[Data Subnet]
            PE[Private Endpoint Subnet]
            DNS[Private DNS Zone]
        end

        PG[(PostgreSQL Flexible Server)]
        FS[Function Runtime Storage]
    end

    USER -->|HTTPS| FRONT
    FRONT -->|HTTPS REST API| BACK
    FUNC -->|Authenticated ingestion| BACK
    FUNC --> FS

    ACR -. Container images .-> FRONT
    ACR -. Container images .-> BACK

    KV -. Secret references .-> BACK
    KV -. Secret references .-> FUNC

    BACK --> APP
    APP --> PE
    PE --> PG
    DNS -. Private resolution .-> PE

    BACK -->|Managed Identity| BLOB

    BACK --> AI
    FUNC --> AI
    AI --> LAW
    FRONT --> LAW
    BACK --> LAW
    FUNC --> LAW
    PG --> LAW
    KV -. Configured audit logs .-> LAW
    BACK --> ALERT
```

## 3. Azure Resources

| Azure Service | Responsibility |
|---|---|
| Resource Group | Logical organization of project resources |
| Virtual Network | Private network connectivity |
| Subnets | Network segmentation |
| Network Security Groups | Network traffic control |
| Private Endpoint | Private PostgreSQL connectivity |
| Private DNS Zones | Private database name resolution |
| Azure Container Registry | Container image storage |
| Azure App Service | Frontend and backend hosting |
| Azure Functions | Automated sensor data generation |
| PostgreSQL Flexible Server | Persistent relational data storage |
| Azure Blob Storage | CSV report storage |
| Azure Key Vault | Secure configuration and secrets |
| Managed Identities | Passwordless Azure resource authentication |
| Log Analytics Workspace | Centralized diagnostic logging |
| Application Insights | Application performance monitoring |
| Azure Monitor | Operational alerting |
| Azure Cost Management | Budget and spending visibility |
| Azure Policy | Resource tagging compliance auditing |

## 4. Repository Structure

```text
energy_monitoring_infrastructure/
├── .github/
│   └── workflows/
│       └── terraform-ci.yml
├── bootstrap/
├── docs/
├── environments/
├── backend.tf
├── providers.tf
├── main.tf
├── variables.tf
├── network.tf
├── private-endpoints.tf
├── compute.tf
├── security.tf
├── storage.tf
├── functions.tf
├── monitoring.tf
├── governance.tf
├── outputs.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## 5. Terraform Configuration

| File | Purpose |
|---|---|
| `backend.tf` | Remote Terraform state configuration |
| `providers.tf` | Terraform provider configuration |
| `main.tf` | Resource group and shared configuration |
| `variables.tf` | Infrastructure input variables |
| `network.tf` | Virtual network, subnets and NSGs |
| `private-endpoints.tf` | Private connectivity and DNS |
| `compute.tf` | Container registry and App Services |
| `security.tf` | Managed identities, RBAC and Key Vault |
| `storage.tf` | Blob Storage and existing database integration |
| `functions.tf` | Azure Functions infrastructure |
| `monitoring.tf` | Monitoring resources and diagnostic settings |
| `governance.tf` | Governance configuration |
| `outputs.tf` | Infrastructure deployment outputs |

## 6. Deployment Region and Environment

| Setting | Value |
|---|---|
| Cloud provider | Microsoft Azure |
| Region | Austria East |
| Environment | Production |
| Resource group | `rg-energycloud-prod` |
| Terraform provider | AzureRM |
| Application hosting | Linux App Service |
| Database engine | PostgreSQL |

The infrastructure reuses an existing PostgreSQL Flexible Server and Linux App Service plan to reduce unnecessary resource duplication and operating costs.

## 7. Deployment Instructions

### Prerequisites

- Azure subscription
- Azure CLI
- Terraform
- Git
- Appropriate Azure RBAC permissions
- Configured Terraform remote state storage
- Existing shared App Service plan and PostgreSQL server
- Required container images and Key Vault secrets

### Authenticate with Azure

```bash
az login
az account show
```

### Configure the Environment

Prepare `environments/prod.tfvars` using the variables defined in `variables.tf`.

Environment-specific configuration files containing sensitive values must not be committed to GitHub.

Configure the remote state backend before initializing Terraform.

### Initialize Terraform

```bash
terraform init
```

### Format and Validate

```bash
terraform fmt -recursive
terraform validate
```

### Generate an Execution Plan

```bash
terraform plan "-var-file=environments/prod.tfvars" "-out=prod.tfplan"
```

Review the proposed changes before applying them.

### Deploy the Infrastructure

```bash
terraform apply prod.tfplan
```

### Retrieve Deployment Outputs

```bash
terraform output
```

### Verify Infrastructure Consistency

```bash
terraform plan "-var-file=environments/prod.tfvars"
```

The final production validation returned:

```text
No changes. Your infrastructure matches the configuration.
```

This confirms consistency between the Terraform-managed infrastructure and its deployed configuration at the time of validation.

## 8. Networking and Security

### Network Architecture

The infrastructure uses a dedicated virtual network with separate subnets for application integration, data services and private endpoints.

PostgreSQL connectivity is implemented using an Azure Private Endpoint and private DNS resolution.

Network Security Groups provide network-level traffic control.

### Identity and Access Management

Separate user-assigned managed identities are configured for:

- Backend App Service.
- Frontend App Service.
- Azure Function App.

Azure RBAC grants the permissions required to access the relevant cloud resources.

### Secrets Management

Azure Key Vault stores sensitive application configuration, including database connectivity information and the sensor ingestion API key.

The application retrieves these values through Key Vault references.

### Container Security

- Managed identity authentication for container image retrieval.
- HTTPS-only application access.
- Restricted FTP and deployment authentication.
- Versioned container images supporting rollback.
- Minimum TLS configuration.

## 9. Automated Sensor Ingestion

An Azure Function runs on a five-minute timer schedule.

The Function App:

1. Generates simulated energy and temperature measurements.
2. Retrieves its ingestion API key through a Key Vault reference.
3. Sends authenticated HTTP requests to the backend.
4. Triggers backend validation and database persistence.
5. Generates operational execution logs.

A dedicated storage account supports the Azure Functions runtime using managed identity authentication.

## 10. Monitoring and Observability

### Centralized Logging

The infrastructure uses a Log Analytics Workspace named `law-energycloud-prod`.

Configured diagnostic sources include:

- App Service HTTP logs.
- App Service console logs.
- App Service platform logs.
- Azure Functions execution logs.
- PostgreSQL server logs.
- Key Vault audit events.

### Application Performance Monitoring

Application Insights is integrated with the backend and Azure Function App.

The backend implements Azure Monitor OpenTelemetry instrumentation for HTTP requests and SQLAlchemy dependencies.

### Example KQL Queries

HTTP requests and errors:

```kusto
AppServiceHTTPLogs
| where TimeGenerated > ago(1h)
| summarize Requests = count(),
    AverageResponseMs = avg(TimeTaken),
    FailedRequests = countif(ScStatus >= 400)
    by _ResourceId
```

Azure Functions execution logs:

```kusto
FunctionAppLogs
| where TimeGenerated > ago(1h)
| order by TimeGenerated desc
| take 30
```

PostgreSQL logs:

```kusto
PGSQLServerLogs
| where TimeGenerated > ago(1h)
| order by TimeGenerated desc
| take 20
```

### Operational Alerting

A backend HTTP server error alert is configured in Azure Monitor to detect elevated server-side failures.

## 11. Governance and Cost Management

### Resource Tagging

Common tags are applied to the primary Terraform-managed resources.

| Tag | Value |
|---|---|
| `environment` | `prod` |
| `project` | `energycloud` |
| `owner` | `energycloud-team11` |

### Azure Policy

A Terraform-managed custom Azure Policy definition and resource-group assignment (`audit-environment-tag`) audit resources for a missing `environment` tag. The assignment has been deployed and verified. The audit effect reports noncompliance rather than blocking resource creation.

### Cost Optimization

The project implements the following cost-control measures:

- Reuse of an existing shared App Service plan.
- Reuse of an existing PostgreSQL server.
- Storage lifecycle management.
- Pay-as-you-go Log Analytics pricing.
- Default workspace retention of 30 days.
- Daily Log Analytics ingestion cap of 0.1 GB.
- Backend trace sampling configured at 10%.
- Monthly Azure billing-account budget of USD 20.

Budget alerts provide spending notifications rather than automatically stopping cloud resources.

The ingestion cap may also be exceeded temporarily because enforcement is not instantaneous.

## 12. Continuous Integration and Continuous Deployment (CI/CD)

### Infrastructure Continuous Integration

The infrastructure repository uses GitHub Actions (`.github/workflows/terraform-ci.yml`) to automatically check Terraform formatting, initialization and configuration validity. The workflow has successfully passed on the feature branch and pull request targeting `main`.

Infrastructure changes are reviewed through pull requests before merging into the protected `main` branch. Terraform plans are reviewed before applying infrastructure changes.

### Application CI/CD

The application repository uses a separate GitHub Actions workflow (`.github/workflows/application-ci.yml`). Continuous integration runs automated FastAPI tests, Python syntax checks, frontend production builds and Docker image builds.

The production deployment job is configured to run following successful CI on pushes to `main`. It authenticates to Azure using OpenID Connect (OIDC), builds versioned frontend and backend container images, pushes them to Azure Container Registry, updates the App Services and performs post-deployment checks.

### Secure Deployment Identity

A dedicated user-assigned managed identity (`id-energycloud-github-deploy`) authenticates GitHub Actions through a federated credential restricted to the application repository's `main` branch. No long-lived Azure client secret is required.

| Role | Scope | Purpose |
|---|---|---|
| `AcrPush` | EnergyCloud container registry | Push application container images |
| `Website Contributor` | Backend App Service | Update backend deployment |
| `Website Contributor` | Frontend App Service | Update frontend deployment |

The deployment identity, federated credential and role assignments were configured using Azure CLI and are not currently managed by Terraform.

### Separation of Infrastructure and Application Releases

Terraform manages the infrastructure configuration, while GitHub Actions manages application container releases. Terraform lifecycle rules ignore changes to deployed container image versions so subsequent infrastructure updates do not revert application releases.

```mermaid
flowchart LR
    PR[Application pull request] --> CI[Automated tests and builds]
    CI --> REVIEW[Review and merge to main]
    REVIEW --> CD[Production deployment]
    CD --> OIDC[Azure OIDC authentication]
    OIDC --> ACR[Azure Container Registry]
    ACR --> APP[Frontend and backend App Services]
    APP --> CHECK[Post-deployment checks]
    IPR[Infrastructure pull request] --> TCI[Terraform validation]
    TCI --> PLAN[Reviewed Terraform plan and apply]
```

**Validation status:** Both CI workflows have passed. The application CD workflow is implemented and configured; its first production execution remains pending the merge into `main`. Terraform infrastructure applies and Azure Functions code deployments are not automated by this application CD workflow.

## 13. Deployment Validation

| Validation | Status |
|---|---|
| Terraform configuration validation | Passed |
| Infrastructure deployment | Passed |
| Final Terraform drift check | No changes |
| Backend production health check | Passed |
| PostgreSQL application connectivity | Passed |
| Automated sensor ingestion | Passed |
| Containerized frontend deployment | Passed |
| Containerized backend deployment | Passed |
| HTTP diagnostic logging | Verified |
| PostgreSQL diagnostic logging | Verified |
| Azure Functions diagnostic logging | Verified |
| Resource tagging | Verified |
| Azure Policy assignment | Verified |
| Monthly budget creation | Verified |
| Infrastructure GitHub Actions CI | Passed |
| Application GitHub Actions CI | Passed |
| Azure OIDC deployment identity and scoped RBAC | Configured |
| Automated production application deployment | Pending first main-branch run |

## 14. Security Considerations

The following files must not be committed to the repository:

- Terraform state files.
- Saved Terraform execution plans.
- Sensitive `.tfvars` files.
- Azure credentials.
- Database passwords.
- API keys.
- Local environment files containing secrets.

The Terraform provider lock file should be version-controlled to support reproducible deployments.

## 15. Known Limitations and Future Improvements

- Advanced Application Insights telemetry delivery and distributed tracing validation remain pending.
- Key Vault audit log delivery has not yet been confirmed.
- The backend metric alert and monthly budget were configured through the Azure Portal and are not currently managed by Terraform.
- Some Azure-generated monitoring resources do not carry the common project tags.
- Future improvements could include additional alert rules, disaster recovery and further infrastructure hardening.

## 16. Related Application

The EnergyCloud application source code is maintained in the following repository:

https://github.com/Sweetieees/energy_monitoring_system

## 17. Project Team

**JUNIA ISEN Lille — Team 11**

Cloud Computing Project — Academic Year 2026–2027

Infrastructure designed and deployed for academic and educational purposes.
