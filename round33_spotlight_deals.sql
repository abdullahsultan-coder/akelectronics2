-- =========================================================
-- AK ELECTRONICS PRO — ROUND 33: SPOTLIGHT DEALS (editable from Admin)
-- Run in Supabase SQL Editor.
-- The homepage "This week's spotlight deals" used to be a fixed list
-- inside script.js. This table lets Admin add / edit / hide / delete
-- deals (with picture) from the new "Spotlight Deals" admin tab.
-- Pictures reuse the existing public "ads-media" storage bucket.
-- =========================================================

create table if not exists public.deals (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  tag text not null default '',
  old_price numeric,
  new_price numeric,
  image text,
  link_url text,
  active boolean not null default true,
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

alter table public.deals enable row level security;

-- Everyone can see ACTIVE deals on the website; admin sees all.
create policy "Public can view active deals"
  on public.deals for select
  using (active = true or auth.jwt() ->> 'email' = 'abdullahsultan6@gmail.com');

create policy "Admin manages deals"
  on public.deals for all
  using (auth.jwt() ->> 'email' = 'abdullahsultan6@gmail.com')
  with check (auth.jwt() ->> 'email' = 'abdullahsultan6@gmail.com');
