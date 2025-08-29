resource "azurerm_monitor_action_group" "main" {
  name                = "alerts-${var.environment}"
  resource_group_name = var.resource_group_name
  short_name          = "alerts"

  email_receiver {
    name                    = "sendtoadmin"
    email_address           = var.action_group_email
    use_common_alert_schema = true
  }

  tags = {
    Environment = var.environment
  }
}

resource "azurerm_monitor_metric_alert" "high_cpu" {
  name                = "high-cpu-${var.environment}"
  resource_group_name = var.resource_group_name
  scopes              = [var.vmss_id]
  description         = "Action will be triggered when CPU usage is high"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachineScaleSets"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  tags = {
    Environment = var.environment
  }
}

resource "azurerm_monitor_metric_alert" "lb_health" {
  name                = "lb-health-${var.environment}"
  resource_group_name = var.resource_group_name
  scopes              = [var.lb_id]
  description         = "Action will be triggered when LB health probe fails"

  criteria {
    metric_namespace = "Microsoft.Network/loadBalancers"
    metric_name      = "DipAvailability"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = 90
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  tags = {
    Environment = var.environment
  }
}