# Manuscript Room

## Purpose

Manuscript Room is a focused writing page within Wolf's Creative Lab (WCL). Its first version is intentionally small: open the page and write.

## Visual direction

- Follow WCL's minimalist, editorial, clean, and professional visual language.
- Keep typography and spacing restrained.
- Make the writing surface the dominant element.
- Keep navigation and status information quiet and secondary.

## Version 0.1 scope

- A document title field.
- A plain-text writing editor.
- Local autosave in the current browser.
- Word and character counts.
- Responsive layout for mobile and desktop.

## Explicitly out of scope for now

- Properties / metadata sidebars.
- Folder trees, tags, backlinks, and graph view.
- Rich-text toolbar and block controls.
- Multi-document management.
- Cloud sync, collaboration, and publishing workflow.
- Markdown preview or split-pane mode.

## Persistence limitation

The current prototype stores one draft in browser local storage. Data stays in that browser profile and is not synced to Supabase or other devices. A later persistence milestone can introduce authenticated cloud storage and multiple manuscripts.

## Source

- `manuscript-room/index.html`
- `manuscript-room/styles.css`
- `manuscript-room/editor.js`
