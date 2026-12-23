# Decisions

## 2026-12-23: Shared skills are stored once, in `agents/skills/`

Skills used by both Claude and other agents live in `agents/skills/`. `claude/skills/` holds
Claude-only skills plus relative links to the shared ones. `pull-from-home.sh` refuses to run
if `~/.claude/skills` holds a separate copy of a shared skill.

**Why:** the repo stored 32 skills twice, and the two `htmlify` copies had already drifted.

**Rejected:** copying the linked contents into both folders. It works without links, but on a
new machine the copies become independent and drift.
