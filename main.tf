resource "google_compute_instance" "vm_instance" {
	project = var.project_id
	name = var.machine_name
	machine_type = var.machine_type
	zone = var.zone
	boot_disk {
		initialize_params {
			image = "centos-stream-9"
		}
		}

	network_interface {
		network = var.network
		subnetwork = var.subnetwork
		access_config {
		}	
	}
	
	tags = ["ssh", "devops-course"]
	
}

resource "google_storage_bucket" "tf_bucket" {
  name     = var.bucket_name
  location = var.bucket_location
  force_destroy = var.bucket_force_destroy
}

resource "google_bigquery_dataset" "tf_dataset" {
  dataset_id                  = var.dataset_id
  location                    = var.dataset_location
  delete_contents_on_destroy = true
}