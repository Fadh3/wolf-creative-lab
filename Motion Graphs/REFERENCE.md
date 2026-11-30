# Motion Graphs — Reference

## Purpose and scope

This folder contains a self-contained prototype for studying **web motion and interaction design** in the WCL visual direction. The folder name remains Motion Graphs, while the demonstrated patterns are primarily interface motion: animated layout, scrolling behavior, feedback, text treatment, and transitions.

The prototype is a visual and behavioral reference. It is not connected to the WCL homepage, shared site CSS, CMS, Supabase, or application routing. Its source is intentionally kept in one HTML file so it can be opened and inspected without a build system.

## Files

- `index.html` — complete demonstration. HTML, CSS, and JavaScript are contained in this file.
- `REFERENCE.md` — motion intent, implementation notes, behavior, and accessibility references.

There are no additional folders, package dependencies, or external JavaScript libraries.

## Art direction

The base page uses a near-black neutral surface, chalk-white typography, muted gray-green secondary text, and sage-green interaction accents.

| Token | Value | Usage |
|---|---|---|
| Page background | `#111410` | Main surface |
| Blueprint surface | `#090b0a` | The single document card and its document view |
| Primary text | `#edf0e9` | Main typography |
| Secondary text | `#a0a99b` | Supporting information |
| Sage | `#91a98c` | Accent, active state, transition blocks |
| Light sage | `#b5c8a9` | Emphasis and interactive feedback |

The blueprint grid is deliberately restricted to one interactive document card and the document view opened by it. It is not a page-wide theme. Sage is an accent color, not a replacement for the neutral page palette.

## Motion principles

The motion patterns have distinct jobs:

1. **Establish hierarchy.** The hero entrance reveals the headline in a controlled sequence, directing attention from the first line to the final line.
2. **Show continuity.** The vertical sequence communicates rhythm and repetition without requiring the visitor to scroll the sequence manually.
3. **Connect action and response.** The switches, headline activation, and document entry provide immediate visual feedback.
4. **Keep reading legible.** Editorial typing is tied to the visitor's scroll direction and only runs while its section is visible.
5. **Make navigation perceptible.** The micro-block transition creates a short visual bridge between the main view and the focused document view.
6. **Respect motion preferences.** Non-essential continuous motion is paused or replaced with static content when reduced motion is enabled.

Motion should explain hierarchy, state, continuity, or navigation. It should not be added only to decorate an otherwise static element.

## Motion inventory

### 1. Hero entrance — staggered reveal

- The headline is separated into three lines.
- Each line moves upward into view while its opacity rises from zero to full visibility.
- The lines start at staggered offsets of 0, 140, and 280 milliseconds.
- Duration: 950 milliseconds.
- Easing: `cubic-bezier(.16, 1, .3, 1)`, a pronounced ease-out that settles quickly after the initial movement.

**Intent:** make the headline feel composed in sequence rather than appearing as one simultaneous block.

### 2. Hero atmosphere — fixed micro-block color wipe

- Small square DOM elements are generated at fixed coordinates across the hero area.
- Their dimensions and positions remain unchanged throughout the animation.
- Only background color and opacity animate. The blocks do not translate, drift, rotate, or follow the pointer.
- Coordinate-based negative delays phase the blocks diagonally, creating a soft directional wipe through the field.
- The cycle moves from the dark surface toward sage and pale sage, then returns toward the dark surface.
- The ambient-particles switch hides or restores this layer.

**Intent:** add a low-intensity background texture without competing with the headline or introducing positional movement.

### 3. Hero text action — text replacement with kinetic transform

- Activating `PROCESS.` replaces the text with `WOLF'S CREATIVE LAB`.
- The replacement is accompanied by skew and horizontal-scale movement, then settles back into place.
- Duration: 850 milliseconds.
- Easing: `cubic-bezier(.2, .85, .25, 1)`.
- Pointer/touch, Enter, and Space can activate the control.

**Terminology:** this is a text replacement with a kinetic transform, not a glyph-by-glyph morph. The wording changes immediately; the transform supplies the motion between the two states.

### 4. Continuous vertical sequence

- A duplicated four-item text sequence moves upward inside a clipped viewport.
- The full sequence loops over 16 seconds.
- JavaScript measures each item's distance from the viewport center and sets its opacity from zero to one and back to zero.
- The opacity is set directly on each animation frame, avoiding a competing long CSS opacity transition.
- The frame loop runs only while the sequence is visible and not paused.
- The **Pause auto motion** control pauses the sequence and changes to a resume action. It is usable with pointer, touch, and keyboard.
- When the sequence is outside the viewport, its CSS animation and measurement loop are paused.

**Intent:** use the center of the viewport as the reading focus. The duplicated sequence maintains continuity at the loop boundary.

### 5. Editorial typing — scroll-direction response

- A single persistent cursor element blinks with a 800-millisecond CSS cycle.
- Scrolling down types the sentence character by character.
- Scrolling up removes characters from the end.
- The editor responds only while its section is visible and while scroll input is active.
- The text node is updated without recreating the cursor element.
- The dynamic visual output is hidden from assistive technology; an equivalent static sentence is provided for screen readers.

**Intent:** connect the reading motion to the visitor's direction of travel, while avoiding autonomous typing before the section is reached.

### 6. Microinteraction switches

Two native button controls expose switch semantics through `role="switch"` and `aria-checked`.

- **Motion feedback:** toggles hover/focus transition feedback on the interface controls.
- **Ambient particles:** shows or hides the fixed hero particle layer.
- Active state uses sage; inactive state returns to the neutral surface treatment.

**Intent:** give each control a real effect so the state indicator is not merely decorative.

### 7. Blueprint document card and preview

- Exactly one entry card uses the blueprint treatment: a near-black surface, restrained grid, monospaced metadata, and pale text.
- The preview types a short sequence of field notes.
- The preview has a fixed-height, overflow-enabled area. New text advances its scroll position so the latest line remains visible.
- A sage entry strip sits directly beneath the card and communicates the entry action.
- The card is a native link containing valid flow content; it is not a button containing nested block elements.

**Intent:** the visual contrast identifies one focused document destination. Other page sections retain the dark neutral and sage palette.

### 8. Document view and micro-block transition

- The card opens a focused document view inside the same HTML document.
- Navigation updates the URL hash to `#document` and uses browser history, so browser Back and Forward can change between the main view and document view.
- The transition overlay is generated as a 12 × 8 grid of sage blocks.
- The cover phase lasts long enough for the final staggered tile to finish before the content changes.
- The reveal phase begins after the content swap and finishes before the overlay is cleared.
- Focus moves to the document heading on entry and returns to the card link on exit.

**Intent:** make the page-state change perceptible without applying the blueprint style to the rest of the page.

## Timing and easing reference

| Motion | Duration / interval | Curve | Reason |
|---|---:|---|---|
| Hero line reveal | 950 ms | `cubic-bezier(.16, 1, .3, 1)` | Clear entrance with quick settling |
| Hero line stagger | 0 / 140 / 280 ms | — | Sequential reading order |
| Hero text replacement | 850 ms | `cubic-bezier(.2, .85, .25, 1)` | Expressive but controlled change |
| Particle wipe | 8.5 s loop | Linear | Consistent directional phase progression |
| Vertical sequence | 16 s loop | Linear | Continuous, steady movement |
| Editorial character step | About 62 ms | Discrete | Readable typing cadence |
| Cursor blink | 800 ms | Steps | Clear on/off caret state |
| Switch hover feedback | 250 ms | CSS ease | Small, immediate response |
| Transition cover | 460 ms per tile, staggered | Ease-in | Build a complete visual cover |
| Transition reveal | 400 ms per tile, staggered | Ease-out | Release the destination view |

These values are starting points for this prototype, not universal standards. Adjust them after testing the actual content, device performance, and intended interaction.

## Accessibility and performance

- The automatic vertical sequence has an explicit pause/resume control.
- Reduced-motion preference is read through `prefers-reduced-motion`. When enabled, the particle field is hidden, the vertical sequence becomes static and fully expanded (without a fixed viewport height, fixed row height, or fade mask), the editorial copy is shown without typing, the document preview is shown without a typing loop, and the page transition is skipped.
- The reduced-motion preference is observed while the page remains open, so a runtime preference change is also handled.
- The moving text sequence is hidden from assistive technology and represented by one static equivalent sentence.
- The editorial visual output is hidden from assistive technology and replaced by a static accessible sentence; it is not an always-updating live region.
- The hero action is keyboard operable.
- Switches expose their state through `aria-checked`.
- The document entry is a link; the return action is a button.
- Focus is moved into the document view and returned to the entry link on exit.
- The scroll-measurement frame loop runs only while its sequence is visible and active.
- Editorial typing runs only while its section is visible and scroll direction is changing.
- Preview typing is stopped while the document view is open or the browser tab is hidden.
- No canvas, WebGL context, third-party animation framework, or external script is required.

The automatic motion control follows the intent of WCAG 2.2 Success Criterion 2.2.2, which requires a pause, stop, or hide mechanism for qualifying automatically moving, scrolling, or blinking content shown alongside other content for more than five seconds. Reduced-motion handling follows the platform preference described by MDN.

## Run locally

Open `index.html` directly in a modern browser. A local server is optional. From the repository root, you can also run:

    python -m http.server 8000

Then open:

    http://localhost:8000/Motion%20Graphs/

## Interaction checklist

1. Observe the hero lines entering in sequence.
2. Watch the fixed background blocks: their coordinates remain still while their color and opacity sweep diagonally.
3. Activate `PROCESS.` to replace it with `WOLF'S CREATIVE LAB`; activate it again to return.
4. Observe the vertical sequence fade around its center point.
5. Pause and resume the vertical sequence using its visible control.
6. Scroll down while the editorial section is visible to type; scroll upward to delete.
7. Toggle Motion feedback and Ambient particles; each switch controls its named behavior.
8. Observe the single blueprint card's typing preview and its internal scroll area.
9. Open the document card, then test the return control and browser Back/Forward navigation.
10. Enable reduced motion in the operating system/browser and reload or change the preference while the page is open.

## Known boundaries

- This remains a standalone prototype, not an implementation integrated into the WCL production homepage.
- The document view is an in-page state with a hash route, not a separately loaded HTML page.
- The text action is a kinetic text replacement, not a true letterform morph.
- The particle layer is a CSS/DOM visual treatment, not a particle physics simulation.
- Reduced-motion and keyboard behavior have implementation support, but this reference is not a claim of formal WCAG conformance. Test with target browsers, assistive technologies, touch devices, and real mobile hardware before production use.

## Further reading

- [WCAG 2.2 — Success Criterion 2.2.2: Pause, Stop, Hide](https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide.html)
- [MDN — prefers-reduced-motion](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@media/prefers-reduced-motion)
