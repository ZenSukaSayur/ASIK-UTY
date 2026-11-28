# AGENTS.md — Orchestration

Multi-agent workflow for the ASIK project in this workspace.

## Roles

| Agent | File | Owns | Model |
|---|---|---|---|
| designer | `.omp/agents/designer.md` | Requirements, user flows, specs, visual/interaction design | `@plan` |
| backend | `.omp/agents/backend.md` | APIs, services, schema/migrations, jobs, auth, infra | `@task` |
| frontend | `.omp/agents/frontend.md` | Components, styling, client state, a11y, responsive | `@task` |
| qa | `.omp/agents/qa.md` | Test planning/writing, regression, acceptance checks | `@task` |
| reviewer | `.omp/agents/reviewer.md` | Diff correctness/security review | `@slow` |
| security-reviewer | `.omp/agents/security-reviewer.md` | Read-only security findings | `@slow` |
| scout | `.omp/agents/scout.md` | Fast read-only codebase research | `@smol` |

## Flow

1. **Plan**: user goal → `designer` produces requirements/flows/spec + acceptance criteria.
2. **Implement**: `backend` + `frontend` implement per spec. Contract changes: backend edits contract doc; frontend consumes; qa verifies. No unilateral scope changes.
3. **Verify**: `qa` runs tests + acceptance checks. `reviewer` reviews diff. `security-reviewer` reviews security-sensitive changes.
4. **Handoff**: each agent returns a structured result; next agent reads it as input; conflicts go through the orchestrator (main agent).

## Handoff format

Each agent result includes: goal, changed/affected files, decisions made, open questions, verification results, blockers.

## Rules

- One agent = one role; agents stay in their scope and flag cross-role work.
- Agents do not edit files outside their scope without explicit task authorization.
- No fabricated requirements, tests, or claims; evidence required.
- QA gate before delivery: acceptance criteria checked, tests pass, diff reviewed.
