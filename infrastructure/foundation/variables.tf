

variable "project_id" {
  description = "the GCP project ID"
  type        = string

}

variable "region" {
  description = "the GCP region"
  type        = string
}

variable "gke_service_account_id" {
  description = "the service account ID for GKE nodes"
  type        = string
}

variable "repository_id" {
  description = "the name of the Artifact Registry repository"
  type        = string
}
