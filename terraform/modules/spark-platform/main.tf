resource "helm_release" "spark_operator" {
  name       = var.release_name
  repository = "https://googlecloudplatform.github.io/spark-on-k8s-operator"
  chart      = "spark-operator"
  version    = var.chart_version
  namespace  = var.namespace
  create_namespace = true

  set {
    name  = "sparkJobNamespace"
    value = "" # Empty means watch all namespaces or requires configuration per team
  }

  set {
    name  = "enableWebhook"
    value = "true"
  }
  
  values = [
    var.additional_values
  ]
}
