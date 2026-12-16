output "mssql_firewall_rules_id" {
  description = "Map of id values across all mssql_firewall_rules, keyed the same as var.mssql_firewall_rules except keys with no id are omitted"
  value       = { for k, v in azurerm_mssql_firewall_rule.mssql_firewall_rules : k => v.id if v.id != null && length(v.id) > 0 }
}
output "mssql_firewall_rules_end_ip_address" {
  description = "Map of end_ip_address values across all mssql_firewall_rules, keyed the same as var.mssql_firewall_rules except keys with no end_ip_address are omitted"
  value       = { for k, v in azurerm_mssql_firewall_rule.mssql_firewall_rules : k => v.end_ip_address if v.end_ip_address != null && length(v.end_ip_address) > 0 }
}
output "mssql_firewall_rules_name" {
  description = "Map of name values across all mssql_firewall_rules, keyed the same as var.mssql_firewall_rules except keys with no name are omitted"
  value       = { for k, v in azurerm_mssql_firewall_rule.mssql_firewall_rules : k => v.name if v.name != null && length(v.name) > 0 }
}
output "mssql_firewall_rules_server_id" {
  description = "Map of server_id values across all mssql_firewall_rules, keyed the same as var.mssql_firewall_rules except keys with no server_id are omitted"
  value       = { for k, v in azurerm_mssql_firewall_rule.mssql_firewall_rules : k => v.server_id if v.server_id != null && length(v.server_id) > 0 }
}
output "mssql_firewall_rules_start_ip_address" {
  description = "Map of start_ip_address values across all mssql_firewall_rules, keyed the same as var.mssql_firewall_rules except keys with no start_ip_address are omitted"
  value       = { for k, v in azurerm_mssql_firewall_rule.mssql_firewall_rules : k => v.start_ip_address if v.start_ip_address != null && length(v.start_ip_address) > 0 }
}

