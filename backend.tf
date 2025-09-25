terraform {
  backend "gcs" {
    bucket  = "tf-bucket-devdataops-hw1" 
    prefix  = "terraform/state"                    
  }
}
