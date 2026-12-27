# Example: Drag-and-Drop Performance Pass

**Status:** Partial — structural changes implemented, runtime proof outstanding.

## Product outcome
Users can reorder long forms without losing position, context, or data.

## Research and decision
- Official framework docs inspected for the exact supported version.
- Native list-reorder implementation inspected in framework source.
- Custom drag loop compared with platform-native reordering.
- Native approach selected for a prototype, not yet adopted pending source-of-truth and gesture-compatibility tests.

## Changes
- Reduced repeated work in high-frequency drag handlers.
- Added stable item identity.
- Kept domain move rules in the application layer.

## Validation
| Gate | Result |
|---|---|
| Reorder-rule unit tests | Pass |
| Target build | Pass |
| Emulator interaction | Not run |
| Physical device | Not run |
| ANR/performance profile | Not measured |

## Progress
| Objective | Code | Automated | Runtime |
|---|---:|---:|---:|
| Reorder rules | 100% | 100% | Not assessed |
| Native prototype | 30% | 0% | 0% |
| Long-list performance | 20% | 0% | 0% |

## Risks
Build success does not prove that native gestures coexist with editable child controls or that long-list scrolling remains fluid. No ANR root cause has been confirmed without a trace.

## Next actions
Prototype source reconciliation, test nested editable controls, profile on target emulator/device, and retain the custom implementation until acceptance criteria pass.
