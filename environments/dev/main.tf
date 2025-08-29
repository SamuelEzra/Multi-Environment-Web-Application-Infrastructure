terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "main" {
  name     = "rg-webapp-${var.environment}"
  location = var.location
  tags = {
    Environment = var.environment
  }
}

module "networking" {
  source = "../../modules/networking"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  environment         = var.environment
  vnet_name           = "vnet-${var.environment}"
  vnet_address_space  = ["10.0.0.0/16"]
  subnets = {
    web    = { address_prefixes = ["10.0.1.0/24"] }
    # Remove db subnet since we're using public access for database
  }
}

module "database" {
  source = "../../modules/database"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  environment         = var.environment
  db_name             = "webappdb"
  db_username         = var.db_username
  db_password         = var.db_password
}

module "compute" {
  source = "../../modules/compute"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  environment         = var.environment
  subnet_id           = module.networking.subnet_ids["web"]
  nsg_id              = module.networking.web_nsg_id
  vm_size             = "Standard_B2s"
  instance_count      = 2
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  lb_public_ip_id     = module.networking.lb_public_ip_id
}