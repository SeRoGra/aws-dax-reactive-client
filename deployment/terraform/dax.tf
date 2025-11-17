##############################################################
# SECURITY GROUP PARA DAX - TRANSVERSAL ARMARIO CORE
##############################################################

module "dax_security_group" {
  source = "terraform-aws-modules/security-group/aws"

  name        = local.dax_security_group_name
  description = "Security group for DAX shared cache (armario core)"
  vpc_id      = local.vpc_id

  # Inbound: permitir tráfico al puerto DAX (8111)
  ingress_with_cidr_blocks = [
    {
      from_port   = 8111
      to_port     = 8111
      protocol    = "tcp"
      description = "Allow DAX traffic (POC)"
      cidr_blocks = "0.0.0.0/0" # Para pruebas; ideal reducir luego
    }
  ]

  # Outbound: permitir tráfico a DynamoDB + servicios AWS
  egress_rules       = ["all-all"]
  egress_cidr_blocks = ["0.0.0.0/0"]

  tags = merge(local.tags, {
    Component = "dax-security-group"
    Scope     = "armario-core"
  })
}

##############################
# DAX Subnet Group
##############################
resource "aws_dax_subnet_group" "armario_core" {
  provider = aws.main

  name        = local.dax_subnet_group_name
  description = "Subnet group for DAX shared cache (armario core)"
  subnet_ids  = local.dax_subnet_ids
}

##############################################################
# IAM ROLE PARA DAX - TRANSVERSAL ARMARIO CORE (POC)
##############################################################

resource "aws_iam_role" "dax_poc_role" {
  name = "dax-armario-core-cache-${local.env}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "dax.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = local.tags
}

resource "aws_iam_role_policy" "dax_poc_policy" {
  name = "dax-armario-core-cache-${local.env}-policy"
  role = aws_iam_role.dax_poc_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "dynamodb:DescribeTable",
          "dynamodb:GetItem",
          "dynamodb:BatchGetItem",
          "dynamodb:Query",
          "dynamodb:Scan"
        ]
        Resource = [
           module.recommendations_table.dynamodb_table_arn
        ]
      }
    ]
  })
}

##############################
# DAX Cluster transversal
##############################
resource "aws_dax_cluster" "armario_core" {
  provider = aws.main

  cluster_name       = local.dax_cluster_name
  node_type          = "dax.r4.large"
  replication_factor = 1

  iam_role_arn      = aws_iam_role.dax_poc_role.arn
  subnet_group_name = aws_dax_subnet_group.armario_core.name
  security_group_ids = [module.dax_security_group.security_group_id]

  # Cifrado en reposo recomendado
  server_side_encryption {
    enabled = true
  }

  tags = local.tags
}
