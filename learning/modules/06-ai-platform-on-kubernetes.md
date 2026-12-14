---
type: module
status: planned        # planned | active | done | skipped
order: 6
start: 2027-03-29
end: 2027-04-09
skills: [aiplat, k8s, otel]
project: projects/aks-ai-gateway
---

# AI platform on Kubernetes

**Outcome:** One gateway in front of two model backends, with per-team token limits and a cost and latency dashboard.

## Checkpoints
(These mirror the training page, which is where you tick them.)
- [ ] Route two model backends through the gateway on AKS or kind
- [ ] Per-team token rate limits
- [ ] OTel collector with token and latency metrics on a dashboard
- [ ] Cost-per-team estimate in the README

## Resources
- [Envoy AI Gateway](https://aigateway.envoyproxy.io/docs)
- [Token rate limiting](https://aigateway.envoyproxy.io/docs/capabilities/traffic/usage-based-ratelimiting)
- [vLLM on Kubernetes](https://docs.vllm.ai/en/stable/deployment/k8s/)
- [OTel gen_ai attributes](https://opentelemetry.io/docs/specs/semconv/attributes-registry/gen-ai/)
- [OTel on Kubernetes](https://opentelemetry.io/docs/platforms/kubernetes/getting-started/)

Project notes: [projects/aks-ai-gateway](../../projects/aks-ai-gateway/README.md)

## Session notes
### YYYY-MM-DD
- 

## What tripped me up
- 

## What I'd say in an interview
Two or three sentences: what I built or learned, one decision and its trade-off, and the result.
