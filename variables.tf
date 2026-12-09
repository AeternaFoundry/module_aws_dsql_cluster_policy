variable "dsql_cluster_policies" {
  description = <<EOT
Map of dsql_cluster_policies, attributes below
Required:
    - identifier
    - policy
Optional:
    - bypass_policy_lockout_safety_check
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    identifier                         = string
    policy                             = string
    bypass_policy_lockout_safety_check = optional(bool)
    region                             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

