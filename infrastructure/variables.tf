

variable "project_id" {
  description = "the GCP project ID"
  type        = string

}

variable "region" {
  description = "the GCP region"
  type        = string
}

variable "zone" {
  description = " the GCP zone"
  type        = string
}

variable "public_subnet" {
  description = "the name of the public subnet"
  type        = string
}

variable "public_subnet_cidr" {
  description = "the CIDR range of the public subnet"
  type        = string
}

variable "private_subnet" {
  description = "the name of the private subnet"
  type        = string
}

variable "private_subnet_cidr" {
  description = "the CIDR range of the private subnet"
  type        = string
}

variable "pods_range_name" {
  description = "gke pods "
  type        = string
}

variable "pods_cidr" {
  description = "gke pods "
  type        = string
}

variable "services_range_name" {
  description = "gke services "
  type        = string
}

variable "services_cidr" {
  description = "gke services "
  type        = string
}

variable "router_name" {
  description = "the name of the router"
  type        = string
}

variable "nat_name" {
  description = "the name of the NAT"
  type        = string
}

variable "subnetwork_name" {
  description = "the name of te subnetwork"
  type        = string
}

variable "gke_service_account_id" {
  description = "the service account ID for GKE nodes"
  type        = string
}

variable "gke_service_account_email" {
  description = "the service account email for GKE nodes"
  type        = string
}

variable "cluster_name" {
  description = "the name of the GKE cluster"
  type        = string
}

variable "authorized_networks_cidr" {
  description = "the CIDR range of the authorized networks"
  type        = string
}

variable "node_pool_name" {
  description = "the name of GKE node pool"
  type        = string
}

variable "node_count" {
  description = "the number of nodes in the GKE node pool"
  type        = number
}

variable "machine_type" {
  description = "the machine type for GKE nodes"
  type        = string
}

variable "repository_id" {
  description = "the name of the Artifact Registry repository"
  type        = string
}