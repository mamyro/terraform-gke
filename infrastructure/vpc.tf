resource "google_compute_network" "vpc" {
  name                    = "${var.project_id}-vpc"
  project                 = var.project_id
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"

  depends_on = [
    # Compute Engine API dependency
    google_project_service.apis["compute.googleapis.com"],
  ]
}