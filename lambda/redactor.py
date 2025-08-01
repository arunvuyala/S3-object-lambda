import boto3
import re

def lambda_handler(event, context):
    s3 = boto3.client('s3')
    ctx = event['getObjectContext']
    route = ctx['outputRoute']
    token = ctx['outputToken']

    obj = s3.get_object(Bucket=event['bucket']['name'], Key=event['object']['key'])
    content = obj['Body'].read().decode('utf-8')

    # Redact email and SSN
    content = re.sub(r'\b[\w\.-]+@[\w\.-]+\.\w+\b', '[REDACTED_EMAIL]', content)
    content = re.sub(r'\b\d{3}-\d{2}-\d{4}\b', '[REDACTED_SSN]', content)

    s3.write_get_object_response(Body=content, RequestRoute=route, RequestToken=token)
    return {'status_code': 200}
