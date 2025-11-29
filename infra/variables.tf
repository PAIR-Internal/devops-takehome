variable "location" {
  type        = string
  description = "Default location for all resources"
  default     = "West Europe"
}

variable "app_service_sku" {
  type        = string
  description = "SKU for the app service plan"
  default     = "B1"
}

variable "db_sku_name" {
  type        = string
  description = "SKU for the database"
  default     = "B_Standard_B1ms"
}
