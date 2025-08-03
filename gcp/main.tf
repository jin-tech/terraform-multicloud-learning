# Terraform configuration to provision basic Google Cloud infrastructure
# This is a learning example that demonstrates core Terraform concepts

terraform {
  required_version = ">= 1.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Configure the Google Cloud Provider
provider "google" {
  project = var.project_id
  region  = var.gcp_region
  zone    = var.gcp_zone
}

# Data source to get available zones
data "google_compute_zones" "available" {
  region = var.gcp_region
}

# Data source to get the latest Ubuntu LTS image
data "google_compute_image" "ubuntu" {
  family  = "ubuntu-2204-lts"
  project = "ubuntu-os-cloud"
}

# Create a VPC network
resource "google_compute_network" "main" {
  name                    = "${var.project_name}-vpc"
  auto_create_subnetworks = false
  
  description = "VPC network for ${var.project_name}"
}

# Create a public subnet
resource "google_compute_subnetwork" "public" {
  name          = "${var.project_name}-public-subnet"
  ip_cidr_range = var.subnet_cidr
  region        = var.gcp_region
  network       = google_compute_network.main.id
  
  description = "Public subnet for ${var.project_name}"
}

# Create a firewall rule for HTTP traffic
resource "google_compute_firewall" "allow_http" {
  name    = "${var.project_name}-allow-http"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web-server"]
  
  description = "Allow HTTP traffic to web servers"
}

# Create a firewall rule for HTTPS traffic
resource "google_compute_firewall" "allow_https" {
  name    = "${var.project_name}-allow-https"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web-server"]
  
  description = "Allow HTTPS traffic to web servers"
}

# Create a firewall rule for SSH traffic
resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.project_name}-allow-ssh"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [var.ssh_cidr]
  target_tags   = ["web-server"]
  
  description = "Allow SSH traffic to web servers"
}

# Create a static external IP address
resource "google_compute_address" "static_ip" {
  name   = "${var.project_name}-static-ip"
  region = var.gcp_region
  
  description = "Static external IP for web server"
}

# Create a compute instance
resource "google_compute_instance" "web_server" {
  name         = "${var.project_name}-web-server"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["web-server"]

  boot_disk {
    initialize_params {
      image = data.google_compute_image.ubuntu.self_link
      type  = "pd-standard"
      size  = 10
    }
  }

  network_interface {
    network    = google_compute_network.main.id
    subnetwork = google_compute_subnetwork.public.id
    
    access_config {
      nat_ip = google_compute_address.static_ip.address
    }
  }

  # SSH key metadata
  metadata = {
    ssh-keys = var.ssh_public_key != null ? "${var.ssh_username}:${var.ssh_public_key}" : "${var.ssh_username}:${file("~/.ssh/id_rsa.pub")}"
  }

  # Startup script to install and configure web server
  metadata_startup_script = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    
    # Start and enable nginx
    systemctl start nginx
    systemctl enable nginx
    
    # Create a simple HTML page
    cat > /var/www/html/index.html << 'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Hello from Terraform on Google Cloud!</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 600px; margin: 0 auto; }
        .info { background-color: #f0f0f0; padding: 15px; border-radius: 5px; margin: 10px 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Hello from Terraform on Google Cloud!</h1>
        <div class="info">
            <p><strong>Instance Name:</strong> $(hostname)</p>
            <p><strong>Cloud Provider:</strong> Google Cloud Platform</p>
            <p><strong>Deployment Tool:</strong> Terraform</p>
            <p><strong>Zone:</strong> $(curl -s "http://metadata.google.internal/computeMetadata/v1/instance/zone" -H "Metadata-Flavor: Google" | cut -d/ -f4)</p>
            <p><strong>Instance ID:</strong> $(curl -s "http://metadata.google.internal/computeMetadata/v1/instance/id" -H "Metadata-Flavor: Google")</p>
        </div>
    </div>
</body>
</html>
HTML
    
    # Restart nginx to ensure it's running
    systemctl restart nginx
    
    # Log successful startup
    echo "Web server setup completed at $(date)" >> /var/log/startup-script.log
  EOF

  labels = local.common_labels
}

# Create a Cloud Storage bucket for static files
resource "google_storage_bucket" "static_files" {
  name     = "${var.project_name}-static-files-${random_id.bucket_suffix.hex}"
  location = var.gcp_region

  # Enable versioning
  versioning {
    enabled = true
  }

  # Set lifecycle rule
  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }

  # Uniform bucket-level access
  uniform_bucket_level_access = true

  labels = local.common_labels
}

# Generate a random ID for bucket naming
resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# Create a service account for the VM (optional, demonstrates IAM)
resource "google_service_account" "vm_service_account" {
  account_id   = "${var.project_name}-vm-sa"
  display_name = "Service Account for ${var.project_name} VM"
  description  = "Service account used by the web server VM"
}

# Grant minimal permissions to the service account
resource "google_project_iam_member" "vm_logging" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.vm_service_account.email}"
}

resource "google_project_iam_member" "vm_monitoring" {
  project = var.project_id
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.vm_service_account.email}"
}
