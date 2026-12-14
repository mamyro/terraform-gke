resource "google_service_account" "gke_nodes" {
  account_id   = var.gke_service_account_id
  display_name = "GKE Worker Nodes Service Account"
  project      = var.project_id

  depends_on = [

    google_project_service.apis["iam.googleapis.com"],
  ]
}

resource "google_project_iam_member" "gke_nodes" {
  project = var.project_id
  role    = "roles/container.nodeServiceAccount"
  member  = "serviceAccount:${google_service_account.gke_nodes.email}"
}