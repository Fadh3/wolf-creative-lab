# Implementation Roadmap

## Stage 0 — Product foundation
- [x] Define WCL brand and product direction.
- [x] Define self-service CMS requirement.
- [x] Provision Supabase project in Singapore.
- [x] Define Manuscript Room as a focused WCL writing surface.

## Stage 1 — CMS database foundation
- [x] Create membership and role table.
- [x] Create pages and page sections tables.
- [x] Create posts and projects tables.
- [x] Create media metadata table.
- [x] Create site settings and navigation tables.
- [x] Enable Row Level Security and policies.
- [x] Create public media bucket and authenticated write policies.
- [x] Verify table count, policies, bucket, and security advisor.

## Stage 2 — Authentication
- [ ] Create first Auth user.
- [ ] Promote the owner to admin in `wcl_users`.
- [ ] Build login/logout and session handling.
- [ ] Protect all admin routes.
- [ ] Enforce role-aware navigation and actions.

## Stage 3 — Media Library
- [ ] Upload files from admin to `wcl-media`.
- [ ] List and search media assets.
- [ ] Persist media metadata in `media_assets`.
- [ ] Add alt text and copy URL actions.
- [ ] Add reference-aware deletion.

## Stage 4 — Content managers
- [ ] Page Manager CRUD.
- [ ] Template and blank-canvas creation.
- [ ] Section/component registry.
- [ ] Visual section ordering and settings.
- [ ] Editorial Lab CRUD and structured blocks.
- [ ] Portfolio Manager CRUD and galleries.
- [ ] Navigation Builder.
- [ ] Site Settings UI.

### Manuscript Room — initial prototype
- [x] Create a standalone WCL writing page.
- [x] Add document title and plain-text writing area.
- [x] Add local browser autosave.
- [x] Add word and character counts.
- [x] Apply responsive, minimalist WCL styling.
- [x] Integrate the page into the shared WCL navigation/site shell.
- [ ] Decide and implement multi-document storage.
- [ ] Evaluate authenticated cloud persistence after the auth foundation is complete.

## Stage 5 — Public renderer
- [x] Create the initial public WCL homepage and shared responsive site shell.
- [ ] Replace placeholder sections with CMS-driven content.
- [ ] Render published pages from CMS data.
- [ ] Render published posts and projects.
- [ ] Resolve media references.
- [ ] Generate navigation from settings.
- [ ] Add SEO metadata and canonical URLs.
- [ ] Add responsive previews and validation.

## Stage 6 — Publishing and quality
- [ ] Draft preview.
- [ ] Publish/unpublish workflow.
- [ ] Validation for required fields and broken references.
- [ ] Accessibility and responsive QA.
- [ ] Security and performance review.

## Stage 7 — Operations
- [ ] Choose hosting provider.
- [ ] Configure deployment and environment variables.
- [ ] Add revision history and restore.
- [ ] Add backup/restore procedure.
- [ ] Document owner workflows.

## Definition of done

The CMS is not complete until the owner can independently create and publish a page, upload and reuse an image, publish a post, manage a portfolio project, and update navigation/settings through the admin UI without editing source code.
