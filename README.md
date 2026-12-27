# Omega UI/UX Design System

A shared design-intelligence and implementation standards hub for the user's application portfolio.

This repository is an integration and governance layer for **UI UX Pro Max**. It is not an upstream fork and does not claim ownership of the upstream project. The upstream package remains the source of truth for the skill, searchable design data, templates, and CLI.

## Upstream project

- Repository: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
- Official installation: `npm install -g ui-ux-pro-max-cli`
- Official CLI: `uipro`
- License: MIT; retain upstream attribution and license notices whenever redistributing upstream files.

## Install

Install the official CLI in the development environment where the skill will be used:

```bash
npm install -g ui-ux-pro-max-cli
uipro init --ai universal --global
```

For a project-local installation, enter that project's directory and run:

```bash
uipro init --ai codex
```

Use `uipro versions` to inspect installed versions and `uipro update` to update. Consult the upstream README and installation guide for current platform-specific options.

## Portfolio adoption

Use the official skill as shared design intelligence, then create a distinct product design system inside each application repository:

- **OMEGA AUTONOMOUS** — agent workspace, orchestration views, audit trails, permissions, monitoring, and administration.
- **OMEGAPLUS Hybrid** — football intelligence, prediction research, performance ledger, and administration.
- **UCENO** — social/community experiences and virtual-world interfaces.
- **Future applications** — product-specific design systems based on each app's users, workflows, and technology stack.

Do not force one visual identity or component library across unrelated products. Reuse design reasoning and quality standards; tailor tokens, components, and interaction patterns to each product.

## Shared implementation standards

1. Inspect the existing application, framework, routes, components, and design tokens before changing its UI.
2. Define a product-specific design system before building substantial screens: visual direction, color roles, typography, spacing, surfaces, component states, and responsive behavior.
3. Preserve business logic, data contracts, and working workflows unless a change is explicitly required.
4. Build complete states: loading, empty, error, success, disabled, and permission-denied where applicable.
5. Validate mobile and desktop layouts, keyboard navigation, visible focus, semantic structure, contrast, and readable typography.
6. Use real data and working actions. Never ship fake metrics, placeholder interactions, or controls that appear functional but do nothing.
7. Avoid generic template styling, arbitrary gradients, decorative clutter, and emoji as interface icons.
8. Run relevant checks and report the exact tests and results after UI changes.

## Governance

- Keep this repository focused on shared guidance, adoption, and quality standards.
- Keep product-specific components, tokens, and implementation code in their respective application repositories.
- Review upstream release notes before updating the CLI or changing installation guidance.
- Do not copy upstream assets into this repository unless there is a clear need; when copying, preserve all applicable license and attribution notices.
- Record the upstream version used by each application when adopting or updating the skill.

## Important distinction

A GitHub repository containing these instructions does not itself install the skill into ChatGPT or every development environment. The official CLI must be installed in each environment that needs it. The global option applies only to the environment in which the command is run.


## Install the complete skill into this repository

A GitHub Actions workflow is provided to generate the complete Universal skill bundle and commit it under `.agents/skills/ui-ux-pro-max/`.

1. Open the [Install or refresh UI UX Pro Max workflow](https://github.com/ukaeke-stack/omega-ui-ux-design-system/actions/workflows/install-ui-ux-pro-max.yml).
2. Select **Run workflow**.
3. Keep branch `main` and version `2.15.0`, then run it.
4. Confirm the workflow succeeds. It verifies the generated skill and runs a sample design search before committing the files.

The workflow is manually triggered so the repository does not unexpectedly rewrite its skill bundle on every ordinary push. The version input allows a later, deliberate upgrade.


## Reuse in another application repository

For each application, install a project-local copy of the skill from that application's repository root:

```bash
npm exec --yes --package=ui-ux-pro-max-cli@2.15.0 -- uipro init --ai universal
```

Alternatively, copy `scripts/install-project.sh` from this repository into the target repository and run it there. Set `UIPRO_VERSION` to deliberately select another published CLI version.

For a development machine where the skill should be available across projects, run `scripts/install-global.sh` from this repository (or run the two official global commands directly). Global installation affects only the machine/environment where it is executed.

The repository copy is version-pinned and committed for traceability. Project-local installations should be refreshed deliberately when the shared version is updated; do not assume that changes to this repository automatically update copies in other application repositories.
