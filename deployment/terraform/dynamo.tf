module "recommendations_table" {
  source  = "terraform-aws-modules/dynamodb-table/aws"

  name         = local.dynamodb_recommendations_table_name
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "productId"
  range_key = "region"

  attributes = [
    {
      name = "productId"
      type = "S"
    },
    {
      name = "region"
      type = "S"
    }
  ]

  tags = local.tags
}

resource "aws_dynamodb_table_item" "recommendation_paypal" {
  table_name = module.recommendations_table.dynamodb_table_id
  hash_key   = "productId"
  range_key  = "region"

  item = jsonencode({
    productId   = { S = "PAYPAL_CASHIN" }
    region      = { S = "C001" }
    productName = { S = "PAYPAL" }
  })
  depends_on = [ module.recommendations_table ]
}

resource "aws_dynamodb_table_item" "recommendation_pse" {
  table_name = module.recommendations_table.dynamodb_table_id
  hash_key   = "productId"
  range_key  = "region"

  item = jsonencode({
    productId   = { S = "PSE_BILLPAY" }
    region      = { S = "C001" }
    productName = { S = "PSE" }
  })
  depends_on = [ module.recommendations_table ]
}

resource "aws_dynamodb_table_item" "recommendation_claro" {
  table_name = module.recommendations_table.dynamodb_table_id
  hash_key   = "productId"
  range_key  = "region"

  item = jsonencode({
    productId   = { S = "CLARO_POSTPAID" }
    region      = { S = "C001" }
    productName = { S = "CLARO" }
  })
  depends_on = [ module.recommendations_table ]
}

resource "aws_dynamodb_table_item" "recommendation_tigo" {
  table_name = module.recommendations_table.dynamodb_table_id
  hash_key   = "productId"
  range_key  = "region"

  item = jsonencode({
    productId   = { S = "TIGO_PREPAID" }
    region      = { S = "C001" }
    productName = { S = "TIGO" }
  })
  depends_on = [ module.recommendations_table ]
}