# Output values that will be displayed after terraform apply
# These provide important information about the created resources

output "project_id" {
  description = "Google Cloud Project ID"
  value       = var.project_id
}

output "network_name" {
  description = "Name of the VPC network"
  value       = google_compute_network.main.name
}

output "network_self_link" {
  description = "Self link of the VPC network"
  value       = google_compute_network.main.self_link
}

output "subnet_name" {
  description = "Name of the subnet"
  value       = google_compute_subnetwork.public.name
}

output "subnet_cidr" {
  description = "CIDR block of the subnet"
  value       = google_compute_subnetwork.public.ip_cidr_range
}

output "firewall_rules" {
  description = "Names of the created firewall rules"
  value = {
    http  = google_compute_firewall.allow_http.name
    https = google_compute_firewall.allow_https.name
    ssh   = google_compute_firewall.allow_ssh.name
  }
}

output "vm_name" {
  description = "Name of the compute instance"
  value       = google_compute_instance.web_server.name
}

output "vm_internal_ip" {
  description = "Internal IP address of the compute instance"
  value       = google_compute_instance.web_server.network_interface[0].network_ip
}

output "vm_external_ip" {
  description = "External IP address of the compute instance"
  value       = google_compute_address.static_ip.address
}

output "vm_zone" {
  description = "Zone where the compute instance is located"
  value       = google_compute_instance.web_server.zone
}

output "vm_machine_type" {
  description = "Machine type of the compute instance"
  value       = google_compute_instance.web_server.machine_type
}

output "web_server_url" {
  description = "URL to access the web server"
  value       = "http://${google_compute_address.static_ip.address}"
}

output "storage_bucket_name" {
  description = "Name of the Cloud Storage bucket"
  value       = google_storage_bucket.static_files.name
}

output "storage_bucket_url" {
  description = "URL of the Cloud Storage bucket"
  value       = google_storage_bucket.static_files.url
}

output "available_zones" {
  description = "List of available zones in the region"
  value       = data.google_compute_zones.available.names
}

output "ubuntu_image" {
  description = "Ubuntu image used for the VM"
  value       = data.google_compute_image.ubuntu.self_link
}

output "service_account_email" {
  description = "Email of the service account created for the VM"
  value       = google_service_account.vm_service_account.email
}

# SSH connection information
output "ssh_connection_command" {
  description = "SSH command to connect to the VM"
  value       = "gcloud compute ssh ${var.ssh_username}@${google_compute_instance.web_server.name} --zone=${var.gcp_zone}"
}

output "alternative_ssh_command" {
  description = "Alternative SSH command using external IP"
  value       = "ssh ${var.ssh_username}@${google_compute_address.static_ip.address}"
}

# Complex output showing resource relationships
output "infrastructure_summary" {
  description = "Summary of the created GCP infrastructure"
  value = {
    project = {
      id     = var.project_id
      region = var.gcp_region
      zone   = var.gcp_zone
    }
    network = {
      vpc_name    = google_compute_network.main.name
      subnet_name = google_compute_subnetwork.public.name
      subnet_cidr = google_compute_subnetwork.public.ip_cidr_range
    }
    compute = {
      vm_name        = google_compute_instance.web_server.name
      machine_type   = google_compute_instance.web_server.machine_type
      zone           = google_compute_instance.web_server.zone
      internal_ip    = google_compute_instance.web_server.network_interface[0].network_ip
      external_ip    = google_compute_address.static_ip.address
    }
    storage = {
      bucket_name = google_storage_bucket.static_files.name
      bucket_url  = google_storage_bucket.static_files.url
      location    = google_storage_bucket.static_files.location
    }
    security = {
      service_account = google_service_account.vm_service_account.email
      firewall_rules = [
        google_compute_firewall.allow_http.name,
        google_compute_firewall.allow_https.name,
        google_compute_firewall.allow_ssh.name
      ]
    }
  }
}
