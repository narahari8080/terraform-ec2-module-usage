module "ec2" {
    source = "../terraform-aws-ec2-module"
    ami_id = var.ami_ID
    instance_type = var.instance_type
    sg_id = var.sg_id
}