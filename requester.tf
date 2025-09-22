variable "requester_aws_profile" {
    description = "Profile used to assume requester_aws_assume_role_arn"
    type = string
    default = ""
}

variable "requester_aws_access_key" {
    description = "Access key id to use in requester account"
    type = string
    default = null
}

variable "requester_aws_secret_key" {
    description = "Secret access key to use in requester"
    type = string
    default = null    
}

variable "requester_aws_token" {
    description = "Session token for validating temporary"
    type = string
    default = null    
}

variable "requester_region" {
    type = string
    description = "Requester AWS region"
}

variable "requester_subnet_tags" {
    type = map (string)
    description = "Only add peer routes to requester VPC route tables of subnets matching these tags"
    default = {}
}

variable "requester_vpc_tags" {
    type = map (string)
    description = "Requester VPC Tags filter"
    default = {}
}
variable "requester_allow_remote_vpc_dns_resolution" {
    type = bool 
    default = true
    description = "Allow requester VPC to resolve public DNS hostnames to private IP addresses when queried from instances"
}

variable "requester_pcx_name" {
    type = string
}

provider "aws" {
    alias = "requester"
    region = var. requester_region
    profile = var. requester_aws_profile
    skip_metadata_api_check = var. skip_metadata_api_check
    access_key = var. requester_aws_access_key
    secret_key = var. requester_aws_secret_key
    token = var.requester_aws_token
}

module "requester" {
    source = "cloudposse/label/null"    
    version = "0.25.0"
    attributes = var.add_attribute_tag ? ["requester"] : []
    tag = var.add_attribute_tag ? { Side = "requester"} : {}

    context = module.this.context
}

data "aws_caller_identity" {
    count = local.count
    provider = aws.requester
}