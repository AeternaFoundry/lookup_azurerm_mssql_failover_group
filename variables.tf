variable "mssql_failover_group_lookup" {
  description = <<EOT
Map of mssql_failover_group_lookup, attributes below
Required:
    - name
    - server_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name      = string
    server_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

