# S3 Object Lambda Redactor Demo

This project demonstrates how to use **Amazon S3 Object Lambda** to redact sensitive information (emails and SSNs) from an S3 object dynamically at retrieval time — without changing the original data.

---

## Project Structure

```
s3-object-lambda-redactor/
├── lambda/
│   └── redactor.py            # Lambda function code
├── s3_bucket/
│   └── user-data.json         # Sample S3 object
├── object-lambda-config.json  # Object Lambda access point config
└── deploy.sh                  # Deployment script (bash)
```

---

## Prerequisites

- AWS CLI configured with appropriate permissions
- IAM role ARN for Lambda execution (`lambda-execution-role`)
- AWS Account ID and AWS Region
- Python 3.x and zip installed (for packaging Lambda)

---

## Deployment Steps

1. **Edit the placeholders** in `deploy.sh` and `object-lambda-config.json` files:

   - Replace `<your-account-id>` with your AWS Account ID
   - Replace `<region>` with your AWS Region (e.g., `us-east-1`)
   - Replace `<lambda-execution-role>` with the ARN of an IAM role with Lambda execution permissions

2. **Run the deployment script**:

   ```bash
   ./deploy.sh
   ```

   This will:

   - Create an S3 bucket (`my-object-lambda-demo`)
   - Upload `user-data.json` to the bucket
   - Package and create the Lambda redactor function
   - Create a standard S3 Access Point (`raw-data-access-point`)
   - Create an S3 Object Lambda Access Point (`redact-data-access-point`) configured to use the Lambda function

---

## Testing the Setup

To retrieve the redacted object via the Object Lambda Access Point, run:

```bash
aws s3api get-object \
  --bucket arn:aws:s3-object-lambda:<region>:<your-account-id>:accesspoint/redact-data-access-point \
  --key user-data.json \
  output.json
```

Open `output.json` and confirm that email addresses and SSNs are replaced with `[REDACTED_EMAIL]` and `[REDACTED_SSN]`.

---

## Cleanup

To remove the resources (Lambda function, S3 bucket, access points), delete them manually via AWS Console or CLI.

Example to delete Lambda function:

```bash
aws lambda delete-function --function-name RedactS3Object
```

---

## Notes

- This demo uses Python 3.12 runtime for Lambda; adjust if necessary.
- The redaction logic uses simple regex and can be extended to more complex transformations.
- Modify the S3 bucket name in `deploy.sh` if needed.
- For production, consider adding proper IAM policies and security controls.

---

## Learn More

- [Amazon S3 Object Lambda Documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/transforming-objects.html)  
- [AWS Lambda Developer Guide](https://docs.aws.amazon.com/lambda/latest/dg/welcome.html)

---

Feel free to raise issues or contribute enhancements!

---

*Happy coding!*
