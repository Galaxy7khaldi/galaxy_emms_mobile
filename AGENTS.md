# Project-wide Development Rules

These mandatory instructions are persistent project-wide development rules. Follow them for every subsequent task in this repository. Preserve all existing instructions and do not remove or modify unrelated rules; only add or update the sections necessary to enforce these requirements.

## 1. Strictly Disable Automatic Builds

- **NEVER** run `build`, `rebuild`, `compile`, or similar project-wide build commands after making code changes.
- Do not automatically build the project to verify changes, even after completing a task.
- Only perform a build if the user explicitly requests it.
- Prefer lightweight code inspection and targeted static checks that do not trigger a build.
- This rule applies to all future tasks without exception unless explicitly overridden by the user.

## 2. Optimize Token and Context Usage

- Minimize token consumption and preserve the available "Using remaining" budget as much as possible.
- Avoid unnecessary file reads, repeated searches, redundant tool calls, and overly verbose explanations.
- Read only the files and code sections relevant to the requested task.
- Reuse already available context instead of retrieving the same information repeatedly.
- Keep responses concise and focused on actual changes, results, and important warnings.
- Avoid unnecessary analysis or exploration when a direct solution is available.
- **Never sacrifice code quality, correctness, maintainability, or task completeness to save tokens.**
- Prioritize efficient execution while maintaining the same level of reliability and performance.

## 3. Apply These Rules Globally

- Treat these instructions as persistent project-wide development rules.
- Follow them for every subsequent task in this repository.
- Preserve all existing instructions in `AGENTS.md`.
- Do not remove or modify unrelated rules.
- Only add or update the sections necessary to enforce these requirements.
