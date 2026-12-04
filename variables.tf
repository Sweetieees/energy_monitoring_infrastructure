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