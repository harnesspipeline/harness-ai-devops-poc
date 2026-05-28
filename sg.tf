resource "aws_security_group" "harness_sg" {
  name        = "harness-security-group"
  description = "Security Group managed by Terraform via Harness"

  ingress {
    description = "SSH Access from My Public IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    # Replace with your actual public IP
    cidr_blocks = ["38.134.138.89/32"]
  }

  ingress {
    description = "HTTP Access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"

    cidr_blocks = ["38.134.138.89/32"]
  }

  ingress {
    description = "HTTPS Access"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"

    cidr_blocks = ["38.134.138.89/32"]
  }

  egress {
    description = "Allow All Outbound Traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Harness-Terraform-SG"
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}