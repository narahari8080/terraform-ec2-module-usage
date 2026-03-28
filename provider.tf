terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.38.0"
        }
    }

    backend "s3" {
        bucket = "ec2-module-usage"
        key = "remote-state-ec2"
        region = "us-east-1"
        dynamodb_table = "ec2-module-locking"
    }
}

provider "aws" {
    region = "us-east-1"
}