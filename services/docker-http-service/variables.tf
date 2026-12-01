variable "image" {
  type        = string
  description = "Name of Docker repository suffixed with version"
}

variable "container" {
  type        = string
  description = "Name of container"
}

variable "internal_port" {
  type        = number
  description = "Container port"
  default     = 8000
}

variable "listening_ip" {
  type        = string
  description = "Publishing interface"
  default     = "127.0.0.1"
}

variable "network" {
  type        = string
  description = "Name of Docker network"
}

variable "hosts" {
  type        = list(string)
  description = "Traefik rule hosts"

  validation {
    condition     = length(var.hosts) == length(toset(var.hosts))
    error_message = "Duplicated hosts"
  }
}

variable "methods" {
  type        = set(string)
  description = "Traefik rule methods"
}

variable "add_head" {
  type        = bool
  description = "Add HEAD method if GET is present"
  default     = true
}

variable "path" {
  type        = string
  description = "Traefik rule path"
  default     = ""
}

variable "path_prefix" {
  type        = bool
  description = "Match path and its sub-paths"
  default     = false
}
