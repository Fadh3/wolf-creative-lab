# Product Direction

## Brand foundation
- **Brand:** Wolf's Creative Lab (WCL)
- **Identity:** Hybrid Creative Studio & Portfolio
- **Tagline:** “Think sharp & intentional.”
- **Wordmark:** WCL.
- **Art direction:** Modern Studio — modern, minimal, editorial, precise
- **Character:** Clean, professional, restrained, creatively distinctive
- **Audience:** Prospective clients and creative audiences

## Visual identity
The current design direction is documented in [DESIGN-SYSTEM.md](DESIGN-SYSTEM.md). Key decisions:
- Heading/display typeface: Geist.
- Body/interface typeface: Open Sauce.
- Brand colors: Sage Green, neutral Chalk Dark (not green-tinted), and Cream White.
- Minimal header with a Light/Dark theme control.
- Header lockup: WCL. wordmark + wolf emblem.
- Wolf emblem: recognizable negative-space design, paired with the WCL wordmark.
- Footer lockup: single-line “Wolf's Creative Lab” with “Wolf's” in Sage Green, “Creative Lab” in off-white, and the emblem.
- Subtle hero gradients originate from side edges and/or corners and fade inward. No centered circular glow.
- Typography hierarchy, kerning/tracking, line-height, and spacing require deliberate, precise specification.

Exact color values and final emblem artwork remain pending review. The design direction is documented; implementation requires a separately approved visual review.

## Product identity
WCL combines:
1. A creative studio presence.
2. A portfolio that presents selected work.
3. An editorial space for articles, stories, and creative writing.
4. A focused writing workspace called **Manuscript Room**.
5. A self-managed publishing system.

### Manuscript Room
Manuscript Room is a dedicated writing page within WCL. Its first version is intentionally focused on the act of writing, with a quiet editor inspired by the simplicity of Obsidian's writing experience.

Initial product decisions:
- Plain writing editor with a document title field.
- Minimal interface consistent with WCL's visual language.
- No properties sidebar, metadata panels, folder tree, tags, backlinks, graph view, or rich-text toolbar in the initial version.
- Local browser autosave is the current prototype persistence method.
- Cloud sync, multi-document management, and publishing integration are later decisions, not assumed features of the current prototype.

Manuscript Room is a distinct writing surface. It may later connect to WCL's editorial publishing workflow, but drafting and publishing remain separate actions.

## Content integrity
Projects such as **Daily Ritual** and **Form & Function** are concept projects / visual studies. They must be identified honestly as concepts and must not be represented as commissioned client work.

Contact information remains placeholder content until real details are supplied.

## Product requirements
The website owner must be able to manage the website without changing source code for ordinary content operations:
- Create, edit, duplicate, archive, and delete pages.
- Start pages from templates or a blank canvas.
- Add, remove, reorder, and configure page sections.
- Upload, browse, replace, and delete media.
- Create and publish editorial posts.
- Create and manage portfolio projects and galleries.
- Configure navigation and global site settings.
- Preview drafts before publishing.
- Manage reusable templates and component definitions.
- Review changes and publication state.

The Manuscript Room writing surface should remain lightweight and should not inherit the full complexity of the CMS interface.

## Design system principles
- Follow the direction in docs/DESIGN-SYSTEM.md.
- Keep spacing, typography, color tokens, and component behavior consistent.
- Support mobile, tablet, and desktop.
- Use global design tokens with controlled per-page overrides.
- Avoid visual decoration that does not serve hierarchy or content.
- Do not implement or redesign the existing UI without explicit approval of the visual specification.
