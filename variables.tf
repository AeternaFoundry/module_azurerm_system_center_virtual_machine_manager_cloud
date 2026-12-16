variable "system_center_virtual_machine_manager_clouds" {
  description = <<EOT
Map of system_center_virtual_machine_manager_clouds, attributes below
Required:
    - custom_location_id
    - location
    - name
    - resource_group_name
    - system_center_virtual_machine_manager_server_inventory_item_id
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    custom_location_id                                             = string
    location                                                       = string
    name                                                           = string
    resource_group_name                                            = string
    system_center_virtual_machine_manager_server_inventory_item_id = string
    tags                                                           = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        can(regex("^[a-zA-Z0-9]([-.a-zA-Z0-9]{0,52}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "must start and end with an alphanumeric character, may contain alphanumeric characters, dashes or periods and must be between 1 and 54 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_clouds : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

