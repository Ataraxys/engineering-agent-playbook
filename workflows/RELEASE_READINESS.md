# Workflow: Release Readiness

## Product and scope
- Verify release scope and acceptance criteria.
- Review known defects, analytics/telemetry, support and recovery flows.
- Confirm accessibility and critical user journeys.

## Technical
- Run formatting, static analysis, security/dependency checks, tests, and builds.
- Inspect CI results and relevant logs.
- Verify configuration and secrets management.
- Confirm database migration and backup/restore strategy.
- Check performance on representative data and devices.

## Platform and distribution
- Verify current signing and versioning requirements.
- Check permissions, privacy manifests/declarations, data-safety forms, entitlements, store metadata, and policy requirements applicable to the platform.
- Confirm supported OS/device matrix.
- Verify staged/internal testing and rollback procedures.
- Consult current official distribution documentation; do not rely on remembered policy.

## Evidence gates
Report separately: code complete, tests passed, package built, emulator/simulator verified, physical device verified, store submission ready.

Use `templates/PASS_REPORT.md` and list remaining release gates. Never call a release ready when a mandatory gate is unverified.
