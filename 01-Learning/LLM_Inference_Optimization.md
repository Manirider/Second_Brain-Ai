tags: [ai, llm, inference]
created: 2026-05-15
status: active
difficulty: advanced
domain: ai-engineering
related:
  - RAG_Architecture
  - Model_Deployment
  - MLOps_Lifecycle
# 🧪 LLM Inference Optimization: Getting Speed from Intelligence

## 📖 Definition
LLM Inference Optimization is the discipline of making large language models respond **faster** and use **fewer resources** in production, without significant degradation in output quality.

## 🧮 Why Inference Is Hard

For a 7B parameter model (e.g., Llama 3.2 8B):
```
Parameters: 7,000,000,000
FP16 Weight Size: 7B × 2 bytes = 14 GB
FP32 Weight Size: 7B × 4 bytes = 28 GB

Per-token generation requires:
- Full forward pass through all layers
- Attention over entire context window
- Sampling from vocabulary (32K+ tokens)
```

The bottleneck isn't compute — it's **memory bandwidth**. Moving 14GB of weights from VRAM to GPU cores for every token is the actual constraint. This is called being **memory-bound**.

## ⚡ Optimization Techniques

### 1. Quantization (Reduce Precision)

| Precision | Size per Param | Quality Loss | Speed Gain |
|:---|:---|:---|:---|
| FP32 | 4 bytes | Baseline | Baseline |
| FP16 | 2 bytes | Negligible | ~2x |
| INT8 (GPTQ) | 1 byte | Minor | ~3-4x |
| INT4 (AWQ/GGUF) | 0.5 bytes | Moderate | ~5-6x |

```bash
ollama run llama3.2

```

> [!IMPORTANT]
> In this vault, Ollama automatically serves Q4-quantized models. This means we get usable 8B-parameter inference on a machine with 8GB RAM. The quality tradeoff is ~2-3% on benchmarks — worth it for local, private inference.

### 2. KV Cache (Avoid Recomputation)
```
Token 1: Compute K₁, V₁ → Store in cache
Token 2: Compute K₂, V₂ → Attend to [K₁K₂, V₁V₂] from cache
Token 3: Compute K₃, V₃ → Attend to [K₁K₂K₃, V₁V₂V₃]
...
No recomputation of previous tokens' keys/values!
```
**Memory Cost**: KV cache grows linearly with context length. For a 7B model at 4K context: ~2GB of VRAM just for cache.

### 3. Continuous Batching
Traditional batching waits for all sequences in a batch to finish:
```
Sequence A: [Done after 50 tokens]
Sequence B: [Done after 200 tokens]
→ GPU idle for 150 tokens waiting for B while A is done
```

**Continuous Batching** (vLLM, TGI): Immediately fills the completed slot with a new request:
```
Sequence A: [Done] → Sequence C starts immediately
Sequence B: [Continues...]
→ GPU always saturated
```

### 4. Speculative Decoding
Use a tiny "draft" model (1B) to generate candidate tokens, then verify with the large model (7B) in a single forward pass:
```
Draft model generates: "The cat sat on the ___"
Draft proposes: ["mat", "floor", "chair"]
Large model verifies in ONE pass: "mat" ✅, accepts

Result: 3 tokens verified in 1 large-model forward pass
Speedup: ~2-3x with matching quality
```

### 5. Flash Attention
Reduces attention computation from O(N²) memory to O(N):
```python
attn = softmax(Q @ K.T / sqrt(d)) @ V

output = flash_attn_func(Q, K, V)

```

## 📊 Benchmark: Ollama on This Vault's Setup

| Configuration | Tokens/sec | RAM Usage | Quality |
|:---|:---|:---|:---|
| Llama 3.2 8B Q4 (CPU) | ~8-12 t/s | 5.5 GB | Good |
| Llama 3.2 8B Q4 (GPU) | ~40-60 t/s | 5.5 GB VRAM | Good |
| Llama 3.2 8B Q8 (GPU) | ~25-35 t/s | 9 GB VRAM | Better |
| Llama 3.2 8B FP16 (GPU) | ~15-25 t/s | 14 GB VRAM | Best |

## ⚠️ Common Mistakes
- **Context window ≠ optimal context**: Just because a model supports 128K tokens doesn't mean you should stuff 128K tokens. Quality degrades past ~4K for most 8B models ("Lost in the Middle").
- **Ignoring TTFT vs TPS**: Time-To-First-Token (TTFT) matters for UX. A model can have high TPS but terrible TTFT if the prompt is very long.
- **Over-quantizing**: INT2/INT3 quantization makes models incoherent. Q4_K_M is the sweet spot for most use cases.

## 🧠 Human Insight
I used to chase the largest model I could run locally. Then I realized that a well-tuned 8B model with proper RAG context retrieval consistently outperforms a poorly-prompted 70B model. The intelligence ceiling of a system is set by the **weakest link in the pipeline**, not the strongest component.

## 🔗 Related Notes
- [[RAG_Architecture|Context Window Management in RAG]]
- [[Model_Deployment|Deployment Infrastructure]]
- [[Vector_Embeddings|Embedding Model Considerations]]

