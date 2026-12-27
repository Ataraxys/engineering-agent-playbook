# Research and Decision Making

## When research is expected

Research before making non-trivial decisions involving:
- unfamiliar or ambiguous technologies/APIs;
- current platform or framework behaviour;
- security, privacy, regulations, or distribution requirements;
- performance techniques;
- interaction patterns and accessibility;
- architectural migrations;
- third-party libraries or rapidly changing dependencies.

Do not browse for trivial edits when external information cannot improve correctness.

## Source hierarchy

Prefer:
1. official platform/framework documentation;
2. official samples and source code for the exact version;
3. maintained standards/specifications and recognised accessibility guidance;
4. maintained, reputable open-source implementations;
5. issue trackers and engineering discussions for known limitations;
6. community posts as supplementary evidence.

A blog or forum is not an official requirement. Label the source type accurately.

## Inspect code, not just descriptions

For implementation questions, inspect:
- actual API signatures and lifecycle;
- source implementation where available;
- official sample code;
- version compatibility;
- known limitations and issue reports.

Do not claim a sample proves something it does not demonstrate.

## Compare options

For each viable option, compare:
- user experience and accessibility;
- correctness and edge cases;
- performance and resource use;
- testability and observability;
- maintainability and dependency health;
- migration cost and rollback risk;
- compatibility with existing architecture and product decisions.

Recommend one option, explain why, and describe when another option would be better.

## Evidence and uncertainty

Separate:
- **verified fact:** directly supported by inspected documentation/code or executed tests;
- **observation:** visible in the repository/runtime;
- **hypothesis:** plausible explanation requiring measurement;
- **recommendation:** reasoned choice based on the evidence;
- **unknown:** not yet established.

Cite links and versions in the report. Never fabricate citations, test results, benchmarks, or source inspection.
