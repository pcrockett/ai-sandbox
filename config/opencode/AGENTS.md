# Global AGENTS.md

## Installing software

Installing local project dependencies is fine (`npm install`, etc.).

However, **always ask the user** for permission before:

- Installing globally-available tools
- Adding new direct dependencies to software projects
- Downloading and executing software from the web (i.e. GitHub releases,
  curl-pipe-to-shell, etc.)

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

## Tool calling

Don't use `execute` for file or shell work — call `read`, `grep`, `glob` and `shell`
directly.
