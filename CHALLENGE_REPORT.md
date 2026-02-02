# CHALLENGE_REPORT.md

## What I Did
- **Configured `mcp_config.json`**: Verified connection to Tenx Feedback Analytics server.
- **Implemented Plan-then-Execute Rules**: Created `CLAUDE.md` (acting as `.agent/rules/agent-rules.md`) to enforce the **Boris Cherny Pattern**:
    1.  **Plan Mode First**: Always create a plan artifact before coding.
    2.  **Verification**: Always run commands to verify changes.
    3.  **Knowledge Persistence**: Update rules when mistakes occur.
- **Created Task Manager**: Built a **PowerShell** based task manager (`TaskManager.ps1`) after identifying that Python/Node.js were unavailable. 
    - Implemented `add`, `list`, `remove` commands.
    - Persisted data to `tasks.json`.

## What Worked
- **Pivoting to Plan Mode**: When assigned the task, I immediately entered `PLANNING` mode, created `task.md`, and drafted an `implementation_plan.md` before writing code.
- **Handling Verification Failures**: The initial plan for Python failed. I backtracked to `PLANNING`, updated the plan for PowerShell, and requested user review again.
- **Fixing Bugs**: During verification of the PowerShell script, I identified a bug with `remove` (JSON serialization issue) and fixed it before marking the task as complete.
- **Staff Engineer Review**: The structured plan allowed for clear review and easy pivot when the runtime environment didn't match expectations.

## What Didn't Work (Troubleshooting)
- **Assumption of Python**: I initially assumed Python was available. This assumption proved false, leading to a failed verification step.
    - *Correction*: I should have checked the environment earlier or used a more native language (PowerShell) from the start on Windows.
- **JSON Serialization in PowerShell**: PowerShell 5.1's `ConvertTo-Json` behavior with single objects vs arrays caused a bug where tasks weren't saving correctly.
    - *Fix*: I forced array wrapping `@($tasks)` and handled empty arrays explicitly.

## Insights Gained
- **Thinking Before Acting**: Forcing the "Plan" step saved significant wasted effort. If I had just started coding in Python, I would have written a full script only to find it unusable. The plan review step allowed us to catch the runtime issue (albeit after a quick check) and pivot cleanly.
- **Verification is Critical**: The "Verify" step caught a subtle logic bug in file persistence that "looked right" but didn't behave correctly.
- **Agentic Workflow**: The use of `task.md` and `implementation_plan.md` artifacts kept the context clear even when switching languages.
