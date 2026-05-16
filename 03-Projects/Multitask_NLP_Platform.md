tags: [project, nlp, ai-engineering]
created: 2026-05-15
status: active
priority: high
domain: ai-engineering
related:
  - RAG_Architecture
  - FastAPI_Production
  - MLOps_Pipeline
# 🗣️ Project: Multitask NLP Platform

## 📋 Problem Statement
NLP tasks (sentiment analysis, NER, summarization, classification) are typically served as separate models, each requiring its own API, infrastructure, and maintenance. This project unifies them under a single, scalable platform using multi-task learning.

## 🏗️ Core Architecture

```
Client Request
    ↓
[API Gateway (Rate Limiting + Auth)]
    ↓
[FastAPI Dispatcher]
    ├── /sentiment  → [Multitask Head: Sentiment]
    ├── /ner        → [Multitask Head: NER]
    ├── /summarize  → [Multitask Head: Summarization]
    └── /classify   → [Multitask Head: Classification]
              ↓
    [Shared Encoder: DeBERTa-v3-base]
              ↓
    [Task-Specific Output Heads]
```

## 🛠️ Tech Stack
- **Core Model**: DeBERTa-v3-base (shared encoder)
- **Training Framework**: PyTorch + HuggingFace Transformers
- **Serving**: FastAPI + Triton Inference Server
- **Optimization**: ONNX Export + TensorRT
- **API Layer**: Kong Gateway

## 📐 Key Design Decisions

### Multi-Task vs. Ensemble
Chose a **single shared encoder** over an ensemble because:
1. **Memory**: 1 model in GPU VRAM instead of 4.
2. **Latency**: One forward pass for all tasks.
3. **Training Signal**: Tasks improve each other (shared representations).

**Tradeoff Accepted**: A multi-task model is slightly less accurate on each individual task than a task-specific fine-tuned model. The 2-3% accuracy drop is acceptable for a 75% infrastructure cost reduction.

### ONNX Export Strategy
The model is exported to ONNX for cross-platform inference:
```python
torch.onnx.export(
    model,
    dummy_input,
    "multitask_nlp.onnx",
    opset_version=17,
    dynamic_axes={"input_ids": {0: "batch_size", 1: "sequence"}}
)

```

## 📈 Performance Metrics
- **Inference Latency (P50)**: 34ms (GPU), 210ms (CPU with ONNX)
- **Throughput**: 1,200 requests/second on A100
- **NER F1**: 0.91 (CoNLL-2003)
- **Sentiment Accuracy**: 93.4% (SST-2)

## 🔒 Security Considerations
- JWT authentication on all endpoints.
- Input sanitization to prevent prompt injection on the summarization endpoint.
- Response length limits to prevent denial-of-service via long text generation.

## 💡 Lessons Learned
- ONNX export is not always zero-shot. Some custom PyTorch ops don't translate cleanly. Always validate outputs against the original PyTorch model post-export.
- Triton's dynamic batching can cause very high tail latency under heterogeneous request sizes. Fixed by grouping requests by sequence length.

## 🔮 Future Improvements
- [ ] Add multilingual support via XLM-RoBERTa backbone.
- [ ] Implement prompt-based inference (instruction tuning) as an additional "task head."

## 🔗 Related Notes
- [[01-Learning/RAG_Architecture|How NLP Feeds into RAG]]
- [[01-Learning/FastAPI_Production|Serving Infrastructure]]

