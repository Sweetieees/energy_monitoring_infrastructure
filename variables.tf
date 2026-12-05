variable "project_name" {
  description = "Name of the cloud project"
  type        = string
  default     = "energycloud"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "austriaeast"
}

variable "owner" {
  description = "Owner of the Azure resources"
  type        = string
}

variable "resource_group_name" {
  description = "Production resource group name"
  type        = string
  default     = "rg-energycloud-prod"
}

# Network configuration

variable "vnet_address_space" {
  description = "Address space of the production VNet"
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "app_subnet_prefix" {
  description = "Address range for App Service integration"
  type        = string
  default     = "10.10.1.0/24"
}

variable "data_subnet_prefix" {
  description = "Address range for PostgreSQL"
  type        = string
  default     = "10.10.2.0/24"
}

# Database configuration

variable "postgres_admin_username" {
  description = "PostgreSQL administrator username"
  type        = string
  default     = "energyadmin"
}

variable "postgres_admin_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}

variable "postgres_sku" {
  description = "PostgreSQL compute SKU"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "postgres_storage_mb" {
  description = "PostgreSQL storage capacity in MB"
  type        = number
  default     = 32768
}

variable "database_name" {
  description = "Application database name"
  type        = string
  default     = "energy_monitoring"
}

variable "storage_replication_type" {
  description = "Blob Storage replication strategy"
  type        = string
  default     = "LRS"
}
# ==========================================
# Existing PostgreSQL configuration
# ==========================================

variable "existing_postgres_server_name" {
  description = "Name of the existing PostgreSQL server"
  type        = string
}

variable "existing_postgres_resource_group" {
  description = "Resource group of the existing PostgreSQL server"
  type        = string
}

# ==========================================
# Private Endpoint configuration
# ==========================================

variable "private_endpoint_subnet_prefix" {
  description = "Address range for private endpoints"
  type        = string
  default     = "10.10.3.0/24"
}
# ==========================================
# Compute configuration
# ==========================================

variable "existing_app_service_plan_name" {
  description = "Existing Linux App Service Plan"
  type        = string
  default     = "plan-energy-monitoring"
}

variable "existing_app_service_plan_resource_group" {
  description = "Resource group of the existing plan"
  type        = string
  default     = "rg-energy-monitoring"
}

variable "backend_image_tag" {
  description = "Backend Docker image version"
  type        = string
  default     = "v2"
}

variable "frontend_image_tag" {
  description = "Frontend Docker image version"
  type        = string
  default     = "v2"
}

variable "ingestion_api_key" {
  description = "API key for sensor data ingestion"
  type        = string
  sensitive   = true
}