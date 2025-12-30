resource "kubernetes_namespace" "team_ns" {
  metadata {
    name = var.team_name
    labels = {
      "team" = var.team_name
      "managed-by" = "terraform"
    }
  }
}

resource "kubernetes_resource_quota" "team_quota" {
  metadata {
    name = "${var.team_name}-quota"
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }

  spec {
    hard = {
      "requests.cpu"    = var.cpu_quota
      "requests.memory" = var.memory_quota
      "pods"            = var.pods_quota
    }
  }
}

resource "kubernetes_service_account" "team_sa" {
  metadata {
    name      = "${var.team_name}-sa"
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }
}

resource "kubernetes_role" "team_admin" {
  metadata {
    name      = "team-admin"
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }

  rule {
    api_groups = ["", "extensions", "apps", "batch", "sparkoperator.k8s.io"]
    resources  = ["*"]
    verbs      = ["*"]
  }
}

resource "kubernetes_role_binding" "team_admin_binding" {
  metadata {
    name      = "team-admin-binding"
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.team_admin.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.team_sa.metadata[0].name
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }
}
