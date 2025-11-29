terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  # Local state for now – the team has not yet set up remote state
}

provider "azurerm" {
  features {}
}

########################
# Resource groups
########################

resource "azurerm_resource_group" "dev" {
  name     = "pair-dev-rg"
  location = "West Europe"
}

resource "azurerm_resource_group" "prod" {
  name     = "pair-prod-rg"
  location = "West Europe"
}

########################
# App service plans
########################

resource "azurerm_app_service_plan" "dev_plan" {
  name                = "pair-dev-plan"
  resource_group_name = azurerm_resource_group.dev.name
  location            = azurerm_resource_group.dev.location
  kind                = "Linux"
  reserved            = true

  sku {
    tier = "Basic"
    size = "B1"
  }
}

resource "azurerm_app_service_plan" "prod_plan" {
  name                = "pair-prod-plan"
  resource_group_name = azurerm_resource_group.prod.name
  location            = azurerm_resource_group.prod.location
  kind                = "Linux"
  reserved            = true

  sku {
    tier = "Basic"
    size = "B1"
  }
}

########################
# Databases
########################

resource "azurerm_postgresql_flexible_server" "dev_db" {
  name                = "pair-dev-db"
  resource_group_name = azurerm_resource_group.dev.name
  location            = azurerm_resource_group.dev.location

  administrator_login    = "pair_admin"
  administrator_password = "PlainTextPassword123!"

  sku_name   = "B_Standard_B1ms"
  storage_mb = 32768
  version    = "13"
}

resource "azurerm_postgresql_flexible_server" "prod_db" {
  name                = "pair-prod-db"
  resource_group_name = azurerm_resource_group.prod.name
  location            = azurerm_resource_group.prod.location

  administrator_login    = "pair_admin"
  administrator_password = "PlainTextPassword123!"

  sku_name   = "B_Standard_B1ms"
  storage_mb = 32768
  version    = "13"
}

########################
# Web apps
########################

resource "azurerm_linux_web_app" "dev_app" {
  name                = "pair-dev-app"
  resource_group_name = azurerm_resource_group.dev.name
  location            = azurerm_resource_group.dev.location
  service_plan_id     = azurerm_app_service_plan.dev_plan.id

  site_config {
    linux_fx_version = "DOCKER|myregistry.azurecr.io/pair-app:latest"
  }

  app_settings = {
    "ENVIRONMENT"  = "dev"
    "DATABASE_URL" = "postgres://pair_user:PlainTextPassword123!@${azurerm_postgresql_flexible_server.dev_db.fqdn}:5432/pair"
  }
}

resource "azurerm_linux_web_app" "prod_app" {
  name                = "pair-prod-app"
  resource_group_name = azurerm_resource_group.prod.name
  location            = azurerm_resource_group.prod.location
  service_plan_id     = azurerm_app_service_plan.prod_plan.id

  site_config {
    linux_fx_version = "DOCKER|myregistry.azurecr.io/pair-app:latest"
  }

  app_settings = {
    "ENVIRONMENT"  = "prod"
    "DATABASE_URL" = "postgres://pair_user:PlainTextPassword123!@${azurerm_postgresql_flexible_server.prod_db.fqdn}:5432/pair"
  }
}
