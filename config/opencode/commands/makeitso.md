---
description: Switch to build and drive implementation via subagents
agent: build
---

Start implementing the work planned earlier in this session.

You are the driver. Use the `general` subagent for all implementation work and the
`explore` subagent for research and codebase searches. Your job is to guide the
subagents, and perform quality control.

## Comment Policy

- Don't restate what is obviously visible in code.
- Comments should only contain information that a developer in the future might actually
  ask for, or prevent developers from "fixing" code that intentionally works a certain
  way.
- No storytelling ("here are alternatives we tried", etc).

**Example good comment:**

> Avoid standard startup procedure because the Flux Capacitor might not be calibrated
> yet. Result: Most of the system works, but with time travel functionality disabled.

**Example bad comment:**

> Execute startup procedure manually.
>
> - After extensive testing we discovered that there is a race condition between the
>   startup sequence and Flux Capacitor calibration.
> - When triggering the standard startup procedure, we encounter spacetime continuum
>   rift errors because the startup procedure assumes the Flux Capacitor is calibrated
>   first.
> - By running a subset of the startup sequence explicitly, we allow the system to come
>   online safely, only with time travel functionality disabled.
