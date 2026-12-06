# EnergyCloud

## Cloud-Native Smart City Energy Monitoring and Optimization Platform

**Cloud Computing — Final Project**

JUNIA ISEN Lille  
Academic Year 2026–2027  
Team 11:
Gifty Naa Teki Akuetteh
Nisy Adjei Acheampong
Gabriel Nii Attoh Quaye
Derrick Marfo
Cloud Provider: Microsoft Azure  
Submission Date: December 7, 2026

---

## Table of Contents

1. [Context and Objectives](#1-context-and-objectives)
2. [Architecture Overview](#2-architecture-overview)
3. [Storage Design](#3-storage-design)
4. [Compute Design](#4-compute-design)
5. [Network Design](#5-network-design)
6. [Cloud-Native Engineering](#6-cloud-native-engineering)
7. [Security, Governance and Monitoring](#7-security-governance-and-monitoring)
8. [Cost Analysis](#8-cost-analysis)
9. [Limitations and Lessons Learned](#9-limitations-and-lessons-learned)
10. [Annexes](#10-annexes)

---

## 1. Context and Objectives

### 1.1 Project Context

Energy consumption management is an important challenge for modern cities, particularly in public buildings such as schools, libraries and sports facilities. Monitoring consumption continuously allows organizations to identify abnormal energy usage, improve operational visibility and support data-driven energy management decisions.

EnergyCloud is a cloud-native smart city energy monitoring platform designed to collect, process, store and visualize energy consumption data from multiple buildings.

The application simulates IoT sensor measurements and provides a centralized dashboard through which users can monitor energy consumption, identify anomalies, consult historical measurements and export reports.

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

### 1.4 Project Scope

The project focuses primarily on cloud architecture, infrastructure automation, security, observability and cloud-native engineering rather than the complexity of the application itself.

The production environment is deployed in the Azure Austria East region. The architecture prioritizes managed cloud services, operational simplicity, security and cost efficiency to accommodate the limitations of an educational Azure subscription.

---

## 2. Architecture Overview

### 2.1 Architecture Overview

EnergyCloud adopts a multi-tier cloud-native architecture deployed on Microsoft Azure. The system separates the presentation, application, data and ingestion layers into independently managed components, improving maintainability, security and operational flexibility.

The architecture combines containerized applications, serverless computing, managed database services, object storage and centralized monitoring. Infrastructure provisioning and configuration are managed using Terraform, while GitHub Actions supports automated integration and application deployment workflows.

The architecture is organized into six main layers:

- **Presentation layer:** A React and TypeScript web application providing an interactive energy monitoring dashboard.
- **Application layer:** A FastAPI backend responsible for business logic, REST API endpoints, anomaly detection and report generation.
- **Data ingestion layer:** An Azure Function responsible for periodically generating and submitting simulated sensor measurements.
- **Data persistence layer:** Azure Database for PostgreSQL and Azure Blob Storage.
- **Security and networking layer:** Azure Virtual Network, Network Security Groups, Private Endpoints, managed identities and Azure Key Vault.
- **Operations and governance layer:** Azure Monitor, Application Insights, Log Analytics, Azure Policy and Azure Cost Management.

This separation of responsibilities reduces coupling between components and allows individual services to be maintained and updated independently.

### 2.2 Technology Stack

The technologies selected for EnergyCloud are presented in the following table.

| Component              | Technology                                                        | Purpose                                              |
| ---------------------- | ----------------------------------------------------------------- | ---------------------------------------------------- |
| Frontend               | React, TypeScript, Vite                                           | Interactive web dashboard                            |
| Data visualization     | Recharts                                                          | Energy consumption charts and historical trends      |
| Backend                | Python 3.12, FastAPI                                              | REST API and business logic                          |
| Database access        | SQLAlchemy, Psycopg                                               | Relational data access and persistence               |
| Database               | Azure Database for PostgreSQL Flexible Server                     | Storage of buildings, measurements and alerts        |
| Object storage         | Azure Blob Storage                                                | Storage and retrieval of CSV reports                 |
| Serverless computing   | Azure Functions                                                   | Automated sensor data ingestion                      |
| Containerization       | Docker                                                            | Reproducible application packaging                   |
| Container registry     | Azure Container Registry                                          | Centralized container image storage                  |
| Application hosting    | Azure App Service                                                 | Hosting frontend and backend containers              |
| Infrastructure as Code | Terraform                                                         | Infrastructure provisioning and configuration        |
| CI/CD                  | GitHub Actions                                                    | Automated testing, building and deployment workflows |
| Cloud authentication   | Managed Identities, Microsoft Entra ID, OIDC                      | Secure service and deployment authentication         |
| Secrets management     | Azure Key Vault                                                   | Centralized protection of sensitive configuration    |
| Networking             | Azure VNet, NSG, Private Link, Private DNS                        | Network isolation and secure database connectivity   |
| Observability          | Azure Monitor, Application Insights, Log Analytics, OpenTelemetry | Centralized logs, metrics and application telemetry  |
| Governance             | Azure Policy and resource tags                                    | Resource organization and compliance auditing        |
| Cost management        | Azure Cost Management                                             | Budget monitoring and expenditure visibility         |

### 2.3 Azure Service Selection and Justification

The Azure services were selected according to the functional requirements of the application, the principles of cloud-native architecture and the financial constraints of an Azure for Students subscription.

**Azure App Service**

Azure App Service was selected to host the containerized frontend and backend applications. As a Platform as a Service (PaaS) offering, it reduces the operational overhead associated with managing virtual machines, operating systems and application hosting infrastructure.

The frontend and backend are deployed as separate web applications while sharing an existing App Service Plan. This approach provides application-level separation while limiting infrastructure costs.

**Azure Container Registry**

Azure Container Registry provides a centralized repository for storing and distributing Docker images. It supports versioned application images and integration with Azure App Service.

Managed identities allow the web applications to retrieve their container images without storing registry usernames or passwords in the application configuration.

**Azure Database for PostgreSQL**

PostgreSQL was selected because the application manages structured and relational data, including buildings, sensor measurements and anomaly alerts.

The managed Azure database service reduces database administration responsibilities while providing persistent storage and managed database capabilities. A Private Endpoint and Private DNS configuration provide private connectivity between the backend and the database.

**Azure Functions**

Azure Functions was selected to implement automated sensor data ingestion. A timer-triggered Python function executes every five minutes, generates simulated measurements for the three monitored buildings and submits them to the backend API.

This approach separates periodic ingestion tasks from the main application and eliminates the need to maintain a dedicated sensor simulation server.

**Azure Blob Storage**

Azure Blob Storage provides object storage for generated CSV reports. Separating report files from relational application data allows each storage service to be used according to its intended purpose.

The backend accesses Blob Storage using a managed identity, avoiding the need to store storage account access keys.

**Azure Key Vault**

Azure Key Vault centralizes sensitive configuration, including the database connection string and the ingestion API key.

Application components retrieve authorized secrets through managed identities and Key Vault references. This reduces the exposure of credentials in source code, container images and deployment configurations.

**Azure Monitor and Application Insights**

Azure Monitor, Application Insights and Log Analytics provide centralized observability across the deployed infrastructure.

These services support application performance monitoring, HTTP request analysis, function execution tracking, database logging and operational troubleshooting.

### 2.4 Global Architecture Diagram

The following diagram illustrates the main components of the EnergyCloud production architecture and the communication flows between them.

![azure energy architecture](azure_energy_architecture.drawio.png)

The architecture distinguishes between publicly accessible application endpoints, private data connectivity, supporting Azure services and the infrastructure management and deployment workflows.

The frontend communicates with the backend through HTTPS REST API requests. The backend is configured to communicate with PostgreSQL through Private Link and accesses Azure Blob Storage using identity-based authentication.

Azure Functions communicates with the backend through an authenticated ingestion endpoint. Monitoring data is collected centrally through Azure Monitor and Log Analytics.

Terraform manages infrastructure provisioning, while GitHub Actions automates application validation, container builds and the configured application deployment process.

### 2.5 Application Data Flow

The EnergyCloud data lifecycle consists of five main stages.

**Stage 1 — Sensor data generation**

A timer-triggered Azure Function generates simulated energy consumption and temperature measurements for the library, gymnasium and classroom block every five minutes.

**Stage 2 — Secure data ingestion**

The Azure Function submits the generated measurements to the FastAPI backend through HTTPS requests. An ingestion API key protects the ingestion endpoint against unauthorized submissions.

**Stage 3 — Processing and persistence**

The backend validates incoming measurements and compares energy consumption values against building-specific thresholds.

Valid measurements are stored in PostgreSQL. When a measurement exceeds the corresponding threshold, an anomaly alert is generated and persisted in the database.

**Stage 4 — Visualization**

The React frontend retrieves processed data through REST API endpoints and displays energy consumption indicators, historical measurements, building-specific statistics and anomaly alerts.

**Stage 5 — Report generation and storage**

Users can request CSV reports through the application. The backend retrieves the relevant measurements from PostgreSQL, generates a CSV file and uploads it to Azure Blob Storage, from which the report can subsequently be downloaded.

### 2.6 Cloud-Native Design Principles

The EnergyCloud architecture applies several fundamental cloud-native design principles.

| Principle                    | Implementation in EnergyCloud                                               |
| ---------------------------- | --------------------------------------------------------------------------- |
| Separation of concerns       | Independent frontend, backend, ingestion and persistence components         |
| Infrastructure automation    | Declarative Terraform configuration and remote state management             |
| Reproducibility              | Docker images and version-controlled infrastructure                         |
| Managed services             | Azure App Service, PostgreSQL, Blob Storage and Azure Functions             |
| Stateless application design | Persistent application data stored outside application containers           |
| Security by design           | Managed identities, RBAC, Key Vault and private database connectivity       |
| Observability                | Centralized logging, application telemetry and monitoring alerts            |
| Continuous integration       | Automated API tests, application builds and Terraform validation            |
| Continuous deployment        | Successfully validated GitHub Actions deployment using OIDC authentication  |
| Cost efficiency              | Shared App Service Plan, selective diagnostic logging and budget monitoring |

The resulting architecture provides a foundation for future scalability and maintainability while remaining appropriate for the project's current workload and educational budget.

---

## 3. Storage Design

### 3.1 Storage Architecture Overview

EnergyCloud implements a heterogeneous storage architecture in which different storage services are selected according to the nature, purpose and access requirements of the data being stored.

Rather than relying on a single storage solution for all application requirements, the architecture separates structured application data, generated reports, infrastructure state and serverless runtime data.

The storage architecture consists of four main components:

| Storage component            | Storage technology                            | Purpose                                                                 |
| ---------------------------- | --------------------------------------------- | ----------------------------------------------------------------------- |
| Application database         | Azure Database for PostgreSQL Flexible Server | Persistent storage of buildings, sensor measurements and anomaly alerts |
| Report storage               | Azure Blob Storage                            | Storage and retrieval of generated CSV reports                          |
| Infrastructure state storage | Azure Blob Storage                            | Remote Terraform state management                                       |
| Function runtime storage     | Azure Storage Account                         | Azure Functions runtime operations and execution coordination           |

This separation allows each storage component to be configured independently according to its security, availability, performance and cost requirements.

![azure storage architecture](azure_storage_architecture.drawio.png)

### 3.2 Relational Database — Azure Database for PostgreSQL

#### 3.2.1 Database Selection

Azure Database for PostgreSQL Flexible Server is used as the primary persistent data store for EnergyCloud.

PostgreSQL was selected because the application processes structured data with clearly defined relationships between buildings, sensor measurements and anomaly alerts.

The relational database model provides several advantages:

- Structured data organization through relational tables.
- Referential integrity between related entities.
- Support for ACID transactions.
- Efficient SQL-based filtering, aggregation and analytical queries.
- Compatibility with Python and SQLAlchemy.
- Reliable persistence of historical sensor measurements.
- Support for indexes and query optimization as data volumes increase.

Using a managed PostgreSQL service reduces the operational responsibilities associated with maintaining a database server, including operating system maintenance, database infrastructure management and backup administration.

#### 3.2.2 Logical Data Model

The application database organizes information around three principal business entities.

| Entity          | Description                                                                              |
| --------------- | ---------------------------------------------------------------------------------------- |
| Buildings       | Information about monitored buildings and their energy consumption thresholds            |
| Energy readings | Historical energy consumption and temperature measurements associated with each building |
| Alerts          | Anomaly events generated when measurements exceed configured thresholds                  |

Each building can be associated with multiple energy readings and anomaly alerts.

This relational structure allows the backend to retrieve historical measurements, calculate aggregated consumption indicators, filter data by building and identify abnormal energy consumption patterns.

![energy database model](energy_database_model.drawio.png)

#### 3.2.3 Data Ingestion and Growth

The Azure Function generates one measurement for each of the three monitored buildings every five minutes.

Under normal continuous operation, the expected data generation rate is:

| Period             | Expected sensor readings |
| ------------------ | -----------------------: |
| Every five minutes |                        3 |
| Every hour         |                       36 |
| Every day          |                      864 |
| Every 30 days      |                   25,920 |
| Every year         |                  315,360 |

These estimates assume uninterrupted execution of the ingestion function and successful persistence of every generated measurement.

Additional records may be generated when energy consumption anomalies are detected.

The expected workload remains moderate for a managed PostgreSQL database, making the existing database service appropriate for the current application requirements.

However, continuous ingestion results in progressive database growth. A larger production deployment would require additional consideration of indexing, table partitioning, historical data retention and database capacity planning.

#### 3.2.4 Database Connectivity and Security

The PostgreSQL server is integrated into the production infrastructure through an Azure Private Endpoint and a Private DNS Zone.

The backend has virtual network integration and a configured private database path; runtime DNS and TCP verification remain pending.

Database credentials are stored in Azure Key Vault rather than being embedded directly in the application source code or Docker images.

The backend retrieves its database connection configuration through a Key Vault reference.

SQLAlchemy manages database connections and application-level persistence. Connection health verification is enabled through connection pool pre-ping, reducing the likelihood of application failures caused by stale database connections.

This configuration provides multiple layers of protection:

- Private database connectivity.
- Centralized database credential management.
- Controlled access to sensitive configuration.
- Separation between application execution and persistent data storage.

#### 3.2.5 Integration of the Existing Database

The project reuses the PostgreSQL Flexible Server created during the initial application deployment.

The deployed database configuration was verified using Azure CLI.

| Configuration              | Value                                         |
| -------------------------- | --------------------------------------------- |
| Database service           | Azure Database for PostgreSQL Flexible Server |
| Server name                | `energy-pg-g11`                               |
| Resource group             | `rg-energy-monitoring`                        |
| Compute SKU                | Standard_B1ms                                 |
| Compute tier               | Burstable                                     |
| Allocated storage          | 32 GB                                         |
| Backup retention           | 7 days                                        |
| Geo-redundant backup       | Disabled                                      |
| High availability          | Disabled                                      |
| Public network access      | Enabled                                       |
| Private connectivity       | Private Endpoint and Private DNS              |
| Infrastructure integration | Terraform data source                         |
| Credential management      | Azure Key Vault                               |

The Burstable compute tier was selected for its cost efficiency and suitability for workloads with relatively low average resource utilization and occasional increases in processing demand.

The allocated storage capacity of 32 GB is appropriate for the current workload, which generates approximately 315,360 sensor measurements annually under continuous operation.

The database maintains a seven-day backup retention period, providing a limited recovery window in the event of accidental data loss or database corruption.

Geo-redundant backups and high availability are disabled to limit infrastructure expenditure within the constraints of the Azure for Students subscription. This represents a deliberate trade-off between operational resilience and cost efficiency.

Although private connectivity has been implemented through Azure Private Link, public network access remains enabled at the database server level. Disabling public network access after validating all private connectivity requirements would further strengthen the security of the architecture.

Reusing the existing database avoids unnecessary data migration, preserves historical measurements and reduces infrastructure duplication and associated costs.

The main Terraform configuration manages the integration of the database into the upgraded network architecture rather than provisioning a replacement database server.

### 3.3 Object Storage — Azure Blob Storage

#### 3.3.1 Storage Selection

Azure Blob Storage is used to store CSV reports generated by the EnergyCloud backend.

Unlike sensor measurements, CSV reports are file-based objects that do not require relational relationships or transactional database operations.

Object storage was therefore selected instead of storing report files directly inside PostgreSQL.

This design provides several advantages:

- Separation of structured application data from generated files.
- Independent storage capacity management.
- Efficient storage and retrieval of file-based objects.
- Integration with Azure managed identities.
- Support for storage access tiers and automated lifecycle management.
- Reduced database storage overhead.

The storage account dedicated to report management is provisioned through Terraform.

The deployed configuration was verified using Azure CLI.

| Configuration             | Value                           |
| ------------------------- | ------------------------------- |
| Storage service           | Azure Blob Storage              |
| Storage account           | `stenergy6875cf3d9a`            |
| Resource group            | `rg-energycloud-prod`           |
| Account type              | General-purpose v2 (StorageV2)  |
| Replication               | Standard_LRS                    |
| Default access tier       | Hot                             |
| HTTPS-only traffic        | Enabled                         |
| Minimum TLS version       | TLS 1.2                         |
| Shared key access         | Disabled                        |
| Anonymous blob access     | Disabled                        |
| Application access        | Managed identity and Azure RBAC |
| Lifecycle management      | Enabled                         |
| Infrastructure management | Terraform                       |

The general-purpose v2 storage account provides support for modern Azure Blob Storage capabilities, including access tier management, lifecycle policies and identity-based authentication.

The Hot access tier is used as the default because recently generated reports are expected to be accessed and downloaded shortly after creation.

Shared key authentication and anonymous blob access are disabled, ensuring that the configured application storage access relies on authorized identity-based authentication rather than reusable storage account credentials.

![Reports storage containers](image-1.png)

#### 3.3.2 Report Generation Workflow

The report generation process is initiated through the EnergyCloud application.

The backend performs the following operations:

1. Receives a report generation request.
2. Retrieves the relevant sensor measurements from PostgreSQL.
3. Processes the retrieved data and generates a CSV file.
4. Authenticates to Azure Blob Storage using its managed identity.
5. Uploads the generated report to the designated storage container.
6. Makes the stored report available for subsequent retrieval and download.

This approach ensures that generated reports are stored independently of the backend container's local filesystem.

Consequently, application restarts, container replacements and application deployments do not cause the loss of previously generated reports.

#### 3.3.3 Identity-Based Storage Access

The backend accesses Azure Blob Storage using a user-assigned managed identity.

Azure RBAC permissions authorize the backend to perform the storage operations required for report management.

This approach eliminates the need to embed storage account access keys or connection strings containing storage credentials in the application.

The report storage architecture therefore follows the principle of least privilege by assigning storage permissions to the application identity rather than distributing reusable credentials.

### 3.4 Storage Access Tiers and Lifecycle Management

Azure Blob Storage provides different access tiers designed to accommodate varying data access patterns and storage cost requirements.

| Access tier | Intended usage             | Characteristics                                     |
| ----------- | -------------------------- | --------------------------------------------------- |
| Hot         | Frequently accessed data   | Higher storage cost and lower access cost           |
| Cool        | Infrequently accessed data | Lower storage cost and higher access cost           |
| Cold        | Rarely accessed data       | Lower storage cost with higher retrieval costs      |
| Archive     | Long-term archival data    | Offline storage requiring rehydration before access |

EnergyCloud uses the Hot access tier as the default tier for newly generated CSV reports.

Reports are expected to be accessed more frequently shortly after their creation. As reports become older, the probability of retrieval decreases, making lower-cost storage tiers more appropriate.

To address this access pattern, a Terraform-managed lifecycle policy named `archive-old-reports` has been implemented.

The deployed lifecycle policy was verified using Azure CLI.

| Policy parameter      | Configuration                              |
| --------------------- | ------------------------------------------ |
| Policy name           | `archive-old-reports`                      |
| Policy status         | Enabled                                    |
| Blob type             | Block blobs                                |
| Target prefix         | `reports/`                                 |
| Initial access tier   | Hot                                        |
| Transition to Cool    | More than 30 days after last modification  |
| Automatic deletion    | More than 365 days after last modification |
| Transition to Cold    | Not configured                             |
| Transition to Archive | Not configured                             |

The lifecycle policy operates according to the following stages.

**Stage 1 — Recent reports**

Newly generated reports are stored in the Hot access tier, providing immediate access and relatively low retrieval costs.

**Stage 2 — Infrequently accessed reports**

Reports that have not been modified for more than 30 days become eligible for automatic transition to the Cool access tier.

This reduces storage costs while maintaining online access to historical reports.

**Stage 3 — Expired reports**

Reports that have not been modified for more than 365 days become eligible for automatic deletion.

This prevents indefinite accumulation of generated files and establishes a defined retention policy.

The lifecycle policy is restricted to block blobs matching the `reports/` prefix. Consequently, it does not apply to Terraform state files, Azure Functions runtime data or unrelated storage objects.

The lifecycle management strategy provides several benefits:

- Automated management of aging reports.
- Reduced long-term storage expenditure.
- Defined report retention periods.
- Reduced operational maintenance.
- Improved predictability of storage growth.
- Alignment between storage costs and expected access patterns.

The Archive tier was not selected because the application does not currently require long-term offline archival storage. Keeping historical reports in the Cool tier allows them to remain accessible without requiring rehydration.

Although the policy is named `archive-old-reports`, its configured actions consist of transition to the Cool tier and eventual deletion rather than transition to the Azure Archive tier.

![Storage lifecycle policy](image-2.png)

### 3.5 Terraform Remote State Storage

A separate Azure Blob Storage backend is used to maintain Terraform's remote infrastructure state.

Unlike application storage, Terraform state contains infrastructure metadata describing the relationship between Terraform configuration and deployed Azure resources.

Remote state storage provides:

- Centralized infrastructure state.
- Collaboration between authorized infrastructure maintainers.
- State persistence independently of local development environments.
- State locking through Azure Blob leases.
- Controlled access to infrastructure metadata.

The Terraform state storage is separated from application report storage to avoid mixing infrastructure management data with application-generated content.

This separation also enables independent access control and reduces the risk of application operations affecting infrastructure state.

Terraform state is considered sensitive because it may contain resource identifiers, configuration values and sensitive infrastructure information.

Consequently, state files are not committed to the GitHub repositories, and access to the remote backend must be restricted to authorized infrastructure maintainers.

The remote state infrastructure is initialized during the bootstrap stage before the main Terraform deployment.

### 3.6 Azure Functions Runtime Storage

Azure Functions requires a storage account to support its runtime operations.

EnergyCloud uses a dedicated storage account for the Azure Function responsible for automated sensor data generation.

| Configuration             | Value                           |
| ------------------------- | ------------------------------- |
| Storage account           | `stfuncenergy6875cf3d9a`        |
| Associated Function App   | `func-energy-6875cf3d9a`        |
| Purpose                   | Azure Functions runtime storage |
| Authentication            | Managed identity                |
| Account type              | StorageV2                       |
| Replication               | Standard_LRS                    |
| Default access tier       | Hot                             |
| Shared key access         | Disabled                        |
| Anonymous blob access     | Disabled                        |
| Secure transfer           | HTTPS required                  |
| Minimum TLS version       | TLS 1.2                         |
| Infrastructure management | Terraform                       |

The Hot access tier is appropriate for Azure Functions runtime storage because operational data may be accessed regularly during function execution and runtime coordination.

Standard Locally Redundant Storage was selected to provide a cost-efficient level of storage durability for the current workload. Unlike generated report files, function runtime data is operationally sensitive and must remain accessible to the Azure Functions host. Therefore, the report lifecycle policy is not applied to this dedicated runtime storage account.

The runtime storage account supports internal Azure Functions operations, including runtime coordination and timer-trigger execution management.

A dedicated storage account was selected instead of reusing the report storage account.

This separation provides several benefits:

- Isolation between application files and runtime data.
- Independent security configuration.
- Reduced risk of application lifecycle policies affecting function runtime data.
- Clear separation of operational responsibilities.
- Independent monitoring and troubleshooting.

The Function App accesses its runtime storage using a dedicated managed identity and Azure RBAC permissions.

This configuration avoids reliance on storage account shared keys for the configured runtime connection.

![Function storage configuration](image-3.png)

### 3.7 Storage Redundancy and Availability

Storage redundancy determines how data is replicated and protected against underlying infrastructure failures.

Azure provides several storage redundancy options.

| Replication option                | Description                                                                               |
| --------------------------------- | ----------------------------------------------------------------------------------------- |
| Locally Redundant Storage (LRS)   | Replicates data three times within a single physical location in the primary Azure region |
| Zone-Redundant Storage (ZRS)      | Replicates data across three availability zones within the primary region                 |
| Geo-Redundant Storage (GRS)       | Replicates data locally and asynchronously to a secondary Azure region                    |
| Geo-Zone-Redundant Storage (GZRS) | Combines availability-zone redundancy with asynchronous replication to a secondary region |

The deployed report storage and Azure Functions runtime storage accounts both use Standard Locally Redundant Storage (Standard_LRS).

| Storage component               | Replication strategy | Default access tier |
| ------------------------------- | -------------------- | ------------------- |
| CSV report storage              | Standard_LRS         | Hot                 |
| Azure Functions runtime storage | Standard_LRS         | Hot                 |

LRS maintains three copies of stored data within a single physical location, protecting against certain hardware failures while providing a cost-efficient redundancy option.

The selection of LRS was motivated by the following considerations:

- The project operates within the financial constraints of an Azure for Students subscription.
- The current workload does not require multi-region availability.
- Generated CSV reports can be recreated from retained database measurements.
- The application is intended for academic demonstration rather than mission-critical municipal operations.
- Higher redundancy options would increase infrastructure expenditure.

However, LRS does not protect against the complete failure of an Azure physical location or region. This limitation represents an accepted availability trade-off for the current project scope.

#### PostgreSQL Backup and Availability

PostgreSQL uses a separate backup and availability configuration from Azure Storage accounts.

The deployed database configuration includes:

| Parameter               | Configuration |
| ----------------------- | ------------- |
| Allocated storage       | 32 GB         |
| Backup retention period | 7 days        |
| Geo-redundant backup    | Disabled      |
| High availability       | Disabled      |

The seven-day backup retention period provides a limited point-in-time recovery window.

The absence of high availability and geo-redundant backups reduces operational costs but limits resilience against infrastructure and regional failures.

For a future municipal production deployment, zone-redundant storage, geo-redundant backups, database high availability and formal disaster recovery procedures should be evaluated according to the criticality of the monitored infrastructure.

The current redundancy strategy therefore prioritizes affordability and operational simplicity while acknowledging its availability limitations.

### 3.8 Storage Security

Security is implemented across the storage architecture using a combination of identity management, network controls, credential protection and transport encryption.

| Security mechanism                 | Implementation                                       |
| ---------------------------------- | ---------------------------------------------------- |
| Private database connectivity      | PostgreSQL Private Endpoint and Private DNS          |
| Database credential protection     | Azure Key Vault                                      |
| Application storage authentication | Backend managed identity                             |
| Function runtime authentication    | Function App managed identity                        |
| Authorization                      | Azure RBAC                                           |
| Secure communication               | HTTPS and TLS                                        |
| Infrastructure state protection    | Remote backend access control and exclusion from Git |
| Anonymous access restriction       | Disabled for Function runtime blob storage           |
| Shared key restriction             | Disabled for Function runtime storage                |
| Encryption at rest                 | Azure-managed storage encryption                     |

These mechanisms reduce the exposure of reusable credentials and sensitive configuration while establishing clear access boundaries between application and infrastructure components.

Storage permissions are assigned according to the responsibilities of each application identity.

The frontend does not require direct access to PostgreSQL or Blob Storage. Instead, storage operations are performed through the backend API.

This design reduces the exposure of data services to external clients and centralizes application-level data access.

### 3.9 Storage Alternatives Considered

Several alternative storage approaches were considered when evaluating the architecture.

| Alternative                     | Advantages                                               | Reason not selected                                                                             |
| ------------------------------- | -------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| Azure Cosmos DB                 | Flexible data models and distributed scalability         | The current workload is relational and does not require global NoSQL distribution               |
| Azure SQL Database              | Managed relational database with enterprise capabilities | PostgreSQL was already integrated into the application and supported the required functionality |
| Self-managed PostgreSQL on a VM | Greater control over database infrastructure             | Increased maintenance, security and operational responsibilities                                |
| Azure Files                     | Managed shared filesystem                                | Generated CSV reports are independent objects and do not require a shared mounted filesystem    |
| Local container filesystem      | Simple temporary file storage                            | Files may be lost during container replacement or application redeployment                      |
| Storing CSV files in PostgreSQL | Centralized storage within a single database             | Introduces unnecessary database storage overhead for file-based objects                         |
| Azure Data Lake Storage         | Suitable for large-scale analytical workloads            | Current data volumes do not justify additional analytical storage complexity                    |

The combination of PostgreSQL and Azure Blob Storage was selected because it provides an appropriate balance between structured data management, object storage, security, maintainability and cost efficiency.

### 3.10 Storage Validation

The storage architecture was validated through functional application tests and production deployment checks.

| Validation operation                        | Result |
| ------------------------------------------- | ------ |
| PostgreSQL connectivity from the backend    | Passed |
| Retrieval of monitored buildings            | Passed |
| Persistence of incoming sensor measurements | Passed |
| Storage of detected anomaly alerts          | Passed |
| Historical data retrieval                   | Passed |
| CSV report generation                       | Passed |
| CSV upload to Azure Blob Storage            | Passed |
| CSV report download                         | Passed |
| Backend managed identity storage access     | Passed |
| Azure Functions runtime storage integration | Passed |
| Terraform remote state operations           | Passed |

During one production validation test, a CSV report containing 2,293 sensor measurements was successfully generated, uploaded to Azure Blob Storage and downloaded through the application.

The downloaded report had a size of 123,503 bytes.

This test demonstrated that the backend could retrieve relational data, transform it into a file-based report and persist the generated file in a separate object storage service.

![Successful CSV report export](image-4.png)

### 3.11 Storage Limitations and Future Considerations

Although the current storage architecture satisfies the functional requirements of EnergyCloud, several improvements could be considered for a larger production deployment.

These include:

- Introducing database partitioning for large historical sensor datasets.
- Establishing formal database retention and archival policies.
- Implementing periodic database restoration tests.
- Evaluating higher storage redundancy options.
- Defining disaster recovery objectives and procedures.
- Introducing additional analytical storage if the number of monitored buildings increases significantly.
- Monitoring long-term storage growth and adjusting lifecycle policies accordingly.

The current storage architecture provides a practical and cost-efficient foundation for EnergyCloud while maintaining a clear separation between relational application data, generated reports, infrastructure state and serverless runtime storage.

---

## 4. Compute Design

### 4.1 Compute Architecture Overview

EnergyCloud adopts a hybrid compute architecture combining containerized application hosting with event-driven function execution.

The compute infrastructure is designed to support three distinct application components: the frontend dashboard, the backend REST API and the automated sensor data ingestion service.

Rather than deploying and maintaining dedicated virtual machines, the project uses managed Azure compute services to reduce infrastructure administration, simplify application deployment and improve operational efficiency.

| Compute component | Azure service     | Responsibility                                                     | Execution model |
| ----------------- | ----------------- | ------------------------------------------------------------------ | --------------- |
| Frontend          | Azure App Service | Hosting the React web dashboard                                    | Continuous      |
| Backend           | Azure App Service | REST API, data processing, anomaly detection and report generation | Request-driven  |
| Sensor ingestion  | Azure Functions   | Automated generation and submission of sensor measurements         | Timer-triggered |

The frontend and backend applications are packaged as Docker containers, while the Azure Function is deployed as a Python function application.

All three components share an existing Linux App Service Plan with a single B1 compute instance to optimize infrastructure utilization and reduce operational costs.

The production compute configuration was verified using Azure CLI.

### 4.2 Azure App Service

#### 4.2.1 Service Selection

Azure App Service is a managed Platform as a Service (PaaS) offering that enables developers to deploy web applications and APIs without directly managing the underlying operating system or physical infrastructure.

Azure App Service was selected for EnergyCloud because it provides:

- Native support for containerized Linux applications.
- Integration with Azure Container Registry.
- Managed application hosting infrastructure.
- HTTPS endpoint support.
- Virtual network integration.
- Managed identity authentication.
- Integration with Azure Key Vault.
- Centralized application configuration.
- Monitoring and diagnostic capabilities.
- Vertical and horizontal scaling capabilities.
- Application health monitoring.

This approach allows the development team to concentrate on application functionality, infrastructure configuration and cloud integration rather than operating system administration.

#### 4.2.2 Frontend Application

The frontend is developed using React, TypeScript and Vite.

It provides the presentation layer of EnergyCloud, allowing users to monitor building energy consumption, consult historical measurements, visualize anomalies and request CSV reports.

The frontend is deployed as an independent containerized Azure Web App.

The deployed frontend configuration was verified using Azure CLI.

| Configuration                    | Value                                             |
| -------------------------------- | ------------------------------------------------- |
| Azure service                    | Azure App Service                                 |
| Application name                 | `web-energy-6875cf3d9a`                           |
| Resource group                   | `rg-energycloud-prod`                             |
| Application state                | Running                                           |
| Operating system                 | Linux                                             |
| Deployment model                 | Docker container                                  |
| Frontend framework               | React and TypeScript                              |
| Build tool                       | Vite                                              |
| Web server                       | Node.js and Express                               |
| Application port                 | 8080                                              |
| Pre-CD container image           | `energycloud-frontend:v2`                         |
| Container registry               | `acrenergy6875cf3d9a.azurecr.io`                  |
| Registry authentication          | User-assigned managed identity                    |
| ACR managed identity credentials | Enabled                                           |
| Always On                        | Enabled                                           |
| HTTPS-only access                | Enabled                                           |
| Minimum TLS version              | TLS 1.2                                           |
| FTP/FTPS deployment access       | Disabled                                          |
| Health check path                | `/`                                               |
| Public endpoint                  | `https://web-energy-6875cf3d9a.azurewebsites.net` |

The Always On configuration prevents the application from being unloaded due to inactivity, improving responsiveness when users access the dashboard.

The configured health check monitors the availability of the frontend through its root endpoint.

HTTPS-only access and a minimum TLS version of 1.2 protect communication between users and the application. FTP and FTPS access are disabled because application deployment is performed using container images rather than traditional file transfer mechanisms.

The frontend communicates with the backend through HTTPS REST API requests.

It does not directly access PostgreSQL, Azure Blob Storage or Azure Key Vault. Instead, application data and report management operations are exposed through the backend API.

This separation reduces coupling between the presentation and persistence layers.

![Backend App Service](image-5.png)

#### 4.2.3 Backend Application

The backend is developed using Python and FastAPI.

It implements the business logic of EnergyCloud and acts as the central communication layer between the frontend, automated ingestion service and persistent storage services.

The backend is responsible for:

- Exposing REST API endpoints.
- Validating incoming sensor measurements.
- Processing and persisting energy consumption data.
- Detecting anomalies using building-specific thresholds.
- Calculating aggregated energy consumption indicators.
- Retrieving historical measurements.
- Generating CSV reports.
- Uploading and retrieving reports from Azure Blob Storage.
- Producing application telemetry and operational logs.

The backend is deployed as a separate containerized Azure Web App.

The deployed backend configuration was verified using Azure CLI.

| Configuration                    | Value                                             |
| -------------------------------- | ------------------------------------------------- |
| Azure service                    | Azure App Service                                 |
| Application name                 | `api-energy-6875cf3d9a`                           |
| Resource group                   | `rg-energycloud-prod`                             |
| Application state                | Running                                           |
| Operating system                 | Linux                                             |
| Deployment model                 | Docker container                                  |
| Programming language             | Python                                            |
| API framework                    | FastAPI                                           |
| Database access                  | SQLAlchemy                                        |
| Pre-CD container image           | `energycloud-backend:v2`                          |
| Container registry               | `acrenergy6875cf3d9a.azurecr.io`                  |
| Registry authentication          | User-assigned managed identity                    |
| ACR managed identity credentials | Enabled                                           |
| Always On                        | Enabled                                           |
| HTTPS-only access                | Enabled                                           |
| Minimum TLS version              | TLS 1.2                                           |
| FTP/FTPS deployment access       | Disabled                                          |
| Health check path                | `/api/health`                                     |
| Database connectivity            | Virtual network integration and Private Endpoint  |
| Secrets management               | Azure Key Vault references                        |
| Application monitoring           | Azure Monitor OpenTelemetry                       |
| Public endpoint                  | `https://api-energy-6875cf3d9a.azurewebsites.net` |

The Always On configuration ensures that the backend remains loaded during periods of inactivity, reducing startup delays when requests are received from the frontend or Azure Function.

The backend exposes a dedicated health endpoint at `/api/health`, which is configured as the Azure App Service health check path.

This endpoint allows Azure App Service to monitor application health and provides a mechanism for operational verification following application deployment.

The backend maintains a stateless application design by storing persistent application data in PostgreSQL and generated reports in Azure Blob Storage.

Consequently, application containers can be restarted, replaced or redeployed without losing persistent business data.

![Frontend App Service](image-6.png)

### 4.3 Shared App Service Plan

#### 4.3.1 Compute Configuration

Azure App Service applications require an App Service Plan that defines the underlying compute resources available to the hosted applications.

EnergyCloud reuses an existing Linux App Service Plan created during the initial application deployment.

The deployed App Service Plan configuration was verified using Azure CLI.

| Configuration                           | Value                                    |
| --------------------------------------- | ---------------------------------------- |
| App Service Plan                        | `plan-energy-monitoring`                 |
| Resource group                          | `rg-energy-monitoring`                   |
| Azure region                            | Austria East                             |
| Operating system                        | Linux                                    |
| Pricing tier                            | Basic                                    |
| SKU                                     | B1                                       |
| Configured instance capacity            | 1                                        |
| Nominal CPU capacity per B1 instance    | 1 vCPU                                   |
| Nominal memory capacity per B1 instance | 1.75 GB                                  |
| Hosted EnergyCloud components           | Frontend, backend and Azure Function App |
| Infrastructure integration              | Terraform data source                    |
| Scaling configuration                   | Single instance                          |

The frontend, backend and Azure Function App share the compute capacity provided by this plan.

Although the applications share underlying compute resources, they remain separate Azure application resources with independent application configurations, deployment mechanisms and managed identities.

The current configuration uses a single compute instance, meaning that all three components share the CPU and memory resources available within that instance.

![Shared App Service plan applications](image-7.png)

#### 4.3.2 Cost Optimization Strategy

The shared App Service Plan was selected primarily to reduce infrastructure expenditure.

Deploying each application component on a dedicated App Service Plan would provide stronger compute isolation but would also increase the overall monthly cost.

By reusing an existing plan, EnergyCloud avoids provisioning additional dedicated application hosting capacity for each component.

This approach is appropriate because:

- The application currently monitors only three buildings.
- Sensor ingestion occurs every five minutes.
- The expected number of concurrent dashboard users is relatively low.
- The backend performs lightweight data validation, aggregation and anomaly detection.
- The project operates within the financial constraints of an Azure for Students subscription.

Azure App Service Plan billing is associated with the provisioned compute capacity rather than individual application requests.

Consequently, hosting multiple applications within the same plan allows the available compute resources to be shared without provisioning a separate plan for every application.

However, the App Service Plan continues to incur compute charges while provisioned, even when individual applications receive no requests.

The shared hosting strategy therefore provides a balance between application separation and efficient resource utilization.

#### 4.3.3 Resource Sharing Trade-offs

Sharing an App Service Plan introduces several architectural limitations.

The hosted applications compete for the CPU and memory resources available within the plan. Increased resource consumption by one application may therefore affect the performance of other applications hosted on the same plan.

Furthermore, scaling the App Service Plan increases the underlying capacity available to the shared applications rather than providing completely independent compute scaling for each component.

The single-instance configuration also introduces an availability limitation because the architecture does not currently maintain multiple application hosting instances.

Although application health checks are configured, they do not provide the same level of availability as a multi-instance deployment.

For the current academic workload, these limitations are considered acceptable.

A larger production deployment could separate the frontend, backend and ingestion service into dedicated compute plans to improve performance isolation, independent scaling and operational resilience.

### 4.4 Containerization Strategy

#### 4.4.1 Docker-Based Application Packaging

Docker is used to package the frontend and backend applications into independently deployable container images.

Each container image includes the application code, runtime environment and required software dependencies.

Containerization provides several advantages:

- Consistent application execution across development and production environments.
- Reduced dependency conflicts.
- Reproducible application builds.
- Simplified deployment and application updates.
- Separation between application packaging and cloud infrastructure.
- Support for automated CI/CD workflows.
- Versioned application releases.
- Simplified rollback through previously published container images.

The frontend and backend maintain separate Dockerfiles because they require different runtime environments and dependencies.

#### 4.4.2 Frontend Container

The frontend Dockerfile implements a multi-stage build strategy.

The build stage uses a Node.js environment to install application dependencies and compile the React application into production-ready static assets.

The runtime stage contains the files and dependencies required to serve the compiled application using an Express web server.

| Build characteristic           | Implementation                |
| ------------------------------ | ----------------------------- |
| Base image                     | `node:24-alpine`              |
| Build strategy                 | Multi-stage Docker build      |
| Dependency installation        | npm                           |
| Frontend compilation           | Vite production build         |
| Runtime server                 | Express                       |
| Runtime port                   | 8080                          |
| Runtime user                   | Non-root Node.js user         |
| Container health check         | Configured                    |
| Backend endpoint configuration | `VITE_API_URL` build argument |
| Pre-CD verified image tag      | `v2`                          |

The multi-stage build reduces the amount of unnecessary build-time content included in the final runtime image.

Running the frontend container as a non-root user also reduces the security risks associated with unnecessary container privileges.

The backend API URL is supplied during the frontend build process through the `VITE_API_URL` build argument.

Because Vite incorporates this configuration into the compiled frontend assets, changing the backend endpoint requires rebuilding the frontend image.

This build-time configuration requirement represents a limitation when deploying the same frontend image across multiple environments with different backend endpoints.

#### 4.4.3 Backend Container

The backend Docker image packages the FastAPI application and its Python dependencies into a reproducible execution environment.

The container includes the components required for:

- REST API execution.
- PostgreSQL connectivity.
- Data validation and processing.
- Azure Blob Storage integration.
- Managed identity authentication.
- Application monitoring and telemetry.

Sensitive configuration is not embedded in the Docker image.

Instead, database connectivity information, ingestion credentials and application configuration are supplied through Azure App Service settings and Azure Key Vault references.

This separation allows the same backend application image to be deployed with different environment-specific configurations.

At the time of production verification, the deployed application images were:

| Application | Container image                                          |
| ----------- | -------------------------------------------------------- |
| Frontend    | `acrenergy6875cf3d9a.azurecr.io/energycloud-frontend:v2` |
| Backend     | `acrenergy6875cf3d9a.azurecr.io/energycloud-backend:v2`  |

Both images were successfully retrieved from Azure Container Registry and executed by their respective Azure App Service applications.

#### 4.4.4 Stateless Container Design

Both application containers are designed to avoid relying on their local filesystems for persistent business data.

Persistent measurements and anomaly alerts are stored in PostgreSQL, while generated CSV reports are stored in Azure Blob Storage.

This design allows application containers to be replaced or restarted without requiring the migration of persistent data.

Stateless containerization also supports future horizontal scaling because multiple application instances can access shared external storage services.

### 4.5 Azure Container Registry

#### 4.5.1 Registry Architecture

Azure Container Registry (ACR) is used as the centralized repository for the frontend and backend Docker images.

The deployed registry configuration was verified using Azure CLI.

| Configuration               | Value                                         |
| --------------------------- | --------------------------------------------- |
| Registry name               | `acrenergy6875cf3d9a`                         |
| Registry login server       | `acrenergy6875cf3d9a.azurecr.io`              |
| Resource group              | `rg-energycloud-prod`                         |
| Azure region                | Austria East                                  |
| Pricing SKU                 | Basic                                         |
| Provisioning state          | Succeeded                                     |
| Stored images               | `energycloud-frontend`, `energycloud-backend` |
| Administrator account       | Disabled                                      |
| Public network access       | Enabled                                       |
| Infrastructure management   | Terraform                                     |
| Application image retrieval | Managed identity authentication               |
| Automated image publishing  | GitHub Actions deployment identity            |

The registry provides a centralized location for storing versioned application images and distributing them to Azure App Service.

The Basic pricing tier was selected because the project requires a relatively small number of container images and does not currently require advanced registry capabilities such as geo-replication or private endpoint connectivity.

The administrator account is disabled, reducing the security risks associated with reusable registry credentials.

Public network access remains enabled to support authorized registry access from the application hosting environment and GitHub Actions deployment workflow.

Public network accessibility does not imply anonymous access to the stored container images. Registry operations remain subject to authentication and authorization.

A future production deployment requiring private registry connectivity could evaluate the Premium ACR tier and an associated private networking configuration.

![Azure Container Registry](image-8.png)

#### 4.5.2 Container Image Deployment Workflow

The application deployment workflow separates image creation, image storage and application execution.

The deployment process consists of the following stages:

1. Application source code is maintained in GitHub.
2. Application tests and build validation are executed.
3. Docker images are built for the frontend and backend.
4. Versioned container images are published to Azure Container Registry.
5. Azure App Service retrieves the required images.
6. Application containers are started using their configured environment settings.
7. Application availability is verified through the configured endpoints.

The initial production container images were successfully built, published and deployed.

Both frontend and backend applications were verified to be running with version `v2` of their respective container images.

An automated GitHub Actions deployment workflow has subsequently been implemented to perform application image publishing and deployment following successful integration into the main branch.

![Successful application CI/CD workflow](image-10.png)

#### 4.5.3 Secure Registry Access

The frontend and backend applications use separate user-assigned managed identities to authenticate to Azure Container Registry.

The identities are granted the `AcrPull` role, allowing them to retrieve application container images.

Azure CLI verification confirmed that managed identity credentials are enabled for ACR authentication on both App Service applications.

A separate deployment identity is granted the `AcrPush` role to publish container images through the GitHub Actions deployment workflow.

This separation distinguishes between application execution permissions and deployment permissions.

| Identity                           | Registry role | Responsibility                       |
| ---------------------------------- | ------------- | ------------------------------------ |
| Frontend managed identity          | AcrPull       | Retrieve frontend container images   |
| Backend managed identity           | AcrPull       | Retrieve backend container images    |
| GitHub deployment managed identity | AcrPush       | Publish application container images |

Application runtime identities do not require permission to publish or modify container images.

The deployment identity uses GitHub OpenID Connect federation, eliminating the need to maintain a long-lived Azure client secret within the GitHub repository.

The disabled registry administrator account and identity-based access model support the principle of least privilege.

### 4.6 Azure Functions

#### 4.6.1 Service Selection

Azure Functions is used to implement the automated sensor data ingestion component of EnergyCloud.

Azure Functions provides a managed, event-driven execution model in which application code is executed in response to configured triggers.

For EnergyCloud, a timer trigger is used to execute the sensor simulation function periodically.

This service was selected because it:

- Supports scheduled execution through timer triggers.
- Separates periodic background processing from the backend API.
- Eliminates the need to maintain a dedicated sensor simulation server.
- Integrates with Azure managed identities and Key Vault.
- Supports centralized execution monitoring.
- Provides a clear separation between data generation and data processing.

Although Azure Functions supports consumption-based serverless hosting, EnergyCloud deploys its Function App on the existing dedicated App Service Plan to reuse available compute capacity and limit additional infrastructure costs.

The function therefore follows a serverless programming model while using a dedicated hosting model rather than consumption-based billing.

#### 4.6.2 Function App Configuration

The deployed Function App configuration and function registration were verified using Azure CLI.

| Configuration              | Value                                  |
| -------------------------- | -------------------------------------- |
| Azure service              | Azure Functions                        |
| Function App name          | `func-energy-6875cf3d9a`               |
| Resource group             | `rg-energycloud-prod`                  |
| Operating system           | Linux                                  |
| Programming language       | Python                                 |
| Runtime version            | Python 3.12                            |
| Function name              | `generate_sensor_data`                 |
| Function status            | Enabled                                |
| Trigger type               | Timer                                  |
| Execution frequency        | Every five minutes                     |
| Hosting model              | Dedicated App Service Plan             |
| App Service Plan SKU       | Basic B1                               |
| Always On                  | Enabled                                |
| Minimum TLS version        | TLS 1.2                                |
| FTP/FTPS deployment access | Disabled                               |
| Runtime storage            | `stfuncenergy6875cf3d9a`               |
| Authentication             | User-assigned managed identity         |
| Secrets management         | Azure Key Vault references             |
| Monitoring                 | Application Insights and Log Analytics |

The Always On configuration is particularly important because the Function App runs on a dedicated App Service Plan.

Without this configuration, the Function App could become inactive during periods without incoming requests, potentially affecting scheduled timer-triggered execution.

Enabling Always On ensures that the function host remains loaded and available to execute scheduled ingestion operations.

Azure CLI verification also confirmed that the `generate_sensor_data` function is registered and enabled.

![Azure Function App](image-9.png)

#### 4.6.3 Automated Sensor Ingestion

The function simulates energy consumption and temperature measurements for the three monitored buildings.

Every five minutes, the function performs the following operations:

1. Executes in response to the configured timer trigger.
2. Generates simulated sensor measurements.
3. Obtains the configured ingestion API key through an environment setting backed by a Key Vault reference.
4. Sends authenticated HTTPS requests to the backend ingestion endpoint.
5. Records execution information for operational monitoring.

The backend validates the received measurements, evaluates the configured anomaly thresholds and persists the resulting data in PostgreSQL.

The function does not directly write measurements into the database.

This architectural decision ensures that all incoming sensor measurements pass through the same centralized backend validation and business logic.

Under continuous operation, the expected function execution and ingestion rates are:

| Period             | Function executions | Generated measurements |
| ------------------ | ------------------: | ---------------------: |
| Every five minutes |                   1 |                      3 |
| Every hour         |                  12 |                     36 |
| Every day          |                 288 |                    864 |
| Every 30 days      |               8,640 |                 25,920 |
| Every year         |             105,120 |                315,360 |

These estimates assume uninterrupted function execution and successful submission of all generated measurements.

The scheduled workload is relatively lightweight and is therefore appropriate for the current shared compute architecture.

#### 4.6.4 Function Deployment Strategy

The Function App infrastructure, managed identity, runtime storage account and associated access permissions are provisioned through Terraform.

The Python function source code is maintained within the application repository.

The function code was deployed using Azure CLI ZIP deployment with remote build enabled.

This deployment method allows Azure to install the Python dependencies required by the function application.

The function application contains the following principal files:

| File                  | Responsibility                                                 |
| --------------------- | -------------------------------------------------------------- |
| `function_app.py`     | Timer-triggered function and sensor generation logic           |
| `host.json`           | Azure Functions host configuration                             |
| `requirements.txt`    | Python dependency definitions                                  |
| `local.settings.json` | Local development configuration, excluded from version control |

Following deployment, the function was verified to be enabled and operational.

The current application CI/CD workflow focuses on the containerized frontend and backend applications. Automated deployment of the Azure Function source code is not yet included in that workflow.

### 4.7 Compute Communication and Execution Flow

The compute components communicate through defined application interfaces rather than sharing internal application state.

The frontend retrieves application information through the backend REST API.

The Azure Function submits generated measurements through the authenticated ingestion endpoint.

The backend acts as the central processing component and communicates with PostgreSQL and Azure Blob Storage.

| Source component                            | Destination              | Communication mechanism         | Purpose                                   |
| ------------------------------------------- | ------------------------ | ------------------------------- | ----------------------------------------- |
| User browser                                | Frontend App Service     | HTTPS                           | Access to the web dashboard               |
| Frontend application running in the browser | Backend App Service      | HTTPS REST API                  | Retrieval of application data and reports |
| Azure Function                              | Backend App Service      | Authenticated HTTPS             | Automated sensor data ingestion           |
| Backend App Service                         | PostgreSQL               | Private database connectivity   | Persistent data access                    |
| Backend App Service                         | Azure Blob Storage       | HTTPS and managed identity      | Report storage and retrieval              |
| Frontend and backend App Services           | Azure Container Registry | Managed identity authentication | Container image retrieval                 |
| Azure Function                              | Runtime storage account  | Managed identity authentication | Function runtime coordination             |

![azure compute architecture](azure_compute_architecture.drawio.png)

This architecture provides several advantages:

- Independent application component deployment.
- Centralized business logic and data validation.
- Reduced coupling between application components.
- Clear separation between interactive and scheduled workloads.
- Independent application configuration and identity management.
- Improved maintainability and troubleshooting.

### 4.8 Scalability Strategy

#### 4.8.1 Current Workload

The current compute architecture is designed for a relatively lightweight application workload.

The automated ingestion service generates three sensor measurements every five minutes, corresponding to approximately 864 measurements per day.

The backend additionally processes dashboard requests, historical data queries, anomaly detection and occasional report generation.

This workload does not currently justify a complex distributed compute architecture.

The shared Basic B1 App Service Plan, configured with one instance, provides a cost-efficient starting point for the application's academic deployment.

The current workload has been validated through functional testing and continuous sensor ingestion. However, formal load testing has not been performed to determine the maximum sustainable request rate or resource utilization limits.

#### 4.8.2 Vertical Scaling

Vertical scaling consists of increasing the CPU and memory capacity available to the application hosting environment.

If the number of monitored buildings, concurrent users or processing requirements increases, the App Service Plan can be upgraded to a more powerful pricing tier or compute SKU.

For example, the current B1 configuration could be upgraded to a higher Basic SKU or an appropriate Standard or Premium tier, depending on application performance and availability requirements.

Vertical scaling provides a relatively straightforward method of increasing application capacity without requiring significant architectural modifications.

However, increasing the capacity of the shared App Service Plan also increases infrastructure expenditure.

#### 4.8.3 Horizontal Scaling

Horizontal scaling consists of increasing the number of application hosting instances.

The stateless design of the frontend and backend supports future horizontal scaling because persistent data is stored in external managed services.

The current Basic App Service tier supports manual scale-out within its service limits, with up to three instances under the standard Basic tier specifications.

The deployed configuration currently uses only one instance.

Metric-based autoscaling would require an appropriate higher App Service pricing tier and additional scaling configuration.

The Azure Functions component also uses the dedicated App Service Plan and therefore does not automatically benefit from the consumption-based scaling behavior associated with other Azure Functions hosting models.

Automatic scaling has not been configured or validated as part of the current deployment.

#### 4.8.4 Scaling Strategy Summary

| Scaling approach              | Current implementation               | Future possibility                            |
| ----------------------------- | ------------------------------------ | --------------------------------------------- |
| Vertical scaling              | Basic B1 SKU                         | Upgrade to a larger compute SKU               |
| Horizontal scaling            | One configured instance              | Manual scale-out                              |
| Metric-based autoscaling      | Not configured                       | Upgrade to a compatible pricing tier          |
| Independent component scaling | Limited by shared hosting            | Separate App Service Plans                    |
| Event-driven compute scaling  | Not configured                       | Independent Functions or event-driven hosting |
| Database scaling              | Existing Burstable PostgreSQL server | Increased compute and storage capacity        |

The architecture supports incremental scaling without requiring immediate investment in additional infrastructure.

Scaling decisions should be based on observed application metrics, resource utilization, request latency and workload growth rather than anticipated requirements alone.

#### 4.8.5 Future Scaling Considerations

A larger production deployment could introduce:

- Dedicated App Service Plans for the frontend and backend.
- Metric-based autoscaling based on CPU utilization or request volume.
- Independent Azure Functions hosting.
- Asynchronous ingestion using Azure Service Bus or Event Hubs.
- Background processing for computationally expensive report generation.
- Distributed caching for frequently requested dashboard statistics.
- Database performance optimization and increased database capacity.

These improvements would become relevant if the application expanded from three monitored buildings to a larger municipal or industrial infrastructure.

### 4.9 Compute Security and Configuration Management

Security controls are applied independently to each compute component.

The deployed configuration was verified using Azure CLI.

| Security mechanism                  | Frontend   | Backend       | Azure Function |
| ----------------------------------- | ---------- | ------------- | -------------- |
| Always On                           | Enabled    | Enabled       | Enabled        |
| Minimum TLS version                 | 1.2        | 1.2           | 1.2            |
| FTP/FTPS access                     | Disabled   | Disabled      | Disabled       |
| ACR managed identity authentication | Enabled    | Enabled       | Not applicable |
| Dedicated managed identity          | Configured | Configured    | Configured     |
| Health check path                   | `/`        | `/api/health` | Not configured |

Both web applications were additionally verified to enforce HTTPS-only access.

The architecture also implements the following security mechanisms:

| Security mechanism               | Implementation                                 |
| -------------------------------- | ---------------------------------------------- |
| Registry authorization           | AcrPull and AcrPush role separation            |
| Registry administrator account   | Disabled                                       |
| Database credentials             | Azure Key Vault references                     |
| Ingestion credentials            | Azure Key Vault references                     |
| Storage authentication           | Managed identity and Azure RBAC                |
| Private database connectivity    | Backend virtual network integration            |
| Container privilege reduction    | Non-root frontend runtime                      |
| Deployment authentication        | GitHub OIDC federation                         |
| Configuration management         | Environment variables and App Service settings |
| Deployment credential protection | Restricted deployment authentication           |

Sensitive configuration is managed externally from application source code and container images.

The frontend, backend and Azure Function App each have distinct responsibilities and associated permissions.

This approach supports the principle of least privilege by limiting access to the resources required by each application component.

### 4.10 Compute Alternatives Considered

Several alternative Azure compute services were evaluated conceptually against the requirements of EnergyCloud.

| Compute alternative                                     | Advantages                                                       | Reason not selected                                                                                          |
| ------------------------------------------------------- | ---------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Azure Virtual Machines                                  | Full control over operating systems and runtime configuration    | Requires operating system maintenance, security patching and additional infrastructure administration        |
| Azure Kubernetes Service                                | Advanced container orchestration and independent service scaling | Introduces unnecessary operational complexity for the current workload                                       |
| Azure Container Instances                               | Simple execution of individual containers                        | Less suitable for continuously hosted web applications requiring integrated application management           |
| Azure Container Apps                                    | Managed container hosting with event-driven scaling              | Would require migration to a different hosting architecture instead of reusing the existing App Service Plan |
| Azure Functions Consumption or Flex Consumption hosting | Execution-based billing and automatic scaling                    | Dedicated hosting was selected to reuse existing compute capacity                                            |
| Separate App Service Plans                              | Improved resource isolation and independent scaling              | Higher infrastructure expenditure for the current academic workload                                          |

Azure App Service and Azure Functions were selected because they provide a suitable balance between managed infrastructure, application separation, operational simplicity, security and cost efficiency.

The selected compute architecture also aligns with the existing application implementation and the financial constraints of the project.

### 4.11 Compute Deployment and Validation

The compute infrastructure was validated through application deployment tests, API requests, automated sensor ingestion tests, production functionality checks and Azure CLI configuration verification.

The following results summarize the validation of the deployed compute architecture.

| Validation operation                   | Result                                       |
| -------------------------------------- | -------------------------------------------- |
| App Service Plan provisioning          | Verified                                     |
| App Service Plan SKU                   | Basic B1                                     |
| App Service Plan instance capacity     | 1                                            |
| Frontend Docker image build            | Passed                                       |
| Backend Docker image build             | Passed                                       |
| Container image publishing to ACR      | Passed                                       |
| ACR provisioning                       | Succeeded                                    |
| ACR administrator account              | Disabled                                     |
| Managed identity-based image retrieval | Verified                                     |
| Frontend production deployment         | Running                                      |
| Backend production deployment          | Running                                      |
| Frontend pre-CD image                  | `energycloud-frontend:v2`                    |
| Backend pre-CD image                   | `energycloud-backend:v2`                     |
| Frontend HTTPS enforcement             | Verified                                     |
| Backend HTTPS enforcement              | Verified                                     |
| Minimum TLS 1.2                        | Verified across all three compute components |
| FTP/FTPS access restriction            | Verified across all three compute components |
| Always On configuration                | Enabled across all three compute components  |
| Frontend health check                  | Configured                                   |
| Backend health check                   | Configured and endpoint tested               |
| Backend health endpoint                | Healthy                                      |
| Frontend-to-backend communication      | Passed                                       |
| Backend-to-PostgreSQL connectivity     | Passed                                       |
| Backend-to-Blob Storage integration    | Passed                                       |
| Azure Function code deployment         | Passed                                       |
| Azure Function runtime                 | Python 3.12                                  |
| Timer-triggered function registration  | Enabled                                      |
| Automated sensor ingestion             | Verified                                     |
| Application CI workflow                | Passed                                       |
| Automated production CD workflow       | Passed                                       |

During production validation, the automated ingestion function successfully generated and submitted measurements for all three monitored buildings.

Consecutive sets of measurements were observed at five-minute intervals, confirming that the timer-triggered ingestion mechanism was operational.

The backend also successfully rejected unauthorized ingestion requests, accepted valid measurements and generated anomaly alerts when energy consumption exceeded configured thresholds.

The configuration verification confirmed that both containerized web applications were running, that the Azure Container Registry was successfully provisioned and that the timer-triggered Python function was enabled.

These results demonstrate that the compute components operate together to support the complete application workflow.

### 4.12 Compute Limitations and Future Considerations

The current compute architecture satisfies the functional requirements of EnergyCloud while prioritizing operational simplicity and cost efficiency.

Nevertheless, several limitations remain:

- The frontend, backend and Function App share the same underlying compute capacity.
- The Basic B1 App Service Plan currently operates with a single instance.
- Independent compute scaling is limited by the shared hosting model.
- Automatic scaling has not been implemented.
- Formal load and stress testing has not been performed.
- The Azure Container Registry uses the Basic tier with public network access enabled.
- Private registry connectivity has not been implemented.
- The frontend backend-URL configuration is determined at container build time.
- The Azure Function source code deployment is not yet integrated into the automated application deployment workflow.
- Deployed image tags and post-CD Terraform consistency were independently verified successfully.
- The architecture does not currently implement multi-region application hosting.

For a larger production deployment, these limitations could be addressed through dedicated compute environments, automated scaling, comprehensive performance testing, private registry connectivity and more advanced deployment strategies.

The current architecture provides an appropriate foundation for the project's workload while demonstrating the practical integration of containerized applications, managed application hosting, event-driven cloud computing, secure deployment mechanisms and cost-efficient resource utilization.

---

## 5. Network Design

### 5.1 Network Architecture and Objectives

The EnergyCloud network architecture was designed to provide secure communication between application components, controlled access to managed Azure services and logical separation between application and data resources.

The main networking objectives are:

- Provide secure HTTPS access to the application dashboard and REST API.
- Establish private connectivity between the backend and PostgreSQL.
- Segment network resources according to their responsibilities.
- Implement Network Security Groups (NSGs) to control network traffic.
- Enable private DNS resolution for managed database services.
- Minimize unnecessary public network exposure.
- Maintain a cost-effective architecture compatible with the Azure for Students subscription.
- Provision networking resources through Terraform to ensure reproducibility.

The networking infrastructure is deployed in the Austria East Azure region within the `rg-energycloud-prod` resource group.

### 5.2 Virtual Network and IP Addressing Plan

A dedicated Azure Virtual Network (VNet) provides the foundation for network segmentation and private communication.

| Parameter           | Configuration           |
| ------------------- | ----------------------- |
| Virtual network     | `vnet-energycloud-prod` |
| Resource group      | `rg-energycloud-prod`   |
| Region              | Austria East            |
| Address space       | `10.10.0.0/16`          |
| Number of subnets   | 3                       |
| Provisioning state  | Succeeded               |
| Provisioning method | Terraform               |

The `/16` address space provides 65,536 IPv4 addresses before Azure reservations and subnet allocation, allowing sufficient flexibility for future infrastructure expansion.

Three `/24` subnets were provisioned.

| Subnet                   | CIDR range     | Usable addresses | Purpose                                          |
| ------------------------ | -------------- | ---------------: | ------------------------------------------------ |
| `snet-app`               | `10.10.1.0/24` |              251 | Backend App Service VNet integration             |
| `snet-data`              | `10.10.2.0/24` |              251 | Reserved for delegated PostgreSQL infrastructure |
| `snet-private-endpoints` | `10.10.3.0/24` |              251 | Private Endpoint connectivity                    |

Azure reserves five IP addresses in each subnet, leaving 251 usable addresses per `/24` subnet.

The addressing plan avoids overlapping subnet ranges and provides sufficient capacity for future services without requiring modification of the existing network address space.

### 5.3 Subnet Segmentation and Delegation

#### Application subnet

The `snet-app` subnet is dedicated to Azure App Service virtual network integration.

It is delegated to the `Microsoft.Web/serverFarms` service, allowing the backend application to establish outbound connections to resources accessible through the virtual network.

An application Network Security Group is associated with this subnet.

#### Data subnet

The `snet-data` subnet is delegated to `Microsoft.DBforPostgreSQL/flexibleServers` and protected by a dedicated data Network Security Group.

It was provisioned to support a possible future PostgreSQL deployment using delegated subnet integration.

However, the current implementation reuses an existing PostgreSQL Flexible Server and connects to it through Azure Private Link. Consequently, the data subnet is not part of the current database connection path.

#### Private Endpoint subnet

The `snet-private-endpoints` subnet hosts the PostgreSQL Private Endpoint.

Separating Private Endpoints from application integration resources improves architectural clarity and provides a dedicated location for future private service connections.

The PostgreSQL Private Endpoint is assigned the private IPv4 address `10.10.3.4`.

Private Endpoint network policies are currently disabled, and no NSG is associated with this subnet. This represents an opportunity for additional network hardening.

### 5.4 Network Architecture Diagram

![azure network security architecture](azure_network_security_architecture.drawio.png)

The network architecture diagram illustrates:

- Public HTTPS access to the frontend and backend applications.
- Authenticated sensor ingestion from Azure Functions.
- Backend App Service virtual network integration.
- The three subnet address ranges.
- Network Security Group associations.
- The PostgreSQL Private Endpoint and its private IP address.
- Private DNS resolution.
- Communication with Azure Storage, Key Vault and monitoring services.

The frontend and Azure Functions communicate with the backend through its HTTPS API. Neither component requires direct PostgreSQL access.

The backend is the only application component configured with virtual network integration for database connectivity.

### 5.5 Network Security Groups

Two Network Security Groups were provisioned through Terraform to provide network-level traffic filtering.

| NSG             | Associated subnet | Responsibility                                                     |
| --------------- | ----------------- | ------------------------------------------------------------------ |
| Application NSG | `snet-app`        | Restrict direct inbound Internet traffic to the application subnet |
| Data NSG        | `snet-data`       | Restrict inbound database traffic within the reserved data subnet  |

The deployed custom security rules are presented below.

| NSG         | Priority | Rule                    | Direction | Source       | Destination  | Protocol/Port | Action |
| ----------- | -------: | ----------------------- | --------- | ------------ | ------------ | ------------- | ------ |
| Application |      100 | DenyInboundInternet     | Inbound   | Internet     | Any          | Any           | Deny   |
| Data        |      100 | AllowPostgreSQLFromApp  | Inbound   | 10.10.1.0/24 | 10.10.2.0/24 | TCP 5432      | Allow  |
| Data        |      110 | AllowPostgreSQLInternal | Inbound   | 10.10.2.0/24 | 10.10.2.0/24 | TCP 5432      | Allow  |
| Data        |      200 | DenyOtherInbound        | Inbound   | Any          | Any          | Any           | Deny   |

Azure's default NSG rules remain applicable alongside these custom rules.

The application NSG prevents direct inbound Internet traffic to the integration subnet. Public application requests are instead handled by the Azure App Service platform through its managed HTTPS endpoints.

The data NSG permits PostgreSQL traffic from the application subnet and internal database subnet communication while denying other inbound traffic.

However, because the current PostgreSQL Private Endpoint is located in `snet-private-endpoints`, these data NSG rules do not directly filter traffic to the existing Private Endpoint.

### 5.6 Azure App Service Virtual Network Integration

The backend Azure App Service is integrated with the application subnet using Azure regional VNet integration.

| Component            | VNet integration | Justification                                                    |
| -------------------- | ---------------- | ---------------------------------------------------------------- |
| Backend App Service  | Enabled          | Access to private database connectivity                          |
| Frontend App Service | Not configured   | Serves the user interface and communicates through the HTTPS API |
| Azure Functions      | Not configured   | Sends authenticated measurements through the backend HTTPS API   |

VNet integration enables outbound communication from the backend application to resources accessible within the virtual network.

It does not automatically make the backend's public HTTPS endpoint private. Inbound application access continues to be managed through the Azure App Service platform.

This design avoids unnecessary network integration for components that do not require direct database access.

### 5.7 PostgreSQL Private Endpoint

Azure Private Link was implemented to provide a private connection between the virtual network and the existing Azure Database for PostgreSQL Flexible Server.

| Parameter               | Configuration                                 |
| ----------------------- | --------------------------------------------- |
| Private Endpoint        | `pe-energycloud-prod-postgres`                |
| Target service          | Azure Database for PostgreSQL Flexible Server |
| PostgreSQL server       | `energy-pg-g11`                               |
| Database resource group | `rg-energy-monitoring`                        |
| Subnet                  | `snet-private-endpoints`                      |
| Private IP address      | `10.10.3.4`                                   |
| Connection status       | Approved                                      |
| Provisioning state      | Succeeded                                     |
| Database port           | TCP 5432                                      |

The Private Endpoint creates a private network interface within the dedicated subnet and establishes connectivity to the managed PostgreSQL service.

The intended database communication path is:

Backend App Service → Application subnet → Private Endpoint subnet → PostgreSQL Private Endpoint → PostgreSQL Flexible Server.

The existing database was reused rather than provisioning a second PostgreSQL server. This decision preserved existing application data and reduced infrastructure expenditure.

### 5.8 Private DNS Configuration

Private DNS Zones were provisioned and linked to the virtual network to support private hostname resolution.

| Private DNS Zone                          | Purpose                                                 | Current configuration           |
| ----------------------------------------- | ------------------------------------------------------- | ------------------------------- |
| `privatelink.postgres.database.azure.com` | PostgreSQL Private Link name resolution                 | Active database A record        |
| `energycloud.postgres.database.azure.com` | Support for a potential delegated PostgreSQL deployment | Linked but no database A record |

The active Private Link DNS zone contains the following record:

| Record          | Type | Private IP address |
| --------------- | ---- | ------------------ |
| `energy-pg-g11` | A    | `10.10.3.4`        |

Both DNS zones are linked to `vnet-energycloud-prod`.

The application continues to use the standard PostgreSQL hostname:

`energy-pg-g11.postgres.database.azure.com`

The Private Link DNS configuration is intended to resolve database connections originating from the integrated virtual network to the private endpoint address.

The DNS record, VNet links and Private Endpoint configuration were verified through Azure CLI. Direct DNS resolution from inside the backend container could not be independently confirmed because the custom container did not provide a working SSH session.

### 5.9 Public Entry Points and Network Exposure

EnergyCloud uses managed Azure HTTPS endpoints to provide application access.

| Component       | Public endpoint                                    | Purpose                        |
| --------------- | -------------------------------------------------- | ------------------------------ |
| Frontend        | `https://web-energy-6875cf3d9a.azurewebsites.net`  | Energy monitoring dashboard    |
| Backend         | `https://api-energy-6875cf3d9a.azurewebsites.net`  | REST API and sensor ingestion  |
| Azure Functions | `https://func-energy-6875cf3d9a.azurewebsites.net` | Function App platform endpoint |

HTTPS-only access is enabled for all three application services.

The frontend and backend enforce a minimum TLS version of 1.2. FTPS access is disabled.

The Azure Function responsible for sensor generation is timer-triggered and does not require a publicly callable HTTP trigger.

Sensor ingestion requests sent to the backend are protected by an API key stored in Azure Key Vault.

#### PostgreSQL public access

The existing PostgreSQL server retains public network access to support authorized administrative and legacy application connections.

Firewall inspection identified eleven individual IP-based firewall rules:

- Nine App Service-related IP rules.
- Two administrative client IP rules.

No unrestricted public IP range or broad Azure services access rule was identified.

Public database connections therefore remain restricted to explicitly permitted IP addresses and require database authentication.

Although the Private Endpoint is provisioned and approved, exclusive private database connectivity has not been conclusively demonstrated. Public access was retained to avoid disrupting the operational application and authorized administration before project submission.

#### Storage network access

The report storage account and Azure Functions runtime storage account use public Azure Storage service endpoints.

Their network configuration permits access through public service endpoints, but both accounts implement the following security controls:

- HTTPS-only communication.
- Minimum TLS version 1.2.
- Shared key authentication disabled.
- Anonymous blob access disabled.
- Managed identity authentication for application access.
- Azure RBAC authorization.

Consequently, public network accessibility does not imply anonymous access to stored data.

The Azure Container Registry also uses a public service endpoint, with administrative credentials disabled and authenticated access controlled through Azure RBAC.

### 5.10 Network Traffic Flows

The principal communication flows within EnergyCloud are summarized below.

| Source                | Destination              | Protocol/Port | Purpose                                     | Security mechanism                                  |
| --------------------- | ------------------------ | ------------- | ------------------------------------------- | --------------------------------------------------- |
| User browser          | Frontend App Service     | HTTPS 443     | Access dashboard                            | TLS                                                 |
| User browser          | Backend App Service      | HTTPS 443     | Retrieve energy data and reports            | TLS and CORS configuration                          |
| Azure Functions       | Backend App Service      | HTTPS 443     | Submit simulated sensor measurements        | TLS and ingestion API key                           |
| Backend App Service   | PostgreSQL               | TCP 5432      | Read and write application data             | Database authentication and configured Private Link |
| Backend App Service   | Azure Blob Storage       | HTTPS 443     | Upload and retrieve CSV reports             | Managed identity and RBAC                           |
| Azure Functions       | Runtime storage          | HTTPS 443     | Function runtime operations                 | Managed identity and RBAC                           |
| Backend and Functions | Azure Key Vault          | HTTPS 443     | Retrieve application secrets                | Managed identity and RBAC                           |
| App Services          | Azure Container Registry | HTTPS 443     | Retrieve Docker images                      | Managed identity and AcrPull authorization          |
| Application services  | Azure Monitor            | HTTPS 443     | Transmit monitoring information             | Azure monitoring integration                        |
| GitHub Actions        | Microsoft Entra ID       | HTTPS 443     | Obtain Azure deployment authorization       | OIDC federation                                     |
| GitHub Actions        | Azure Container Registry | HTTPS 443     | Publish application images                  | Federated identity and AcrPush authorization        |
| GitHub Actions        | Azure Resource Manager   | HTTPS 443     | Update application container configurations | Scoped Azure RBAC                                   |

The design separates user-facing communication, application processing, database connectivity, storage access and deployment operations.

### 5.11 Network Security and Least Privilege

The EnergyCloud architecture combines network security with identity-based security controls.

The implemented mechanisms include:

- Dedicated virtual network and subnet segmentation.
- Network Security Groups with explicit inbound filtering rules.
- PostgreSQL Private Endpoint and Private DNS configuration.
- Backend-only virtual network integration.
- HTTPS enforcement for application services.
- Minimum TLS requirements.
- Restricted PostgreSQL public firewall rules.
- Disabled anonymous blob access.
- Disabled storage shared key authentication.
- Managed identities for access to Azure services.
- Scoped Azure RBAC permissions.
- Secret management through Azure Key Vault.
- Secretless GitHub Actions authentication using OIDC.

This layered approach reduces unnecessary access and avoids relying exclusively on network boundaries for security.

Nevertheless, the architecture does not provide complete private network isolation for every managed service. Additional Private Endpoints and tighter network restrictions would strengthen the implementation in a larger production environment.

### 5.12 Network Design Alternatives and Trade-offs

Several networking approaches were considered.

| Alternative                                   | Advantages                                                          | Limitations                                                     | Decision                                         |
| --------------------------------------------- | ------------------------------------------------------------------- | --------------------------------------------------------------- | ------------------------------------------------ |
| Public endpoints only                         | Simple configuration and low infrastructure complexity              | Greater public exposure and limited network isolation           | Rejected as the sole database connectivity model |
| VNet integration with PostgreSQL Private Link | Private database connectivity without replacing the existing server | Additional DNS configuration and Private Endpoint costs         | Selected                                         |
| PostgreSQL delegated subnet deployment        | Native private database integration                                 | Would require migration or replacement of the existing database | Reserved for future implementation               |
| Private Endpoints for every managed service   | Stronger network isolation                                          | Additional costs and DNS management complexity                  | Deferred                                         |
| Hub-and-spoke architecture                    | Centralized network governance and scalability                      | Excessive complexity for the current workload                   | Not selected                                     |
| Application Gateway with WAF                  | Centralized HTTP routing and web application protection             | Additional recurring infrastructure expenditure                 | Deferred                                         |

The selected design balances security, operational simplicity, existing infrastructure reuse and the financial constraints of an academic cloud project.

### 5.13 Network and Post-Deployment Validation

Network resources were validated using Azure CLI, PostgreSQL command-line tools and application API requests.

| Validation test                              | Result                    |
| -------------------------------------------- | ------------------------- |
| Virtual network provisioning                 | Successful                |
| Three subnet configurations                  | Verified                  |
| Subnet delegations                           | Verified                  |
| Network Security Group associations          | Verified                  |
| Custom NSG rules                             | Verified                  |
| PostgreSQL Private Endpoint provisioning     | Successful                |
| Private Endpoint connection approval         | Approved                  |
| Private Endpoint IP address                  | 10.10.3.4                 |
| Private DNS A record                         | Verified                  |
| Private DNS VNet links                       | Verified                  |
| Backend VNet integration                     | Verified                  |
| HTTPS enforcement                            | Verified                  |
| PostgreSQL firewall configuration            | Verified                  |
| PostgreSQL administrative connectivity       | Successful                |
| Encrypted administrative database connection | TLS 1.3                   |
| Database session inspection                  | Successful                |
| Post-deployment API connectivity             | Successful                |
| Exclusive Private Endpoint routing           | Not conclusively verified |
| Post-CD Terraform consistency                | No changes required       |

#### Database connectivity validation

Following the successful automated production deployment, the backend summary endpoint returned:

| Metric                            | Observed value |
| --------------------------------- | -------------: |
| Monitored buildings               |              3 |
| Energy readings                   |          2,862 |
| Total recorded energy consumption |  24,609.38 kWh |
| Anomaly alerts                    |             95 |

These results confirmed that the deployed backend remained operational and could retrieve application data from PostgreSQL.

An independent administrative connection was established using PostgreSQL CLI version 18.6 against PostgreSQL server version 17.11.

The connection negotiated TLS 1.3 using the `TLS_AES_256_GCM_SHA384` cipher.

The PostgreSQL `pg_stat_activity` system view was queried to inspect active database sessions. An existing session reported an IPv6 Unique Local Address within the `fc00::/7` address range.

Although this provides evidence of internal address usage within the managed database environment, it does not independently establish the exact network path taken by the backend connection.

#### Automated deployment and infrastructure consistency

The application CI/CD pipeline successfully deployed new frontend and backend Docker images using Git commit-based image tags.

The deployed image configurations were independently verified through Azure CLI and matched the application merge commit beginning with `c45e7dc`.

A subsequent Terraform plan returned:

> No changes. Your infrastructure matches the configuration.

This confirmed that the automated application deployment did not introduce unexpected changes to Terraform-managed infrastructure and that the configured lifecycle exclusions correctly accommodate independently managed application image versions.

The private endpoint and DNS configuration are illustrated in the network architecture diagram above; direct runtime DNS verification was not completed.

The successful CI/CD execution and the summary endpoint results documented in Cloud-Native Engineering provide supporting evidence of database connectivity.

![Terraform post-deployment consistency verification](<Infrasctructure consistency.png>)

### 5.14 Limitations and Future Improvements

The implemented network architecture satisfies the project's core requirements for virtual network segmentation, Network Security Groups, private service connectivity and controlled application access.

However, several opportunities for improvement remain:

- Conclusively validate runtime database DNS resolution and routing from the backend container.
- Disable PostgreSQL public network access after validating private application and administrative connectivity.
- Remove obsolete PostgreSQL public firewall rules.
- Enable appropriate Private Endpoint network policies and implement dedicated NSG filtering.
- Extend Private Link connectivity to Azure Storage and Azure Key Vault where justified.
- Consider a private container registry configuration if workload requirements and budget permit.
- Introduce centralized outbound traffic filtering for stricter production security requirements.
- Introduce a Web Application Firewall for public-facing application endpoints.
- Remove unused network resources if a delegated PostgreSQL deployment is no longer planned.

These improvements were deferred to preserve the stability of the existing deployment and avoid unnecessary infrastructure expenditure within the academic project scope.

Overall, the EnergyCloud network design establishes a structured and extensible foundation for secure cloud-native application communication while acknowledging the remaining limitations of the current implementation.

---

## 6. Cloud-Native Engineering

### 6.1. Cloud-Native Engineering Strategy

EnergyCloud was designed following cloud-native engineering principles to improve application portability, infrastructure reproducibility, deployment automation, security and maintainability.

The engineering strategy combines:

- Infrastructure as Code using Terraform.
- Containerization using Docker.
- Centralized container image management using Azure Container Registry.
- Version control and collaborative development using Git and GitHub.
- Automated Continuous Integration and Continuous Deployment using GitHub Actions.
- Secretless cloud authentication using OpenID Connect (OIDC).
- Externalized application configuration and secret management.
- Automated post-deployment validation.
- Separation between application and infrastructure lifecycles.

These practices reduce manual intervention, improve deployment consistency and establish a foundation for reliable application evolution.

### 6.2. Repository Organization and Separation of Responsibilities

The project is organized into two independent GitHub repositories, separating application development from infrastructure management.

| Repository                         | Responsibility                                                                                     |
| ---------------------------------- | -------------------------------------------------------------------------------------------------- |
| `energy_monitoring_system`         | Frontend, backend, Azure Functions, Dockerfiles, application tests and application CI/CD           |
| `energy_monitoring_infrastructure` | Terraform configurations, Azure infrastructure, governance, monitoring and technical documentation |

#### Application repository

The application repository contains the EnergyCloud software components.

```text
energy_monitoring_system/
├── .github/
│   └── workflows/
│       └── application-ci.yml
├── backend/
│   ├── tests/
│   ├── Dockerfile
│   └── Application source code
├── frontend/
│   ├── Dockerfile
│   └── Application source code
├── functions/
│   ├── function_app.py
│   ├── host.json
│   └── requirements.txt
├── docs/
├── .gitignore
└── README.md
```

#### Infrastructure repository

The infrastructure repository contains the Terraform configurations and infrastructure documentation.

```text
energy_monitoring_infrastructure/
├── .github/
│   └── workflows/
│       └── terraform-ci.yml
├── bootstrap/
├── environments/
├── docs/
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

This separation allows application and infrastructure changes to be reviewed, validated and released independently.

It also reduces the risk of application updates unintentionally modifying cloud infrastructure.

### 6.3. Git Branching Strategy and Collaborative Development

A feature-branch development strategy was adopted to maintain a stable production branch while allowing independent development and testing.

The principal branches used during the cloud-native implementation were:

| Repository     | Branch                         | Purpose                                                         |
| -------------- | ------------------------------ | --------------------------------------------------------------- |
| Infrastructure | `main`                         | Validated infrastructure configuration                          |
| Infrastructure | `feature/terraform-foundation` | Terraform and Azure infrastructure development                  |
| Application    | `main`                         | Production application source code                              |
| Application    | `feature/cloud-native-upgrade` | Containerization, application security and CI/CD implementation |

Changes were developed on feature branches and submitted through pull requests before being integrated into the main branches.

The collaborative workflow consisted of:

1. Creating a dedicated feature branch.
2. Implementing and committing changes incrementally.
3. Pushing changes to GitHub.
4. Executing automated CI validation.
5. Opening a pull request.
6. Obtaining review and approval from another project member.
7. Merging validated changes into `main`.
8. Triggering production application deployment where applicable.

Branch protection was configured to support controlled integration and collaborative review.

Both principal pull requests were reviewed and successfully merged.

| Repository     | Pull request | Merge commit | Status              |
| -------------- | ------------ | ------------ | ------------------- |
| Infrastructure | PR #1        | `7337ac9`    | Successfully merged |
| Application    | PR #1        | `c45e7dc`    | Successfully merged |

The use of pull requests and automated validation provides traceability, encourages collaboration and reduces the likelihood of introducing unvalidated changes into production.

![Merged infrastructure pull request](image-12.png)

![Merged application pull request](image-11.png)

### 6.4. Infrastructure as Code Strategy

Infrastructure as Code (IaC) is a fundamental component of the EnergyCloud architecture. Instead of relying exclusively on manual resource creation through the Azure Portal, the project uses Terraform to define, provision and manage cloud infrastructure through declarative configuration files.

Terraform was selected because it provides a standardized approach to infrastructure automation, supports a wide range of Azure services through the AzureRM provider and integrates effectively with Git-based development workflows.

The adoption of Infrastructure as Code provides several advantages:

- **Reproducibility:** Infrastructure can be provisioned consistently using version-controlled configuration files.
- **Traceability:** Infrastructure modifications are recorded through Git commits and pull requests.
- **Automation:** Resource provisioning and configuration are performed through Terraform commands.
- **Consistency:** Common naming conventions, environment variables and resource tags are applied across managed resources.
- **Maintainability:** Infrastructure configuration is organized into files according to functional responsibilities.
- **Change management:** Terraform execution plans allow proposed infrastructure modifications to be reviewed before deployment.
- **Drift detection:** Differences between the declared infrastructure and deployed Azure resources can be identified through Terraform planning.

The project uses Terraform version 1.17.2 and the AzureRM provider version 4.81.0.

### 6.5. Repository Organization

To establish a clear separation between application development and infrastructure management, EnergyCloud is organized into two GitHub repositories.

| Repository                         | Responsibility                                                                                                  |
| ---------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| `energy_monitoring_system`         | Application source code, frontend, backend, Azure Functions, Dockerfiles, automated tests and application CI/CD |
| `energy_monitoring_infrastructure` | Terraform configuration, infrastructure CI, cloud resource provisioning and technical documentation             |

**Application repository:**  
https://github.com/Sweetieees/energy_monitoring_system

**Infrastructure repository:**  
https://github.com/Sweetieees/energy_monitoring_infrastructure

This separation allows application and infrastructure changes to follow independent development lifecycles.

Application developers can modify business logic, user interfaces and application dependencies without directly modifying infrastructure configuration. Similarly, infrastructure changes can be reviewed and validated independently of application releases.

Both repositories use feature branches, pull requests, automated validation workflows and branch protection rules to support controlled integration into the main branch.

### 6.6. Terraform Project Structure

The infrastructure repository follows a responsibility-based organization in which Terraform configuration files are separated according to the cloud services and architectural components they manage.

```text
energy_monitoring_infrastructure/
│
├── .github/
│   └── workflows/
│       └── terraform-ci.yml
│
├── bootstrap/
├── docs/
├── environments/
│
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
│
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

The responsibilities of the main Terraform configuration files are described below.

| Configuration file     | Responsibility                                                                   |
| ---------------------- | -------------------------------------------------------------------------------- |
| `backend.tf`           | Configuration of the remote Terraform state backend                              |
| `providers.tf`         | Terraform provider requirements and AzureRM configuration                        |
| `main.tf`              | Resource group creation and shared infrastructure configuration                  |
| `variables.tf`         | Definition of configurable infrastructure parameters                             |
| `network.tf`           | Virtual network, subnets, network security groups and network associations       |
| `private-endpoints.tf` | PostgreSQL Private Endpoint and private DNS integration                          |
| `compute.tf`           | Azure Container Registry and containerized App Service applications              |
| `security.tf`          | Managed identities, role assignments and Azure Key Vault                         |
| `storage.tf`           | Azure Blob Storage, lifecycle management and existing PostgreSQL integration     |
| `functions.tf`         | Azure Function App, runtime storage, managed identity and associated permissions |
| `monitoring.tf`        | Log Analytics, Application Insights and diagnostic settings                      |
| `governance.tf`        | Azure Policy definition and resource group policy assignment                     |
| `outputs.tf`           | Infrastructure identifiers, endpoints and deployment information                 |

The `bootstrap/` directory supports the initialization of the Terraform remote state infrastructure, while the `environments/` directory supports environment-specific configuration.

The `docs/` directory contains the project delivery documentation and supporting architectural material.

Although the Terraform configuration is divided into multiple files, these files form a single root module. This organization was selected to maintain readability without introducing unnecessary module complexity for the current project scope.

### 6.7. Remote State Management

Terraform maintains a state file containing information about the infrastructure resources it manages. This state allows Terraform to associate declared configuration with deployed Azure resources and determine the modifications required during subsequent deployments.

For EnergyCloud, Terraform state is stored remotely using Azure Blob Storage rather than being maintained exclusively on a developer's local machine.

The remote state approach provides the following benefits:

- Centralized infrastructure state management.
- Shared access for authorized project collaborators.
- Reduced risk of losing infrastructure state when changing development machines.
- State locking to prevent conflicting concurrent Terraform operations.
- Separation between infrastructure state and application source code.

Azure Blob Storage supports state locking through blob leases, reducing the risk of simultaneous infrastructure modifications corrupting the Terraform state.

Terraform state files are excluded from Git version control because they may contain sensitive infrastructure information.

The remote state infrastructure is initialized separately before deploying the main EnergyCloud infrastructure.

![Terraform remote state blob](image.png)

### 6.8. Infrastructure Configuration and Environment Management

The production infrastructure is deployed in the Azure Austria East region within the resource group `rg-energycloud-prod`.

Environment-specific parameters are managed through Terraform variables and a production variable configuration file.

| Configuration parameter | Value                             |
| ----------------------- | --------------------------------- |
| Project name            | EnergyCloud                       |
| Environment             | Production                        |
| Azure region            | Austria East                      |
| Resource group          | `rg-energycloud-prod`             |
| Cloud provider          | Microsoft Azure                   |
| Terraform provider      | AzureRM                           |
| Infrastructure state    | Remote Azure Blob Storage backend |

Common configuration values are centralized to reduce duplication and improve consistency across infrastructure resources.

A standardized resource naming convention is applied throughout the architecture. Examples include:

| Resource                    | Name                            |
| --------------------------- | ------------------------------- |
| Resource group              | `rg-energycloud-prod`           |
| Virtual network             | `vnet-energycloud-prod`         |
| Log Analytics Workspace     | `law-energycloud-prod`          |
| Application Insights        | `appi-energycloud-prod`         |
| PostgreSQL Private Endpoint | `pe-energycloud-prod-postgres`  |
| Function managed identity   | `id-energycloud-prod-functions` |

Common resource tags are also applied to the primary Terraform-managed resources.

| Tag           | Value                |
| ------------- | -------------------- |
| `environment` | `prod`               |
| `project`     | `energycloud`        |
| `owner`       | `energycloud-team11` |

These conventions facilitate resource identification, operational management, governance and cost analysis.

The project currently maintains a single deployed production environment. The variable-based configuration provides a foundation for introducing additional development or staging environments in the future.

### 6.9. Infrastructure Provisioning Strategy

The infrastructure was provisioned incrementally to reduce deployment risks and simplify troubleshooting.

The main provisioning stages were:

1. Initialization of Terraform remote state.
2. Creation of the production resource group.
3. Deployment of the virtual network, subnets and network security groups.
4. Integration of the existing PostgreSQL server through Private Link and private DNS.
5. Creation of Azure Container Registry.
6. Configuration of managed identities and Azure RBAC permissions.
7. Deployment of Azure Key Vault and Blob Storage.
8. Deployment of the containerized backend and frontend applications.
9. Provisioning of Azure Functions and its dedicated runtime storage.
10. Configuration of centralized monitoring and diagnostic settings.
11. Implementation of governance policies and resource tagging.
12. Integration of infrastructure validation with GitHub Actions.

This incremental strategy allowed each infrastructure component to be validated before introducing additional dependencies.

Terraform resource references and explicit dependency declarations were used where necessary to control provisioning order.

For example, the backend application depends on the availability of its managed identity permissions, container registry access, Key Vault access and private database connectivity.

### 6.10. Integration of Existing Azure Resources

EnergyCloud was initially developed and deployed as a functional Azure application before the introduction of the complete Terraform-managed architecture.

To avoid unnecessary resource duplication and additional operating costs, the upgraded infrastructure reuses two existing Azure resources:

- An existing Azure Database for PostgreSQL Flexible Server.
- An existing Linux App Service Plan.

Terraform data sources are used to reference these resources and integrate them into the new infrastructure.

The existing PostgreSQL server is connected to the production architecture through a Terraform-managed Private Endpoint and private DNS configuration.

The existing App Service Plan hosts the frontend, backend and Azure Function App, allowing the applications to share the underlying compute capacity.

This approach demonstrates that Infrastructure as Code can integrate existing cloud resources rather than requiring every component to be recreated.

However, these pre-existing resources are referenced rather than fully provisioned and managed by the main Terraform configuration. Consequently, a complete deployment into a new Azure subscription would require these dependencies to be created or otherwise made available beforehand.

### 6.11. Infrastructure Deployment Workflow

The infrastructure deployment process follows the standard Terraform lifecycle.

**Step 1 — Azure authentication**

```bash
az login
az account show
```

Azure CLI authentication establishes access to the authorized Azure subscription.

**Step 2 — Terraform initialization**

```bash
terraform init
```

Terraform initializes the remote backend and downloads the required providers.

**Step 3 — Configuration formatting and validation**

```bash
terraform fmt -recursive
terraform validate
```

These commands ensure that the configuration follows Terraform formatting conventions and is syntactically valid.

**Step 4 — Infrastructure planning**

```bash
terraform plan "-var-file=environments/prod.tfvars" "-out=prod.tfplan"
```

Terraform compares the declared configuration with the current infrastructure state and generates an execution plan.

The execution plan is reviewed before applying any changes to identify unexpected resource modifications or deletions.

**Step 5 — Infrastructure deployment**

```bash
terraform apply prod.tfplan
```

Terraform provisions or updates the infrastructure according to the approved execution plan.

**Step 6 — Deployment outputs**

```bash
terraform output
```

Terraform outputs provide infrastructure information such as application URLs, resource identifiers, storage account names and network configuration.

**Step 7 — Infrastructure consistency verification**

```bash
terraform plan "-var-file=environments/prod.tfvars"
```

A subsequent execution plan is used to verify whether additional infrastructure changes are required.

![Successful Infrastructure Development](Successful%20Infrastructure%20Development.png)

### 6.12. Containerization Strategy

Docker was used to package the frontend and backend into independently deployable container images.

Containerization provides:

- Consistent application execution environments.
- Explicit runtime dependency management.
- Improved portability between local and cloud environments.
- Reproducible application builds.
- Independent deployment of application components.
- Reduced differences between development and production environments.

#### Backend container

The backend container packages the FastAPI application and its Python dependencies.

| Component                 | Technology                       |
| ------------------------- | -------------------------------- |
| Runtime                   | Python 3.12                      |
| Application framework     | FastAPI                          |
| Database integration      | SQLAlchemy and PostgreSQL driver |
| Application configuration | Environment variables            |
| Health endpoint           | `/api/health`                    |
| Container registry        | Azure Container Registry         |

The backend container does not host its own persistent database. PostgreSQL and Azure Blob Storage are consumed as external managed services.

This allows application containers to be replaced without losing persistent application data.

#### Frontend container

The frontend container packages the React and TypeScript application using a multi-stage Docker build.

The build stage compiles the frontend application into production-ready static assets.

The runtime stage serves the generated application using a lightweight Node.js-based server.

| Component            | Technology               |
| -------------------- | ------------------------ |
| Runtime              | Node.js 24               |
| Frontend framework   | React                    |
| Programming language | TypeScript               |
| Build tool           | Vite                     |
| Runtime web server   | Express                  |
| Build strategy       | Multi-stage Docker build |
| Health endpoint      | `/`                      |

The frontend container runs using a non-root runtime user, reducing unnecessary container privileges.

The multi-stage build separates compilation dependencies from runtime dependencies, improving deployment efficiency.

#### Azure Functions

The sensor generation component uses the managed Azure Functions Python runtime rather than a custom Docker image.

This approach was selected because the component performs a scheduled background workload and does not require the same deployment model as the frontend and backend.

The Function App is provisioned through Terraform, while its application code is deployed separately.

### 6.13. Azure Container Registry and Image Versioning

Azure Container Registry provides centralized storage and distribution of application container images.

| Parameter                 | Configuration          |
| ------------------------- | ---------------------- |
| Registry                  | `acrenergy6875cf3d9a`  |
| Region                    | Austria East           |
| Pricing tier              | Basic                  |
| Administrative account    | Disabled               |
| Backend image repository  | `energycloud-backend`  |
| Frontend image repository | `energycloud-frontend` |

Application services authenticate to the registry using managed identities with the required image-pull permissions.

The GitHub deployment identity has the `AcrPush` role scoped to the container registry, allowing the automated deployment workflow to publish new images.

During initial development, manually published images used version tags such as `v2`.

The automated production deployment pipeline introduced Git commit-based image versioning.

Each deployment uses the Git commit SHA as the container image tag, establishing a direct relationship between the deployed application and its source code version.

Following the successful production deployment, both Azure Web Apps were verified to use container images tagged with the commit SHA beginning with `c45e7dc`.

This versioning strategy improves:

- Deployment traceability.
- Identification of the source code associated with a release.
- Troubleshooting of application regressions.
- Reproducibility of previous releases.
- Support for controlled rollback.

![verification of deployed commit-based container images](verification%20of%20deployed%20commit-based%20container%20images.png)

### 6.14. Infrastructure Continuous Integration

A dedicated GitHub Actions workflow was implemented for the infrastructure repository.

Workflow file:

`.github/workflows/terraform-ci.yml`

The workflow automatically validates Terraform configurations during the development and integration process.

The main validation stages are:

| Stage                    | Command or operation              | Purpose                                                             |
| ------------------------ | --------------------------------- | ------------------------------------------------------------------- |
| Repository checkout      | GitHub Actions checkout           | Retrieve infrastructure source code                                 |
| Terraform setup          | Install Terraform                 | Provide a consistent execution environment                          |
| Formatting validation    | `terraform fmt -check -recursive` | Enforce consistent configuration formatting                         |
| Initialization           | `terraform init -backend=false`   | Initialize provider dependencies without accessing production state |
| Configuration validation | `terraform validate`              | Validate Terraform syntax and configuration consistency             |

The infrastructure CI workflow does not automatically apply infrastructure changes.

Production infrastructure modifications remain controlled through explicit Terraform planning and application.

This decision reduces the risk of unintended resource creation, infrastructure deletion or unexpected expenditure.

The infrastructure pull request was successfully validated and merged into the main branch.

![Infrastructure CI validation](automated%20terraform%20ci.png)

### 6.15. Application Continuous Integration

The application repository contains a GitHub Actions workflow that validates the frontend and backend before production deployment.

Workflow file:

`.github/workflows/application-ci.yml`

The workflow contains two principal Continuous Integration jobs.

#### Backend Tests

The backend validation job performs the following operations:

1. Checks out the application source code.
2. Configures the Python execution environment.
3. Installs backend dependencies.
4. Configures an isolated test environment.
5. Executes automated application tests.

The test environment uses an in-memory SQLite database and a non-production ingestion API key.

This prevents automated tests from modifying the production PostgreSQL database or exposing production secrets.

The implemented tests cover:

| Test                  | Objective                                       |
| --------------------- | ----------------------------------------------- |
| Health endpoint       | Verify application availability                 |
| OpenAPI documentation | Verify API schema availability                  |
| Required endpoints    | Verify expected API routes                      |
| Unknown endpoint      | Verify appropriate handling of undefined routes |

All four implemented backend tests passed successfully.

These tests provide a baseline for automated regression detection. However, they do not replace comprehensive integration, performance or security testing against the production environment.

#### Frontend Build

The frontend validation job:

1. Configures the Node.js environment.
2. Installs dependencies using `npm ci`.
3. Executes the production frontend build.
4. Validates successful compilation of the React and TypeScript application.

The use of `npm ci` supports reproducible dependency installation based on the committed dependency lock file.

The frontend build must complete successfully before the production deployment job can proceed.

### 6.16. Continuous Deployment Architecture

Although automated Continuous Deployment was optional within the academic project requirements, it was implemented to demonstrate an end-to-end cloud-native application delivery process.

The production deployment workflow is triggered by eligible pushes to the `main` branch after successful backend and frontend validation.

The deployment process consists of the following stages:

| Stage | Operation                                                     |
| ----- | ------------------------------------------------------------- |
| 1     | Check out the application source code                         |
| 2     | Authenticate to Azure using OIDC                              |
| 3     | Authenticate to Azure Container Registry                      |
| 4     | Build and publish the backend Docker image                    |
| 5     | Build and publish the frontend Docker image                   |
| 6     | Update the backend Azure App Service container configuration  |
| 7     | Update the frontend Azure App Service container configuration |
| 8     | Verify backend health                                         |
| 9     | Verify backend database connectivity                          |
| 10    | Verify frontend availability                                  |

The deployment workflow uses Git commit SHA tags for the published container images.

Production application deployment is therefore performed automatically without requiring manual container uploads or manual application configuration changes for each release.

The deployment scope currently covers the frontend and backend applications. Terraform infrastructure changes and Azure Functions code deployments remain separately controlled operations.

![azure cicd architecture](azure_cicd_architecture.drawio.png)

### 6.17. Secretless Deployment Authentication Using OIDC

Secure authentication between GitHub Actions and Microsoft Azure was implemented using OpenID Connect.

The original approach involved creating a Microsoft Entra application registration. However, the Azure for Students account did not have sufficient directory permissions to perform this operation.

An alternative solution was implemented using a user-assigned managed identity.

| Parameter               | Configuration                                 |
| ----------------------- | --------------------------------------------- |
| Deployment identity     | `id-energycloud-github-deploy`                |
| Federated credential    | `github-energycloud-main`                     |
| Identity type           | User-assigned managed identity                |
| Authentication protocol | OpenID Connect                                |
| Token issuer            | `https://token.actions.githubusercontent.com` |
| Token audience          | `api://AzureADTokenExchange`                  |
| Authorized repository   | `Sweetieees/energy_monitoring_system`         |
| Authorized branch       | `main`                                        |

The federated identity credential is restricted to the application repository and production branch.

During deployment, GitHub Actions requests a short-lived OIDC token. Microsoft Entra ID validates the token against the configured federated credential and issues Azure access tokens for the authorized deployment identity.

This approach eliminates the need to store long-lived Azure client secrets in GitHub.

The deployment identity uses scoped Azure RBAC permissions.

| Role                  | Scope                    | Purpose                                  |
| --------------------- | ------------------------ | ---------------------------------------- |
| `AcrPush`             | Azure Container Registry | Publish application container images     |
| `Website Contributor` | Backend App Service      | Update backend deployment configuration  |
| `Website Contributor` | Frontend App Service     | Update frontend deployment configuration |

The identity is not granted subscription-wide Contributor or Owner permissions.

The deployment identity and federated credential were configured through Azure CLI because of the constraints encountered during the initial authentication setup. This bootstrap procedure must be documented for infrastructure reproducibility.

### 6.18. Production Deployment Troubleshooting

During the first automated production deployment, the backend and frontend CI jobs completed successfully, but Azure authentication failed.

The error returned by Microsoft Entra ID was:

```text
AADSTS700213:
No matching federated identity record found
for presented assertion subject.
```

Investigation identified a mismatch between the subject configured in the Azure federated identity credential and the subject generated by GitHub Actions.

The original subject contained the repository name and branch:

```text
repo:Sweetieees/energy_monitoring_system:ref:refs/heads/main
```

However, GitHub Actions generated a subject containing additional account and repository identifiers.

The existing federated credential was updated to match the exact subject presented by GitHub Actions.

The issuer, audience, managed identity and existing RBAC permissions were preserved.

Following the correction and propagation of the updated credential, the failed deployment job was rerun successfully.

This issue demonstrated the importance of validating the issuer, audience and subject claims when configuring federated authentication between CI/CD platforms and cloud infrastructure.

The correction did not require:

- Creating a new deployment identity.
- Introducing long-lived client secrets.
- Expanding deployment permissions.
- Modifying application source code.
- Reverting the merged pull requests.

### 6.19. Successful CI/CD Execution and Validation

The complete application CI/CD workflow was successfully validated.

| Parameter    | Result                                               |
| ------------ | ---------------------------------------------------- |
| Repository   | `energy_monitoring_system`                           |
| Branch       | `main`                                               |
| Merge commit | `c45e7dc`                                            |
| Workflow     | EnergyCloud Application CI/CD                        |
| Trigger      | Push to main, followed by rerun of failed deployment |
| Final status | Success                                              |

The recorded job execution durations were:

| Job                        |             Duration | Status     |
| -------------------------- | -------------------: | ---------- |
| Backend Tests              |           38 seconds | Successful |
| Frontend Build             |  1 minute 44 seconds | Successful |
| Deploy to Azure            | 2 minutes 20 seconds | Successful |
| Reported workflow duration | 2 minutes 25 seconds | Successful |

The reported workflow duration corresponds to the successful rerun displayed by GitHub Actions and should not be interpreted as the sum of all individual job durations.

The successful deployment confirmed that GitHub Actions could authenticate to Azure, publish container images, update the application services and execute post-deployment validation.

The deployed frontend and backend image tags were subsequently verified independently using Azure CLI.

Both applications were configured to use images corresponding to the merged application commit.

![Successful application CI/CD workflow](image-10.png)

#### Post-deployment application validation

Following deployment, the backend summary endpoint was tested independently.

The endpoint returned the following values:

| Metric                            | Observed value |
| --------------------------------- | -------------: |
| Monitored buildings               |              3 |
| Total energy readings             |          2,862 |
| Total recorded energy consumption |  24,609.38 kWh |
| Total anomaly alerts              |             95 |

These results demonstrated that the application remained operational and could retrieve persistent data from PostgreSQL following the automated container deployment.

### 6.20. Separation of Infrastructure and Application Lifecycles

A key architectural decision was to separate infrastructure provisioning from application releases.

Terraform manages the underlying Azure infrastructure, including:

- Virtual networks and subnets.
- Network Security Groups.
- Private Endpoints and DNS configuration.
- Application hosting resources.
- Managed identities and role assignments.
- Storage accounts.
- Monitoring and governance resources.

GitHub Actions manages the application release process, including:

- Application testing.
- Container image building.
- Container image publishing.
- Updating deployed application image versions.
- Post-deployment application verification.

Without this separation, Terraform could detect application image changes made by GitHub Actions and attempt to restore previously configured image versions.

To prevent this conflict, appropriate Terraform lifecycle exclusions were configured for the independently managed application container image settings.

Following the successful production deployment, a Terraform plan was executed.

The result was:

> No changes. Your infrastructure matches the configuration.

This confirmed that the deployed infrastructure remained consistent with the Terraform-managed configuration and that application image updates did not generate unintended Terraform changes.

The result also demonstrated successful coordination between declarative infrastructure management and automated application delivery.

![no changes](no%20changes.png)

### 6.21. Application of the Twelve-Factor Methodology

The Twelve-Factor App methodology provides a set of principles for developing maintainable, portable and scalable cloud applications.

EnergyCloud incorporates several of these principles.

| Principle              | EnergyCloud implementation                                                                                                                    | Adoption                           |
| ---------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------- |
| I. Codebase            | Application source code maintained in Git, with infrastructure managed separately                                                             | Implemented                        |
| II. Dependencies       | Explicit Python and Node.js dependency definitions and Docker build environments                                                              | Implemented                        |
| III. Config            | Environment variables and Azure Key Vault references separate configuration from source code                                                  | Implemented                        |
| IV. Backing services   | PostgreSQL, Blob Storage and Key Vault consumed as external managed services                                                                  | Implemented                        |
| V. Build, release, run | Automated container builds, commit-based image tags and deployment workflows                                                                  | Implemented                        |
| VI. Processes          | Application containers rely on external persistent storage rather than local application state                                                | Implemented at architectural level |
| VII. Port binding      | Frontend and backend expose HTTP services through their configured application ports                                                          | Implemented                        |
| VIII. Concurrency      | Frontend, backend and background ingestion operate as separate components; independent scaling remains constrained by the shared hosting plan | Partially implemented              |
| IX. Disposability      | Container replacement and health checks support deployment recovery; graceful shutdown behavior has not been independently tested             | Partially implemented              |
| X. Dev/prod parity     | Docker provides consistent application packaging, although local and production backing services differ                                       | Partially implemented              |
| XI. Logs               | Application and platform logs are integrated with Azure monitoring services; complete telemetry delivery remains to be verified               | Partially implemented              |
| XII. Admin processes   | Administrative operations and infrastructure management are performed separately using CLI tools and Terraform                                | Partially implemented              |

#### Configuration management

Application configuration is externalized through environment variables.

Sensitive values, including the PostgreSQL connection configuration and ingestion API key, are managed through Azure Key Vault references.

This reduces the need to embed environment-specific configuration or secrets within application source code.

#### Stateless application design

Persistent application data is stored in Azure Database for PostgreSQL, while generated reports are stored in Azure Blob Storage.

Application containers can therefore be replaced during deployment without requiring migration of locally stored application data.

#### Build and release separation

Docker images are built and published before being deployed to Azure App Service.

Git commit-based image tags provide a traceable relationship between application source code, published container images and production releases.

#### Logging and observability

Application logging, Azure diagnostic settings, Application Insights and Log Analytics provide a centralized observability foundation.

The monitoring implementation is discussed in greater detail in the following security, governance and monitoring section.

### 6.22. Cloud-Native Engineering Alternatives and Trade-offs

Several engineering and deployment approaches were considered.

| Alternative                              | Advantages                                              | Limitations                                               | Decision                                     |
| ---------------------------------------- | ------------------------------------------------------- | --------------------------------------------------------- | -------------------------------------------- |
| Manual application deployment            | Simple initial setup                                    | Limited reproducibility and greater risk of human error   | Replaced by automated application deployment |
| Docker containers with Azure App Service | Portable application packaging and managed hosting      | Less infrastructure control than Kubernetes               | Selected                                     |
| Azure Kubernetes Service                 | Advanced orchestration and independent workload scaling | Higher operational complexity and potential costs         | Not selected                                 |
| Azure Container Apps                     | Managed container orchestration and flexible scaling    | Additional architecture changes and migration effort      | Deferred                                     |
| Terraform automated apply                | Fully automated infrastructure delivery                 | Risk of unintended infrastructure changes and expenditure | Deferred                                     |
| Long-lived service principal secrets     | Widely supported CI/CD authentication                   | Secret storage, expiration and rotation requirements      | Not selected                                 |
| OIDC federated authentication            | Short-lived tokens and no long-lived client secrets     | Requires precise identity trust configuration             | Selected                                     |
| Mutable image tags such as `latest`      | Simple image naming                                     | Reduced deployment traceability                           | Replaced by commit-based tags                |
| Git commit-based image tags              | Traceable and reproducible application releases         | Requires image retention management                       | Selected                                     |

The selected engineering approach balances automation, security, reproducibility, operational simplicity and the financial constraints of the Azure for Students subscription.

### 6.23. Limitations and Future Improvements

Although the implemented engineering workflow provides a functional cloud-native delivery process, several improvements remain possible.

These include:

- Expanding automated backend unit and integration test coverage.
- Introducing frontend component and end-to-end browser tests.
- Adding automated dependency vulnerability and container image scanning.
- Implementing automated security and secret scanning.
- Introducing controlled production deployment approvals where appropriate.
- Implementing an automated rollback procedure.
- Introducing container image retention and cleanup policies.
- Extending automated deployment to Azure Functions.
- Managing the GitHub deployment identity and federated credential through Terraform or a fully documented bootstrap script.
- Introducing separate staging and production environments.
- Implementing infrastructure deployment automation with appropriate approval and cost controls.
- Conducting load testing and application resilience testing.
- Further validating application telemetry and graceful container shutdown behavior.

These improvements were deferred to maintain a manageable project scope and avoid introducing unnecessary complexity or infrastructure expenditure.

Overall, EnergyCloud successfully demonstrates a cloud-native engineering workflow integrating Infrastructure as Code, collaborative development, automated testing, containerization, secure cloud authentication and automated production application deployment.

The successful production CI/CD execution and subsequent Terraform consistency verification provide concrete evidence of the effectiveness of the implemented engineering approach.

### 6.24. Infrastructure Validation and Drift Detection

Infrastructure consistency was verified throughout the implementation process using Terraform validation and execution plans.

Following the deployment of the governance configuration and the introduction of application deployment lifecycle rules, the final Terraform execution plan returned:

```text
No changes. Your infrastructure matches the configuration.
```

This result confirms that, at the time of validation, Terraform detected no outstanding modifications between its declared configuration and the managed Azure infrastructure.

![Infrasctructure consistency](Infrasctructure%20consistency.png)

The infrastructure validation results are summarized below.

| Validation operation                 | Result              |
| ------------------------------------ | ------------------- |
| Terraform initialization             | Successful          |
| Terraform configuration formatting   | Passed              |
| Terraform configuration validation   | Passed              |
| Remote state management              | Operational         |
| Infrastructure resource provisioning | Successful          |
| Existing Azure resource integration  | Successful          |
| Automated Terraform CI               | Passed              |
| Azure Policy provisioning            | Successful          |
| Terraform lifecycle configuration    | Validated           |
| Infrastructure drift check           | No changes detected |

These results demonstrate the effectiveness of the Infrastructure as Code strategy and provide evidence that the Terraform-managed infrastructure is consistent with its declared configuration.

### 6.25. Benefits and Limitations of the Infrastructure Approach

The adoption of Terraform significantly improved the organization, maintainability and reproducibility of the EnergyCloud infrastructure compared with the initial manually configured deployment.

The principal benefits include:

- Centralized and version-controlled infrastructure configuration.
- Predictable resource provisioning.
- Automated infrastructure validation.
- Improved infrastructure traceability.
- Secure remote state management.
- Reduced risk of accidental configuration changes.
- Clear separation between infrastructure and application deployment responsibilities.

Nevertheless, some limitations remain.

The project reuses existing Azure resources that are referenced rather than fully managed by Terraform. Additionally, selected operational resources, including the deployment managed identity, its federated credentials, certain monitoring configurations and the cost management budget, were configured outside the main Terraform configuration.

The infrastructure therefore provides substantial reproducibility but is not yet a completely self-contained deployment requiring no external preparation.

These limitations reflect the incremental migration from an existing Azure application to a cloud-native architecture, as well as the financial and administrative constraints of the educational environment.

---

## 7. Security, Governance and Monitoring

### 7.1 Security Strategy and Objectives

The EnergyCloud platform adopts a defense-in-depth security approach, combining identity-based authentication, network segmentation, secure secret management, encrypted communication, resource governance and centralized monitoring.

The main security objectives are to:

- Protect application credentials and sensitive configuration.
- Minimize unnecessary public exposure of infrastructure components.
- Apply the principle of least privilege.
- Eliminate long-lived Azure deployment credentials.
- Secure communication between application components.
- Monitor application performance and operational failures.
- Maintain resource traceability and control cloud expenditure.

The security architecture relies primarily on native Azure services, reducing the operational complexity associated with maintaining dedicated security infrastructure.

### 7.2 Identity and Access Management

EnergyCloud uses Azure User-Assigned Managed Identities to authenticate application components and deployment workflows against Azure services.

Unlike traditional authentication mechanisms based on stored credentials, managed identities allow Azure resources to obtain authentication tokens through Microsoft Entra ID.

Four dedicated identities have been configured.

| Managed identity                | Responsibility                                                        |
| ------------------------------- | --------------------------------------------------------------------- |
| `id-energycloud-prod-frontend`  | Authentication to Azure Container Registry                            |
| `id-energycloud-prod-backend`   | Container image retrieval, report storage access and secret retrieval |
| `id-energycloud-prod-functions` | Function runtime storage and ingestion API secret retrieval           |
| `id-energycloud-github-deploy`  | Automated application deployment through GitHub Actions               |

The frontend, backend and Function App identity assignments were verified using Azure CLI.

Separating identities according to application responsibilities limits the potential impact of a compromised component and prevents unnecessary sharing of permissions.

### 7.3 Role-Based Access Control

Azure Role-Based Access Control (RBAC) is used to restrict access to infrastructure resources according to the responsibilities of each managed identity.

Permissions are assigned at the narrowest practical resource scope.

| Identity          | Azure role                    | Assignment scope                   |
| ----------------- | ----------------------------- | ---------------------------------- |
| Frontend          | AcrPull                       | Azure Container Registry           |
| Backend           | AcrPull                       | Azure Container Registry           |
| Backend           | Storage Blob Data Contributor | Reports Blob container             |
| Backend           | Key Vault Secrets User        | EnergyCloud Key Vault              |
| Functions         | Storage Blob Data Owner       | Dedicated Function storage account |
| Functions         | Key Vault Secrets User        | Ingestion API key secret           |
| GitHub deployment | AcrPush                       | Azure Container Registry           |
| GitHub deployment | Website Contributor           | Backend App Service                |
| GitHub deployment | Website Contributor           | Frontend App Service               |

The frontend does not require direct access to PostgreSQL, Blob Storage or Key Vault. Instead, it communicates with the backend through the REST API.

The Function App is authorized to retrieve its ingestion API key without receiving access to database credentials.

Similarly, the GitHub deployment identity is restricted to the resources required for application deployment rather than receiving subscription-wide administrative permissions.

This separation supports the principle of least privilege and reduces the security risks associated with excessive permissions.

![Managed identity CLI verification](managed%20identity.png)

### 7.4 Azure Key Vault and Secret Management

Azure Key Vault provides centralized management of sensitive application configuration.

The Key Vault instance, `kvenergy6875cf3d9a`, stores sensitive information required by the backend and automated sensor ingestion service.

The application retrieves secrets through Azure App Service Key Vault references rather than embedding secret values directly in application code or container images.

The following references were successfully validated.

| Application     | Configuration reference | Resolution status |
| --------------- | ----------------------- | ----------------- |
| Backend         | DATABASE_URL            | Resolved          |
| Backend         | INGESTION_API_KEY       | Resolved          |
| Azure Functions | INGESTION_API_KEY       | Resolved          |

The Key Vault security configuration includes:

| Security feature      | Configuration                             |
| --------------------- | ----------------------------------------- |
| Pricing tier          | Standard                                  |
| Authorization model   | Azure RBAC                                |
| Soft delete           | Enabled                                   |
| Soft-delete retention | 7 days                                    |
| Purge protection      | Enabled                                   |
| Authentication        | Microsoft Entra ID and managed identities |
| Public network access | Enabled                                   |

Soft delete and purge protection reduce the risk of accidental or malicious secret deletion.

Although the Key Vault network endpoint remains publicly accessible, access to secret contents requires appropriate authentication and authorization.

Private endpoint integration for Key Vault represents a potential future security improvement.

### 7.5 Application and Communication Security

The frontend and backend applications are deployed through Azure App Service with HTTPS enforcement enabled.

The deployed application configuration includes:

| Security mechanism                       | Implementation             |
| ---------------------------------------- | -------------------------- |
| HTTPS enforcement                        | Enabled                    |
| Minimum TLS version                      | TLS 1.2                    |
| FTPS access                              | Disabled                   |
| Container registry authentication        | Managed identity           |
| Container registry administrator account | Disabled                   |
| Backend ingestion authentication         | API key                    |
| Cross-Origin Resource Sharing            | Configured frontend origin |
| Backend health monitoring                | `/api/health`              |
| Frontend health monitoring               | `/`                        |

The sensor ingestion endpoint requires an API key to prevent unauthorized submission of energy measurements.

Functional security testing confirmed that requests without the required API key were rejected with HTTP 401 Unauthorized, while authenticated requests were processed successfully.

This mechanism protects the automated ingestion workflow against unauthorized data submissions.

### 7.6 Database and Storage Security

Azure Database for PostgreSQL is protected through encrypted communication, database authentication, firewall rules and private endpoint integration.

The backend is integrated with the EnergyCloud virtual network, and a private DNS zone supports private resolution of the PostgreSQL server.

The PostgreSQL private endpoint uses the private IP address `10.10.3.4`.

The existing PostgreSQL server retains public network access with IP-based firewall restrictions to support administrative operations and compatibility with the original deployment.

Consequently, the database is not exclusively private, despite the availability of a private connectivity path.

Both the reports storage account and the dedicated Azure Functions storage account implement the following security controls.

| Security feature          | Configuration                     |
| ------------------------- | --------------------------------- |
| HTTPS-only traffic        | Enabled                           |
| Minimum TLS version       | TLS 1.2                           |
| Shared key authentication | Disabled                          |
| Anonymous Blob access     | Disabled                          |
| Authorization             | Microsoft Entra ID and Azure RBAC |

The backend accesses the reports container using its managed identity, while the Function App uses a separate identity and dedicated storage account.

This separation reduces unnecessary access to application-generated reports and isolates runtime storage from business data.

### 7.7 Secure CI/CD Authentication

The application deployment pipeline uses OpenID Connect (OIDC) federation between GitHub Actions and Microsoft Entra ID.

A dedicated user-assigned managed identity is configured with a federated identity credential that trusts the application repository's main branch.

The authentication process operates as follows:

1. GitHub Actions executes the deployment workflow.
2. GitHub issues a short-lived OIDC token.
3. Microsoft Entra ID validates the token issuer, audience and subject.
4. Azure grants temporary access according to the deployment identity's RBAC permissions.
5. The pipeline builds and pushes container images to Azure Container Registry.
6. The backend and frontend App Services are updated.
7. Automated application health and connectivity checks are executed.

The production CI/CD pipeline executed successfully, including backend tests, frontend compilation, container deployment and post-deployment validation.

Both deployed applications were subsequently verified to use container images tagged with the corresponding Git commit SHA.

This approach eliminates the requirement to store a long-lived Azure client secret in GitHub and improves deployment traceability.

The deployment identity and federated credential were configured using Azure CLI because the student subscription's Microsoft Entra permissions restricted the creation of a conventional application registration.

### 7.8 Resource Tagging Strategy

A standardized resource tagging strategy was implemented to support resource identification, ownership tracking, cost allocation and governance.

The following tags are applied to production resources.

| Tag         | Value              | Purpose                                 |
| ----------- | ------------------ | --------------------------------------- |
| environment | prod               | Identifies the deployment environment   |
| project     | energycloud        | Associates resources with the project   |
| owner       | energycloud-team11 | Identifies the responsible project team |

Tags are applied through Terraform for managed infrastructure resources.

Additional tags were applied using Azure CLI to existing monitoring resources that were not initially covered by the Terraform tagging configuration.

A final resource audit produced the following results.

| Metric                                 | Result |
| -------------------------------------- | -----: |
| Total production resources inspected   |     26 |
| Resources containing all required tags |     26 |
| Resources missing required tags        |      0 |
| Tagging coverage                       |   100% |

These results apply specifically to the resources returned by the audit of the `rg-energycloud-prod` resource group.

![Resource tagging audit](image-15.png)

### 7.9 Azure Policy and Governance

A custom Azure Policy definition was created to monitor compliance with the mandatory environment tag.

The policy was deployed and assigned using Terraform.

| Property          | Configuration                            |
| ----------------- | ---------------------------------------- |
| Policy definition | energycloud-audit-environment-tag        |
| Policy assignment | audit-environment-tag                    |
| Display name      | EnergyCloud - Environment tag compliance |
| Assignment scope  | rg-energycloud-prod                      |
| Policy effect     | Audit                                    |
| Enforcement mode  | Default                                  |

The Audit effect identifies resources that do not comply with the tagging requirement without preventing resource creation.

This approach was selected to introduce governance controls while avoiding unnecessary deployment failures during development.

The policy assignment was successfully verified using Azure CLI.

The Azure Policy implementation provides a foundation for extending governance controls to additional tagging requirements, permitted regions, resource SKUs and security configurations.

![Azure Policy assignment](image-14.png)

### 7.10 Monitoring Architecture

EnergyCloud implements centralized monitoring using Azure Monitor, Log Analytics and Application Insights.

The monitoring architecture combines infrastructure metrics, diagnostic logs, application telemetry and automated alert rules.

| Azure service             | Monitoring responsibility                                   |
| ------------------------- | ----------------------------------------------------------- |
| Azure Monitor             | Resource metrics, performance visualization and alerting    |
| Log Analytics             | Centralized log collection and KQL-based analysis           |
| Application Insights      | Application performance and failure monitoring              |
| Azure diagnostic settings | Routing supported resource logs to the monitoring workspace |
| OpenTelemetry             | Backend application instrumentation                         |
| Azure Cost Management     | Budget monitoring and expenditure control                   |

This architecture separates operational infrastructure monitoring from the functional energy monitoring performed by the EnergyCloud application.

While the application dashboard displays energy consumption and anomaly alerts, Azure Monitor provides visibility into the health and performance of the underlying cloud infrastructure.

### 7.11 Log Analytics Workspace

A centralized Log Analytics workspace was deployed to collect and analyze operational logs.

The workspace configuration was verified using Azure CLI.

| Property                 | Configuration        |
| ------------------------ | -------------------- |
| Workspace name           | law-energycloud-prod |
| Region                   | Austria East         |
| Pricing model            | PerGB2018            |
| Default retention period | 30 days              |
| Daily ingestion cap      | 0.1 GB               |
| Ingestion status         | RespectQuota         |

The 30-day default retention period provides sufficient historical visibility for troubleshooting and evaluating the academic deployment.

The daily ingestion cap limits eligible log ingestion to approximately 100 MB per day, helping control monitoring expenditure.

Centralizing logs within a single workspace simplifies operational investigation and avoids the need to inspect each Azure resource independently.

The daily cap is a cost-control mechanism rather than a guaranteed upper limit on all monitoring charges.

### 7.12 Application Insights and OpenTelemetry

Application Insights was deployed to support application performance monitoring and failure analysis.

| Property                                | Configuration         |
| --------------------------------------- | --------------------- |
| Resource name                           | appi-energycloud-prod |
| Application type                        | Web                   |
| Region                                  | Austria East          |
| Provisioning state                      | Succeeded             |
| Workspace integration                   | law-energycloud-prod  |
| Application Insights retention property | 90 days               |

Application Insights is integrated with the centralized Log Analytics workspace. Effective telemetry retention depends on the applicable workspace and table-level retention settings.

The backend incorporates Azure Monitor OpenTelemetry instrumentation to support the collection of application telemetry, including requests, exceptions, dependencies and traces.

A sampling ratio of 10% was configured to reduce telemetry volume and associated costs.

Live Metrics was disabled as part of the project's cost-conscious monitoring configuration.

Although the instrumentation and monitoring resources have been configured, comprehensive validation of distributed tracing and every application telemetry category remains outside the scope of the current deployment.

### 7.13 Diagnostic Settings

Azure diagnostic settings were configured to route supported resource logs to the centralized Log Analytics workspace.

The monitoring configuration covers the following resource categories.

| Resource             | Diagnostic information          |
| -------------------- | ------------------------------- |
| Backend App Service  | HTTP, console and platform logs |
| Frontend App Service | HTTP, console and platform logs |
| Azure Functions      | Function execution logs         |
| PostgreSQL           | Database diagnostic logs        |
| Azure Key Vault      | Audit events                    |

Centralized diagnostic logging supports troubleshooting, security auditing and operational investigation.

The diagnostic settings establish the intended log collection architecture. However, the delivery of every individual diagnostic category has not been independently validated.

### 7.14 Log Analysis Using KQL

Log Analytics supports Kusto Query Language (KQL), allowing operational information to be filtered, aggregated and analyzed.

The following queries illustrate how the centralized monitoring environment can be used for operational investigation.

**Backend HTTP request analysis:**

```kql
AppServiceHTTPLogs
| where TimeGenerated > ago(24h)
| summarize TotalRequests = count()
    by bin(TimeGenerated, 1h)
| order by TimeGenerated asc
```

**HTTP server error investigation:**

```kql
AppServiceHTTPLogs
| where TimeGenerated > ago(24h)
| where ScStatus >= 500
| summarize ErrorCount = count() by ScStatus
| order by ErrorCount desc
```

**Function execution monitoring:**

```kql
FunctionAppLogs
| where TimeGenerated > ago(24h)
| summarize LogCount = count() by Level
```

**Monitoring data availability:**

```kql
union withsource=TableName *
| where TimeGenerated > ago(24h)
| summarize Records = count(),
    LatestRecord = max(TimeGenerated) by TableName
| order by Records desc
```

These queries provide examples of operational monitoring capabilities. Their results depend on the availability of the corresponding diagnostic tables and collected telemetry.

### 7.15 Alert Rules and Operational Monitoring

Azure Monitor alert rules were configured to detect operational failures and application performance degradation.

Three monitoring alert rules have been established.

| Alert rule                             | Monitoring condition                                        | Purpose                                  |
| -------------------------------------- | ----------------------------------------------------------- | ---------------------------------------- |
| Backend HTTP 5xx errors                | More than 5 server errors within 5 minutes                  | Detect backend failures                  |
| Backend latency                        | Average response time greater than 2 seconds over 5 minutes | Detect performance degradation           |
| Application Insights Failure Anomalies | Automatically detected abnormal failure patterns            | Identify unexpected application failures |

The HTTP error alert uses a static threshold with severity level 2 and a five-minute evaluation frequency.

The backend latency alert was provisioned through Terraform using the following configuration.

| Property             | Value                             |
| -------------------- | --------------------------------- |
| Alert name           | alert-energycloud-backend-latency |
| Metric               | AverageResponseTime               |
| Aggregation          | Average                           |
| Threshold            | 2 seconds                         |
| Evaluation frequency | 5 minutes                         |
| Evaluation window    | 5 minutes                         |
| Severity             | 2                                 |
| Enabled              | Yes                               |

The latency threshold represents an initial operational threshold appropriate for monitoring the prototype rather than a formally established service-level objective.

Application Insights also provides an automatically generated Failure Anomalies smart detection rule.

These three monitoring rules are complemented by a separate monthly cost budget.

The custom metric alerts support operational detection through Azure Monitor. Dedicated email notification actions have not been attached to these metric alerts.

![Monitoring alert configuration](image-13.png)

### 7.16 Monitoring Dashboard and Performance Visualization

Azure Monitor Metrics provides a centralized visualization of backend application performance.

The monitoring view includes four key operational indicators:

- Total HTTP requests.
- HTTP server errors.
- Average response time.
- CPU execution time.

The following values were observed during monitoring of the deployed application.

| Performance indicator |      Observed value |
| --------------------- | ------------------: |
| Total HTTP requests   | Approximately 1,270 |
| HTTP server errors    |                   1 |
| Average response time |        1.55 seconds |
| Total CPU time        |        3.27 minutes |

These measurements demonstrate that the deployed backend is actively processing requests and that Azure Monitor is collecting operational platform metrics.

The average response time observed over the selected monitoring period was below the configured two-second latency threshold. However, shorter periods may experience higher response times.

The monitoring visualization also reveals variations in request volume and application performance, providing useful information for operational troubleshooting.

These results represent observations from the selected monitoring period rather than a controlled load test or formal availability guarantee.

![Azure Monitor Metrics visualization](Dashboard.png)

### 7.17 Monitoring Cost Controls

Monitoring services can generate additional cloud expenditure through log ingestion, data retention and alert evaluation.

Several cost-control mechanisms were implemented to limit expenditure.

| Cost-control mechanism            | Configuration |
| --------------------------------- | ------------- |
| Log Analytics daily ingestion cap | 0.1 GB        |
| Workspace default retention       | 30 days       |
| OpenTelemetry sampling ratio      | 10%           |
| Live Metrics                      | Disabled      |
| Monthly Azure budget              | USD 20        |
| Alert evaluation frequency        | 5 minutes     |

The monthly budget provides visibility into expenditure and supports financial governance.

A budget does not automatically stop Azure resources or prevent expenditure beyond the configured amount.

The monitoring configuration balances operational visibility with the financial limitations of the Azure student subscription.

### 7.18 Security and Monitoring Validation

Security, governance and monitoring controls were evaluated through Azure CLI commands, Terraform execution results, application testing, GitHub Actions and Azure Monitor.

| Validation activity                          | Result                  |
| -------------------------------------------- | ----------------------- |
| Managed identity assignments                 | Verified                |
| Scoped RBAC permissions                      | Verified                |
| Backend database secret reference            | Resolved                |
| Backend ingestion secret reference           | Resolved                |
| Function ingestion secret reference          | Resolved                |
| Unauthorized ingestion request               | Rejected                |
| Authorized ingestion request                 | Successful              |
| HTTPS enforcement                            | Verified                |
| Storage shared key restrictions              | Verified                |
| Azure Policy assignment                      | Verified                |
| Production resource tagging                  | 26/26 resources         |
| Log Analytics configuration                  | Verified                |
| Application Insights provisioning            | Successful              |
| Monitoring alert rules                       | Three rules established |
| Azure Monitor platform metrics               | Observed                |
| GitHub OIDC authentication                   | Successful              |
| Automated application deployment             | Successful              |
| Backend and frontend deployment verification | Successful              |

The validation results demonstrate that the EnergyCloud platform incorporates functional security controls, centralized monitoring and resource governance.

### 7.19 Limitations and Future Improvements

Although the implemented architecture provides an appropriate level of security and monitoring for the academic project, several improvements could be considered for a larger production deployment.

These include:

- Restricting PostgreSQL exclusively to private network access.
- Implementing private endpoints for Azure Key Vault and additional storage services.
- Extending Azure Policy enforcement to all mandatory resource tags.
- Adding dedicated notification action groups to custom monitoring alerts.
- Replacing deprecated response-time metrics with supported alternatives where appropriate.
- Performing comprehensive distributed tracing and diagnostic log validation.
- Introducing automated availability testing and formal service-level objectives.
- Incorporating remaining CLI-configured and portal-configured resources into Terraform.
- Extending security and performance testing under realistic production workloads.

These improvements were not prioritized because of the academic project scope, deployment deadline and Azure student subscription constraints.

The current implementation establishes a secure and observable cloud-native foundation that can be extended as application usage and operational requirements increase.

---

## 8. Cost Analysis

### 8.1 Cost Management Objectives

The EnergyCloud infrastructure was designed to balance application performance, security, availability and operational expenditure.

As the project operates under an Azure student subscription, financial constraints were considered throughout the architecture design and implementation.

The main cost management objectives are to:

- Minimize unnecessary infrastructure expenditure.
- Reuse existing resources where technically appropriate.
- Select service tiers suitable for the expected workload.
- Control storage and monitoring consumption.
- Avoid overprovisioning compute resources.
- Monitor expenditure through Azure Cost Management.

The selected architecture prioritizes managed Azure services with relatively low operational complexity and affordable entry-level pricing.

### 8.2 Monthly Cost Estimation

The following estimation represents the approximate monthly cost of operating the EnergyCloud infrastructure continuously.

The estimation assumes:

- Deployment primarily in the Austria East Azure region.
- Approximately 730 operating hours per month.
- One shared B1 App Service plan.
- A Burstable PostgreSQL instance with 32 GB of provisioned storage.
- Low application traffic consistent with an academic prototype.
- Limited report generation and storage consumption.
- Three simulated buildings generating measurements every five minutes.
- No additional high-availability replicas or premium infrastructure.

All amounts are expressed in US dollars, before applying student credits, discounts or taxes.

| Azure service                          | Configuration                    | Estimated monthly cost |
| -------------------------------------- | -------------------------------- | ---------------------: |
| Azure App Service Plan                 | Linux B1, one instance           |                 $13–18 |
| Frontend App Service                   | Shared B1 plan                   |  $0 additional compute |
| Backend App Service                    | Shared B1 plan                   |  $0 additional compute |
| Azure Functions                        | Shared B1 plan                   |  $0 additional compute |
| Azure Database for PostgreSQL          | Burstable Standard_B1ms          |                 $15–22 |
| PostgreSQL storage                     | 32 GB                            |                   $4–6 |
| Azure Container Registry               | Basic                            |                   $5–6 |
| Reports Blob Storage                   | Standard LRS                     |             $0.10–0.50 |
| Function runtime storage               | Standard LRS                     |             $0.10–0.50 |
| Terraform state storage                | Low storage consumption          |             $0.10–0.50 |
| Azure Key Vault                        | Standard, low transaction volume |             $0.10–0.50 |
| Virtual Network and NSGs               | Standard configuration           |                     $0 |
| PostgreSQL private endpoint            | One private endpoint             |                   $7–9 |
| Private DNS zone                       | One zone, low query volume       |                $0.50–1 |
| Log Analytics and Application Insights | Limited telemetry ingestion      |                   $0–8 |
| Azure Monitor alerts                   | Low number of monitored metrics  |                $0.20–1 |
| Managed identities                     | User-assigned identities         |                     $0 |
| Azure Policy                           | Standard resource governance     |                     $0 |
| Azure Cost Management budget           | Budget monitoring                |                     $0 |
| Network data transfer                  | Low traffic assumption           |                   $0–2 |
| **Total estimated monthly cost**       |                                  |             **$45–75** |

The values are indicative planning estimates based on the deployed service tiers and assumed consumption. They are not an exported Azure Pricing Calculator quotation or actual billing measurements.

The final cost depends on regional pricing, subscription conditions, resource utilization, storage transactions, telemetry ingestion and network traffic.

Microsoft Azure Pricing Calculator: https://azure.microsoft.com/en-us/pricing/calculator/

### 8.3 Distribution of Infrastructure Costs

The primary cost contributors are compute, database hosting and private network connectivity.

The following table presents an illustrative monthly operating scenario of approximately $60.

| Cost category                  | Estimated monthly cost | Proportion |
| ------------------------------ | ---------------------: | ---------: |
| Application compute            |                 $15.00 |      25.0% |
| PostgreSQL compute and storage |                 $24.00 |      40.0% |
| Container Registry             |                  $5.50 |       9.2% |
| Private networking and DNS     |                  $9.00 |      15.0% |
| Monitoring and alerting        |                  $4.00 |       6.7% |
| Storage and Key Vault          |                  $1.50 |       2.5% |
| Network data transfer          |                  $1.00 |       1.6% |
| **Total**                      |             **$60.00** |   **100%** |

Compute and database services account for approximately 65% of the estimated monthly infrastructure cost.

Consequently, optimizing compute capacity and database utilization provides the greatest opportunity for reducing expenditure.

![Illustrative monthly cost distribution](energycloud_cost_distribution.png)

### 8.4 Compute Cost Optimization

One of the most significant cost optimization decisions was the reuse of a single Azure App Service plan.

The frontend, backend and Azure Functions application share the existing Linux B1 plan, `plan-energy-monitoring`.

This approach avoids provisioning three independent compute plans.

Using an illustrative monthly B1 plan cost of $15, the following comparison demonstrates the potential savings.

| Deployment model           | Estimated monthly compute cost |
| -------------------------- | -----------------------------: |
| Three independent B1 plans |                            $45 |
| One shared B1 plan         |                            $15 |
| Potential monthly savings  |                            $30 |
| Potential cost reduction   |                          66.7% |

The shared compute model is appropriate for the current workload because the frontend, backend and scheduled ingestion service have relatively modest resource requirements.

However, sharing compute resources introduces potential resource contention between application components. Independent scaling or dedicated compute plans could become necessary if application traffic increases significantly.

The Azure Functions application runs within the existing dedicated App Service plan. Its executions therefore do not require a separate consumption-based compute plan, although runtime storage and monitoring may generate additional charges.

### 8.5 Database Cost Optimization

Azure Database for PostgreSQL Flexible Server uses the following configuration.

| Property             | Configuration |
| -------------------- | ------------- |
| Compute tier         | Burstable     |
| SKU                  | Standard_B1ms |
| Provisioned storage  | 32 GB         |
| Backup retention     | 7 days        |
| High availability    | Disabled      |
| Geo-redundant backup | Disabled      |

The Burstable tier was selected because the application processes a relatively small volume of sensor data and does not require continuously intensive database computation.

With three buildings generating one measurement every five minutes, the expected ingestion volume is:

| Period          | Expected readings |
| --------------- | ----------------: |
| Every 5 minutes |                 3 |
| Every hour      |                36 |
| Every day       |               864 |
| Every 30 days   |            25,920 |
| Every year      |           315,360 |

This workload is appropriate for an entry-level relational database configuration.

The absence of high-availability replicas and geo-redundant backups reduces infrastructure expenditure but also limits resilience against infrastructure failures and regional outages.

These trade-offs are acceptable for the academic prototype but would require reconsideration for a critical municipal production system.

### 8.6 Storage Cost Optimization

The reports storage account and Azure Functions runtime storage account use Standard Locally Redundant Storage (LRS).

LRS was selected because it provides a cost-effective redundancy mechanism without the additional expenditure associated with zone-redundant or geo-redundant storage.

The reports storage account also implements an automated lifecycle management policy.

| Report age since last modification | Lifecycle action              |
| ---------------------------------- | ----------------------------- |
| Up to 30 days                      | Remain in the Hot access tier |
| More than 30 days                  | Move to the Cool access tier  |
| More than 365 days                 | Automatically delete          |

The lifecycle policy applies to block blobs under the `reports/` prefix.

Frequently accessed reports remain in the Hot tier, while older reports are moved to a lower-cost storage tier.

Automatic deletion prevents indefinite accumulation of obsolete reports.

The selected retention period is appropriate for the academic prototype. A real municipal deployment would require validation against business, legal and data retention requirements.

### 8.7 Monitoring Cost Optimization

Monitoring services can generate variable costs depending on telemetry volume, log ingestion, retention and alert evaluation.

EnergyCloud implements several mechanisms to limit these costs.

| Cost-control mechanism                   | Configuration |
| ---------------------------------------- | ------------- |
| Log Analytics daily ingestion cap        | 0.1 GB        |
| Workspace default retention              | 30 days       |
| OpenTelemetry sampling ratio             | 10%           |
| Application Insights Live Metrics        | Disabled      |
| Custom metric alert evaluation frequency | 5 minutes     |
| Monthly Azure budget                     | $20           |

The daily ingestion cap corresponds to a nominal maximum of approximately 3 GB of eligible log ingestion over a 30-day period.

The actual billed volume depends on the applicable Azure pricing model, telemetry categories, free allowances and daily-cap behavior.

The OpenTelemetry sampling configuration reduces the volume of sampled application traces while retaining visibility into application behavior.

These mechanisms balance operational observability with the financial constraints of the student subscription.

### 8.8 Budget Management and Financial Governance

A monthly Azure Cost Management budget was configured to monitor expenditure.

| Property      | Configuration                                   |
| ------------- | ----------------------------------------------- |
| Budget name   | budget-energycloud-monthly                      |
| Budget amount | $20 USD                                         |
| Reset period  | Monthly                                         |
| Purpose       | Expenditure monitoring and financial governance |

The budget provides a financial monitoring mechanism and helps identify expenditure exceeding the project's intended spending target.

Resource tags also support financial governance by associating infrastructure resources with the project, deployment environment and responsible team.

The following tags were applied:

- `environment = prod`
- `project = energycloud`
- `owner = energycloud-team11`

The final production resource audit confirmed that all 26 inspected resources contained the required tags.

It is important to distinguish between the configured budget and the estimated monthly operating cost.

The $20 budget represents a spending target rather than a guarantee that the complete infrastructure can operate continuously within this amount.

The estimated monthly operating cost of approximately $45–75 includes the reused App Service plan and PostgreSQL server. These resources remain part of the platform's total operating cost even though they were not newly provisioned during the cloud-native upgrade.

Azure student credits can offset eligible expenditure but do not eliminate the underlying infrastructure cost.

Furthermore, Azure budgets do not automatically stop resources or prevent expenditure beyond the configured threshold.

![Monthly cost budget](budget.png)

### 8.9 Resource Lifecycle and Cost Control

The infrastructure lifecycle is managed primarily through Terraform, allowing resources to be provisioned, updated and removed in a controlled and reproducible manner.

After project evaluation, unnecessary resources can be decommissioned to avoid continued consumption of student credits.

Potential cost reduction actions include:

- Stopping PostgreSQL temporarily when database access is not required.
- Removing unused container images.
- Reducing unnecessary telemetry generation.
- Deleting obsolete storage resources.
- Removing dedicated private endpoints when no longer required.
- Decommissioning project infrastructure through Terraform.

Stopping individual App Service applications does not eliminate the cost of the underlying dedicated App Service plan.

Similarly, stopping PostgreSQL does not necessarily eliminate storage-related charges.

Because the App Service plan and PostgreSQL server were reused from the original deployment, they require separate lifecycle management and are not automatically destroyed with the newly provisioned Terraform infrastructure.

Before decommissioning resources, important application data, reports and infrastructure documentation should be preserved.

### 8.10 Cost Analysis Conclusion

The EnergyCloud architecture demonstrates a cost-conscious approach to cloud-native application deployment.

The use of shared compute resources, Burstable database hosting, Basic Container Registry, locally redundant storage, automated storage lifecycle management and controlled telemetry ingestion reduces unnecessary infrastructure expenditure.

Under the stated assumptions, the estimated monthly operating cost is approximately $45–75, with a representative planning scenario of $60 per month before student credits.

The configured $20 monthly budget provides an additional financial monitoring mechanism but is not a hard spending limit.

The architecture provides an appropriate balance between functionality, security, observability and affordability for an academic cloud computing project.

Future cost optimization should be guided by actual consumption data, application usage patterns and operational requirements rather than infrastructure capacity alone.

---

## 9. Limitations and Lessons Learned

### 9.1 Introduction

The EnergyCloud project successfully demonstrates the transformation of a conventional energy monitoring application into a cloud-native platform using Microsoft Azure.

The implementation integrates containerized applications, managed cloud services, Infrastructure as Code, automated CI/CD, identity-based security, centralized monitoring and resource governance.

However, several architectural decisions were influenced by the academic scope of the project, implementation deadlines, Azure student subscription constraints and the expected application workload.

This section discusses the limitations of the current implementation, the technical challenges encountered, the lessons learned and potential future improvements.

### 9.2 Architectural and Technical Limitations

#### 9.2.1 Shared Compute Resources

The frontend, backend and Azure Functions application share a single Linux B1 App Service plan.

Although this architecture significantly reduces infrastructure costs, it introduces potential resource contention between application components.

An increase in backend processing, frontend traffic or scheduled function activity could affect the performance of other applications hosted on the same plan.

Furthermore, the current configuration uses a single compute instance and does not provide automatic horizontal scaling.

For a larger production deployment, independent compute plans or alternative hosting models could provide greater scalability and workload isolation.

#### 9.2.2 Database Availability and Resilience

The PostgreSQL Flexible Server uses a Burstable Standard_B1ms configuration with 32 GB of provisioned storage.

The database configuration does not include high availability or geo-redundant backups.

Although this configuration is appropriate for the current workload, it introduces limitations regarding fault tolerance, disaster recovery and service continuity.

The seven-day backup retention period provides basic recovery capabilities but may not satisfy the requirements of a critical municipal information system.

#### 9.2.3 Network Isolation

The backend benefits from virtual network integration, a PostgreSQL private endpoint and private DNS configuration.

However, the PostgreSQL server retains public network access with IP-based firewall restrictions.

Azure Key Vault, Azure Container Registry and the storage services also retain public network endpoints, protected through authentication and authorization mechanisms.

Consequently, the current architecture does not provide complete private network isolation.

Additional private endpoints and stricter network access policies could improve security but would increase infrastructure complexity and operational expenditure.

#### 9.2.4 Infrastructure Reproducibility

Most EnergyCloud infrastructure resources are provisioned and managed through Terraform.

However, the PostgreSQL server and App Service plan were reused from the original application deployment rather than recreated through the new Terraform configuration.

The GitHub deployment identity, federated credential and certain monitoring and cost management configurations were also established outside Terraform.

These decisions reduced migration risks and accelerated implementation but introduced external dependencies into the deployment process.

A complete deployment from an empty Azure subscription therefore requires additional bootstrap and configuration steps.

Future improvements should incorporate these remaining dependencies into a fully reproducible Infrastructure as Code workflow.

#### 9.2.5 Monitoring and Alerting

The project implements Azure Monitor, Log Analytics, Application Insights, diagnostic settings and three operational monitoring alert rules.

Platform metrics were successfully observed, providing visibility into backend request volume, server errors, response time and CPU consumption.

However, several monitoring capabilities remain limited:

- Comprehensive distributed tracing has not been fully validated.
- Delivery of every configured diagnostic log category has not been independently confirmed.
- Custom metric alerts do not have dedicated notification action groups.
- Formal service-level objectives and automated availability testing have not been established.
- The response-time metric used in the current monitoring configuration is marked as deprecated by Azure.

These limitations do not prevent basic operational monitoring but reduce the depth of observability available for a larger production environment.

#### 9.2.6 Application Scope and Data Simulation

EnergyCloud currently uses simulated sensor measurements generated automatically by Azure Functions.

The application demonstrates the complete data ingestion, storage, processing, anomaly detection and visualization workflow without requiring physical IoT devices.

However, simulated measurements do not fully represent the variability and operational challenges associated with real-world sensor networks.

The current anomaly detection mechanism is based on predefined building-specific energy consumption thresholds.

Although this approach is simple, interpretable and appropriate for the prototype, it does not account for more complex factors such as weather conditions, occupancy patterns, seasonal variations or historical consumption behavior.

#### 9.2.7 Application Security and Testing

The platform implements HTTPS enforcement, managed identities, scoped RBAC, secure secret management and API key authentication for sensor ingestion.

However, the current application does not implement a comprehensive end-user authentication and authorization system.

A real municipal deployment would require additional controls, including user authentication, role-based application permissions and restrictions on access to sensitive building information.

Automated tests and post-deployment checks were implemented successfully, but comprehensive load testing, penetration testing and disaster recovery exercises were outside the project scope.

### 9.3 Technical Challenges and Solutions

Several technical challenges were encountered during the development, deployment and cloud-native transformation of EnergyCloud.

| Technical challenge                                      | Solution implemented                                                                      | Lesson learned                                                                                          |
| -------------------------------------------------------- | ----------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| Frontend unable to communicate with the deployed backend | Corrected the production API URL configuration                                            | Frontend build-time configuration must match the target deployment environment.                         |
| Cross-origin requests rejected by the backend            | Configured the `FRONTEND_ORIGINS` environment variable correctly                          | Declaring an environment variable is insufficient if its value is missing or incorrect.                 |
| Secure database connectivity                             | Implemented virtual network integration, a PostgreSQL private endpoint and private DNS    | Cloud networking requires coordination between routing, DNS, authentication and firewall configuration. |
| Secure container image retrieval                         | Configured managed identities and scoped AcrPull permissions                              | Identity-based authentication reduces dependence on stored registry credentials.                        |
| Sensitive application configuration                      | Integrated Azure Key Vault references with managed identities                             | Secrets should be managed independently of application code and container images.                       |
| Automated sensor ingestion deployment                    | Configured Azure Functions, dedicated runtime storage and authenticated API communication | Scheduled workloads require reliable runtime configuration and secure communication.                    |
| Terraform configuration drift                            | Reconciled deployment-generated settings and configured appropriate lifecycle behavior    | Infrastructure ownership must be clearly separated between Terraform and deployment pipelines.          |
| Microsoft Entra application registration restrictions    | Used a user-assigned managed identity with federated authentication                       | Cloud architectures must account for subscription permissions and organizational restrictions.          |
| GitHub Actions OIDC authentication failure               | Updated the federated credential subject to match the actual GitHub-issued token          | Federated authentication requires exact matching of issuer, audience and subject claims.                |
| Incomplete resource tagging                              | Audited and corrected missing resource tags                                               | Governance controls require continuous verification rather than initial configuration alone.            |
| Monitoring expenditure                                   | Configured ingestion limits, telemetry sampling and retention settings                    | Observability must be designed with financial constraints in mind.                                      |

The successful resolution of these challenges contributed to the reliability, security and maintainability of the final deployment.

### 9.4 Lessons Learned

#### 9.4.1 Infrastructure as Code Improves Reproducibility

Terraform significantly improved infrastructure organization, deployment consistency and traceability.

Separating infrastructure configuration into files dedicated to networking, security, compute, storage, monitoring and governance made the architecture easier to understand and maintain.

Remote state management also provided a centralized representation of the deployed infrastructure and supported state locking during infrastructure operations.

The project demonstrated that Infrastructure as Code is not limited to resource creation. It also supports infrastructure documentation, change management, configuration validation and controlled resource lifecycle management.

#### 9.4.2 Security Should Be Integrated from the Beginning

The project demonstrated the importance of incorporating security considerations throughout the infrastructure design process.

Managed identities, scoped RBAC permissions, Key Vault references and private network connectivity reduced reliance on manually managed credentials.

The separation of application identities also demonstrated how the principle of least privilege can be applied to individual cloud components.

Security is therefore not a separate implementation phase but a fundamental aspect of cloud architecture.

#### 9.4.3 Automation Improves Deployment Reliability

GitHub Actions enabled automated infrastructure validation, application testing, container image creation and application deployment.

The production CI/CD pipeline executed successfully, including automated post-deployment verification.

Container images tagged with Git commit identifiers improved deployment traceability by establishing a direct relationship between source code and deployed application versions.

The project also demonstrated the importance of clearly defining the responsibilities of Terraform and CI/CD pipelines to avoid configuration conflicts.

#### 9.4.4 Cloud Networking Requires Careful Configuration

The implementation of virtual networks, subnets, network security groups, private endpoints and private DNS demonstrated that cloud connectivity depends on multiple interacting components.

A resource may be correctly provisioned but remain inaccessible because of incorrect DNS resolution, routing, firewall rules or application configuration.

Effective troubleshooting therefore requires understanding the complete communication path rather than examining individual resources independently.

#### 9.4.5 Monitoring Is Essential for Operational Reliability

Deploying an application successfully does not guarantee that it will continue operating correctly.

Azure Monitor and Application Insights provide mechanisms for identifying application failures, performance degradation and unexpected operational behavior.

The project demonstrated the distinction between configuring monitoring services and validating that useful telemetry is actually collected.

Operational monitoring should be considered an essential component of application deployment rather than an optional enhancement.

#### 9.4.6 Cost Management Influences Architecture

The financial limitations of the Azure student subscription influenced several architectural decisions.

Shared compute resources, entry-level service tiers, locally redundant storage, lifecycle management policies and telemetry sampling helped reduce unnecessary expenditure.

The project demonstrated that selecting the most powerful or feature-rich cloud service is not always the most appropriate architectural decision.

Cloud architecture requires balancing functionality, performance, security, availability and cost according to actual business requirements.

#### 9.4.7 Collaboration and Documentation Improve Maintainability

The separation of application and infrastructure repositories established clear responsibilities between software development and infrastructure management.

Feature branches, pull requests, peer reviews and automated validation supported collaborative development and controlled integration of changes.

Technical documentation also improved project maintainability by recording deployment procedures, architectural decisions, monitoring configurations and operational limitations.

These practices are essential for ensuring that cloud infrastructure can be understood, maintained and extended by other team members.

### 9.5 Future Improvements

The current EnergyCloud implementation provides a functional foundation that could be extended into a more advanced production platform.

The following improvements are proposed for future development.

| Improvement                                      | Expected benefit                                        | Priority  |
| ------------------------------------------------ | ------------------------------------------------------- | --------- |
| Complete Terraform coverage                      | Fully reproducible infrastructure deployment            | High      |
| End-user authentication and authorization        | Protection of application data and functionality        | High      |
| Exclusive private database connectivity          | Reduced public network exposure                         | High      |
| Monitoring notification action groups            | Faster operational incident response                    | High      |
| Automated availability testing                   | Improved service reliability monitoring                 | High      |
| Integration with physical IoT sensors            | Real-world energy consumption monitoring                | High      |
| Advanced anomaly detection                       | Improved identification of unusual consumption patterns | Medium    |
| Independent compute scaling                      | Better workload isolation and performance               | Medium    |
| PostgreSQL high availability                     | Improved fault tolerance                                | Medium    |
| Comprehensive distributed tracing                | Improved application troubleshooting                    | Medium    |
| Separate development and production environments | Safer application testing and deployment                | Medium    |
| Automated infrastructure deployment              | Further reduction of manual infrastructure operations   | Medium    |
| Geo-redundant storage and disaster recovery      | Improved resilience against regional failures           | Long-term |

Future architectural improvements should be prioritized according to operational requirements, security risks, expected workload and available financial resources.

### 9.6 Overall Project Assessment

The EnergyCloud project achieved its principal objective of transforming an existing energy monitoring application into a functional cloud-native platform deployed on Microsoft Azure.

The final implementation integrates:

- Containerized frontend and backend applications.
- Managed PostgreSQL database services.
- Automated sensor data generation using Azure Functions.
- Azure Blob Storage for report management.
- Virtual networking and private endpoint connectivity.
- Infrastructure provisioning through Terraform.
- Secure authentication using managed identities and Azure Key Vault.
- Automated CI/CD using GitHub Actions and OIDC federation.
- Centralized monitoring and operational alerting.
- Resource governance and financial monitoring.

The deployed application successfully supports automated energy data ingestion, historical data visualization, threshold-based anomaly detection and CSV report generation.

Infrastructure validation, application testing and automated production deployment were completed successfully.

Although several improvements remain possible, the implemented architecture satisfies the principal technical objectives of the academic project and demonstrates the practical application of cloud-native engineering principles.

### 9.7 Conclusion

EnergyCloud demonstrates how modern cloud computing technologies can support the development of scalable, maintainable and observable energy monitoring solutions.

Through the integration of managed Azure services, Infrastructure as Code, containerization, automated deployment, security controls and resource governance, the project establishes a solid foundation for future smart building and municipal energy management applications.

Beyond the technical implementation, the project provided practical experience in cloud architecture, infrastructure automation, DevOps, cloud security, operational monitoring and financial governance.

The experience gained throughout the project highlights the importance of designing cloud solutions that balance technical capabilities with operational requirements, security considerations and financial constraints.

The resulting platform provides a functional academic prototype and a foundation for future development toward a more comprehensive, secure and resilient production energy management system.

---

## 10. Annexes

### 10.1 GitHub Repositories

The EnergyCloud project is organized into two separate GitHub repositories to establish a clear separation between application development and infrastructure management.

| Repository                | Description                                                                                                    | URL                                                            |
| ------------------------- | -------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| Application repository    | Frontend, backend, Azure Functions, Dockerfiles, application tests and CI/CD workflows                         | https://github.com/Sweetieees/energy_monitoring_system         |
| Infrastructure repository | Terraform configuration, infrastructure validation workflows, architecture documentation and deployment report | https://github.com/Sweetieees/energy_monitoring_infrastructure |

Both repositories use feature branches, pull requests, peer reviews and automated validation workflows.

The main application and infrastructure pull requests were reviewed and successfully merged.

### 10.2 Application Access

The EnergyCloud platform is deployed on Microsoft Azure in the Austria East region.

| Component                  | URL                                                         |
| -------------------------- | ----------------------------------------------------------- |
| EnergyCloud frontend       | https://web-energy-6875cf3d9a.azurewebsites.net             |
| Backend REST API           | https://api-energy-6875cf3d9a.azurewebsites.net             |
| Backend health endpoint    | https://api-energy-6875cf3d9a.azurewebsites.net/api/health  |
| API documentation          | https://api-energy-6875cf3d9a.azurewebsites.net/docs        |
| Energy consumption summary | https://api-energy-6875cf3d9a.azurewebsites.net/api/summary |

The frontend provides access to energy consumption statistics, building-specific measurements, historical visualizations, anomaly alerts and CSV report generation.

The backend API provides access to application data and supports authenticated sensor data ingestion.

Azure Functions automatically generates simulated sensor measurements every five minutes.

### 10.3 Deployment Prerequisites

The following tools and permissions are required to reproduce the EnergyCloud deployment.

| Requirement                  | Purpose                                          |
| ---------------------------- | ------------------------------------------------ |
| Microsoft Azure subscription | Hosting cloud infrastructure                     |
| Azure CLI                    | Azure authentication and resource administration |
| Terraform 1.17.2             | Infrastructure provisioning                      |
| AzureRM provider 4.81.0      | Terraform integration with Azure                 |
| Git                          | Source code version control                      |
| GitHub account               | Repository access and CI/CD                      |
| Docker                       | Container image creation                         |
| Python 3.12                  | Backend and Azure Functions development          |
| Node.js 24                   | Frontend development and compilation             |
| Azure Functions Core Tools   | Function development and deployment              |
| PostgreSQL client            | Database administration and validation           |

The Azure account must have sufficient permissions to provision resources, configure managed identities and assign Azure RBAC roles.

Additional permissions may be required to configure Azure Policy, Cost Management budgets and federated identity credentials.

### 10.4 Repository Setup

Clone the application and infrastructure repositories.

```bash
git clone https://github.com/Sweetieees/energy_monitoring_system.git

git clone https://github.com/Sweetieees/energy_monitoring_infrastructure.git
```

The application repository contains the software components and application deployment workflows.

The infrastructure repository contains Terraform configuration and infrastructure-related documentation.

The repositories should be cloned into separate directories.

### 10.5 Azure Authentication

Authenticate to Azure using Azure CLI.

```powershell
az login
az account show
```

If multiple Azure subscriptions are available, select the appropriate subscription.

```powershell
az account set --subscription "<subscription-id>"
```

Verify the active subscription before provisioning resources.

```powershell
az account show --output table
```

### 10.6 Initial Infrastructure Bootstrap

Before executing the main Terraform deployment, several prerequisites must be available.

#### Terraform Remote State

The Terraform remote backend requires an Azure Storage account and Blob container dedicated to infrastructure state management.

The bootstrap configuration is maintained separately from the main infrastructure configuration.

The remote state backend supports centralized state storage and state locking through Azure Blob leases.

The bootstrap resources must remain available throughout infrastructure provisioning and destruction operations.

#### Existing Azure Resources

The current Terraform configuration reuses two resources from the original EnergyCloud deployment.

| Resource                   | Name                   | Configuration        |
| -------------------------- | ---------------------- | -------------------- |
| App Service plan           | plan-energy-monitoring | Linux B1             |
| PostgreSQL Flexible Server | energy-pg-g11          | Standard_B1ms, 32 GB |

Both resources are located in the original resource group, `rg-energy-monitoring`.

When reproducing the deployment in an empty Azure subscription, equivalent resources must first be provisioned and their identifiers supplied to Terraform.

The PostgreSQL database, `energy_monitoring`, must also be initialized with the required application schema.

These existing dependencies must be available before the main application deployment can be completed.

### 10.7 Terraform Configuration

Navigate to the infrastructure repository.

```powershell
cd energy_monitoring_infrastructure
```

Prepare the production environment configuration in:

```text
environments/prod.tfvars
```

The environment configuration must provide the values required by the Terraform variable declarations, including:

- Azure subscription and deployment configuration.
- Resource naming and location.
- Existing App Service plan information.
- Existing PostgreSQL server information.
- Application configuration.
- Required sensitive deployment inputs.

The production variable file is excluded from Git version control because it may contain sensitive configuration.

Sensitive values must not be committed to either GitHub repository.

The Terraform backend configuration must also reference the appropriate remote state storage resources.

### 10.8 Infrastructure Deployment

Initialize Terraform.

```powershell
terraform init
```

Format and validate the infrastructure configuration.

```powershell
terraform fmt -recursive
terraform validate
```

Generate an execution plan.

```powershell
terraform plan "-var-file=environments/prod.tfvars" "-out=prod.tfplan"
```

Review the proposed resource additions, modifications and deletions before applying the plan.

Deploy the infrastructure.

```powershell
terraform apply prod.tfplan
```

Display the infrastructure outputs.

```powershell
terraform output
```

The Terraform configuration provisions and configures the main EnergyCloud infrastructure components, including:

- Production resource group.
- Virtual network and subnets.
- Network security groups.
- PostgreSQL private endpoint and private DNS integration.
- Azure Container Registry.
- Managed identities and RBAC assignments.
- Azure Key Vault.
- Reports Blob Storage.
- Frontend and backend App Services.
- Azure Functions infrastructure.
- Log Analytics and Application Insights.
- Monitoring configuration.
- Azure Policy definition and assignment.

A subsequent Terraform plan can be used to verify infrastructure consistency.

```powershell
terraform plan "-var-file=environments/prod.tfvars"
```

When the infrastructure matches the Terraform configuration, the expected result is:

```text
No changes. Your infrastructure matches the configuration.
```

### 10.9 Application Container Deployment

The frontend and backend applications are packaged as Docker container images.

The application repository contains Dockerfiles defining their respective build and runtime environments.

Azure Container Registry stores the application images.

For an initial deployment, the required container images must be built and published before the App Services can start successfully.

Subsequent application deployments are automated through GitHub Actions.

The production deployment workflow performs the following operations:

1. Executes backend automated tests.
2. Compiles and validates the frontend.
3. Authenticates to Azure using OIDC federation.
4. Authenticates to Azure Container Registry.
5. Builds and publishes the backend container image.
6. Builds and publishes the frontend container image.
7. Updates the backend App Service.
8. Updates the frontend App Service.
9. Verifies backend health and database connectivity.
10. Verifies frontend availability.

Container images are tagged with Git commit identifiers to support deployment traceability.

The production CI/CD pipeline executed successfully, and the deployed container image versions were verified using Azure CLI.

### 10.10 GitHub Actions Authentication Configuration

The automated deployment workflow uses a dedicated Azure user-assigned managed identity.

The identity is configured with a federated identity credential that trusts the application repository's main branch.

The federation configuration uses:

| Property           | Value                                       |
| ------------------ | ------------------------------------------- |
| Identity provider  | GitHub Actions                              |
| Token issuer       | https://token.actions.githubusercontent.com |
| Audience           | api://AzureADTokenExchange                  |
| Trusted repository | Sweetieees/energy_monitoring_system         |
| Trusted branch     | main                                        |

The federated credential subject must match the subject claim issued by GitHub for the target repository and branch.

The deployment identity requires the following Azure RBAC permissions:

- AcrPush on Azure Container Registry.
- Website Contributor on the backend App Service.
- Website Contributor on the frontend App Service.

The GitHub repository must also contain the Azure identity and subscription configuration expected by the deployment workflow.

OIDC federation eliminates the requirement to maintain a long-lived Azure client secret in GitHub.

For a new deployment, the managed identity, federated credential, RBAC assignments and GitHub workflow configuration must be established before executing the production deployment pipeline.

### 10.11 Azure Functions Deployment

The automated sensor ingestion service is implemented in the `functions/` directory of the application repository.

The directory contains the Python function implementation, Azure Functions host configuration and Python dependency declarations.

The Function App infrastructure is provisioned through Terraform.

The function source code is deployed separately using Azure CLI.

After preparing a deployment ZIP containing the function source files and dependency declarations at its root, execute:

```powershell
$resourceGroup = "rg-energycloud-prod"
$functionName = "func-energy-6875cf3d9a"
$zipPath = "<path-to-function-deployment.zip>"

az functionapp deployment source config-zip `
  --resource-group $resourceGroup `
  --name $functionName `
  --src $zipPath `
  --build-remote true
```

Verify that the function is available.

```powershell
az functionapp function list `
  --resource-group $resourceGroup `
  --name $functionName `
  -o table
```

The expected function is:

```text
generate_sensor_data
```

The function executes automatically every five minutes and submits simulated energy measurements to the authenticated backend ingestion endpoint.

Local virtual environments and sensitive local settings must not be included in the deployment package.

### 10.12 Application and Infrastructure Validation

Following deployment, the infrastructure and application should be validated.

#### Backend Health Verification

```powershell
Invoke-RestMethod `
  -Uri "https://api-energy-6875cf3d9a.azurewebsites.net/api/health"
```

The endpoint should return a successful health response.

#### Database Connectivity Verification

```powershell
Invoke-RestMethod `
  -Uri "https://api-energy-6875cf3d9a.azurewebsites.net/api/summary"
```

The endpoint should return application statistics, including the total number of buildings, energy readings, energy consumption and anomaly alerts.

#### Frontend Availability Verification

```powershell
Invoke-WebRequest `
  -Uri "https://web-energy-6875cf3d9a.azurewebsites.net" `
  -UseBasicParsing |
  Select-Object StatusCode
```

The expected HTTP status code is 200.

#### Automated Ingestion Verification

Retrieve the application summary, wait for a scheduled function execution and retrieve the summary again.

An increase in the total number of readings demonstrates that automated sensor ingestion is operating.

#### Deployed Container Version Verification

```powershell
az webapp config show `
  --resource-group rg-energycloud-prod `
  --name api-energy-6875cf3d9a `
  --query linuxFxVersion `
  -o tsv
```

```powershell
az webapp config show `
  --resource-group rg-energycloud-prod `
  --name web-energy-6875cf3d9a `
  --query linuxFxVersion `
  -o tsv
```

The returned container image tags should correspond to the deployed Git commit.

#### Functional Validation

The following application functionalities should also be tested through the frontend.

| Functionality              | Expected result                           |
| -------------------------- | ----------------------------------------- |
| Dashboard access           | Application loads successfully            |
| Building selection         | Selected building data is displayed       |
| Historical energy readings | Measurements are retrieved and visualized |
| Automated sensor ingestion | New readings appear periodically          |
| Anomaly detection          | Threshold violations generate alerts      |
| CSV report generation      | Report is generated successfully          |
| CSV report download        | Stored report can be retrieved            |
| Unauthorized ingestion     | Request is rejected                       |

### 10.13 Monitoring and Operational Administration

Operational monitoring is performed using Azure Monitor, Log Analytics and Application Insights.

The primary monitoring resources are:

| Resource                | Name                                      |
| ----------------------- | ----------------------------------------- |
| Log Analytics workspace | law-energycloud-prod                      |
| Application Insights    | appi-energycloud-prod                     |
| HTTP error alert        | alert-energycloud-backend-errors          |
| Backend latency alert   | alert-energycloud-backend-latency         |
| Smart detection alert   | Failure Anomalies - appi-energycloud-prod |
| Monthly budget          | budget-energycloud-monthly                |

Azure Monitor provides visibility into backend requests, server errors, response time and CPU consumption.

Log Analytics provides centralized diagnostic log analysis using Kusto Query Language.

Azure Cost Management supports expenditure monitoring through the configured monthly budget.

### 10.14 Infrastructure Destruction

Terraform provides a controlled mechanism for removing infrastructure resources when the deployment is no longer required.

Before destroying infrastructure:

- Preserve important database records and generated reports.
- Confirm that project evaluation has been completed.
- Verify that the correct Azure subscription and Terraform environment are selected.
- Review resources that are managed outside Terraform.
- Ensure that the remote state backend remains accessible.

Generate a destruction plan.

```powershell
terraform plan -destroy "-var-file=environments/prod.tfvars" "-out=destroy.tfplan"
```

Review all proposed resource deletions carefully.

If the destruction plan is correct, execute:

```powershell
terraform apply destroy.tfplan
```

This operation removes resources managed by the corresponding Terraform state. Deleting a Terraform-managed resource group may also delete resources inside it that are not individually tracked in state; review all contained resources before proceeding.

The reused PostgreSQL server and App Service plan are not automatically destroyed by the main Terraform configuration.

Resources configured outside Terraform, including certain monitoring resources, deployment identities and budget configurations, must also be reviewed separately.

The Terraform remote state storage must only be removed after the destruction process has been completed and any required state information has been preserved.

Stopping individual App Service applications does not eliminate the cost of the underlying dedicated App Service plan.

A final Azure resource and cost review should therefore be performed after decommissioning.

### 10.15 Supporting Technical Documentation

Additional documentation is organized across the application and infrastructure repositories.

| Documentation           | Repository     | Purpose                                            |
| ----------------------- | -------------- | -------------------------------------------------- |
| README.md               | Application    | Application overview, development and deployment   |
| docs/USER_GUIDE.md      | Application    | Dashboard usage and application functionalities    |
| README.md               | Infrastructure | Terraform architecture and deployment instructions |
| docs/ARCHITECTURE.md    | Infrastructure | Azure architecture and infrastructure components   |
| docs/MONITORING.md      | Infrastructure | Monitoring, diagnostics and cost management        |
| Project delivery report | Infrastructure | Complete technical and architectural assessment    |

This documentation supports project reproducibility, maintainability and knowledge transfer between team members.

### 10.16 Technical References

The following official documentation resources supported the design and implementation of EnergyCloud.

- Microsoft Azure Documentation: https://learn.microsoft.com/en-us/azure/
- Azure App Service: https://learn.microsoft.com/en-us/azure/app-service/
- Azure Functions: https://learn.microsoft.com/en-us/azure/azure-functions/
- Azure Database for PostgreSQL: https://learn.microsoft.com/en-us/azure/postgresql/
- Azure Blob Storage: https://learn.microsoft.com/en-us/azure/storage/blobs/
- Azure Container Registry: https://learn.microsoft.com/en-us/azure/container-registry/
- Azure Key Vault: https://learn.microsoft.com/en-us/azure/key-vault/
- Azure Managed Identities: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/
- Azure Monitor: https://learn.microsoft.com/en-us/azure/azure-monitor/
- Azure Policy: https://learn.microsoft.com/en-us/azure/governance/policy/
- Azure Cost Management: https://learn.microsoft.com/en-us/azure/cost-management-billing/
- Azure Pricing Calculator: https://azure.microsoft.com/en-us/pricing/calculator/
- Terraform Documentation: https://developer.hashicorp.com/terraform/docs
- AzureRM Terraform Provider: https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs
- GitHub Actions Documentation: https://docs.github.com/en/actions
- Docker Documentation: https://docs.docker.com/
- FastAPI Documentation: https://fastapi.tiangolo.com/
- The Twelve-Factor App: https://12factor.net/

### 10.17 Reproducibility Statement

The EnergyCloud deployment demonstrates a combination of Infrastructure as Code, automated application deployment and documented operational procedures.

The principal infrastructure configuration is maintained through Terraform, while GitHub Actions automates application validation and production container deployment.

The current implementation retains certain dependencies on existing Azure resources and supplementary configuration steps performed outside Terraform.

These dependencies have been documented to ensure transparency regarding the reproducibility and operational limitations of the project.

The combination of source code, infrastructure configuration, deployment workflows and technical documentation provides a foundation for reproducing, maintaining and extending the EnergyCloud platform.

---
