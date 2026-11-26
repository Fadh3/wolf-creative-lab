# Supabase

## Project
- Name: Wolf's Creative Lab (WCL)
- Reference: `mhjxrpbxdwymhkusywri`
- Region: Singapore (`ap-southeast-1`)
- URL: `https://mhjxrpbxdwymhkusywri.supabase.co`

## Initial database migration
The migration in `migrations/0001_wcl_cms_core.sql` establishes the CMS foundation.

## First admin setup
1. Create the owner account in Supabase Authentication.
2. Obtain the new Auth user's UUID from the dashboard.
3. Add that user as an admin using the SQL below, replacing the UUID:

```sql
insert into public.wcl_users (user_id, role)
values ('YOUR_AUTH_USER_UUID', 'admin')
on conflict (user_id)
do update set role = excluded.role;
```

Do not use an email string as a substitute for the UUID. Do not commit credentials.

## Browser configuration
The browser application needs only:
- Supabase project URL.
- Supabase publishable key.

Never put a service-role key or secret key in frontend code, GitHub, or `.env.example`.
