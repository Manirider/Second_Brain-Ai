tags: [mistake, deployment, performance]
created: 2026-05-15
status: resolved
severity: high
related:
  - FastAPI_Production
  - MLOps_Pipeline
  - Model_Deployment
# ⚠️ Mistake: API Latency Spike — Model Loading on Every Request

### Goal
Deploy the NLP sentiment analysis model as a FastAPI endpoint for real-time inference, targeting < 100ms P99 latency.

### Problem
After initial deployment, latency was acceptable at ~80ms for the first few requests. But monitoring showed periodic **spikes to 8-12 seconds** every ~5 minutes under moderate load (50 QPS). Users reported "freezing" in the UI during these spikes.

### Root Cause
The model was being loaded inside the route handler function:

```python
@app.post("/predict")
async def predict(text: str):
    model = SentimentModel.from_pretrained("distilbert-base")
    return model.predict(text)

```

Python's garbage collector was reclaiming the model object between requests (no persistent reference). Under load, consecutive requests would trigger re-loading, and GC pauses compounded the latency.

### Fix
Used FastAPI's `lifespan` pattern to load the model once at startup:

```python
@asynccontextmanager
async def lifespan(app: FastAPI):
    app.state.model = SentimentModel.from_pretrained("distilbert-base")
    yield
    del app.state.model

app = FastAPI(lifespan=lifespan)

@app.post("/predict")
async def predict(text: str):
    return app.state.model.predict(text)

```

**Result**: P99 latency dropped from 8-12s to 45ms. The periodic spikes completely disappeared.

### Lesson Learned
**Initialization-heavy resources (ML models, DB connections, clients) must be loaded at application startup, not per-request.** This seems obvious in retrospect, but the FastAPI tutorial examples use inline initialization for simplicity, and it's easy to copy-paste your way into production disasters.

The `lifespan` pattern in FastAPI (or `@app.on_event("startup")` in older versions) exists specifically for this purpose.

### Prevention Strategy
1. Code review checklist item: "Are any heavy resources initialized inside route handlers?"
2. Add a startup log: `"Model loaded: {model_name}, size: {params}M params"` — if you don't see this log, the model isn't pre-loaded.
3. Load test with > 10 QPS before any deployment to surface per-request initialization patterns.

### 🧠 Human Reflection
This was a humbling reminder that **performance bugs are often not algorithmic — they're architectural.** No amount of GPU optimization would fix a model that's being loaded from disk on every request. The fix was 10 lines of code. The debugging was 4 hours of staring at flame graphs.

