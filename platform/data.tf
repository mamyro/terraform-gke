data "google_container_cluster" "gke" {
  name     = var.cluster_name
  location = var.zone
  project  = var.project_id
}