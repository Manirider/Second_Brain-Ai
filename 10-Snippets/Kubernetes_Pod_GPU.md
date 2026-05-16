tags: [snippet, kubernetes, gpu, mlops]
created: 2026-05-15
# 📝 Snippet: Kubernetes Pod with GPU NodeSelector

> YAML snippet for scheduling ML workloads onto GPU-enabled Kubernetes nodes using taints, tolerations, and resource requests.

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: llm-inference-engine
  labels:
    app: llm-inference
spec:
  replicas: 2
  selector:
    matchLabels:
      app: llm-inference
  template:
    metadata:
      labels:
        app: llm-inference
    spec:
      containers:
      - name: vllm-server
        image: vllm/vllm-openai:latest
        command: ["python3", "-m", "vllm.entrypoints.openai.api_server"]
        args: ["--model", "mistralai/Mistral-7B-Instruct-v0.2", "--gpu-memory-utilization", "0.9"]
        ports:
        - containerPort: 8000
        resources:
          limits:
            nvidia.com/gpu: 1
          requests:
            nvidia.com/gpu: 1
      
      nodeSelector:
        accelerator: nvidia-tesla-t4
      
      tolerations:
      - key: "sku"
        operator: "Equal"
        value: "gpu"
        effect: "NoSchedule"

```

