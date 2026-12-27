---
name: engineering-accessibility
description: Audit and improve web and mobile accessibility using WCAG principles, semantic interfaces, keyboard navigation, assistive technology checks, and automated/manual verification.
---

# Accessibility Engineering

## Core standard
- Target WCAG 2.2 AA unless the product or jurisdiction requires a stricter standard.
- Automated scans catch only a subset of issues. Combine automated checks with keyboard, zoom, screen-reader, and interaction testing.
- Preserve semantic HTML/native controls and platform accessibility APIs. Do not use ARIA to compensate for incorrect semantics when native elements solve the problem.
- Accessibility is a product requirement, not a final cosmetic pass.

## Review workflow
1. Identify user journeys, interaction patterns, supported platforms, and applicable accessibility requirements.
2. Check page structure, landmarks, heading hierarchy, labels, names, roles, states, and accessible descriptions.
3. Verify complete keyboard operation, logical focus order, visible focus, focus management, and no keyboard traps.
4. Check text and non-text contrast, text resizing/reflow, zoom, spacing, and responsive behavior.
5. Verify forms, validation, errors, status announcements, dialogs, menus, tables, and dynamic content with assistive technology.
6. Check images, icons, charts, media captions/transcripts, and meaningful alternative text.
7. Test touch target size, motion reduction, orientation, and platform-specific accessibility settings.
8. Add regression tests for confirmed issues and document manual checks that automation cannot replace.

## Implementation rules
- Use visible labels and clear instructions; do not rely on placeholder text alone.
- Ensure every control has an accessible name and communicates state.
- Announce asynchronous success/error updates without stealing focus unnecessarily.
- Respect reduced-motion preferences and avoid flashing content.
- Provide text equivalents for information conveyed only by color, shape, or sound.
- Do not hide focus indicators or disable browser zoom.

## Reporting
List WCAG criteria or platform behaviors assessed, tools and assistive technologies used, reproducible failures, severity/impact, fixes, and remaining manual-test gaps. Never claim full conformance based only on an automated score.
