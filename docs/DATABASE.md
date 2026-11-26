# Database Model

Supabase project: `mhjxrpbxdwymhkusywri`  
Region: `ap-southeast-1`

## Tables

| Table | Purpose | Key fields |
|---|---|---|
| `wcl_users` | Membership and role mapping | user_id, role |
| `pages` | Page records | title, slug, template, status, SEO, settings |
| `page_sections` | Ordered page components | page_id, component_type, position, content, settings |
| `posts` | Editorial content | title, slug, excerpt, body, cover_image, category, status |
| `projects` | Portfolio entries | title, slug, summary, description, cover_image, gallery, year, featured, status |
| `media_assets` | Media metadata | filename, storage_path, public_url, mime_type, size_bytes, alt_text |
| `site_settings` | Global configuration | key, value, visibility |
| `navigation_items` | Navigation links | label, href, position, is_visible |

## Content formats

Long-form content fields (`posts.body`, `projects.description`, `projects.gallery`) use JSONB to support structured blocks and media references. The exact block contract should be versioned in the frontend component registry.

Page sections are ordered by `position` per page. Each section has a `component_type`, JSONB `content`, and JSONB `settings`.

## Publication states

Content tables use:
- `draft`
- `published`
- `archived`

Public read policies expose published pages/posts/projects. Page sections are public only when their parent page is published. Public settings/navigation are filtered by visibility flags.

## Access model

- `private.is_wcl_member()`: checks membership.
- `private.is_wcl_admin()`: checks admin role.
- Members manage CMS content.
- Admins manage membership records.
- Public roles read published/public content only.

## Storage

Bucket: `wcl-media`  
Visibility: public read  
Upload/update/delete: authenticated WCL members only  
Maximum object size: 10 MiB  
Allowed MIME types: JPEG, PNG, WebP, GIF, SVG

Public bucket URLs are accessible to anyone who knows the URL. Do not store private or sensitive files in this bucket.

## Migration

The initial schema is in `supabase/migrations/0001_wcl_cms_core.sql`. Apply future schema changes as new migrations; do not silently rewrite already-applied migrations.
