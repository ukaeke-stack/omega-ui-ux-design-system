---
name: engineering-mobile-development
description: Build, review, and validate native and cross-platform mobile applications with attention to lifecycle, offline behavior, performance, accessibility, security, and device compatibility.
---

# Mobile Application Engineering

## Operating rules
- Identify the actual stack (Android, iOS, Flutter, React Native, Unity, or other) and supported OS/device matrix before proposing libraries or patterns.
- Inspect existing architecture, build configuration, navigation, state management, persistence, and release process before changing them.
- Design for constrained memory, CPU, battery, storage, connectivity, and a range of screen sizes.
- Treat mobile clients as untrusted; enforce authorization and business rules on trusted services.
- Do not commit signing keys, keystores, provisioning profiles, API secrets, or production credentials.

## Engineering workflow
1. Map app lifecycle, navigation, screens, network/data flows, local storage, permissions, and platform integrations.
2. Define supported OS versions, device classes, orientations, and accessibility needs.
3. Handle process death, background/foreground transitions, interrupted requests, permission denial, and low-storage conditions.
4. Design offline and poor-network behavior explicitly: caching, sync queues, conflict resolution, retry/backoff, and idempotency.
5. Secure local data using platform facilities; minimize sensitive storage and protect exported components/deep links.
6. Optimize startup, rendering, memory, battery, image loading, and network usage with profiling evidence.
7. Validate touch targets, keyboard/screen-reader support, font scaling, contrast, and responsive layouts.
8. Test on emulators and representative physical devices where available; include low-end and older supported configurations.
9. Verify release signing, versioning, crash reporting, privacy disclosures, and store requirements before release.

## Android-specific checks
- Review manifest permissions, exported components, intent/deep-link validation, backup rules, cleartext traffic, and network security configuration.
- Handle runtime permission changes and Android lifecycle/process recreation.
- Test APK/AAB install, upgrade, data migration, and uninstall/reinstall behavior.
- Use supported SDK/Gradle/plugin combinations and verify builds in CI.

## Completion report
List device/OS matrix, build/test commands, measured performance, permission/security review, tested lifecycle/network cases, and unsupported devices or remaining gaps.
