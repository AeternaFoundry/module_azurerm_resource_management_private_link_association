variable "resource_management_private_link_associations" {
  description = <<EOT
Map of resource_management_private_link_associations, attributes below
Required:
    - management_group_id
    - public_network_access_enabled
    - resource_management_private_link_id
Optional:
    - name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    management_group_id                 = string
    public_network_access_enabled       = bool
    resource_management_private_link_id = string
    name                                = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_management_private_link_associations : (
        v.name == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.name)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_management_private_link_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.management_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_management_private_link_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.resource_management_private_link_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

