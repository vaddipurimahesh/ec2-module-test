data "aws_ami" "devops" {
    most_recent = true
    owners = ["763253191880"]
    filter {
        name   = "name"
        values = ["Redhat-9-DevOps-Practice"]
    }
    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }
    filter {
        name   = "root-device-type"
        values = ["ebs"]
    }
}