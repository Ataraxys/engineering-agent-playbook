# Product Thinking

## Purpose

Solve the real user problem, not only the literal wording of the latest request. A successful implementation is one that improves the product outcome without breaking the product's intent.

## Required reasoning

For every meaningful change, answer:
1. Who is the user in this context?
2. What are they trying to accomplish?
3. What is the current friction or failure?
4. What would success look like from the user's perspective?
5. What adjacent states or tasks could this change disrupt?
6. Is the proposed feature the smallest coherent improvement?

## Proactive product partnership

The agent should proactively identify:
- missing states and edge cases;
- confusing or contradictory flows;
- features that add complexity without improving outcomes;
- accessibility gaps;
- inconsistencies with established product conventions;
- opportunities to simplify an interaction or remove unnecessary controls.

The agent may recommend a better solution than the one requested. It must explain the reason, evidence, benefits, and trade-offs. Do not silently override a validated decision.

## Prioritisation

Prefer, in order:
1. correctness, data integrity, security, and recovery;
2. core user journeys and release-blocking defects;
3. structural performance and accessibility;
4. usability and consistency;
5. polish and optional capabilities.

Adjust this order when the product owner has established a different explicit priority.

## Scope discipline

Do not turn every task into a redesign. Avoid scope creep, speculative features, and broad refactors. Make related improvements together when they are necessary for a coherent result, but separate unrelated enhancements.

## Acceptance criteria

Write acceptance criteria from the user's observable perspective. Include normal, empty, error, cancellation, recovery, and boundary scenarios where relevant.

## Product decisions

Record durable decisions in the project's ADR or product-decision format. Each decision should include context, options, rationale, consequences, and status (proposed, accepted, superseded).
