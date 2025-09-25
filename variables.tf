/* Common variables */
variable "project_id" {
  description = "Project ID to create resources in."
  type        = string
}

variable "region" {
  description = "Region to place compute resources at."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "Zone to place compute resource at."
  type        = string
  default     = "us-central1-c"
}

variable "network" {
  description = "Network to create compute resources in."
  type        = string
  default     = "default"
}

variable "subnetwork" {
  description = "Subnet to create compute resources in."
  type        = string
  default     = "default"
}


/* === VM === */
variable "machine_type" {
  description = "Machine type for GCE instance."
  type        = string
  default     = "e2-standard-2"
}

variable "machine_name" {
  description = "Compute Instance name."
  type        = string
  default     = "test-vm"
}

/* === GCS === */
variable "bucket_name" {
  description = "Name of the GCS bucket"
  type        = string
  default     = "tf-bucket-devdataops-hw1" 
}

variable "bucket_location" {
  description = "Location of the GCS bucket"
  type        = string
  default     = "US"
}

variable "bucket_force_destroy" {
  description = "Allow Terraform to delete the bucket even if it contains objects"
  type        = bool
  default     = true
}

/* === BigQuery === */
variable "dataset_id" {
  description = "Dataset ID for BigQuery"
  type        = string
  default     = "tf_dataset"
}

variable "dataset_location" {
  description = "Location for BigQuery dataset"
  type        = string
  default     = "US"
}