# EnergyCloud

## Cloud-Native Smart City Energy Monitoring and Optimization Platform

**JUNIA ISEN Lille · Cloud Computing — Final Project**

Academic Year 2026–2027  
Team 11  
Cloud Provider: Microsoft Azure  
Submission Date: December 6, 2026

**Group members**

- Gifty Naa Teki Akuetteh
- Nisy Adjei Acheampong
- Gabriel Nii Attoh Quaye
- Derrick Marfo

## Table of Contents

- [1. Context and Objectives](#section-1)
  - [1.1 Project Context](#section-1-1)
  - [1.2 Project Objectives](#section-1-2)
  - [1.3 Application Functionalities](#section-1-3)
  - [1.4 Project Scope](#section-1-4)
- [2. Architecture Overview](#section-2)
  - [2.1 Architectural approach](#section-2-1)
  - [2.2 Technology selection](#section-2-2)
  - [2.3 Application data flow and design trade-offs](#section-2-3)
- [3. Storage Design](#section-3)
  - [3.1 Storage architecture](#section-3-1)
  - [3.2 Persistence and retention](#section-3-2)
  - [3.3 Database model and validation](#section-3-3)
  - [3.4 Lifecycle and redundancy](#section-3-4)
- [4. Compute Design](#section-4)
  - [4.1 Compute architecture](#section-4-1)
  - [4.2 Hosting and scaling decisions](#section-4-2)
  - [4.3 Scaling and alternatives](#section-4-3)
- [5. Network Design](#section-5)
  - [5.1 Network architecture and objectives](#section-5-1)
  - [5.2 Segmentation and connectivity](#section-5-2)
  - [Network security rules](#heading-21)
  - [5.3 Private connectivity and traffic flows](#section-5-3)
- [6. Cloud-Native Engineering](#section-6)
  - [6.1 Repositories and collaboration](#section-6-1)
  - [6.2 Infrastructure as Code](#section-6-2)
  - [6.3 CI/CD and container versioning](#section-6-3)
  - [6.4 Twelve-Factor principles](#section-6-4)
- [7. Security, Governance and Monitoring](#section-7)
  - [7.1 Identity, secrets and access control](#section-7-1)
  - [7.2 Governance](#section-7-2)
  - [7.3 Monitoring and diagnostics](#section-7-3)
  - [7.4 Alerts and monitoring visualization](#section-7-4)
- [8. Cost Analysis](#section-8)
- [9. Limitations and Lessons Learned](#section-9)
  - [9.2 Lessons learned](#section-9-2)
- [10. Annexes](#section-10)
  - [10.1 Access and documentation](#section-10-1)
  - [10.2 Deployment from scratch](#section-10-2)
  - [10.3 Validation](#section-10-3)
  - [10.4 Destruction](#section-10-4)
  - [10.5 References](#section-10-5)

## List of Figures

- [Figure 1 — Global EnergyCloud architecture](#figure-1)
- [Figure 2 — Storage architecture](#figure-2)
- [Figure 3 — Logical database model](#figure-3)
- [Figure 4 — Storage lifecycle policy](#figure-4)
- [Figure 5 — Successful CSV report export](#figure-5)
- [Figure 6 — Compute architecture](#figure-6)
- [Figure 7 — Shared App Service plan](#figure-7)
- [Figure 8 — Network and security architecture](#figure-8)
- [Figure 9 — Merged infrastructure pull request](#figure-9)
- [Figure 10 — Merged application pull request](#figure-10)
- [Figure 11 — Terraform remote state](#figure-11)
- [Figure 12 — CI/CD architecture](#figure-12)
- [Figure 13 — Infrastructure CI](#figure-13)
- [Figure 14 — Successful application CI/CD execution](#figure-14)
- [Figure 15 — Commit-tagged deployed images](#figure-15)
- [Figure 16 — Terraform consistency verification](#figure-16)
- [Figure 17 — Managed identity verification](#figure-17)
- [Figure 18 — Policy assignment](#figure-18)
- [Figure 19 — Tag audit](#figure-19)
- [Figure 20 — Monitoring alert configuration](#figure-20)
- [Figure 21 — Azure Monitor metrics view](#figure-21)
- [Figure 22 — Illustrative monthly cost distribution](#figure-22)
- [Figure 23 — Monthly budget](#figure-23)

## List of Tables

- [Table 1 — Technology stack](#table-1)
- [Table 2 — Storage configuration](#table-2)
- [Table 3 — Report lifecycle policy](#table-3)
- [Table 4 — Compute configuration](#table-4)
- [Table 5 — Subnet address plan](#table-5)
- [Table 6 — Network security group rules](#table-6)
- [Table 7 — Network traffic flows](#table-7)
- [Table 8 — Terraform file organization](#table-8)
- [Table 9 — Twelve-Factor adoption](#table-9)
- [Table 10 — Managed identities and RBAC](#table-10)
- [Table 11 — Monitoring alert rules](#table-11)
- [Table 12 — Estimated monthly costs](#table-12)
- [Table 13 — Limitations and improvements](#table-13)
- [Table 14 — Project access and documentation](#table-14)

<a id="section-1"></a>

## 1. Context and Objectives

<a id="section-1-1"></a>

### 1.1 Project Context

Energy consumption management is an important challenge for modern cities, particularly in public buildings such as schools, libraries and sports facilities. Monitoring consumption continuously allows organizations to identify abnormal energy usage, improve operational visibility and support data-driven energy management decisions.

EnergyCloud is a cloud-native smart city energy monitoring platform designed to collect, process, store and visualize energy consumption data from multiple buildings.

The application simulates IoT sensor measurements and provides a centralized dashboard through which users can monitor energy consumption, identify anomalies, consult historical measurements and export reports.

<a id="section-1-2"></a>

### 1.2 Project Objectives

The primary objective of this project is to design, deploy and operate a functional cloud-native application on Microsoft Azure while applying the architectural and engineering principles covered throughout the Cloud Computing course.

The technical objectives are to:

- Implement a multi-component cloud architecture using managed Azure services.
- Provision and manage infrastructure using Terraform.
- Containerize the frontend and backend using Docker.
- Automate sensor data ingestion using Azure Functions.
- Implement secure communication between application components and data services.
- Protect sensitive configuration using Azure Key Vault and managed identities.
- Establish automated integration and application deployment workflows using GitHub Actions.
- Implement centralized monitoring, logging and governance.
- Control operational costs within the constraints of an Azure for Students subscription.

<a id="section-1-3"></a>

### 1.3 Application Functionalities

EnergyCloud provides the following functionalities:

- Centralized monitoring of three buildings: a library, a gymnasium and a classroom block.
- Automated generation and ingestion of simulated sensor measurements every five minutes.
- Historical energy consumption visualization.
- Building-specific energy consumption thresholds.
- Automatic detection of abnormal energy consumption.
- Centralized storage of sensor readings and alerts in PostgreSQL.
- CSV report generation and storage in Azure Blob Storage.
- A responsive web dashboard displaying energy consumption indicators and alerts.

<a id="section-1-4"></a>

### 1.4 Project Scope

The project focuses primarily on cloud architecture, infrastructure automation, security, observability and cloud-native engineering rather than the complexity of the application itself.

The production environment is deployed in the Azure Austria East region. The architecture prioritizes managed cloud services, operational simplicity, security and cost efficiency to accommodate the limitations of an educational Azure subscription.

<a id="section-2"></a>

## 2. Architecture Overview

<a id="section-2-1"></a>

### 2.1 Architectural approach

EnergyCloud adopts a multi-tier cloud-native architecture deployed on Microsoft Azure. The presentation, application, ingestion and persistence layers are separated into independently managed components. This separation reduces coupling and allows each component to be maintained and deployed according to its responsibilities, although the compute resources are shared.

The architecture combines containerized applications, timer-triggered functions, managed relational and object storage, and centralized observability. Terraform manages the principal infrastructure, while GitHub Actions automates integration and application deployment. Figure 1 presents the global architecture and its main communication paths.

![EnergyCloud figure](figures/figure-01.png)

<a id="figure-1"></a>

**Figure 1 — Global EnergyCloud architecture**

<a id="section-2-2"></a>

### 2.2 Technology selection

The technology stack in Table 1 groups services according to their responsibilities. App Service provides managed hosting without requiring a dedicated operating system or orchestration cluster. ACR supports versioned Docker images, and managed identities allow applications to retrieve images without registry passwords. PostgreSQL provides relational integrity and SQL aggregation, while Blob Storage separates file retention from database transactions.

<a id="table-1"></a>

**Table 1 — Technology stack**

| Layer | Technology and responsibility |
| --- | --- |
| Presentation | React, TypeScript, Vite; interactive dashboard |
| Application | Python 3.12, FastAPI, SQLAlchemy; REST API, validation, anomalies and reports |
| Ingestion | Azure Functions; scheduled simulated measurements |
| Persistence | PostgreSQL Flexible Server for structured data; Blob Storage for reports |
| Hosting | Linux App Service, Docker and Azure Container Registry |
| Security | VNet, NSGs, Private Link, private DNS, managed identities, Key Vault |
| Operations | Terraform, GitHub Actions, Azure Monitor, Application Insights, Log Analytics, Policy and Cost Management |

<a id="section-2-3"></a>

### 2.3 Application data flow and design trade-offs

Users access the frontend over HTTPS. The browser requests data from FastAPI. A timer- triggered Function submits authenticated measurements to the API, which validates and stores them in PostgreSQL and creates alerts when building thresholds are exceeded. The backend generates CSV files and uploads them to Blob Storage. Managed identities authorize registry and storage access and resolve Key Vault references. Monitoring services collect operational metrics and configured logs.

Managed PaaS services were preferred over virtual machines and Kubernetes to reduce maintenance and cost. PostgreSQL was preferred over NoSQL because buildings, readings and alerts have relational relationships. Object storage avoids storing generated files inside the database or application containers. The shared compute plan reduces cost at the expense of independent scaling.

<a id="section-3"></a>

## 3. Storage Design

<a id="section-3-1"></a>

### 3.1 Storage architecture

The storage design distinguishes structured application data, generated files, infrastructure metadata and function runtime data. These workloads have different access patterns and security requirements, so separate managed storage services were selected rather than a single shared filesystem. Figure 2 illustrates the relationship between the application components and their storage dependencies.

![EnergyCloud figure](figures/figure-02.png)

<a id="figure-2"></a>

**Figure 2 — Storage architecture**

<a id="section-3-2"></a>

### 3.2 Persistence and retention

PostgreSQL provides ACID transactions and supports filtering, aggregation and indexing for historical measurements. At the current ingestion rate, uninterrupted operation produces approximately 315,360 readings per year, excluding anomaly records. The seven-day backup window provides limited recovery; it does not replace high availability or disaster recovery.

Report objects are independent of container lifetimes. The Hot tier supports immediate downloads, while lifecycle management moves older reports to Cool without requiring offline rehydration. Function runtime data and Terraform state are isolated from the report lifecycle policy.

<a id="table-2"></a>

**Table 2 — Storage configuration**

| Storage component | Configuration and purpose |
| --- | --- |
| PostgreSQL | energy-pg-g11, database energy monitoring; Burstable Standard B1ms, 32 GB; 7-day _ _ backup retention; HA and geo-redundant backup disabled |
| Reports Blob Storage | stenergy6875cf3d9a, StorageV2, Standard LRS, Hot; reports container _ |
| Function runtime storage | stfuncenergy6875cf3d9a, StorageV2, Standard LRS, Hot; dedicated runtime state _ |
| Terraform state | Separate Azure Blob backend with state locking through blob leases |

The logical data model in Figure 3 shows how readings and alerts relate to monitored buildings.

![EnergyCloud figure](figures/figure-03.png)

<a id="figure-3"></a>

**Figure 3 — Logical database model**

<a id="section-3-3"></a>

### 3.3 Database model and validation

PostgreSQL supports relational integrity and SQL aggregation of buildings, measurements and alerts. Three readings every five minutes produce 864 readings/day or approximately 25,920/ month. The existing database was reused to preserve data and avoid migration. The backend has VNet integration and a private endpoint path; public database access remains enabled with IP firewall restrictions.

The backend generates CSV reports, uploads them using its managed identity and retrieves them for download. A successful export contained 2,293 records (123,503 bytes). Both application storage accounts enforce HTTPS and TLS 1.2, disable shared-key access and anonymous blob access. Function storage is separated from report data to isolate runtime permissions.

<a id="section-3-4"></a>

### 3.4 Lifecycle and redundancy

The enabled archive-old-reports lifecycle rule applies to block blobs under reports/:

<a id="table-3"></a>

**Table 3 — Report lifecycle policy**

| Time since modification | Action |
| --- | --- |
| More than 30 days | Move to Cool tier |
| More than 365 days | Delete |

The deployed lifecycle rule is shown in Figure 4.

![EnergyCloud figure](figures/figure-04.png)

<a id="figure-4"></a>

**Figure 4 — Storage lifecycle policy**

Hot storage suits frequently accessed recent reports; Cool reduces storage cost for older reports. Archive was not selected because of retrieval delays. LRS is economical for the prototype but lacks zone and regional redundancy; ZRS or GRS would improve resilience at additional cost. Database backups provide limited recovery, not high availability. Azure Files, local container storage and database BLOBs were rejected for reports because object storage better fits independent file retention and retrieval.

Figure 5 provides evidence of the successful report generation and download workflow.

![EnergyCloud figure](figures/figure-05.png)

<a id="figure-5"></a>

**Figure 5 — Successful CSV report export**

<a id="section-4"></a>

## 4. Compute Design

<a id="section-4-1"></a>

### 4.1 Compute architecture

The application combines continuously hosted HTTP services with scheduled background execution. Azure App Service hosts the frontend and backend containers, while Azure Functions separates sensor simulation from request processing. Managed compute reduces operating system administration and provides integration with Azure networking, identities and monitoring. Figure 6 illustrates the deployment model.

![EnergyCloud figure](figures/figure-06.png)

<a id="figure-6"></a>

**Figure 6 — Compute architecture**

<a id="section-4-2"></a>

### 4.2 Hosting and scaling decisions

The B1 plan provides one nominal vCPU and 1.75 GB memory shared by the frontend, backend and Function App. Each application retains its own configuration and identity. The frontend serves the compiled React application through Express; the backend performs API validation, persistence and report generation. The timer function runs every five minutes without requiring a separate simulation server.

Docker provides reproducible build environments and externalized configuration. The application containers do not hold durable business data, allowing replacement during deployment. A larger workload would require measuring resource contention and evaluating separate hosting plans or an alternative scaling model.

<a id="table-4"></a>

**Table 4 — Compute configuration**

| Component | Configuration |
| --- | --- |
| Shared plan | plan-energy-monitoring, Linux B1 Basic, one instance, Austria East; reused from original deployment |
| Frontend | web-energy-6875cf3d9a, React/TypeScript container, Node 24 build, Express runtime |
| Backend | api-energy-6875cf3d9a, Python 3.12 FastAPI container |
| Scheduled ingestion | func-energy-6875cf3d9a, Python 3.12, generate sensor data enabled, five-minute timer _ _ |
| Registry | acrenergy6875cf3d9a, Basic, admin account disabled, public endpoint authenticated through Entra ID |

The two web applications use HTTPS-only access, TLS 1.2 minimum, Always On, disabled FTPS and health checks (/ and /api/health). Registry pulls use managed identities. The Function App also uses Always On, TLS 1.2 and disabled FTPS. Its source is deployed separately using ZIP remote build; it retrieves the ingestion API key from Key Vault.

Figure 7 documents the shared hosting plan used by the three compute components.

![EnergyCloud figure](figures/figure-07.png)

<a id="figure-7"></a>

**Figure 7 — Shared App Service plan**

<a id="section-4-3"></a>

### 4.3 Scaling and alternatives

App Service hosts persistent HTTP workloads while Azure Functions handles scheduled event- driven work. The Function runs on the same dedicated B1 plan, not a consumption plan. Sharing the plan avoids paying for three separate plans but creates potential resource contention. Containers are stateless; PostgreSQL and Blob Storage hold persistent data.

Vertical scaling to a larger plan is possible; independent horizontal scaling would require separate plans or a different hosting model. No autoscaling or load-test results are claimed. VMs would require OS maintenance, AKS would add orchestration overhead, and separate consumption hosting for Functions would provide isolation but change the cost and runtime model. The selected architecture suits the modest academic workload.

<a id="section-5"></a>

## 5. Network Design

<a id="section-5-1"></a>

### 5.1 Network architecture and objectives

The network design provides public HTTPS entry points for the dashboard and API while establishing a private connectivity path between the backend and the database. Subnet segmentation separates application integration, reserved data infrastructure and private endpoints. Figure 8 shows the intended traffic paths and network boundaries; the subsequent address plan and rules describe their implementation.

![EnergyCloud figure](figures/figure-08.png)

<a id="figure-8"></a>

**Figure 8 — Network and security architecture**

The VNet vnet-energycloud-prod uses 10.10.0.0/16 in Austria East.

<a id="section-5-2"></a>

### 5.2 Segmentation and connectivity

Each /24 subnet provides 251 usable addresses after Azure reservations. The data subnet is reserved for a future delegated database deployment and is not on the current Private Link path. The private endpoint subnet has no associated NSG and its private endpoint network policies are disabled; this limits network-level filtering at that endpoint.

<a id="table-5"></a>

**Table 5 — Subnet address plan**

| Subnet | CIDR | Purpose |
| --- | --- | --- |
| snet-app | 10.10.1.0/2 4 | Backend App Service integration, delegated to Microsoft.Web/ serverFarms |
| snet-data | 10.10.2.0/2 4 | Reserved for delegated PostgreSQL infrastructure |
| snet-private- endpoints | 10.10.3.0/2 4 | PostgreSQL private endpoint |

<a id="heading-21"></a>

### Network security rules

<a id="table-6"></a>

**Table 6 — Network security group rules**

| NSG | Priority | Rule | Direction | Source | Destination | Protocol/ Port | Action |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Application | 100 | DenyInboundInterne t | Inbound | Internet | Any | Any | Deny |
| Data | 100 | AllowPostgreSQLFro mApp | Inbound | 10.10.1.0/ 24 | 10.10.2.0/ 24 | TCP 5432 | Allow |
| Data | 110 | AllowPostgreSQLInt ernal | Inbound | 10.10.2.0/ 24 | 10.10.2.0/ 24 | TCP 5432 | Allow |
| Data | 200 | DenyOtherInbound | Inbound | Any | Any | Any | Deny |

Default Azure NSG rules also apply. The data NSG protects the reserved data subnet, not the private endpoint subnet. App Service public ingress is handled by the platform rather than the integration subnet.

<a id="section-5-3"></a>

### 5.3 Private connectivity and traffic flows

The PostgreSQL private endpoint pe-energycloud-prod-postgres has IP 10.10.3.4. The linked private DNS zone privatelink.postgres.database.azure.com resolves the private endpoint for VNet clients. The application uses the standard PostgreSQL FQDN rather than hardcoding an IP.

<a id="table-7"></a>

**Table 7 — Network traffic flows**

| Source → destination | Protocol | Purpose / protection |
| --- | --- | --- |
| Browser → frontend/backend | HTTPS 443 | Dashboard and REST API; CORS confgi ured |
| Function → backend | HTTPS 443 | Sensor ingestion; API key |
| Backend → PostgreSQL | TCP 5432 / TLS | VNet integration and private endpoint path |
| Backend → Blob Storage | HTTPS 443 | Managed identity and RBAC |
| Apps → ACR / Key Vault | HTTPS 443 | Managed identity, scoped roles |
| Services → Azure Monitor | HTTPS 443 | Telemetry and diagnostics |

The frontend and API are public HTTPS entry points. PostgreSQL public access remains enabled with specific firewall rules; ACR, Key Vault and storage also retain authenticated public endpoints. Anonymous blob access is disabled. A fully private architecture would require additional private endpoints and public access restrictions. The current design balances cost, accessibility and security.

Database connectivity was verified through the API summary and a TLS-enabled PostgreSQL client connection. The private endpoint and DNS configuration were verified, but direct DNS resolution inside the running backend was not independently demonstrated. A successful API response alone does not prove exclusive private routing.

<a id="section-6"></a>

## 6. Cloud-Native Engineering

Cloud-native engineering combines version-controlled infrastructure, reproducible application packaging and automated delivery. The project separates application and infrastructure ownership into two repositories, with validation performed before changes are integrated into the main branches.

<a id="section-6-1"></a>

### 6.1 Repositories and collaboration

Application: https://github.com/Sweetieees/energy_monitoring_system Infrastructure: https://github.com/Sweetieees/energy_monitoring_infrastructure

Feature branches feature/cloud-native-upgrade and feature/terraform-foundation were reviewed and merged through pull requests. Main branch protection and automated checks support controlled integration.

Figures 9 and 10 show the reviewed and merged changes in the two repositories.

![EnergyCloud figure](figures/figure-09.png)

<a id="figure-9"></a>

**Figure 9 — Merged infrastructure pull request**

![EnergyCloud figure](figures/figure-10.png)

<a id="figure-10"></a>

**Figure 10 — Merged application pull request**

<a id="section-6-2"></a>

### 6.2 Infrastructure as Code

Terraform 1.17.2 and AzureRM 4.81.0 manage the principal infrastructure. The configuration is a single root module organized by responsibility:

<a id="table-8"></a>

**Table 8 — Terraform file organization**

| Configuration file | Responsibility |
| --- | --- |
| backend.tf | Configuration of the remote Terraform state backend |
| providers.tf | Terraform provider requirements and AzureRM configuration |
| main.tf | Resource group creation and shared infrastructure confgi uration |
| variables.tf | Definition of configurable infrastructure parameters |
| network.tf | Virtual network, subnets, network security groups and network associations |
| private-endpoints.tf | PostgreSQL Private Endpoint and private DNS integration |
| compute.tf | Azure Container Registry and containerized App Service applications |
| security.tf | Managed identities, role assignments and Azure Key Vault |
| storage.tf | Azure Blob Storage, lifecycle management and existing PostgreSQL integration |
| functions.tf | Azure Function App, runtime storage, managed identity and associated permissions |
| monitoring.tf | Log Analytics, Application Insights and diagnostic settings |
| governance.tf | Azure Policy definition and resource group policy assignment |
| outputs.tf | Infrastructure identifiers, endpoints and deployment information |

bootstrap/ contains remote state setup; environments/ contains environment configuration; docs/ contains documentation. Production inputs are supplied through ignored environments/

prod.tfvars; state and plan files are not committed. Remote Azure Blob state supports centralized state and lease-based locking. The provider lock file is versioned. Outputs expose resource names, endpoints and IDs without secret values.

Figure 11 shows the remote state storage used to coordinate infrastructure changes.

![EnergyCloud figure](figures/figure-11.png)

<a id="figure-11"></a>

**Figure 11 — Terraform remote state**

The original PostgreSQL server and B1 plan are reused dependencies. The deployment identity and some monitoring/budget settings were configured outside Terraform. These exceptions limit full empty-subscription reproducibility and are documented in the annexes.

<a id="section-6-3"></a>

### 6.3 CI/CD and container versioning

Figure 12 summarizes the relationship between source control, validation, registry publication and deployment.

![EnergyCloud figure](figures/figure-12.png)

<a id="figure-12"></a>

**Figure 12 — CI/CD architecture**

Infrastructure CI (terraform-ci.yml) runs formatting checks, backend-free initialization and validation. Application CI (application-ci.yml) runs Python backend tests using SQLite and dummy configuration, frontend dependency installation/build and container build validation. Production CD runs on main after successful CI: authenticate via OIDC, authenticate to ACR, build and push both images, deploy both App Services and verify health, database connectivity and frontend availability.

Figures 13 and 14 provide evidence of successful infrastructure validation and application delivery.

![EnergyCloud figure](figures/figure-13.png)

<a id="figure-13"></a>

**Figure 13 — Infrastructure CI**

![EnergyCloud figure](figures/figure-14.png)

<a id="figure-14"></a>

**Figure 14 — Successful application CI/CD execution**

The production pipeline passed end-to-end. Both deployed images were verified with the same Git commit SHA tag. A later run encountered an ACR OAuth token connection EOF during frontend image push, before deployment; its retry outcome has not been confirmed. This does not invalidate the earlier successful execution.

Figure 15 verifies the commit-based image tags configured on the deployed web applications.

![EnergyCloud figure](figures/figure-15.png)

<a id="figure-15"></a>

**Figure 15 — Commit-tagged deployed images**

GitHub uses a dedicated user-assigned managed identity with federated authentication restricted to the application repository's main branch. The issuer is https://

token.actions.githubusercontent.com and audience is api://AzureADTokenExchange. The subject must match GitHub's actual token claim, including repository/owner identifiers where present. No long-lived Azure client secret is needed.

Terraform owns infrastructure configuration; CD owns application image versions. Lifecycle settings prevent Terraform from reverting deployed image tags. A subsequent plan confirmed no infrastructure changes were needed. Infrastructure apply and Function source deployment are not automated by the application CD workflow.

Figure 16 demonstrates that the infrastructure configuration remained consistent after application deployment.

![EnergyCloud figure](figures/figure-16.png)

<a id="figure-16"></a>

**Figure 16 — Terraform consistency verification**

<a id="section-6-4"></a>

### 6.4 Twelve-Factor principles

<a id="table-9"></a>

**Table 9 — Twelve-Factor adoption**

| Principle | EnergyCloud implementation | Adoption |
| --- | --- | --- |
| I. Codebase | Application source code maintained in Git, with infrastructure managed separately | Implemented |
| II. Dependencies | Explicit Python and Node.js dependency definitions and Docker build environments | Implemented |
| III. Config | Environment variables and Azure Key Vault references separate configuration from source code | Implemented |
| IV. Backing services | PostgreSQL, Blob Storage and Key Vault consumed as external managed services | Implemented |
| V. Build, release, run | Automated container builds, commit-based image tags and deployment workflows | Implemented |
| VI. Processes | Application containers rely on external persistent storage rather than local application state | Implemented at architectural level |
| VII. Port binding | Frontend and backend expose HTTP services through their confgi ured application ports | Implemented |
| VIII. Concurrency | Frontend, backend and background ingestion operate as separate components; independent scaling remains constrained by the shared hosting plan | Partially implemented |
| IX. Disposability | Container replacement and health checks support deployment recovery; graceful shutdown behavior has not been independently tested | Partially implemented |
| X. Dev/prod parity | Docker provides consistent application packaging, although local and production backing services differ | Partially implemented |
| XI. Logs | Application and platform logs are integrated with Azure monitoring services; complete telemetry delivery remains to be verifeid | Partially implemented |
| XII. Admin processes | Administrative operations and infrastructure management are performed separately using CLI tools and Terraform | Partially implemented |

<a id="section-7"></a>

## 7. Security, Governance and Monitoring

The security model combines identity-based authentication, scoped authorization, protected configuration and network controls. Governance establishes consistent resource ownership and monitoring provides operational visibility. The following sections describe the implemented controls and distinguish verified behavior from remaining limitations.

<a id="section-7-1"></a>

### 7.1 Identity, secrets and access control

Separate user-assigned managed identities implement least privilege:

<a id="table-10"></a>

**Table 10 — Managed identities and RBAC**

| Identity | Azure role | Assignment scope |
| --- | --- | --- |
| Frontend | AcrPull | Azure Container Registry |
| Backend | AcrPull | Azure Container Registry |
| Backend | Storage Blob Data Contributor | Reports Blob container |
| Backend | Key Vault Secrets User | EnergyCloud Key Vault |
| Functions | Storage Blob Data Owner | Dedicated Function storage account |
| Functions | Key Vault Secrets User | Ingestion API key secret |
| GitHub deployment | AcrPush | Azure Container Registry |
| GitHub deployment | Website Contributor | Backend App Service |
| GitHub deployment | Website Contributor | Frontend App Service |

Figure 17 provides evidence of the managed identity configuration.

![EnergyCloud figure](figures/figure-17.png)

<a id="figure-17"></a>

**Figure 17 — Managed identity verification**

Key Vault kvenergy6875cf3d9a uses Azure RBAC, soft delete (7 days) and purge protection. The backend DATABASE_URL and INGESTION_API_KEY, and Function INGESTION_API_KEY, were all verified as Resolved through user-assigned identity references. The frontend has no direct database or storage access. HTTPS, CORS and ingestion API key validation protect communication; an unauthorized ingestion test returned HTTP 401. End-user authentication is not implemented. Secrets are externalized; tracked-file checks were performed, but a complete Git history secret audit is not claimed.

<a id="section-7-2"></a>

### 7.2 Governance

All 26 inspected resources in rg-energycloud-prod had the required tags: environment=prod,

project=energycloud, owner=energycloud-team11. The custom policy audit-environment-tag audits environment tag compliance at resource-group scope. Its audit effect identifies noncompliance rather than blocking deployment. The final tag audit returned zero missing tags; some Azure- generated resources were tagged separately.

Figures 18 and 19 document the policy assignment and final resource tagging audit.

![EnergyCloud figure](figures/figure-18.png)

<a id="figure-18"></a>

**Figure 18 — Policy assignment**

![EnergyCloud figure](figures/figure-19.png)

<a id="figure-19"></a>

**Figure 19 — Tag audit**

<a id="section-7-3"></a>

### 7.3 Monitoring and diagnostics

Log Analytics law-energycloud-prod uses PerGB2018, 30-day workspace default retention and a 0.1 GB/day ingestion cap. Workspace-based Application Insights appi-energycloud-prod is provisioned successfully (component retention property 90 days; actual table retention depends on workspace/table settings). OpenTelemetry trace sampling is 10%; Live Metrics is disabled.

Diagnostic settings route frontend/backend HTTP, console and platform logs, Function logs, PostgreSQL diagnostics and Key Vault audit events to Log Analytics. Delivery of every category and comprehensive distributed tracing have not been independently validated.

Example KQL queries (dependent on diagnostic table availability):

```powershell
AppServiceHTTPLogs
| where TimeGenerated > ago(24h)
| summarize Requests=count() by bin(TimeGenerated, 1h)
AppServiceHTTPLogs
| where TimeGenerated > ago(24h) and ScStatus >= 500
| summarize Errors=count() by ScStatus
```

<a id="section-7-4"></a>

### 7.4 Alerts and monitoring visualization

<a id="table-11"></a>

**Table 11 — Monitoring alert rules**

| Alert | Condition |
| --- | --- |
| alert-energycloud-backend- errors | More than 5 HTTP 5xx errors in 5 minutes; severity 2 |
| alert-energycloud-backend- latency | AverageResponseTime above 2 seconds in 5 minutes; severity 2; provisioned through Terraform |
| Application Insights Failure Anomalies | Automatic abnormal failure pattern detection |

Custom metric alerts evaluate every five minutes; dedicated notification action groups are not attached. A separate $20 monthly budget monitors expenditure. The latency metric is marked deprecated and should be replaced in future.

Figure 20 shows the configured monitoring alert rules.

![EnergyCloud figure](figures/figure-20.png)

<a id="figure-20"></a>

**Figure 20 — Monitoring alert configuration**

Figure 21 presents the observed backend request, error, response time and CPU metrics.

![EnergyCloud figure](figures/figure-21.png)

<a id="figure-21"></a>

**Figure 21 — Azure Monitor metrics view**

The Azure Monitor Metrics view recorded approximately 1,270 requests, one HTTP server error, 1.55 seconds average response time and 3.27 minutes CPU time over the selected period. These are observed platform metrics, not a formal load test. The screenshot is a metrics visualization, not evidence of a separately saved Azure dashboard or workbook.

<a id="section-8"></a>

## 8. Cost Analysis

Cost efficiency is a central design constraint because the project operates under an Azure for Students subscription. The estimate below evaluates the complete architecture, including reused resources, rather than only the incremental cost of the upgrade.

The estimate assumes 730 hours/month, Austria East, low prototype traffic, one shared B1 plan and the existing Burstable PostgreSQL instance. Amounts are USD before student credits and taxes; they are indicative planning estimates, not actual billing or verified regional quotations.

<a id="table-12"></a>

**Table 12 — Estimated monthly costs**

| Azure service | Configuration | Estimated monthly cost |
| --- | --- | --- |
| Azure App Service Plan | Linux B1, one instance | $13–18 |
| Frontend App Service | Shared B1 plan | $0 additional compute |
| Backend App Service | Shared B1 plan | $0 additional compute |
| Azure Functions | Shared B1 plan | $0 additional compute |
| Azure Database for PostgreSQL | Burstable Standard B1ms _ | $15–22 |
| PostgreSQL storage | 32 GB | $4–6 |
| Azure Container Registry | Basic | $5–6 |
| Reports Blob Storage | Standard LRS | $0.10–0.50 |
| Function runtime storage | Standard LRS | $0.10–0.50 |
| Terraform state storage | Low storage consumption | $0.10–0.50 |
| Azure Key Vault | Standard, low transaction volume | $0.10–0.50 |
| Virtual Network and NSGs | Standard configuration | $0 |
| PostgreSQL private endpoint | One private endpoint | $7–9 |
| Private DNS zone | One zone, low query volume | $0.50–1 |
| Log Analytics and Application Insights | Limited telemetry ingestion | $0–8 |
| Azure Monitor alerts | Low number of monitored metrics | $0.20–1 |
| Managed identities | User-assigned identities | $0 |
| Azure Policy | Standard resource governance | $0 |
| Azure Cost Management budget | Budget monitoring | $0 |
| Network data transfer | Low traffic assumption | $0–2 |
| Total estimated monthly cost |  | $45–75 |

Figure 22 illustrates the distribution of the representative monthly cost scenario.

![EnergyCloud figure](figures/figure-22.png)

<a id="figure-22"></a>

**Figure 22 — Illustrative monthly cost distribution**

The representative $60/month scenario attributes $15 to application compute, $24 to database compute/storage, $5.50 to ACR, $9 to private networking/DNS, $4 to monitoring, $1.50 to storage/Key Vault and $1 to transfer. Compute and database account for 65%. Sharing one B1 plan instead of three could save approximately $30/month under the illustrative $15/plan assumption. LRS, report lifecycle rules, Burstable database hosting, 10% trace sampling and the workspace cap further control costs.

Figure 23 shows the configured monthly budget.

![EnergyCloud figure](figures/figure-23.png)

<a id="figure-23"></a>

**Figure 23 — Monthly budget**

The $20 monthly budget budget-energycloud-monthly is a spending target, not a hard cap or a guarantee of affordability. The full operating estimate includes reused resources. Stopping individual App Services does not stop dedicated plan charges; stopping PostgreSQL may leave storage charges. Decommission only after evaluation. See https://azure.microsoft.com/en-us/ pricing/calculator/ for regional estimates.

<a id="section-9"></a>

## 9. Limitations and Lessons Learned

The deployed prototype demonstrates the required cloud engineering concepts, but its academic scope and budget impose deliberate trade-offs. The following assessment identifies limitations, operational implications and improvements appropriate for a larger deployment.

<a id="table-13"></a>

**Table 13 — Limitations and improvements**

| Limitation | Implication / future improvement |
| --- | --- |
| Shared single-instance B1 plan | Resource contention; separate plans and scaling for higher demand |
| Burstable database, no HA or geo-backup | Limited resilience; introduce HA and recovery testing |
| Public service endpoints remain | Restrict network exposure after validating private connectivity |
| Reused resources and external configuration | Extend Terraform coverage and test a fresh deployment |
| Partial telemetry verification, no dedicated metric notification actions | Validate log delivery, tracing, alert notifciations and availability tests |
| Simulated sensors and threshold-based detection | Integrate real IoT and contextual anomaly detection |
| No end-user authentication or comprehensive load/ security testing | Add application RBAC and production readiness tests |

<a id="section-9-2"></a>

### 9.2 Lessons learned

Key lessons were that DNS, routing and firewall configuration must be considered together; environment variables require correct values; managed identities reduce stored credentials; OIDC requires exact token subject matching; Terraform and CD must have separate ownership of image versions; and monitoring and cost governance require ongoing verification. The project achieved a functional academic prototype with successful automated deployment, not a fully hardened municipal production system.

<a id="section-10"></a>

## 10. Annexes

This annex provides the repository and application references, deployment prerequisites, validation procedure and safe decommissioning steps needed to reproduce and evaluate the solution.

<a id="section-10-1"></a>

### 10.1 Access and documentation

<a id="table-14"></a>

**Table 14 — Project access and documentation**

| Resource | URL / location |
| --- | --- |
| Application repository | https://github.com/Sweetieees/energy monitoring system _ _ |
| Infrastructure repository | https://github.com/Sweetieees/energy monitoring infrastructure _ _ |
| Frontend | https://web-energy-6875cf3d9a.azurewebsites.net |
| API | https://api-energy-6875cf3d9a.azurewebsites.net |
| API documentation | https://api-energy-6875cf3d9a.azurewebsites.net/docs |
| Supplementary documentation | Application README and docs/USER GUIDE.md; infrastructure README, docs/ _ ARCHITECTURE.md, docs/MONITORING.md |

<a id="section-10-2"></a>

### 10.2 Deployment from scratch

Prerequisites: Azure subscription with resource provisioning and RBAC permissions, Azure CLI, Git, Terraform 1.17.2, Docker, Python 3.12, Node.js 24 and Azure Functions Core Tools. Clone both repositories and authenticate:

```powershell
git clone https://github.com/Sweetieees/energy_monitoring_system.git
git clone https://github.com/Sweetieees/energy_monitoring_infrastructure.git
az login
az account show
```

Bootstrap remote state using the infrastructure repository's bootstrap/ configuration. In an empty subscription, first provision equivalent Linux B1 App Service plan and PostgreSQL Flexible Server (Standard_B1ms, 32 GB), initialize the energy_monitoring schema and supply their identifiers to Terraform. Configure backend state settings and the ignored production variable file with required inputs. Keep secrets outside Git. Ensure required Key Vault secrets and initial container images are available before application startup; initial registry/image bootstrap may require staged provisioning.

```powershell
cd energy_monitoring_infrastructure
terraform init
terraform fmt -recursive
terraform validate
terraform plan "-var-file=environments/prod.tfvars" "-out=prod.tfplan"
terraform apply prod.tfplan
terraform output
terraform plan "-var-file=environments/prod.tfvars"
```

Configure the GitHub deployment identity, federated credential and scoped AcrPush/Website Contributor roles as described in sections 6–7. Set the GitHub workflow's Azure identity, subscription and resource configuration to the target deployment. Run the application workflow

on main to build, publish and deploy both images. Configure supplementary monitoring and budget settings not covered by Terraform. Use the repository README files for environment- specific details.

Deploy Function source separately: package function_app.py, host.json and requirements.txt at ZIP root; exclude .venv and local.settings.json.

```powershell
az functionapp deployment source config-zip `
--resource-group rg-energycloud-prod `
--name func-energy-6875cf3d9a `
--src "<path-to-function-deployment.zip>" --build-remote true
az functionapp function list `
--resource-group rg-energycloud-prod `
--name func-energy-6875cf3d9a -o table
```

A complete deployment into an empty subscription has not been independently tested; resource names and configuration must be adapted to the target subscription.

<a id="section-10-3"></a>

### 10.3 Validation

```powershell
Invoke-RestMethod -Uri "https://api-energy-6875cf3d9a.azurewebsites.net/api/health"
Invoke-RestMethod -Uri "https://api-energy-6875cf3d9a.azurewebsites.net/api/summary"
Invoke-WebRequest -Uri "https://web-energy-6875cf3d9a.azurewebsites.net" -UseBasicParsing
```

Verify HTTP 200, dashboard filters, historical readings, anomaly alerts and CSV download. Compare summary counts across scheduled executions to verify ingestion. Check linuxFxVersion for both App Services against the deployed Git SHA. A final Terraform plan should show no changes when configuration and infrastructure match.

<a id="section-10-4"></a>

### 10.4 Destruction

After evaluation, back up data and reports, verify the subscription and review the destruction plan. Do not execute during evaluation.

```powershell
terraform plan -destroy "-var-file=environments/prod.tfvars" "-out=destroy.tfplan"
terraform apply destroy.tfplan
```

Review separately managed resources and reused PostgreSQL/App Service plan before deletion; deleting a resource group can also delete resources outside Terraform. Remove remote state storage only after destruction and preservation of required state information. Review remaining resources and charges.

<a id="section-10-5"></a>

### 10.5 References

- Microsoft Azure documentation: https://learn.microsoft.com/en-us/azure/

- Terraform: https://developer.hashicorp.com/terraform/docs

- AzureRM provider: https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs

- GitHub Actions: https://docs.github.com/en/actions

- Docker: https://docs.docker.com/

- Twelve-Factor App: https://12factor.net/
