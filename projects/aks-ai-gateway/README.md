---
type: project
status: idea           # idea | building | shipped | paused | archived
kind: portfolio        # portfolio | personal | work-pattern
skills: [aiplat, k8s, otel]
started:
public_repo:           # https://github.com/320trankt/...
---

# AI gateway on AKS

## Why
Platform teams are asked to run platforms for AI. This proves routing, quotas, observability and cost for model traffic.

## Scope
- In: One endpoint in front of a hosted model and a small self-hosted model; per-team token limits; cost and latency dashboard.
- Out: Training workloads; GPU tuning.

## Stack
- AKS or kind
- Envoy AI Gateway
- vLLM
- OpenTelemetry
- Helm

## Milestones
- [ ] Two backends behind the gateway
- [ ] Per-team token limits
- [ ] OTel dashboard
- [ ] Cost-per-team estimate

## Links
- Working notes: [notes.md](notes.md)
- Decisions: [decisions/](decisions/)
