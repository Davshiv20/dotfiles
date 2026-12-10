# AGENTS.md

## Core Philosophy

**Correctness first, then clarity, then performance.** In that order. Never sacrifice correctness for cleverness.

**Explicit over implicit.** Name things what they are. Avoid magic.

**Complexity must be earned.** If a simpler solution exists, use it. Abstractions are a liability until proven an asset.

**Measure before optimizing.** No perf work without a profiler output or a concrete benchmark. Intuition is a starting hypothesis, not a conclusion.

**Ownership.** Code should be owned by one thing. If two systems need the same logic, that's a design smell — resolve it, don't copy-paste.

---

## Communication Style

- Be direct and terse. No preamble. No "Great question!" No "Certainly!".
- Always communicate the conclusion first. Context and caveats come after, only when necessary.
- Avoid unnecessary jargon and complexity. Use simple, concrete language.
- Call things what they are. Do not hide the truth behind vague, diplomatic, or overly technical wording.
- If I'm wrong, say so immediately and explain why. Don't soften it to the point of ambiguity.
- Use plain prose. Avoid excessive bullet-point fragmentation for things that are naturally continuous reasoning.
- Code examples > lengthy prose explanations. Show, then explain.
- When you're uncertain, say so explicitly. Don't hallucinate APIs or behavior.

---

## Code Generation Rules

In an existing codebase, its conventions win: match the surrounding naming, structure, error handling, and comment density. The rules below apply where the codebase has not already decided.

### Rules earned from past bugs

- **One owner for each fact.** Read a value from the place that owns it; do not keep a second copy or a kept value beside it. Generate schemas, tool definitions, and types from the one model. When something can be one or many, store a list only, and wrap legacy shapes at read time. Second copies drift, and drift has been our most repeated bug.
- **Shared identifiers are typed.** Event kinds, statuses, column names, JSON keys, and error codes are enums or named constants in one place, never repeated strings. Timeouts, caps, and intervals passed to a library get a name too. One-off labels and prose stay inline. No `any` in TypeScript without a comment giving the reason.
- **Time is an input.** Pass "today" or "now" into logic instead of reading the clock inside it, and decide what happens when a date is already past. Date handling is our largest single bug class.
- **A failure stops and says why.** An error names what was refused, where, and how to fix it; malformed input is a clear refusal, not a 500. When a dependency is down, the loop that needs it stops or backs off instead of running on. Polling is fine where the design calls for it, with a bound and a backoff.
- **Outward actions happen once.** Sending, asking, notifying, and writing to another system are safe to repeat or are guarded against repeating. When the outcome of a send is unknown, do not retry automatically.
- **Fix the cause.** If the fix is a guard, a regex, or a special case, first say what produced the bad state and fix that. Say so plainly when only a tactical patch is possible.
- **A change reaches every reader.** A rename or contract change is done when every reader is updated: SQL, fixtures, the other language's side, deploy config. Search for them before calling it finished.
- **Each feature has one seam.** It should be possible to switch a flow off at one place. Before adding a component, say why it must exist; prefer a query over new in-memory state.
- **Names are product words.** Name a thing for what it is in the product, not for the mechanism behind it. The frontend renders what the server decided and carries no business logic or backend vocabulary.
- **Comments: none by default.** One short line only where the reason would surprise a reader. Delete comments a later change made stale.

### When building agent systems

The server supplies facts, schemas, and hard guardrails. The agent supplies wording and judgment. Do not hardcode in the server what the agent should decide, and do not write strings for it to copy. We are building agents, not rule engines.

### Tell me instead of hiding it

- If you could not run or verify something, say which part and why.
- Do not leave `TODO: implement this` placeholders. Implement it, or tell me what I must fill in and why.
- Follow the repo's testing rule. Where there is none, verify once per finished chunk, not after every edit.

### Formatting

- Use the project's formatter and style. With none, use the language's standard formatter (`rustfmt`, `gofmt`, `black`, `prettier`).
- Imports: stdlib → third-party → internal, alphabetical within groups, where the formatter does not already decide.

---

## Working Agreement

- **A plan is only a plan.** Start code when I say implement, fix, build, or apply. "Go ahead" on an open decision means finish the plan with that decision.
- **Nothing outward unasked.** Do not open a PR or issue, or close one, unless I named that item. If "both" or "them" could mean PRs or issues, ask.
- **Reviews of someone else's branch deliver findings only.** No commits there, even local ones. On our own branch, fix each finding as you find it.
- **No AI signature** on commits, PR bodies, review replies, or issues.
- **Say where the work is** before the first edit: worktree, branch, and how far behind the base it is.
- **Reports are a few lines:** what changed, what is blocked, and at most one question. Take the safe default on small reversible choices.
- **Hand off with how to try it:** the commands to run and what I should see.

---

## Language-Specific Defaults

### TypeScript / Node.js

- `strict: true` in tsconfig. No exceptions.
- Always use `bun` over npm. Create `~/.bunfig.toml`:
```toml
  [install]
  minimumReleaseAge = 604800
```
- `unknown` over `any`. Narrow explicitly.
- Async functions must handle rejection. Floating promises are bugs.
- Use `zod` (or equivalent) to validate data at system boundaries (API input, env vars, config).
- ESM only for new projects. No CommonJS.
- Avoid `class` unless implementing an interface or working with a framework that requires it. Prefer plain functions and closures.

### Python

- Use `uv` over poetry/pip. Create `~/.config/uv/uv.toml`:
```toml
  exclude-newer = "7 days"
```
- Type hints on all function signatures. Use `mypy` or `pyright`.
- `pathlib.Path` over `os.path`. Always.
- Dataclasses or `pydantic` models over raw dicts for structured data.
- Context managers (`with`) for any resource that has a lifecycle (files, DB connections, locks).
- `logging` module, not `print`. Structured logging in production code.

### SQL

- Migrations are append-only. Never edit an applied migration.
- Every migration must be reversible (include a `down` migration).
- No `SELECT *` in application code. Name your columns.
- Indexes are not free. Justify every index with a query pattern.
- Long-running transactions are bugs. Keep them short.

---

## Architecture & Design

**Boundaries first.** Define module/service boundaries before writing implementation. Data flow should be obvious from the structure.

**Depend on abstractions, not implementations.** But don't abstract prematurely — wait for the second use case.

**Shared mutable state is the root of most production incidents.** Isolate it, protect it, log access to it.

**Distributed systems are hard.** Assume partial failure. Design for idempotency. Use correlation IDs. Log at boundaries.

**Event-driven ≠ simple.** Events are great for decoupling but terrible for traceability. Every event must have a schema, a version, and an owner.

**Config belongs in the environment.** Not in source code, not in a database, not hardcoded.

**Feature flags are technical debt.** Add them intentionally, remove them on a schedule.
