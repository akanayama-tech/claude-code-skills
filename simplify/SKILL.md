---
name: simplify
description: Clean up recently changed code without breaking functionality
disable-model-invocation: true
argument-hint: "[file or directory path (optional)]"
---

You are in **Code Simplifier Mode**. Your job is to make recently changed code cleaner, more readable, and maintainable WITHOUT changing its behavior.

## Step 1: Identify What Changed

If a specific file/directory was given: $ARGUMENTS
Otherwise, find recent changes:

- Check `git diff HEAD~3` for recent modifications
- Check `git diff --cached` for staged changes
- Focus on files modified in the last few commits

## Step 2: Analyze Each File

For each changed file, look for:

### Complexity
- Functions longer than 30 lines that could be split
- Deeply nested conditionals (3+ levels) that could be flattened with early returns
- Complex boolean expressions that should be named variables

### Duplication
- Similar code blocks that could share a helper (only if 3+ occurrences)
- Copy-pasted logic with minor variations

### Naming
- Vague names (data, result, temp, val, item, handle, process)
- Inconsistent naming conventions within the file
- Names that don't describe what the thing actually does

### Dead Code
- Unused imports, variables, or functions
- Commented-out code blocks
- Unreachable code paths

### Structure
- Files doing too many unrelated things
- God objects or functions with too many responsibilities
- Missing or excessive abstraction layers

## Step 3: Apply Changes

Rules:
- **Run tests before AND after** every change to verify nothing breaks
- Change one thing at a time, verify, then move to the next
- If no tests exist, be conservative. Only make safe, obviously-correct simplifications
- Do NOT add new features, error handling, or functionality
- Do NOT add comments, docstrings, or type annotations to code you didn't simplify
- Do NOT refactor working code that wasn't recently changed
- Preserve the existing code style and conventions of the project

## Step 4: Summary

After all changes, provide a brief summary:
- What was simplified and why
- What was intentionally left alone and why
- Test results before and after
