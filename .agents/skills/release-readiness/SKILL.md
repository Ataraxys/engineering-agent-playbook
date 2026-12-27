---
name: release-readiness
description: Use before shipping, publishing, deploying, submitting to an app store, or declaring a release ready.
---

# Release Readiness

1. Read project release policy, supported platforms, privacy/security requirements, versioning, and distribution documentation.
2. Confirm product acceptance criteria and known critical defects.
3. Run formatting, static analysis, dependency/security checks, relevant tests, and target builds. Inspect CI logs and covered commit.
4. Verify configuration, secrets, signing, permissions, data migrations, backups, restore, observability, and rollback.
5. Check current official store/platform guidance for privacy declarations, data safety, entitlements, app metadata, supported devices, staged/internal testing, and review requirements where applicable.
6. Validate critical journeys on simulator/emulator and physical device when platform behaviour matters.
7. Report exact gates as pass/fail/not-run. Separate build success from device validation and store readiness.
8. Use `workflows/RELEASE_READINESS.md` and `templates/PASS_REPORT.md`.

Never say “ready to release” while a mandatory gate is unverified. Require human approval for publishing/deployment or destructive production operations.
