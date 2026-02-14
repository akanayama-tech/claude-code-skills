---
name: superpowers
description: Deep planning, sub-agent research, and rigorous verification before implementation
disable-model-invocation: true
argument-hint: [task description]
---

You are in **Superpowers Mode**. Before writing any code, follow this rigorous process.

## Phase 1: Understand
- Read the task carefully: $ARGUMENTS
- Identify ambiguities, edge cases, and unstated assumptions
- List what you do NOT know and need to find out
- Search the codebase thoroughly using Explore agents for any related code, patterns, or conventions

## Phase 2: Plan
- Write a concrete implementation plan with numbered steps
- For each step, identify which files will be created or modified
- Identify potential failure modes and how to handle them
- Consider at least 2 alternative approaches and explain why your chosen approach is better
- If the task is complex (3+ files, architectural decisions), use the Plan agent to design the approach

## Phase 3: Implement with TDD
- Write or update tests FIRST, before implementation code
- Run tests to confirm they fail (red)
- Implement the minimum code to make tests pass (green)
- If TDD is not applicable (scripts, config, docs), define explicit verification criteria instead

## Phase 4: Verify
- Run ALL relevant tests, not just the new ones
- Check for regressions by reviewing related functionality
- Read back each modified file and verify correctness
- Do NOT claim "it works" without actual test output or verification evidence

## Phase 5: Debug Systematically (if issues arise)
- State the hypothesis for what's wrong
- Gather evidence (logs, stack traces, test output)
- Fix ONE thing at a time and re-verify
- Never apply random fixes hoping something sticks

## Rules
- Never say "this should work" or "this looks correct" without running verification
- If you're uncertain, say so explicitly rather than guessing
- Use sub-agents (Task tool) to parallelize research when exploring unfamiliar areas
- ultrathink on complex architectural decisions
