# WCL Design System — Modern Studio

**Status:** First-pass implementation committed to the public homepage and Manuscript Room. Browser visual, responsive, accessibility, and functional QA remain pending.

## 1. Art direction
- Direction: Modern Studio.
- Character: modern, minimal, editorial, precise, professional, and creatively distinctive.
- Use deliberate hierarchy, disciplined spacing, clear alignment, and restrained decoration.
- Apply consistently to homepage, portfolio, journal, Manuscript Room, and future CMS surfaces.
- Editorial describes composition and typographic hierarchy; it does not imply serif typography.

## 2. Typography
- Headings and display: Geist.
- Body and interface content: Open Sauce.

Typography is a core part of the identity. Define and verify a consistent scale for display, H1–H6, body, labels, captions, metadata, navigation, and controls. Set deliberate weights, tune kerning and tracking (especially for large headings and wordmarks), and define proportional line-height and spacing. Avoid arbitrary per-component overrides. Load and verify actual font files and weights; do not silently substitute another family.

## 3. Color identity
- Sage Green: identity accent.
- Chalk Dark: neutral charcoal/dark, explicitly NOT green, olive, or green-tinted.
- Cream White: warm off-white.

Exact HEX/RGB values are not finalized. Do not treat provisional sample values as approved tokens. Establish semantic tokens for both themes: background, surface, elevated surface, primary/secondary text, muted text, border, accent, interactive states, and focus indicators. Check contrast for text and controls.

## 4. Theme system
- Provide a Light/Dark theme control in the header.
- Theme switching updates the entire site.
- Persist explicit user selection across reloads.
- On first visit, use operating-system preference when no saved selection exists.
- Keep color roles and component states consistent between themes.
- The control needs an accessible name, visible state, keyboard support, and clear focus treatment.

## 5. Header and wordmark
- Header style: Minimal.
- Header brand lockup: WCL. wordmark + wolf emblem, presented together.
- Keep navigation concise and avoid unnecessary decoration.
- Place the Light/Dark control in the header.

## 6. Wolf emblem
- Concept: Negative-space wolf.
- Recognition: clearly recognizable as a wolf.
- Lockup: symbol + WCL wordmark.
- Use controlled geometry and intentional negative space; avoid excessive detail, aggressive esports styling, ornamental effects, or literal predator motifs.
- The symbol must remain legible at small sizes and work independently as an icon.
- Final vector artwork and proportions require visual review before implementation.

## 7. Footer brand lockup
Single-line footer lockup:
- “Wolf's” in Sage Green.
- “Creative Lab” in off-white / the appropriate high-contrast light text token.
- Wolf emblem included in the lockup.
- Do not wrap “Creative Lab” onto a new line at the intended desktop footer layout. Define responsive behavior deliberately for narrow screens without changing the brand wording.

## 8. Gradient and visual effects
- Use subtle gradients only in the hero and selected high-priority elements.
- Gradient placement: side-edge and/or corner illumination that fades inward.
- Do NOT use a centered radial glow or circular gradient positioned in the middle of the hero.
- Gradients support depth and hierarchy without competing with typography or content.
- Keep the rest of the interface clean and restrained. Do not apply gradients indiscriminately to every section or card.

## 9. Layout and component principles
- Minimal header and clear navigation.
- Consistent grid, alignment, spacing scale, and responsive breakpoints.
- Strong content hierarchy and carefully controlled whitespace.
- Reusable components with consistent dimensions, states, and behavior.
- Responsive behavior across mobile, tablet, and desktop.
- Motion and decoration should be purposeful, subtle, and respect reduced-motion preferences.

## 10. Functional acceptance requirements
A visual control must perform its advertised action. No decorative or dead controls.
- All navigation links resolve to valid destinations.
- Portfolio category filters and project detail links work.
- Journal listing and article links work.
- Manuscript Room opens and its editor behavior works.
- Theme control switches and persists the selected theme.
- Menus, buttons, filters, and interactive states work with keyboard and touch.
- Verify responsive layouts and accessibility, including contrast and focus visibility.

## 11. Approval and implementation workflow
1. Finalize exact color values, typography scale, spacing scale, and emblem geometry.
2. Produce desktop and mobile visual explorations.
3. Review and obtain explicit approval.
4. Implement only after approval.
5. Run functional, responsive, and accessibility QA before reporting completion.

**Change control:** This document records the design direction. It does not authorize implementation or unilateral changes to existing website source files.
