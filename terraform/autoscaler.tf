resource "google_compute_autoscaler" "autoscaler" {

  name   = "web-autoscaler"
  region = "us-central1"
  target = google_compute_region_instance_group_manager.mig.id

  autoscaling_policy {

    min_replicas = 2
    max_replicas = 6

    cpu_utilization {
      target = 0.6
    }
  }
}
