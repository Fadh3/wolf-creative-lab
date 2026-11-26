# Wolf's Creative Lab (WCL)

**Think sharp & intentional.**

Wolf's Creative Lab is a hybrid creative studio and portfolio platform. This repository contains the product direction, system architecture, database schema, and implementation source for the website and its self-managed CMS.

## Current status

- Supabase project provisioned in Singapore.
- CMS core database migration applied.
- Eight CMS tables and Row Level Security policies verified.
- Public media bucket `wcl-media` created with authenticated write policies.
- Admin UI, authentication screens, media library UI, visual page builder, and public CMS renderer are still implementation milestones.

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
- `supabase/migrations/` — database migrations.
- `admin/` — admin application (to be implemented).
- `scripts/`, `styles/` — public website source (to be integrated).

## Backend

Supabase project reference: `mhjxrpbxdwymhkusywri`  
Region: `ap-southeast-1` (Singapore)

Project URL: `https://mhjxrpbxdwymhkusywri.supabase.co`

Only the publishable key may be used in browser code. Never commit service-role or secret keys, passwords, access tokens, or private credentials. See `.env.example`.

## Development principle

Database schema and migrations are the source of truth for backend structure. Keep schema changes versioned and reviewed. Do not make production-breaking changes without a migration and verification.
