resource "helm_release" "airflow" {
  name       = var.release_name
  repository = "https://airflow.apache.org"
  chart      = "airflow"
  version    = var.chart_version
  namespace  = var.namespace
  create_namespace = true

  set {
    name  = "executor"
    value = var.executor
  }

  set {
    name  = "images.airflow.tag"
    value = var.airflow_version
  }

  # Ensure we don't install default postgres if we intend to provide external, 
  # but for a local demo platform, the built-in postgres is fine.
  
  values = [
    var.additional_values
  ]
}
