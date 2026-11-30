# Wolf's Creative Lab (WCL)

**Think sharp & intentional.**

Wolf's Creative Lab is a hybrid creative studio and portfolio platform. This repository contains the product direction, system architecture, database schema, and implementation source for the website and its self-managed CMS.

## Current status
- Supabase project provisioned in Singapore.
- CMS core database migration applied.
- Eight CMS tables and Row Level Security policies verified.
- Public media bucket wcl-media created with authenticated write policies.
- WCL public site shell and responsive navigation are in the repository.
- Manuscript Room v0.1 is integrated into the WCL navigation. It supports plain-text drafting, local autosave, and word/character counts.
- Admin UI, authentication screens, media library UI, visual page builder, and public CMS renderer remain implementation milestones.
- Modern Studio first-pass UI is implemented in the public homepage and Manuscript Room: Geist/Open Sauce typography, Sage Green + neutral Chalk Dark + Cream White tokens, side/corner gradients, responsive minimal header, and persistent Light/Dark toggle. Browser visual and functional QA remain pending.

## Product direction
| Area | Decision |
|---|---|
| Brand | Wolf's Creative Lab (WCL) |
| Identity | Hybrid Creative Studio & Portfolio |
| Art direction | Modern Studio |
| Character | Modern, minimal, editorial, precise, professional |
| Audience | Prospective clients and creative audiences |
| Tagline | Think sharp & intentional. |
| Header lockup | WCL. wordmark + negative-space wolf emblem |
| Typography | Geist headings; Open Sauce content/interface |
| Brand colors | Sage Green, neutral Chalk Dark, Cream White |
| Header | Minimal, with global Light/Dark theme control |
| Footer lockup | Single-line Wolf's Creative Lab + emblem |
| Gradient | Subtle side/corner gradient in hero and selected key elements; no centered circular glow |
| Hosting | Undecided; keep architecture portable |

See [docs/PRODUCT-DIRECTION.md](docs/PRODUCT-DIRECTION.md) and [docs/DESIGN-SYSTEM.md](docs/DESIGN-SYSTEM.md) for details.

## Core product principle
WCL must be independently manageable by its owner through its own admin interface. Routine work—creating pages, arranging sections, uploading media, publishing articles, and maintaining portfolio projects—must not require editing source code or asking an assistant to perform each change.

## Repository map
- docs/PRODUCT-DIRECTION.md — brand and product decisions.
- docs/DESIGN-SYSTEM.md — Modern Studio visual direction and design requirements.
- docs/ADMIN-ARCHITECTURE.md — CMS architecture and workflows.
- docs/ROADMAP.md — implementation stages and acceptance criteria.
- docs/DATABASE.md — data model and access rules.
- docs/MANUSCRIPT-ROOM.md — Manuscript Room scope and behavior.
- index.html — WCL public homepage and site shell.
- assets/css/site.css and assets/js/site.js — shared site styles and navigation behavior.
- manuscript-room/ — focused writing page, editor styles, and local editor logic.
- supabase/migrations/ — database migrations.
- admin/ — admin application (to be implemented).

## Manuscript Room
Open index.html to view the WCL homepage. Manuscript Room is available at manuscript-room/index.html. Drafts are saved in the current browser's local storage; they are not yet synced to Supabase or shared between devices.

See [docs/MANUSCRIPT-ROOM.md](docs/MANUSCRIPT-ROOM.md).

## Backend
Supabase project reference: mhjxrpbxdwymhkusywri  
Region: ap-southeast-1 (Singapore)

Project URL: https://mhjxrpbxdwymhkusywri.supabase.co

Only the publishable key may be used in browser code. Never commit service-role or secret keys, passwords, access tokens, or private credentials. See .env.example.

## Development principle
Database schema and migrations are the source of truth for backend structure. Keep schema changes versioned and reviewed. Do not make production-breaking changes without a migration and verification.
