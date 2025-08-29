variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
}

variable "subnets" {
  description = "Map of subnets to create (only web needed)"
  type = map(object({
    address_prefixes = list(string)
  }))
}

variable "environment" {
  description = "Environment name (dev, prod)"
  type        = string
}