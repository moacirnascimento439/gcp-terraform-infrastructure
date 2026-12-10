variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "resource_prefix" {
  type = string
}

variable "subnet_config" {
  type = map(object({
    cidr                  = string
    private_google_access = bool
  }))
}
