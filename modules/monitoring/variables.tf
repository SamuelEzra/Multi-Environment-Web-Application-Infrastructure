variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vmss_id" {
  description = "Virtual Machine Scale Set ID"
  type        = string
}

variable "lb_id" {
  description = "Load Balancer ID"
  type        = string
}

variable "action_group_email" {
  description = "Email for alert notifications"
  type        = string
}

variable "lb_public_ip_id" {
  description = "Load Balancer Public IP ID"
  type        = string
}