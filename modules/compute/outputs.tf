output "lb_id" {
  value = azurerm_lb.main.id
}

output "lb_public_ip_id" {
  value = azurerm_lb.main.frontend_ip_configuration[0].public_ip_address_id
}

output "vmss_id" {
  value = azurerm_linux_virtual_machine_scale_set.main.id
}