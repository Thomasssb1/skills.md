---
name: writing-tests
description: Use when the PR adds or changes tests, or adds production logic that should be covered by tests.
license: MIT
---

# Writing Tests

When writing tests, keep test suites lean. Do not add any redundant coverage which could inflate GitHub Actions workflow duration unless the tests are necessary.

## Validation

Apply these checks to every added or changed test, and to new production logic without tests.

### 1. Assertions must prove the test's claim

For each test, identify the single behavior it claims to verify, then check the assertions actually establish it. Flag the test when the assertions would still pass if the claimed behavior were broken or removed. Watch for tautologies, assertions on incidental state instead of the claimed outcome, and missing assertions on the behavior the test name promises.

### 2. Test names must describe the proven behavior

The name must state the observable behavior the assertions prove, including the condition when it matters. Names should not be vague (`works correctly`, `handles error`) or promise behavior the assertions do not check.

### 3. No mock-only tests

Flag tests whose assertions verify only mocks (for example, asserting a mocked helper received particular arguments) while the application's own logic goes unexercised. Mocks should make a dependency controllable, not become the thing the test validates.

### 4. New logic must have covering tests

For each new branch, condition, error path, or state transition in the production diff, check that at least one test exercises it, including meaningful invalid or failed states where the logic has them. List uncovered logic with file paths so tests can be added. Do not demand tests for removed features, and do not demand broad coverage beyond what the new logic promises.

### 5. No library tests

Do not create tests for library features. Assume that the library itself has tests and we do not need to test for it unless it is integrated with our application.
