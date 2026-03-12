resource "google_compute_network" "vpc" {
  name                    = "prod-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "prod-subnet"
  region        = "us-central1"
  ip_cidr_range = "10.0.1.0/24"
  network       = google_compute_network.vpc.id
}
