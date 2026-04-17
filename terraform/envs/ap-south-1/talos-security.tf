resource "aws_security_group" "talos_sg" {
  name_prefix = "talos-sg-"
  description = "Talos Kubernetes cluster security group"
  vpc_id      = aws_vpc.main.id

  lifecycle {
    create_before_destroy = true
  }

  # TEMP: Talos API from my laptop
  ingress {
    description = "Talos API from my public IP"
    from_port   = 50000
    to_port     = 50000
    protocol    = "tcp"
    cidr_blocks = ["106.215.182.193/32"]
  }

  # TEMP: Kubernetes API from my laptop
  ingress {
    description = "Kubernetes API from my public IP"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = ["106.215.182.193/32"]
  }

  # Kubernetes API inside cluster/VPC
  ingress {
    description = "Kubernetes API from VPC"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  # Talos API inside cluster/VPC
  ingress {
    description = "Talos API from VPC"
    from_port   = 50000
    to_port     = 50000
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  # etcd peer/client traffic between control planes
  ingress {
    description = "etcd internal"
    from_port   = 2379
    to_port     = 2380
    protocol    = "tcp"
    self        = true
  }

  # kubelet internal
  ingress {
    description = "kubelet internal"
    from_port   = 10250
    to_port     = 10250
    protocol    = "tcp"
    self        = true
  }

  # node-to-node pod/service traffic
  ingress {
    description = "All internal Talos traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "talos-sg"
  }
}