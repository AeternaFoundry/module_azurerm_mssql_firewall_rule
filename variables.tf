variable "mssql_firewall_rules" {
  description = <<EOT
Map of mssql_firewall_rules, attributes below
Required:
    - end_ip_address
    - name
    - server_id
    - start_ip_address
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    end_ip_address   = string
    name             = string
    server_id        = string
    start_ip_address = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_firewall_rules : (
        (length(v.start_ip_address) > 0)
      )
    ])
    error_message = "all of: must not be empty (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_firewall_rules : (
        (length(v.end_ip_address) > 0)
      )
    ])
    error_message = "all of: must not be empty (1 further check(s) enforced by the provider, not mirrored here)"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

