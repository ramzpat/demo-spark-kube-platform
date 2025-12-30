variable "team_name" {
  description = "Name of the team, used for namespace and resource naming"
  type        = string
}

variable "cpu_quota" {
  description = "CPU request quota for the namespace"
  type        = string
  default     = "10"
}

variable "memory_quota" {
  description = "Memory request quota for the namespace"
  type        = string
  default     = "20Gi"
}

variable "pods_quota" {
  description = "Maximum number of pods allowed"
  type        = string
  default     = "20"
}
