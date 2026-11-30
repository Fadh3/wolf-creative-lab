# Wolf's Creative Lab (WCL)

**Think sharp & intentional.**

Wolf's Creative Lab is a hybrid creative studio and portfolio platform. This repository contains the product direction, system architecture, database schema, and implementation source for the website and its self-managed CMS.

## Current status

- Supabase project provisioned in Singapore.
- CMS core database migration applied.
- Eight CMS tables and Row Level Security policies verified.
- Public media bucket `wcl-media` created with authenticated write policies.
- WCL public site shell added with a responsive global navigation and editorial homepage.
- **Manuscript Room v0.1** integrated into the shared WCL navigation. It supports plain-text drafting, local autosave, and word/character counts.
- Admin UI, authentication screens, media library UI, visual page builder, and public CMS renderer remain implementation milestones.

## Product direction

| Area | Decision |
|---|---|
| Brand | Wolf's Creative Lab (WCL) |
| Identity | Hybrid Creative Studio & Portfolio |
| Art direction | Minimalist |
| Character | Editorial, clean, professional |
| Audience | Prospective clients and creative audience |
| Tagline | Think sharp & intentional. |
| Wordmark | WCL. |
| Visual motif | Subtle geometric wolf emblem |
| Hosting | Undecided; keep architecture portable |

## Core product principle

WCL must be independently manageable by its owner through its own admin interface. Routine work—creating pages, arranging sections, uploading media, publishing articles, and maintaining portfolio projects—must not require editing source code or asking an assistant to perform each change.

## Repository map

- `docs/PRODUCT-DIRECTION.md` — brand and product decisions.
- `docs/ADMIN-ARCHITECTURE.md` — CMS architecture and workflows.
- `docs/ROADMAP.md` — implementation stages and acceptance criteria.
- `docs/DATABASE.md` — data model and access rules.
- `docs/MANUSCRIPT-ROOM.md` — Manuscript Room scope and behavior.
- `index.html` — WCL public homepage and site shell.
- `assets/css/site.css` and `assets/js/site.js` — shared site styles and navigation behavior.
- `manuscript-room/` — focused writing page, editor styles, and local editor logic.
- `supabase/migrations/` — database migrations.
- `admin/` — admin application (to be implemented).

## Manuscript Room

Open `index.html` to view the WCL homepage. Manuscript Room is available at `manuscript-room/index.html` and now uses the shared WCL navigation and site stylesheet. Drafts are saved in the current browser's local storage; they are not yet synced to Supabase or shared between devices.

See [docs/MANUSCRIPT-ROOM.md](docs/MANUSCRIPT-ROOM.md).

## Backend

Supabase project reference: `mhjxrpbxdwymhkusywri`  
Region: `ap-southeast-1` (Singapore)

Project URL: `https://mhjxrpbxdwymhkusywri.supabase.co`

Only the publishable key may be used in browser code. Never commit service-role or secret keys, passwords, access tokens, or private credentials. See `.env.example`.

## Development principle

Database schema and migrations are the source of truth for backend structure. Keep schema changes versioned and reviewed. Do not make production-breaking changes without a migration and verification.
