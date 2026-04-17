# On-Prem to AWS Migration Platform (Terraform + Talos Kubernetes)

## Overview
This project demonstrates a **hybrid cloud architecture** where on-prem infrastructure concepts are extended into AWS using Infrastructure as Code (Terraform) and a production-grade Kubernetes control plane built with Talos Linux.

The goal is to simulate:
- On-prem → cloud migration
- Kubernetes platform engineering
- Secure, scalable infrastructure design
- Disaster recovery and failover readiness

---

## Architecture

### Core Components
- **AWS VPC (Custom Networking)**
  - Public & private subnets
  - Internet Gateway
  - Security groups

- **Talos Kubernetes Cluster**
  - 3 Control Plane Nodes (HA)
  - 2 Worker Nodes
  - Secure OS (Talos Linux)

- **Infrastructure as Code**
  - Fully provisioned using Terraform
  - Modular and environment-based structure

---

## Tech Stack

- **Cloud**: AWS (EC2, VPC, Networking)
- **IaC**: Terraform
- **Kubernetes OS**: Talos Linux
- **Container Platform**: Kubernetes
- **Networking**: Custom VPC + Security Groups

---

## Repository Structure

```text
.
├── terraform/
│   └── envs/
│       └── ap-south-1/
│           ├── main.tf
│           ├── provider.tf
│           ├── variables.tf
│           ├── talos-instances.tf
│           ├── talos-security.tf
│           └── ...
├── talos/
│   ├── controlplane.yaml
│   ├── worker.yaml
│   └── (talosconfig excluded for security)
```

---

## What This Project Demonstrates
- End-to-end cloud infrastructure provisioning
- Kubernetes cluster bootstrap from scratch
- Secure API exposure using restricted CIDR rules
- Real-world DevOps + Platform Engineering practices

---

## Current Status
 - VPC and networking provisioned
 - Talos nodes deployed via Terraform
 - Talos configuration applied
 - Cluster bootstrap (in progress)
 - CNI installation (pending)
 - Observability stack (planned)

---

## Future Enhancements
Cilium (CNI)
Prometheus + Grafana
ArgoCD (GitOps)
Service Mesh (Istio/Linkerd)
Hybrid failover (on-prem ↔ AWS)