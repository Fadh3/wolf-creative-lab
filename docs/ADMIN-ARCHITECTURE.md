# Admin & CMS Architecture

## Goal

Build a self-service control center for the entire WCL website. The owner should be able to manage content and page structure independently, without routine code edits.

## System flow

```text
Admin UI
  -> Supabase Auth (identity)
  -> Postgres + Row Level Security (content and permissions)
  -> Supabase Storage (media files)
  -> Validation and publishing rules
  -> Public website renderer
  -> Published WCL website
```

## Admin areas

### 1. Dashboard
- Content counts and publishing status.
- Recent edits.
- Quick actions for page, post, project, and media creation.

### 2. Page Manager
- List, search, filter, create, edit, duplicate, archive, and delete pages.
- Creation modes: template or blank canvas.
- Page metadata: title, slug, SEO title, SEO description, status.
- Section editor: add, remove, reorder, duplicate, and configure sections.
- Prevent deletion of the active Home system page unless a replacement is assigned.

### 3. Visual Structure Editor
- Arrange sections and components.
- Configure grids, columns, spacing, alignment, backgrounds, and responsive behavior.
- Use a component registry with explicit schemas and supported settings.
- Global design tokens should be editable centrally; local overrides should be explicit.
- Preview desktop, tablet, and mobile layouts.

### 4. Media Library
- Upload images to the `wcl-media` Storage bucket.
- Browse and search assets.
- Store alt text, MIME type, file size, and public URL.
- Copy asset URL and select assets from page/post/project editors.
- Confirm references before deleting an asset.

### 5. Editorial Lab
- Create, edit, preview, schedule (future milestone), publish, and archive posts.
- Support structured content blocks rather than raw HTML.
- Support categories, cover images, excerpts, and SEO metadata.
- Can later support long-form stories, novels, and carousel content.

### 6. Manuscript Room
- A focused writing surface within WCL, separate from the CMS dashboard.
- Initial interface: document title and plain-text editor.
- Keep WCL's minimalist editorial design language; the editor remains the dominant element.
- Do not add properties panels, folder trees, tags, backlinks, graph view, or rich-text controls to the initial scope.
- Current prototype saves one draft to browser local storage and provides word/character counts.
- Cloud persistence, multiple documents, and transfer into Editorial Lab require separate future implementation decisions.

### 7. Portfolio Manager
- Manage project title, slug, summary, structured description, category, year, cover, gallery, featured state, and publication status.
- Preserve honest labels for concept projects and visual studies.

### 8. Navigation Builder
- Add, edit, reorder, show/hide, and remove navigation items.
- Validate internal links and page references.
- Add Manuscript Room to the public WCL navigation when the shared site shell is implemented.

### 9. Site Settings
- Global identity, logo/emblem assets, typography, color tokens, footer, social links, and SEO defaults.
- Separate public settings from private operational settings.

### 10. Preview & Publishing
- Draft preview must not expose unpublished content to public visitors.
- Publish/unpublish actions must be explicit.
- Public renderer reads published content only.
- Validate required fields and broken media references before publishing.

### 11. Revision history (later milestone)
- Record who changed content and when.
- Compare versions and restore prior revisions.

## Roles

- **Admin:** full access, including membership management.
- **Editor:** manage pages, posts, projects, and media; cannot manage memberships or admin-level settings.

The initial database helper functions distinguish membership from admin privileges. Admin-only operations must use the admin helper.

## Data ownership

- Supabase Auth owns identities and sessions.
- `wcl_users` maps authenticated users to WCL roles.
- Postgres owns structured content and relationships.
- Supabase Storage owns binary media objects.
- Public website is a renderer, not a separate content source.
- The current Manuscript Room prototype stores its draft locally in the browser; it does not yet use Supabase.

## Security

- Enable RLS on every exposed content table.
- Public users can read only published content and explicitly public settings/navigation.
- Authenticated WCL members can manage CMS content.
- Only admins can manage WCL memberships.
- Never expose service-role or secret keys in browser code.
- Public media URLs are intentionally accessible; write operations remain authenticated and policy-controlled.

## Portability

Keep content schemas and renderer contracts independent of a specific hosting provider. Supabase is the current backend, while frontend hosting remains undecided.
