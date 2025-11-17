locals {
  project_name = "aws-dax-reactive-client"
  env          = "pdn"

  tags = {
    Project   = local.project_name
    Env       = local.env
    ManagedBy = "terraform"
  }
}

locals {
  dynamodb_recommendations_table_name = "dynamodb-recommendations-${local.env}"
}

locals {

  # VPC donde vive tu POC (ajusta el ID real o sácala por data.aws_vpc)
  vpc_id = "vpc-02fe81f1f7effa35b"

  # DAX transversal
  dax_cluster_name      = "dax-armario-core-${local.env}"
  dax_subnet_group_name = "dax-armario-core-${local.env}-subnet-group"
  dax_security_group_name = "dax-armario-core-${local.env}"

  # Subnets donde que permitirá la conexión del cliente con el DAX
  dax_subnet_ids = [
    "subnet-0e016bf7fe6a285a1",  # AZ 1
    "subnet-0022fa68419e64b6a"   # AZ 2
  ]

}