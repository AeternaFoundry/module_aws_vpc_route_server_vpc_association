variable "vpc_route_server_vpc_associations" {
  description = <<EOT
Map of vpc_route_server_vpc_associations, attributes below
Required:
    - route_server_id
    - vpc_id
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    route_server_id = string
    vpc_id          = string
    region          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

