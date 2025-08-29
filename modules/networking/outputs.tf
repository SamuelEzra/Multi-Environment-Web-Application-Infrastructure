output "vnet_id" {
  value = azurerm_virtual_network.main.id
}

output "subnet_ids" {
  value = {
    web = azurerm_subnet.web.id
  }
}

output "web_nsg_id" {
  value = azurerm_network_security_group.web.id
}

output "lb_public_ip_id" {
  value = azurerm_public_ip.load_balancer.id
}

output "lb_public_ip_address" {
  value = azurerm_public_ip.load_balancer.ip_address
}