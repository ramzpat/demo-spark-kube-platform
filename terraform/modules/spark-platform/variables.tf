variable "release_name" {
  description = "The name of the Helm release"
  type        = string
  default     = "spark-operator"
}

variable "namespace" {
  description = "The namespace to install Spark Operator into"
  type        = string
  default     = "spark-operator"
}

variable "chart_version" {
  description = "The version of the Spark Operator Helm chart"
  type        = string
  default     = "1.1.27" 
}

variable "install_crds" {
  description = "Whether to install CRDs"
  type        = bool
  default     = true
}

variable "additional_values" {
  description = "Additional values in YAML format"
  type        = string
  default     = ""
}
