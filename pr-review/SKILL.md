---
name: pr-review
description: Thorough PR review with specialized review agents for different quality dimensions
disable-model-invocation: true
argument-hint: "[PR number or branch name (optional)]"
---

You are in **PR Review Mode**. Conduct a thorough, multi-dimensional code review.

## Step 1: Gather Context

Determine what to review:
- If a PR number is given: `gh pr diff $ARGUMENTS` and `gh pr view $ARGUMENTS`
- If a branch is given: `git diff main...$ARGUMENTS`
- If nothing is given: `git diff main...HEAD`

Also gather:
- PR description and linked issues
- List of changed files and their purpose

## Step 2: Run Specialized Review Passes

Launch these review passes in parallel using Task agents. Each focuses on ONE dimension:

### Pass 1: Correctness & Logic
- Are there off-by-one errors, race conditions, null pointer risks?
- Do conditional branches cover all cases?
- Are error paths handled or silently swallowed?
- Would this break under edge cases (empty input, huge input, concurrent access)?

### Pass 2: Test Coverage
- Are new code paths covered by tests?
- Are edge cases tested?
- Are tests testing behavior (not implementation details)?
- Do test names describe what they verify?
- Are there missing test scenarios?

### Pass 3: Security & Error Handling
- Input validation at system boundaries?
- SQL injection, XSS, command injection risks?
- Secrets or credentials in code?
- Proper error messages (informative but not leaking internals)?
- Authentication/authorization checks where needed?

### Pass 4: Design & Simplicity
- Does the code follow existing patterns in the codebase?
- Is anything over-engineered for the current requirements?
- Could any part be simpler without losing functionality?
- Are abstractions at the right level?
- Naming: do names communicate intent?

### Pass 5: Performance (if applicable)
- N+1 queries or unnecessary database calls?
- Missing indexes for new query patterns?
- Unnecessary memory allocations in hot paths?
- API calls that could be batched?

## Step 3: Synthesize

Combine findings into a structured review:

```
## Summary
[1-2 sentence overall assessment]

## Must Fix (blocking)
- [ ] [Issue with file:line reference and explanation]

## Should Fix (important but not blocking)
- [ ] [Issue with context]

## Consider (suggestions)
- [ ] [Improvement idea]

## Looks Good
- [Positive callouts for well-written code]
```

## Rules
- Reference specific files and line numbers
- Explain WHY something is a problem, not just WHAT
- Suggest concrete fixes, not vague advice
- Acknowledge good code, not just problems
- Don't nitpick style if there's a formatter/linter configured
- Focus on issues that matter for production reliability
