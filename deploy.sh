#!/bin/bash

# Replace placeholders before running this script:
# <your-account-id>, <region>, <lambda-execution-role>

echo "Creating S3 bucket and uploading sample file..."
aws s3 mb s3://my-object-lambda-demo || true
aws s3 cp s3_bucket/user-data.json s3://my-object-lambda-demo/

echo "Zipping Lambda function code..."
cd lambda
zip -r redactor.zip redactor.py
cd ..

echo "Creating Lambda function..."
aws lambda create-function \
  --function-name RedactS3Object \
  --runtime python3.12 \
  --role arn:aws:iam::<your-account-id>:role/<lambda-execution-role> \
  --handler redactor.lambda_handler \
  --zip-file fileb://lambda/redactor.zip

echo "Creating standard S3 Access Point..."
aws s3control create-access-point \
  --account-id <your-account-id> \
  --name raw-data-access-point \
  --bucket my-object-lambda-demo

echo "Creating Object Lambda Access Point..."
aws s3control create-object-lambda-access-point \
  --account-id <your-account-id> \
  --name redact-data-access-point \
  --configuration file://object-lambda-config.json

echo "Setup complete. To test run:"
echo "aws s3api get-object --bucket arn:aws:s3-object-lambda:<region>:<your-account-id>:accesspoint/redact-data-access-point --key user-data.json output.json"
