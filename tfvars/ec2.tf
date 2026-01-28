resource "aws_instance" "this" {
    count = length(var.instances)
    ami = "ami-09c813fb71547fc4f"
    vpc_security_group_ids = [aws_security_group.sgtags.id]
    instance_type = "t2.micro"

    tags = merge(
        var.common_tags,
     {
        Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    }
    )
}


resource "aws_security_group" "sgtags" {
    name = "${var.project}-${var.environment}"

    ingress {
        from_port= 22
        to_port =22
        protocol = "TCP"
        cidr_blocks= ["0.0.0.0/0"]
    }

    
    egress {
        from_port= 0
        to_port =0
        protocol = "-1"
        cidr_blocks= ["0.0.0.0/0"]
    }

    tags = {
        Name = "${var.project}-${var.environment}"
    }
}