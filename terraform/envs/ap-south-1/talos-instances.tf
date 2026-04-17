locals {
  talos_controlplanes = {
    talos-cp1 = {
      subnet_id = aws_subnet.public_1.id
    }
    talos-cp2 = {
      subnet_id = aws_subnet.public_2.id
    }
    talos-cp3 = {
      subnet_id = aws_subnet.public_1.id
    }
  }

  talos_workers = {
    talos-worker1 = {
      subnet_id = aws_subnet.public_1.id
    }
    talos-worker2 = {
      subnet_id = aws_subnet.public_2.id
    }
  }
}

resource "aws_instance" "talos_controlplane" {
  for_each = local.talos_controlplanes

  ami                         = var.talos_ami_id
  instance_type               = var.talos_instance_type_controlplane
  subnet_id                   = each.value.subnet_id
  vpc_security_group_ids      = [aws_security_group.talos_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name = each.key
    Role = "controlplane"
  }
}

resource "aws_instance" "talos_worker" {
  for_each = local.talos_workers

  ami                         = var.talos_ami_id
  instance_type               = var.talos_instance_type_worker
  subnet_id                   = each.value.subnet_id
  vpc_security_group_ids      = [aws_security_group.talos_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name = each.key
    Role = "worker"
  }
}