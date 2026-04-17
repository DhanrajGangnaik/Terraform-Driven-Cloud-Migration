resource "aws_instance" "dashboard" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.small"
  subnet_id                   = aws_subnet.public_1.id
  vpc_security_group_ids      = [aws_security_group.edge_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y nginx
              cat > /var/www/html/index.html <<'HTML'
              <!DOCTYPE html>
              <!DOCTYPE html>
              <html>
              <head>
                <title>AWS Showcase Dashboard</title>
                <style>
                  body {
                    font-family: Arial, sans-serif;
                    background: #0f172a;
                    color: #e2e8f0;
                    margin: 0;
                    padding: 40px;
                  }
                  h1 {
                    color: #38bdf8;
                  }
                  .card {
                    background: #1e293b;
                    border-radius: 12px;
                    padding: 20px;
                    margin: 15px 0;
                  }
                  a {
                    color: #22d3ee;
                    text-decoration: none;
                  }
                </style>
              </head>
              <body>
                <h1>AWS Showcase Dashboard</h1>
                <div class="card"><a href="#">Rancher (coming soon)</a></div>
                <div class="card"><a href="#">GitLab (coming soon)</a></div>
                <div class="card"><a href="#">Grafana (coming soon)</a></div>
                <div class="card"><a href="#">MinIO (coming soon)</a></div>
                <div class="card"><a href="#">Talos Cluster (coming soon)</a></div>
              </body>
              </html>
              HTML
              systemctl enable nginx
              systemctl restart nginx
              EOF

  tags = {
    Name = "dashboard"
  }
}