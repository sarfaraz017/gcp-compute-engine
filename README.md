This project demonstrates how to deploy **production-style VM infrastructure on Google Cloud** using **Terraform, Managed Instance Groups, Autoscaling, and CI/CD**.

The goal of this project is to simulate how companies deploy compute workloads in production using **Infrastructure as Code**.

---

# Architecture

Users access the application through a load-balanced and auto-scaled VM infrastructure.

```

    Internet
    |
    HTTP Load Balancer
    |
    Managed Instance Group
    |
    Instance Template
    |
    VM Instances (Nginx Web Server)

```

Each VM automatically installs NGINX using a startup script.

---

# Project Structure

```

    gcp-compute-engine
    │
    ├── terraform
    │   ├── provider.tf
    │   ├── network.tf
    │   ├── firewall.tf
    │   ├── instance-template.tf
    │   ├── mig.tf
    │   └── autoscaler.tf
    │
    ├── scripts
    │   └── startup.sh
    │
    ├── app
    │   └── index.html
    │
    └── cloudbuild.yaml

```

---

# Prerequisites

Install the following tools before running the project.

### 1. Install Google Cloud CLI

```

    [https://cloud.google.com/sdk/docs/install](https://cloud.google.com/sdk/docs/install)

```

Verify installation

```

    gcloud version

```

---

### 2. Install Terraform

```

    [https://developer.hashicorp.com/terraform/install](https://developer.hashicorp.com/terraform/install)

```

Verify installation

```

    terraform -version

```

---

# Authentication

Login to Google Cloud

```

    gcloud auth login

```

Set your project

```

    gcloud config set project YOUR_PROJECT_ID

```

Enable required APIs

```

    gcloud services enable compute.googleapis.com

```

---

# Deployment Steps

Navigate to Terraform directory

```

    cd terraform

```

---

## Step 1 — Initialize Terraform

This downloads required providers.

```

    terraform init

```

Expected output

```

    Terraform has been successfully initialized

```

---

## Step 2 — Validate Configuration

```

    terraform validate

```

---

## Step 3 — Preview Infrastructure

```

    terraform plan

```

Terraform will show resources it plans to create.

Example:

```

* VPC Network
* Subnet
* Firewall Rule
* Instance Template
* Managed Instance Group
* Autoscaler

```

---

## Step 4 — Deploy Infrastructure

```

    terraform apply

```

Type:

```

    yes

```

Terraform will now create infrastructure on GCP.

---

# Infrastructure Created

The deployment creates the following resources:

    | Resource | Purpose |
    |--------|--------|
    | VPC Network | Private network for infrastructure |
    | Subnet | IP range for VM instances |
    | Firewall Rule | Allow HTTP traffic |
    | Instance Template | Blueprint for VM creation |
    | Managed Instance Group | Auto-scaling VM group |
    | Autoscaler | Dynamic scaling based on CPU |

---

# Verify Deployment

List VM instances

```

    gcloud compute instances list

```

Example output

```

    web-xxxxx   RUNNING
    web-yyyyy   RUNNING

```

---

# Test the Application

SSH into one VM

```

    gcloud compute ssh INSTANCE_NAME

```

Check nginx

```

    curl localhost

```

Expected output

```

    Production DevOps Project
    Running on GCP VM

```

---

# Test Autoscaling

Generate CPU load to trigger scaling.

Install stress tool:

```

    sudo apt install stress

```

Run load test

```

    stress --cpu 4 --timeout 300

```

Now check instance count

```

    gcloud compute instance-groups managed list-instances web-mig --region us-central1

```

If CPU exceeds 60%, autoscaler will add more VMs.

---

# CI/CD Pipeline

This project includes a basic pipeline using Cloud Build.

Pipeline steps:

```

    Developer push
    |
    GitHub
    |
    Cloud Build
    |
    Terraform Apply
    |
    Infrastructure Update

```

Pipeline configuration file:

```

    cloudbuild.yaml

```

---

# Rolling Updates

To update the application:

1. Modify the startup script or application code
2. Create a new instance template
3. Update the Managed Instance Group
4. Perform rolling update

This ensures zero downtime deployments.

---

# Monitoring

You can monitor infrastructure using:

- Cloud Monitoring
- VM CPU utilization
- Autoscaling events
- System logs

---

# Destroy Infrastructure

To delete all resources created by Terraform:

Navigate to terraform folder

```

    cd terraform

```

Run:

```

    terraform destroy

```

Type:

```

    yes

```

Terraform will remove:

- VM instances
- Managed instance group
- Instance template
- Firewall rules
- VPC network
- Subnet

---

# Troubleshooting

### API not enabled

```

    Error: compute API not enabled

```

Fix

```

    gcloud services enable compute.googleapis.com

```

---

### Permission issues

Ensure your account has:

```

Compute Admin
Project Editor

```


---

# Author
Mohd Sarfaraz Alam