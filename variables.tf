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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

