resource "aws_security_group" "nautilus-sg" {
    name = var.KKE_sg
    description = "Allow TLS inbound traffic and all outbound traffic"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
    tags = {
        Name = var.KKE_sg
    }
}