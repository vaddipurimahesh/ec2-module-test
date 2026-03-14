module "ec2" {
  source = "../terraform-aws-instance"
  project = var.project
  environment = var.env
  sg_ids = var.sg_ids
  ami_id = data.aws_ami.devops.id
  instance_type = "t3.micro"
  tags = {
    Name = "${var.project}-${var.env}-${var.component}"
    component = var.component
  }
}