variable "release_name" {
  description = "The name of the Helm release"
  type        = string
  default     = "airflow"
}

variable "namespace" {
  description = "The namespace to install Airflow into"
  type        = string
  default     = "airflow"
}

variable "chart_version" {
  description = "The version of the Airflow Helm chart"
  type        = string
  default     = "1.15.0" # Placeholder for a recent version, verify for Airflow 3 specific version
}

variable "airflow_version" {
  description = "The Airflow image tag (app version)"
  type        = string
  default     = "2.10.0" # Update to 3.0.0 when available/verified
}

variable "executor" {
  description = "The executor to use (e.g., KubernetesExecutor, CeleryExecutor)"
  type        = string
  default     = "KubernetesExecutor"
}

variable "additional_values" {
  description = "Additional values in YAML format to pass to the Helm chart"
  type        = string
  default     = ""
}
