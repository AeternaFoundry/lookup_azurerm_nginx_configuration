variable "nginx_configuration_lookup" {
  description = <<EOT
Map of nginx_configuration_lookup, attributes below
Required:
    - nginx_deployment_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    nginx_deployment_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.nginx_configuration_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.nginx_deployment_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

