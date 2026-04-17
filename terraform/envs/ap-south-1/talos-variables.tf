variable "talos_ami_id" {
  description = "Official Talos AWS AMI ID for ap-south-1"
  type        = string
}

variable "talos_instance_type_controlplane" {
  description = "EC2 instance type for Talos control plane nodes"
  type        = string
  default     = "t3.medium"
}

variable "talos_instance_type_worker" {
  description = "EC2 instance type for Talos worker nodes"
  type        = string
  default     = "t3.medium"
}