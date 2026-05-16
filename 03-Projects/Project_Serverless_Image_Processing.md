tags: [project, serverless, aws, architecture]
created: 2026-05-15
status: complete
priority: medium
domain: backend-engineering
related:
  - System_Design_Fundamentals
  - REST_API_Design
# Project: Serverless Image Processing Pipeline

## What is it?
An event-driven, serverless architecture using AWS S3, EventBridge, and AWS Lambda to automatically generate thumbnails, compress images, and extract EXIF metadata the moment a user uploads a photo.

## Why it matters in production
Processing images synchronously on a main web server blocks threads and causes timeouts. Offloading this to a serverless pipeline ensures infinite scalability and isolates the heavy compute workload.

## The Concept
Like dropping off a roll of film at a developer. You hand it over (upload to S3), and you immediately leave (API returns 200 OK). The developer works in the back room (Lambda) and texts you when the prints (thumbnails) are ready.

## Under the Hood
Architecture:
1. **Upload**: Client requests a Pre-Signed S3 URL from the API and uploads the raw image directly to the `raw-images` S3 bucket.
2. **Trigger**: S3 triggers an EventBridge event.
3. **Compute**: EventBridge invokes a Python Lambda function.
4. **Processing**: Lambda uses `Pillow` to resize the image to 256x256 and compress it.
5. **Storage**: Lambda writes the thumbnail to the `processed-images` S3 bucket and updates a DynamoDB record with the file paths.

## Implementation Example
```python
import boto3
from PIL import Image
import io

s3 = boto3.client('s3')

def lambda_handler(event, context):
    bucket = event['detail']['bucket']['name']
    key = event['detail']['object']['key']
    
    file_byte_string = s3.get_object(Bucket=bucket, Key=key)['Body'].read()
    img = Image.open(io.BytesIO(file_byte_string))
    
    img.thumbnail((256, 256))
    
    buffer = io.BytesIO()
    img.save(buffer, "JPEG")
    buffer.seek(0)
    s3.put_object(Bucket='processed-images', Key=f"thumb_{key}", Body=buffer)
    
    return {"status": "success"}

```

## Where things go wrong
- **Lambda Timeout**: Not increasing the default 3-second timeout for Lambda. Image processing takes 5-10 seconds.
- **Infinite Loops**: Configuring the Lambda to write the thumbnail back into the *same* bucket that triggered it, causing an infinite scaling loop that spikes the AWS bill.

## How to discuss this in interviews
Be prepared to discuss cold starts. A Senior engineer must know that Python/Node Lambda cold starts are 200-500ms, while Java/C# can be several seconds, impacting the end-user experience if the pipeline is user-facing.

## Related Concepts
- [[01-Learning/Distributed_Systems]]
- [[03-Projects/Multitask_NLP_Platform]]

## My Experience
The infinite loop mistake actually happened to me. I racked up a $400 AWS bill in 2 hours before the billing alert triggered. Always use separate buckets for input and output in serverless pipelines.

## What I'm exploring next
Look into AWS Step Functions to orchestrate more complex multi-step pipelines (e.g., Image Resize -> AI Moderation -> Watermarking).

## TL;DR
A highly scalable, asynchronous serverless architecture utilizing S3 object triggers and AWS Lambda to decouple heavy image processing workloads from the primary application server.

