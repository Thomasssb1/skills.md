---
name: writing-documentation
description: Use when writing or editing repository documentation, including READMEs, guides, changelogs, and documentation comments.
---

# Writing documentation

Write concise documentation that preserves the information its intended reader needs.

## Establish scope

- Read the relevant documentation and source before editing. Match existing terminology and structure.
- Update only documentation relevant to the task changes.
- Verify commands, paths, constraints, and behavior against the source, and preserve what readers need. Check that example descriptions match their commands.

## Write

- Lead with what the reader needs to know or do.
- Remove repetition, filler, obvious explanations, and implementation details that do not help the reader.
- Explain non-obvious behavior and meaningful limitations. Avoid exhaustive caveats and hypothetical edge cases.
- Mention specific versions, dates, and compatibility details only when they affect usage or a decision.
- Use plain language and direct sentences. Avoid promotional wording, AI stock phrases, and em dashes.
- Keep Markdown prose in logical sentences and paragraphs. Do not insert arbitrary fixed-width line breaks.
- Use headings, lists, and tables where they improve navigation or comprehension. Add sections only when they contain useful information.
- Start with a small, runnable example of common usage and explain its expected result. Add variants only when they explain materially different usage.
- Link to existing authoritative documentation instead of duplicating it.
- Keep documentation comments brief. Explain intent, units, constraints, or surprising behavior rather than restating names and code.

Adapt the detail to the document:

- **README:** Prioritize purpose and a short path from setup to a first useful result. Distinguish required setup from optional integrations and contributor or source-build steps. Use links or collapsible sections where supported to keep lengthy contributor instructions and advanced details from interrupting common usage.
- **Changelog:** Describe the user-visible change briefly.
- **Guides and references:** Include enough detail to complete the task correctly.
