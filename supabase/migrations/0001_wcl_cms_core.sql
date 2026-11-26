-- Wolf's Creative Lab — CMS core
-- Applied to project mhjxrpbxdwymhkusywri (Singapore).
-- Keep future schema changes in new migration files.

create schema if not exists private;

create table public.wcl_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'editor' check (role in ('admin','editor')),
  created_at timestamptz not null default now()
);

create or replace function private.is_wcl_member()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.wcl_users u
    where u.user_id = (select auth.uid())
  );
$$;

create or replace function private.is_wcl_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.wcl_users u
    where u.user_id = (select auth.uid()) and u.role = 'admin'
  );
$$;

revoke all on function private.is_wcl_member() from public, anon;
revoke all on function private.is_wcl_admin() from public, anon;
grant usage on schema private to authenticated;
grant execute on function private.is_wcl_member() to authenticated;
grant execute on function private.is_wcl_admin() to authenticated;

create table public.pages (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text not null unique,
  template text not null default 'blank',
  status text not null default 'draft' check (status in ('draft','published','archived')),
  seo_title text,
  seo_description text,
  settings jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.page_sections (
  id uuid primary key default gen_random_uuid(),
  page_id uuid not null references public.pages(id) on delete cascade,
  component_type text not null,
  position integer not null default 0,
  content jsonb not null default '{}'::jsonb,
  settings jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(page_id, position)
);

create table public.posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text not null unique,
  excerpt text,
  body jsonb not null default '[]'::jsonb,
  cover_image text,
  category text,
  status text not null default 'draft' check (status in ('draft','published','archived')),
  published_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text not null unique,
  summary text,
  description jsonb not null default '[]'::jsonb,
  category text,
  cover_image text,
  gallery jsonb not null default '[]'::jsonb,
  project_year integer,
  status text not null default 'draft' check (status in ('draft','published','archived')),
  featured boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.media_assets (
  id uuid primary key default gen_random_uuid(),
  filename text not null,
  storage_path text not null unique,
  public_url text not null,
  mime_type text,
  size_bytes bigint,
  alt_text text,
  created_at timestamptz not null default now()
);

create table public.site_settings (
  key text primary key,
  value jsonb not null default '{}'::jsonb,
  visibility text not null default 'private' check (visibility in ('public','private')),
  updated_at timestamptz not null default now()
);

create table public.navigation_items (
  id uuid primary key default gen_random_uuid(),
  label text not null,
  href text not null,
  position integer not null default 0,
  is_visible boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger language plpgsql set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger pages_set_updated_at before update on public.pages
for each row execute function public.set_updated_at();
create trigger page_sections_set_updated_at before update on public.page_sections
for each row execute function public.set_updated_at();
create trigger posts_set_updated_at before update on public.posts
for each row execute function public.set_updated_at();
create trigger projects_set_updated_at before update on public.projects
for each row execute function public.set_updated_at();
create trigger site_settings_set_updated_at before update on public.site_settings
for each row execute function public.set_updated_at();
create trigger navigation_items_set_updated_at before update on public.navigation_items
for each row execute function public.set_updated_at();

alter table public.wcl_users enable row level security;
alter table public.pages enable row level security;
alter table public.page_sections enable row level security;
alter table public.posts enable row level security;
alter table public.projects enable row level security;
alter table public.media_assets enable row level security;
alter table public.site_settings enable row level security;
alter table public.navigation_items enable row level security;

create policy "Members can read own membership" on public.wcl_users
for select to authenticated using (user_id = (select auth.uid()));
create policy "Admins manage memberships" on public.wcl_users
for all to authenticated using (private.is_wcl_admin())
with check (private.is_wcl_admin());

create policy "Public read published pages" on public.pages
for select to anon, authenticated using (status = 'published');
create policy "Members manage pages" on public.pages
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

create policy "Public read published page sections" on public.page_sections
for select to anon, authenticated using (
  exists (select 1 from public.pages p where p.id = page_id and p.status = 'published')
);
create policy "Members manage page sections" on public.page_sections
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

create policy "Public read published posts" on public.posts
for select to anon, authenticated using (status = 'published');
create policy "Members manage posts" on public.posts
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

create policy "Public read published projects" on public.projects
for select to anon, authenticated using (status = 'published');
create policy "Members manage projects" on public.projects
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

create policy "Members manage media metadata" on public.media_assets
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

create policy "Public read public site settings" on public.site_settings
for select to anon, authenticated using (visibility = 'public');
create policy "Members manage site settings" on public.site_settings
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

create policy "Public read visible navigation" on public.navigation_items
for select to anon, authenticated using (is_visible = true);
create policy "Members manage navigation" on public.navigation_items
for all to authenticated using (private.is_wcl_member())
with check (private.is_wcl_member());

grant select on public.pages, public.page_sections, public.posts, public.projects, public.site_settings, public.navigation_items to anon, authenticated;
grant select, insert, update, delete on public.wcl_users, public.pages, public.page_sections, public.posts, public.projects, public.media_assets, public.site_settings, public.navigation_items to authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('wcl-media', 'wcl-media', true, 10485760, array['image/jpeg','image/png','image/webp','image/gif','image/svg+xml'])
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

create policy "WCL members upload media" on storage.objects
for insert to authenticated
with check (bucket_id = 'wcl-media' and private.is_wcl_member());

create policy "WCL members update media" on storage.objects
for update to authenticated
using (bucket_id = 'wcl-media' and private.is_wcl_member())
with check (bucket_id = 'wcl-media' and private.is_wcl_member());

create policy "WCL members delete media" on storage.objects
for delete to authenticated
using (bucket_id = 'wcl-media' and private.is_wcl_member());
