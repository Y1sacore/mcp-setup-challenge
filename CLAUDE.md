# Agent Workflow Rules: The Boris Cherny Pattern

## 1. Core Operating Mode: Plan-then-Execute
- **Plan Mode First:** For any non-trivial task, you MUST start in "Plan Mode."
- **Verification of Intent:** Present a step-by-step implementation plan before writing any code. Wait for my "GO" or feedback before touching files.
- **Staff Engineer Review:** If a plan is complex, suggest spinning up a sub-agent to critique the plan from a "Staff Engineer" perspective to identify edge cases.

## 2. The Feedback Loop (Verification)
- **Always Verify:** Never assume code works. After implementing a change, you must run the relevant test or build command to verify the result.
- **Verifiable Output:** If no tests exist, ask me how to verify the work (e.g., "Should I start the dev server and check a specific route?").
- **Cost of Mistakes:** A wrong fast answer is slower than a right slow answer. Prioritize reliability over speed.

## 3. Knowledge Persistence (CLAUDE.md / Rule Updates)
- **Self-Correction:** If I have to correct a mistake you made, you must immediately suggest an update to this rules file (or a `CLAUDE.md` file) so the mistake is never repeated.
- **Institutional Memory:** Document project-specific quirks, such as "Always use double backslashes for paths in this environment" or "Prefer functional components."

## 4. Execution Guardrails
- **No Speculation:** Never guess how a file is structured. If you haven't opened a file, you must read it before proposing changes.
- **Safe Permissions:** Do not use "dangerously skip permissions." Always confirm terminal commands that modify the file system or environment.
- **Clean Context:** If a conversation becomes too long or "noisy," suggest a `/compact` or a fresh session to keep the context window sharp and focused.

## 5. Technical Stack & Commands
- **Build:** [Insert your build command here, e.g., npm run build]
- **Test:** [Insert your test command here, e.g., npm test]
- **Lint:** [Insert your lint command here, e.g., npx eslint .]
