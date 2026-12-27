# Shared Design Quality Standard

Apply this standard when using UI UX Pro Max in any application in this portfolio.

## Before implementation

- Identify the product's primary users, highest-value workflows, and target devices.
- Inspect the current codebase and identify the actual framework, routing, component system, and styling conventions.
- Identify existing design tokens and working UI patterns before replacing anything.
- Use UI UX Pro Max to research relevant industry patterns, visual styles, palettes, typography, charts, and UX guidance.
- Select one coherent direction. Do not combine unrelated styles merely because each looks attractive in isolation.

## Design system deliverables

For each product, document:

- Visual direction and rationale.
- Semantic color tokens, including background, surface, text, border, primary, secondary, success, warning, and danger roles.
- Typography scale and font usage.
- Spacing, sizing, radius, elevation, and breakpoint conventions.
- Core component patterns and interaction states.
- Data visualization rules where applicable.
- Accessibility requirements and responsive behavior.

## Implementation requirements

- Prefer reusable, semantic components over duplicated page-specific markup.
- Use semantic HTML and accessible names for controls.
- Ensure keyboard access and visible focus states.
- Maintain adequate text and control contrast.
- Provide loading, empty, error, success, disabled, and permission states as relevant.
- Make touch targets practical on mobile.
- Keep navigation, forms, tables, filters, dialogs, and charts usable at narrow widths.
- Use real application data; clearly label any unavoidable sample data.
- Every visible action must perform its stated function.

## Review gate

Before marking a UI increment complete:

1. Run the project's relevant lint, type-check, and test commands.
2. Check the changed screens at mobile and desktop widths.
3. Verify keyboard interaction and focus visibility.
4. Check contrast, text hierarchy, and overflow.
5. Exercise loading, empty, error, and success paths where possible.
6. Confirm no business logic or data contract was unintentionally changed.
7. Report checks run, exact outcomes, and any remaining limitations.

## Anti-patterns

Do not ship generic dashboard templates without product-specific reasoning, arbitrary gradients, excessive glass effects, emoji in place of interface icons, fake metrics, inert controls, inaccessible low-contrast text, or desktop-only layouts.
