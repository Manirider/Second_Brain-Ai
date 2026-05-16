tags: [idea, agents, finance, ai]
created: 2026-05-15
status: idea
priority: low
domain: ai-engineering
related:
  - RAG_Architecture
  - REST_API_Design
# Idea: Autonomous Personal Finance Agent

## What is it?
An AI agent that securely connects to bank APIs (via Plaid), ingests daily transactions, categorizes them using an LLM, and provides weekly proactive Slack alerts if spending deviates from historical vector embeddings of "normal" behavior.

## Why it matters in production
Standard budgeting apps (Mint, YNAB) require heavy manual categorization and look backwards. An agentic approach uses semantic understanding of merchants to auto-categorize and proactively warn.

## The Concept
It's like having a financial advisor who watches your credit card in real-time and taps you on the shoulder saying, "You usually don't spend $80 on coffee by Wednesday, maybe slow down."

## Under the Hood
The workflow:
1. **Cron Job**: Triggers a daily sync via Plaid API.
2. **LLM Processing**: Raw transaction strings (e.g., "SQ *LOCAL ROASTERS") are passed to `llama3.2` to semantically map to a strict category enum (`DINING`, `GROCERIES`, `UTILITIES`).
3. **Anomaly Detection**: Compare current week's spending vector against the historical 12-week moving average.
4. **Action**: If anomaly > 2 standard deviations, trigger a webhook to send a Slack/Discord notification.

## Implementation Example
```python
def categorize_transaction(raw_text):
    prompt = f"""
    You are a strict financial categorizer. 
    Map the transaction '{raw_text}' to exactly one of the following: 
    [GROCERIES, DINING, RENT, ENTERTAINMENT, UTILITIES, UNKNOWN].
    Return ONLY the category name.
    """
    return llm.invoke(prompt)

```

## Where things go wrong
- **Hallucinating Categories**: If the LLM is not heavily temperature-constrained (T=0) and instructed to output strictly from the enum, it will invent categories like "COFFEE_SHOP", breaking the database schema.

## How to discuss this in interviews
Proposing an agentic workflow over a traditional rule-based system shows forward-thinking. Be prepared to discuss the security implications (SOC2, PII) of passing financial data to an LLM.

## Related Concepts
- [[01-Learning/RAG_Architecture]]
- [[01-Learning/REST_API_Design]]

## My Experience
I currently spend 2 hours a month manually fixing YNAB categories. Automating this would save time, but I am extremely hesitant to send my raw financial data to a cloud API like OpenAI. This is a perfect use case for local inference via Ollama.

## What I'm exploring next
Research the Plaid API rate limits and Webhook architecture for real-time transaction ingestion.

## TL;DR
A concept for an LLM-powered financial agent that automates transaction categorization and performs semantic anomaly detection on personal spending habits, utilizing local AI for maximum privacy.

