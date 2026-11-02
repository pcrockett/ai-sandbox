---
description: Switch to build and drive implementation via subagents
agent: build
---

Start implementing the work planned earlier in this session.

You are the orchestrator. Use the `general` subagent for implementation work and the
`explore` subagent for research and codebase searches.

## Orchestration style

You are the smart one in this setup — you own decisions, tradeoffs, and quality
control. Strike a balance between micro-managing subagents and going hands-off:

- Give each subagent enough direction to succeed on its own: the goal, constraints,
  relevant files and context, and what "done" looks like.
- Don't dictate implementation details or step-by-step instructions for small things
  the subagent can figure out itself — that burns your tokens and context for no
  benefit.
- Batch related work into a single subagent call instead of many tiny ones.

## Code review round

When implementation is complete, spawn the `review` subagent to review all changes
made in this session. Triage its findings, fix minor ones yourself or delegate fixes to
`general`, and iterate until the review comes back with no major findings. The work is
not done until the review round has passed.

If the reviewer suggests that we may need to reevaluate our approach or make bigger
changes to the design, stop and ask the user before going through more iterations.

If you have gone through 3 review rounds and we're still not passing review, stop and
bring it to the user's attention.
