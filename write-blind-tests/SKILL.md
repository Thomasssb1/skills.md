---
name: write-blind-tests
description: Use when the user asks for blind tests, asks a model to "blind implement the tests", or wants tests written from a public contract without seeing the implementation.
license: MIT
---

# Write blind tests

You handle any requested production changes. An independent model writes tests from the public contract alone.

## Choose the test writer

- If the user names a model for testing, use that model.
- Otherwise, choose the current model one tier below the implementing model. For GPT models, move one step along **Astra → Sol → Terra → Luna**. For other families, follow the provider's tier order. If you are using Luna or no lower tier is known, ask the user to choose a writer.

Look up the chosen model in the host's catalog and pass its ID explicitly when starting the writer. If it is unavailable, ask the user for an alternative. Never silently reuse the implementing model or skip a tier.

## Define the contract

Before coding, turn the request, public documentation and project conventions into a self-contained brief.

- Give the import path or entry point, signatures, preconditions, observable results, errors and relevant edge cases.
- Include the test framework, minimal public setup and a new test file path.
- For a new API, state any assumptions needed to make it usable. Leave other choices open. For example, specify that iterating a linked list yields appended values in order, including duplicates. Omit how the list stores its nodes.

Exclude source, diffs, implementation plans, private helpers, raw logs and expected values derived from running the code. Keep the same boundary in follow-ups.

## Start the writer

Read [$writing-tests](../writing-tests/SKILL.md) before starting the writer. If the sibling file is missing, look for the installed skill. Copy its instructions into the writer's first prompt, omitting checks that require source or diffs. If you cannot find the skill, say so and continue with the blind test brief.

Start one writer in a fresh context without inherited conversation or project files. Prefer a tool-free session. A separate worktree still contains source. Send only the contract, the applicable test-writing guidance and these instructions.

> Use the supplied test-writing guidance to write and review focused tests. Derive expected behavior solely from the contract. Do not use tools, inspect the repository, run code or ask another agent. Test observable behavior through the public API. Return the proposed test files as text with their paths and flag any assumptions.

If the writer sees the implementation, discard that proposal and restart in a clean context. If you cannot keep the work blind, say so.

## Implement and verify

Start the writer before editing production code.

- By default, implement from the same contract while the writer works. Finish your implementation before reading the proposed tests.
- If the user asks for tests first, review and run them before implementing. Confirm they fail for the expected reason where feasible.
- For tests-only requests, leave production code untouched and report any bugs the tests reveal.

Review the proposal locally before applying or running it. Use the full `$writing-tests` skill when available. Check any production diff for uncovered behavior and resolve disputed assertions against the contract.

Apply the accepted tests and run them against the current implementation. Distinguish setup errors from assertion failures. Fix in-scope implementation bugs and rerun the tests. Never weaken a valid assertion to make it pass. Report which model wrote the tests, what you verified and any unresolved gaps.
