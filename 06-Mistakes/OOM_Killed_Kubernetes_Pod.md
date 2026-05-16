tags: [mistake, kubernetes, infrastructure, debugging]
created: 2026-05-15
status: resolved
severity: critical
domain: devops
related:
  - System_Design_Fundamentals
  - Docker_Networking
# ⚠️ Mistake: OOMKilled Kubernetes Pod during ML Inference

### Goal
Deploy a HuggingFace Transformer model in a Kubernetes cluster to handle batch inference requests.

### Problem
The Kubernetes pod would run successfully for 10-15 minutes, process a few batch requests, and then abruptly crash and restart.

### Error Message
```bash
$ kubectl describe pod ml-inference-worker-xyz
State:          Terminated
Reason:         OOMKilled
Exit Code:      137

```

### Root Cause
The ML framework (PyTorch) was lazily loading tensors into system RAM. When multiple concurrent requests arrived, PyTorch spawned worker threads that duplicated the model in memory. The container's memory usage spiked to 10GB, exceeding the Kubernetes `resources.limits.memory` set to `8Gi`. The Linux kernel OOM (Out Of Memory) killer immediately sent a `SIGKILL` (Exit 137) to the process.

### Fix
1. **Increased Memory Limits**: Bumped the limit to `16Gi`.
2. **Fixed Concurrency**: Modified the inference server (FastAPI) to use a bounded thread pool / semaphore to strictly limit concurrent model executions to 2.
3. **Memory Profiling**: Used `tracemalloc` in Python to ensure tensors were being garbage collected properly after the request finished.

### Lesson Learned
Never blindly set Kubernetes limits for ML workloads without load-testing. Unlike standard web servers that use a few megabytes per request, ML inference memory scales linearly and aggressively with batch size and concurrency.

### Prevention Strategy
1. Always load-test ML containers locally using `docker run -m 8g` to simulate the Kubernetes memory limit before deploying.
2. Implement strict concurrency limits in the application code. A web server should return `429 Too Many Requests` rather than crashing the entire pod.

### Related Concepts
- [[01-Learning/FastAPI_Production]]
- [[01-Learning/Docker_Networking]]

## TL;DR
A post-mortem detailing a Kubernetes `OOMKilled` (Exit 137) failure caused by unbounded concurrent ML inference requests exceeding pod memory limits, resolved by increasing limits and implementing application-level concurrency controls.

