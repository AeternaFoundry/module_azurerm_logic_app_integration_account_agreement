variable "logic_app_integration_account_agreements" {
  description = <<EOT
Map of logic_app_integration_account_agreements, attributes below
Required:
    - agreement_type
    - content
    - guest_partner_name
    - host_partner_name
    - integration_account_name
    - name
    - resource_group_name
    - guest_identity (block):
        - qualifier (required)
        - value (required)
    - host_identity (block):
        - qualifier (required)
        - value (required)
Optional:
    - metadata
EOT

  type = map(object({
    agreement_type           = string
    content                  = string
    guest_partner_name       = string
    host_partner_name        = string
    integration_account_name = string
    name                     = string
    resource_group_name      = string
    metadata                 = optional(map(string))
    guest_identity = object({
      qualifier = string
      value     = string
    })
    host_identity = object({
      qualifier = string
      value     = string
    })
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        (length(v.name) >= 0 && length(v.name) <= 80) && (can(regex("^[A-Za-z0-9-().]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 0 and 80 characters; contains only letters, numbers, dots, parentheses and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        can(regex("^[\\w-().]{1,80}$", v.integration_account_name))
      )
    ])
    error_message = "Integration name can contain only letters, numbers, '_','-', '(', ')' or '.'"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        contains(["AS2", "X12", "Edifact"], v.agreement_type)
      )
    ])
    error_message = "must be one of: AS2, X12, Edifact"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        can(jsondecode(v.content))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        can(regex("^[A-Za-z0-9]+$", v.guest_identity.qualifier))
      )
    ])
    error_message = "contains only letters and numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        (length(v.guest_identity.value) >= 0 && length(v.guest_identity.value) <= 128) && (can(regex("^[A-Za-z0-9-() ._]+$", v.guest_identity.value)))
      )
    ])
    error_message = "all of: must be between 0 and 128 characters; contains only letters, numbers, dots, parentheses, hyphens and underscores"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        (length(v.guest_partner_name) >= 0 && length(v.guest_partner_name) <= 80) && (can(regex("^[A-Za-z0-9-().]+$", v.guest_partner_name)))
      )
    ])
    error_message = "all of: must be between 0 and 80 characters; contains only letters, numbers, dots, parentheses and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        can(regex("^[A-Za-z0-9]+$", v.host_identity.qualifier))
      )
    ])
    error_message = "contains only letters and numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        (length(v.host_identity.value) >= 0 && length(v.host_identity.value) <= 128) && (can(regex("^[A-Za-z0-9-() ._]+$", v.host_identity.value)))
      )
    ])
    error_message = "all of: must be between 0 and 128 characters; contains only letters, numbers, dots, parentheses, hyphens and underscores"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        (length(v.host_partner_name) >= 0 && length(v.host_partner_name) <= 80) && (can(regex("^[A-Za-z0-9-().]+$", v.host_partner_name)))
      )
    ])
    error_message = "all of: must be between 0 and 80 characters; contains only letters, numbers, dots, parentheses and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_agreements : (
        v.metadata == null || (alltrue([for x in v.metadata : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
}

