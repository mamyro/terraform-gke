resource "kubernetes_service_account_v1" "headlamp_viewer" {
  metadata {
    name      = "headlamp-viewer"
    namespace = "headlamp"
  }

  depends_on = [
    helm_release.headlamp
  ]

}

resource "kubernetes_cluster_role_binding_v1" "headlamp_viewer" {
  metadata {
    name = "headlamp-viewer-binding"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = "view"
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account_v1.headlamp_viewer.metadata[0].name
    namespace = kubernetes_service_account_v1.headlamp_viewer.metadata[0].namespace
  }
}
