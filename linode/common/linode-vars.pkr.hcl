// SSH Variables //
variable "ssh_username" {
  description = "SSH Username During Packer Build"
  type        = string
  default     = "root"
}

variable "ssh_timeout" {
  type    = string
  default = "20m"
}

// Linode Variables //
// Sensitive Variables to Pass as CLI Args or Env Vars
variable "linode_token" {
  description = "Linode API Token. Scopes: images:read_write, linodes:read_write, events:read_only."
  type        = string
  sensitive   = true
}

// Non-Sensitive Variables
variable "linode_region" {
  description = "Region of the build instance."
  type        = string
  default     = "us-east"
}

variable "linode_type" {
  description = "Plan of the build instance."
  type        = string
  default     = "g6-nanode-1"
}

// Image Variables //
variable "source_image" {
  description = "Linode distribution image each build starts from."
  type        = map(string)
  default = {
    "alpine" = "linode/alpine3.24"
  }
}

variable "image_label" {
  description = "Label of the resulting private image."
  type        = map(string)
  default = {
    "alpine" = ""
  }
}

variable "cloud_init" {
  description = "Mark the resulting image as cloud-init compatible."
  type        = bool
  default     = true
}

variable "user_scripts" {
  description = "Additional local script paths to upload and run before the built-in scripts."
  type        = list(string)
  default     = []
}

variable "state_timeout" {
  description = "Timeout for the build instance to reach a state, e.g. running."
  type        = string
  default     = "5m"
}

variable "image_create_timeout" {
  description = "Timeout for the image capture."
  type        = string
  default     = "20m"
}
