#!/usr/bin/env bash
set -euo pipefail

# ================================
# CONFIGURACIÓN (modificar si quieres)
# ================================
AWS_PROFILE="${AWS_PROFILE:-poc}"
AWS_REGION="${AWS_REGION:-us-east-1}"

S3_BUCKET="${S3_BUCKET:-s3-dax-reactive-poc-terraform}"
DDB_TABLE="${DDB_TABLE:-dynamo-dax-reactive-poc-terraform-lock}"

echo "=========================================="
echo " Creación de backend Terraform (S3 + DDB)"
echo " Profile: ${AWS_PROFILE}"
echo " Region : ${AWS_REGION}"
echo "=========================================="
echo

# ================================
# 1. Crear Bucket S3
# ================================
echo "[1/2] Creando bucket S3: ${S3_BUCKET}"

aws s3api create-bucket \
  --bucket "${S3_BUCKET}" \
  --region "${AWS_REGION}" \
  --profile "${AWS_PROFILE}" \
  >/dev/null || echo "Bucket ya existe, continuando..."

echo "Bucket S3 listo."
echo

# ================================
# 2. Crear tabla DynamoDB para el lock
# ================================
echo "[2/2] Creando tabla DynamoDB (Lock): ${DDB_TABLE}"

aws dynamodb create-table \
  --table-name "${DDB_TABLE}" \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region "${AWS_REGION}" \
  --profile "${AWS_PROFILE}" \
  >/dev/null || echo "Tabla ya existe, continuando..."

echo "Esperando a que la tabla esté activa..."
aws dynamodb wait table-exists \
  --table-name "${DDB_TABLE}" \
  --region "${AWS_REGION}" \
  --profile "${AWS_PROFILE}"

echo "Tabla DynamoDB lista."
echo

echo "=========================================="
echo " Backend de Terraform creado correctamente"
echo " S3 bucket:  ${S3_BUCKET}"
echo " Lock table: ${DDB_TABLE}"
echo "=========================================="