# EnergyCloud — Monitoring and Cost Management

JUNIA ISEN Lille | Cloud Computing Project | Team 11 | December 2026

## 1. Objectives

EnergyCloud uses Azure Monitor to observe application availability, errors, scheduled ingestion and infrastructure activity while controlling expenditure within an Azure for Students subscription. Monitoring is intended to support troubleshooting and operational visibility, not to guarantee a production SLA.

## 2. Monitoring architecture

```mermaid
flowchart LR
    B[FastAPI backend] -->|OpenTelemetry| AI[Application Insights]
    F[Azure Functions] --> AI
    AI --> LAW[Log Analytics workspace]
    R[Azure resource diagnostic settings] --> LAW
    LAW --> Q[KQL queries and dashboards]
    B --> M[Azure Monitor metrics]
    M --> A[Backend error alert]
    AI --> S[Smart detection]
    C[Azure Cost Management] --> BU[Monthly budget]
```

## 3. Deployed monitoring resources

| Component | Configuration |
|---|---|
| Log Analytics workspace | `law-energycloud-prod` |
| Application Insights | `appi-energycloud-prod` |
| Resource group | `rg-energycloud-prod` |
| Workspace retention | 30 days |
| Configured daily ingestion cap | 0.1 GB/day |
| Backend trace sampling | 10% |
| Backend live metrics | Disabled |
| Backend health endpoint | `/api/health` |
| Frontend health endpoint | `/` |

The FastAPI application uses Azure Monitor OpenTelemetry instrumentation when the Application Insights connection string is configured. Sampling reduces telemetry volume; sampled traces must not be interpreted as a complete record of requests. The daily cap is a cost control, not a guaranteed spending ceiling, and may interrupt log collection.

## 4. Diagnostic settings

Diagnostic settings are configured for the frontend, backend, Function App, PostgreSQL and Key Vault. Their purpose is to centralize relevant platform, HTTP, console, function execution, database and audit logs. Configuration does not prove that every category is currently delivering records. Advanced Application Insights telemetry delivery, distributed tracing and Key Vault audit delivery remain to be confirmed.

To inspect settings in Azure Portal, open the relevant resource, select Monitoring > Diagnostic settings and check the destination workspace and enabled categories. In Log Analytics, verify actual records and timestamps before relying on a category for alerting.

## 5. KQL query examples

Open `law-energycloud-prod` in Azure Portal, select Logs and choose an appropriate time range. The following are diagnostic examples, not claims of successful query execution. Table availability depends on diagnostic destination mode and actual ingestion.

### 5.1 Discover populated tables

```kusto
search *
| where TimeGenerated > ago(24h)
| summarize Records=count() by $table
| order by Records desc
```

### 5.2 Backend HTTP errors (resource-specific App Service logs)

```kusto
AppServiceHTTPLogs
| where TimeGenerated > ago(24h)
| where _ResourceId contains "api-energy-6875cf3d9a"
| where ScStatus >= 500
| summarize Errors=count() by bin(TimeGenerated, 15m), ScStatus
| order by TimeGenerated desc
```

### 5.3 Request performance (workspace-based Application Insights)

```kusto
AppRequests
| where TimeGenerated > ago(24h)
| summarize Requests=sum(ItemCount),
    FailedRequests=sumif(ItemCount, Success == false),
    P95DurationMs=percentile(DurationMs, 95)
    by bin(TimeGenerated, 15m), AppRoleName
| order by TimeGenerated desc
```

### 5.4 Application exceptions

```kusto
AppExceptions
| where TimeGenerated > ago(24h)
| summarize Occurrences=sum(ItemCount) by ExceptionType, AppRoleName
| order by Occurrences desc
```

### 5.5 Function execution logs

```kusto
FunctionAppLogs
| where TimeGenerated > ago(24h)
| where _ResourceId contains "func-energy-6875cf3d9a"
| project TimeGenerated, Level, Message
| order by TimeGenerated desc
| take 100
```

### 5.6 Legacy diagnostic table fallback

```kusto
AzureDiagnostics
| where TimeGenerated > ago(24h)
| summarize Records=count() by ResourceProvider, Category
| order by Records desc
```

### 5.7 Daily billable ingestion

```kusto
Usage
| where TimeGenerated > ago(7d)
| where IsBillable == true
| summarize IngestedMB=sum(Quantity) by bin(TimeGenerated, 1d), DataType
| order by TimeGenerated desc
```

If a table is missing, use the discovery query and inspect the workspace schema rather than assuming a service failure. Adjust columns and filters to match available records. In the Application Insights resource context, table names may differ (for example, requests rather than AppRequests).

## 6. Alerts and health monitoring

| Control | Status | Purpose |
|---|---|---|
| `alert-energycloud-backend-errors` | Configured | Backend error monitoring |
| Application Insights smart detection — failure anomalies | Configured | Detect unusual application failure patterns |
| `budget-energycloud-monthly` | Configured | Monthly spending oversight |
| Frontend and backend health checks | Configured | App Service instance health |
| Dedicated availability alert | Not confirmed | Detect public endpoint outages |
| Dedicated latency alert | Not confirmed | Detect slow API responses |
| Alert notification delivery test | Not confirmed | Verify notification recipients and action groups |

The backend metric alert and monthly budget are configured outside the current Terraform coverage. Exact alert thresholds, evaluation windows, action groups and budget notification thresholds must be checked in Azure Portal before documenting them as verified. Health checks are not separate Azure Monitor alert rules, and a cost budget is distinct from an application metric alert. The assignment's three-alert requirement should be checked against the actual alert rule inventory; do not assume these controls automatically satisfy it.

## 7. Operational dashboard

Recommended Azure Monitor workbook or dashboard panels:

| Panel | Source |
|---|---|
| Backend availability | Health endpoint / availability test |
| HTTP request volume and errors | App Service metrics or AppRequests |
| API latency | AppRequests or App Service response-time metric |
| Function execution and failures | Function metrics and logs |
| CPU and memory | Shared App Service Plan metrics |
| Log ingestion | Log Analytics Usage |
| Monthly cost | Azure Cost Management |

A dedicated monitoring dashboard and its screenshot are not confirmed in the available validation evidence. The application energy dashboard is separate from the operational monitoring dashboard. Add a screenshot after creating or verifying the latter.

## 8. Retention and cost controls

| Control | Deployed configuration / rationale |
|---|---|
| Log retention | 30 days; limits long-term log storage |
| Log ingestion cap | 0.1 GB/day; limits telemetry ingestion |
| Trace sampling | 10%; reduces telemetry volume |
| Live metrics | Disabled |
| Compute | Shared Linux Basic B1 plan, one instance |
| Database | Burstable Standard_B1ms, 32 GB; seven-day backups |
| Registry | Basic SKU |
| Storage | Standard_LRS, Hot default tier |
| CSV lifecycle | Cool after >30 days since modification; deletion after >365 days |
| Budget | USD 20 monthly, billing-account scope |

The budget is a spending monitoring mechanism, not a hard cap or an estimate of actual monthly expenditure. The observed evaluated spend of zero does not establish that the infrastructure is free. Actual costs depend on regional prices, usage, student credits and billing delays. Stopping individual App Service apps does not eliminate charges for the provisioned App Service Plan. PostgreSQL, storage, registry, private networking and monitoring may incur separate charges.

## 9. Governance

The project uses `environment=prod`, `project=energycloud` and `owner=energycloud-team11` tags on managed resources where configured. The `audit-environment-tag` Azure Policy assignment audits resources for the environment tag. Audit mode reports noncompliance rather than blocking deployment. Some Azure-generated resources are not tagged; complete tag coverage is not claimed.

## 10. Troubleshooting workflow

1. Check frontend and backend availability; call `/api/health`.
2. Inspect App Service metrics, container logs and recent deployment history.
3. If readings stop arriving, verify the Function is enabled and inspect execution logs. Normal operation generates three readings every five minutes.
4. If ingestion returns authorization errors, check Key Vault reference resolution and the ingestion configuration without printing secret values.
5. If database or report operations fail, inspect connectivity, identity permissions and relevant diagnostic logs.
6. Review alert state, cost trends and ingestion cap usage. Record findings and verify recovery after changes.

## 11. Validation and outstanding work

Previously verified: backend health, normal and anomalous ingestion, unauthorized ingestion rejection, CSV export/download, and repeated scheduled ingestion at five-minute intervals. These are functional tests, not evidence that every monitoring signal or alert notification works.

Outstanding: confirm advanced telemetry and Key Vault audit ingestion, validate KQL queries against populated tables, verify alert thresholds and notifications, confirm at least three required alert rules, capture an operational dashboard screenshot, and calculate an estimated monthly cost using actual regional pricing. Production CD validation also remains pending confirmation.

## 12. References

- [Infrastructure repository](https://github.com/Sweetieees/energy_monitoring_infrastructure)
- [Application repository](https://github.com/Sweetieees/energy_monitoring_system)
- [Azure Portal](https://portal.azure.com)
