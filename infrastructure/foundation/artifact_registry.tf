resource "google_artifact_registry_repository" "apps" {
  repository_id = var.repository_id
  project       = var.project_id
  location      = var.region
  description   = "Private Docker repository for application images"
  format        = "DOCKER"

  depends_on = [
    # Reference the Artifact Registry API
    google_project_service.apis["artifactregistry.googleapis.com"]
  ]
}

resource "google_artifact_registry_repository_iam_member" "gke_reader" {
  project    = google_artifact_registry_repository.apps.project
  location   = google_artifact_registry_repository.apps.location
  repository = google_artifact_registry_repository.apps.repository_id
  role       = "roles/artifactregistry.reader"
  member     = "serviceAccount:${google_service_account.gke_nodes.email}"
}