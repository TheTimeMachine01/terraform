# key pair (login)
resource aws_key_pair my_key {
    key_name = "terra-key-ec2"
    public_key = file("terra-key-ec2.pub")
}

# VPC & Security group
resource aws_default_vpc default {

}

resource aws_security_group my_security_group {
    name = "automate-sg"
    description = "This will add a TF generated Security group"
    vpc_id = aws_default_vpc.default.id # interpolation syntax to get the default VPC ID

    # inbound Rules
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow SSH access from anywhere"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow HTTP access from anywhere"
    }

    ingress {
        from_port = 8000
        to_port = 8000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow access to port 8000 from anywhere"
    }


    # Outbound Rules
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1" # -1 means all protocols
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow all outbound traffic"
    }

    tags = {
        Name = "automate-sg"
    }
}

# EC2 instance

resource aws_instance my_instance {
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_group.name]
    instance_type = "t2.micro"
    ami = "ami-0b6d9d3d33ba97d99" # Ubuntu Server 20.04 LTS (HVM), SSD Volume Type in us-east-1
    
    root_block_device {
        volume_size = 15
        volume_type = "gp3"
    }

    tags = {
        Name = "Ashish-EC2"
    }
}