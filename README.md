# growth

Kevin Tran's private notebook for learning and career growth as a platform and DevOps engineer.

- **Progress** (skill levels, checkpoints, hours) lives on the training page, not here.
- **Knowledge** lives here: what I learned, how I did it, and why I chose what I chose.
- **Public proof** lives in each project's own public repo. Notes graduate there when they're ready.

## Map

| Folder | What goes in it | Grows by |
|---|---|---|
| `inbox.md` | Quick capture during a session. Empty it weekly. | Appending lines |
| `learning/modules/` | One note per learning-path module | One file per module |
| `learning/concepts/` | One note per idea worth keeping (etcd restore, KQL joins, MCP transports) | One file per concept |
| `learning/certs/` | Exam plan, gap map and post-exam notes per cert | One file per cert |
| `learning/til.md` | Today-I-learned list. One line each, newest first | Appending lines |
| `projects/` | Working notes for portfolio and personal projects | One folder per project |
| `career/stories/` | Interview stories in STAR form, tied to skills | One file per story |
| `career/brag-doc.md` | Running log of wins, with numbers | Appending lines |
| `career/reviews/` | Weekly and quarterly reviews | One file per review |
| `career/resumes/` | Links to resume versions and what each is for | Editing |
| `decisions/` | Personal decision records: certs, tools, direction | One numbered file each |
| `templates/` | Starting points for every note type | Rarely |

## Conventions

- Every note starts with YAML frontmatter. `type` and `status` are required. `skills` uses the training page's skill ids (below), so notes and progress line up.
- File names are lowercase-kebab-case. Modules are prefixed with their order (`03-evals-and-guardrails.md`). Decisions are numbered (`0001-...`).
- Link with relative Markdown links, `[etcd restore](../concepts/etcd-backup-restore.md)`, so they work on GitHub and in Obsidian or VS Code.
- New notes come from `scripts/new.sh <type> <slug>`, never from a blank file.
- Nothing secret. No tokens, internal hostnames, employer code or customer data. Describe work patterns, not work internals.

### Skill ids

| id | Skill |
|---|---|
| `cicd` | CI/CD and GitOps |
| `portal` | Developer portal (Backstage) |
| `azure` | Azure (Pipelines, Bicep, KQL) |
| `k8s` | Kubernetes operations |
| `iac` | Infrastructure as code |
| `agentic` | Agentic engineering |
| `mcp` | MCP and tool integration |
| `evals` | Agent evals and guardrails |
| `aiplat` | AI platform operations |
| `otel` | Observability (OpenTelemetry) |
| `go` | Go |
| `pyts` | Python and TypeScript |
| `aws` | AWS |
| `design` | Platform system design |

Add a new id here first, then on the training page, when a new skill track starts.

## Rhythm

- **Each study block (Mon–Wed, 7–8 pm):** spend the last 10 minutes on the module note. Add a `til.md` line if something clicked.
- **Weekly (Friday, 15 min):** empty `inbox.md` into concept notes, add wins to `brag-doc.md`, and write a short weekly review.
- **When a module ends:** fill in its "What I'd say in an interview" section and promote anything reusable into a concept or story.
- **Quarterly:** write a quarterly review, revisit `decisions/`, and refresh `career/resumes/`.

## Adding a personal or portfolio project

```sh
scripts/new.sh project my-new-thing
```

This creates `projects/my-new-thing/` with a README, `notes.md` and a `decisions/` folder. Add a row to `projects/README.md`. When the project gets its own public repo, link it in the project README and move polished docs there. The working notes stay here.
