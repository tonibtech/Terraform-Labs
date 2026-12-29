variable "location" {
  description = "Azure region used for the demo resources"
  type        = string
  default     = "eastus"

}

variable "environment" {
  description = "Short label included in all resource tags"
  type        = string
  default     = "demo"

  validation {
    condition     = contains(["demo", "test"], var.environment)
    error_message = "Environment must be demo or test"
  }

}

variable "owner" {
  description = "Public, non-sensitive portfolio owner tag"
  type        = string
  default     = "portfolio"

}
