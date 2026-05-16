tags: [project, data-engineering, python, pipeline]
created: 2026-05-15
status: complete
priority: high
domain: data-engineering
related:
  - System_Design_Fundamentals
  - Distributed_Systems
# Project: Distributed Web Scraper and ETL Pipeline

## What is it?
A distributed web scraping architecture using Apache Airflow for orchestration, Celery workers for parallel execution, and PostgreSQL/Elasticsearch for the ETL (Extract, Transform, Load) storage layer.

## Why it matters in production
Scraping 1,000 pages synchronously takes hours and is brittle. Scraping 1,000,000 pages requires distributed workers, exponential backoff, proxy rotation, and robust state management.

## The Concept
Like organizing a massive warehouse inventory. One person (synchronous) takes years. Hiring 500 workers (Celery) with walkie-talkies communicating to a central manager (Airflow) gets it done in a day, provided they don't all crash into each other.

## Under the Hood
1. **Orchestration**: Airflow DAG triggers the daily scrape job.
2. **Queue**: Airflow pushes URLs to a RabbitMQ message broker.
3. **Workers**: A fleet of Python Celery workers pulls URLs, executes HTTP requests (using proxy rotation to avoid rate limits), and parses the DOM using BeautifulSoup/Scrapy.
4. **Transform & Load**: Parsed data is pushed to a Kafka topic. A consumer cleans the data and loads structured JSON into PostgreSQL (for relational integrity) and Elasticsearch (for full-text search).

## Implementation Example
```python
from celery import Celery
import requests
from bs4 import BeautifulSoup

app = Celery('scraper', broker='amqp://guest@localhost//')

@app.task(bind=True, max_retries=3)
def scrape_url(self, url):
    try:
        response = requests.get(url, proxies=get_proxy(), timeout=5)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.text, 'html.parser')
        data = extract_entities(soup)
        
        kafka_producer.send('scraped-data', data)
        return {"status": "success", "url": url}
    except Exception as e:
        self.retry(exc=e, countdown=2 ** self.request.retries)

```

## Where things go wrong
- **Ignoring Rate Limits**: Aggressively hitting a server without `time.sleep` or proxy rotation results in an IP ban within minutes.
- **State Loss**: If a worker dies mid-scrape, the URL is lost if RabbitMQ doesn't enforce message acknowledgments (acks). 

## How to discuss this in interviews
If discussing web scraping in a system design interview, immediately pivot to distributed queues and failure modes. Interviewers want to know what happens when a worker crashes or a target website goes offline.

## Related Concepts
- [[01-Learning/Distributed_Systems]]
- [[03-Projects/Project_Real_Time_Fraud_Detection]]

## My Experience
I originally built this with a single Python loop. It took 14 hours. Moving to Celery brought it down to 12 minutes, but managing the RabbitMQ queue and Celery worker health was significantly harder than the actual scraping logic.

## What I'm exploring next
Explore Kubernetes KEDA (Kubernetes Event-driven Autoscaling) to automatically scale Celery workers based on the depth of the RabbitMQ queue.

## TL;DR
A scalable, fault-tolerant ETL pipeline architecture utilizing Apache Airflow, Celery, and RabbitMQ to perform distributed web scraping and data ingestion into Elasticsearch and PostgreSQL.

