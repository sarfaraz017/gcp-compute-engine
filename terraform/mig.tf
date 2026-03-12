resource "google_compute_region_instance_group_manager" "mig" {

  name   = "web-mig"
  region = "us-central1"

  base_instance_name = "web"

  version {
    instance_template = google_compute_instance_template.template.id
  }

  target_size = 2
}
