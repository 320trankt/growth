---
type: project
status: idea           # idea | building | shipped | paused | archived
kind: portfolio        # portfolio | personal | work-pattern
skills: [iac, aws, go]
started:
public_repo:           # https://github.com/320trankt/...
---

# Terraform-on-AWS mini platform

## Why
About a quarter of postings ask for AWS. This proves my IaC carries over, and that I write Go.

## Scope
- In: VPC and container-service modules with remote state; keyless CI through OIDC; a Go CLI that reports drift.
- Out: Multi-account landing zone.

## Stack
- OpenTofu
- AWS
- GitHub Actions OIDC
- Go

## Milestones
- [ ] Modules with remote state
- [ ] OIDC deploys, no stored keys
- [ ] Go drift CLI

## Links
- Working notes: [notes.md](notes.md)
- Decisions: [decisions/](decisions/)
