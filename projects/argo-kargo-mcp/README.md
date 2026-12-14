---
type: project
status: idea           # idea | building | shipped | paused | archived
kind: portfolio        # portfolio | personal | work-pattern
skills: [mcp, evals, cicd, pyts]
started:
public_repo:           # https://github.com/320trankt/...
---

# MCP server for Argo CD and Kargo

## Why
Agents need safe, scoped access to delivery systems. This proves I can give them read access and one guarded write path, and measure how well it works.

## Scope
- In: Read tools for app health, sync status and freight; one promote tool behind a confirmation; an eval suite in CI.
- Out: Write tools beyond promote; multi-cluster auth.

## Stack
- TypeScript
- MCP TypeScript SDK
- Argo CD API
- Kargo
- Claude Code

## Milestones
- [ ] Read tools working against a local cluster
- [ ] Guarded promote tool
- [ ] 20-task eval suite in CI with a pass rate
- [ ] Public repo with README and demo GIF

## Links
- Working notes: [notes.md](notes.md)
- Decisions: [decisions/](decisions/)
