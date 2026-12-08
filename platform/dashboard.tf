resource "helm_release" "headlamp" {
  name             = "headlamp"
  repository       = "https://kubernetes-sigs.github.io/headlamp"
  chart            = "headlamp"
  version          = "0.46.0"
  namespace        = "headlamp"
  create_namespace = true
  values = [
    file("${path.module}/headlamp-values.yaml")
  ]
  atomic          = true
  cleanup_on_fail = true
  max_history     = 5
}