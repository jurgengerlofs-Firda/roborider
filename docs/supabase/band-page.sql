-- Band page: one public link that lists several riders of one account
-- (full band, acoustic, promo...). Only adds columns and one function; nothing existing changes.

alter table public.profiles
  add column if not exists page_id    text unique,   -- token in the public link band.html?b=<page_id>
  add column if not exists page_title text;          -- heading on the band page, e.g. the band name

alter table public.riders
  add column if not exists on_page    boolean not null default false,  -- listed on the band page
  add column if not exists page_label text;                           -- e.g. "Acoustic", "Promo"

-- Public read of a band page: only riders the owner put on it, and only ones that have a share link.
create or replace function public.get_band_page(token text)
returns table(page_title text, label text, title text, share_id text, updated_at timestamptz)
language sql security definer set search_path to 'public' as $$
  select p.page_title, r.page_label, r.title, r.share_id, r.updated_at
  from public.profiles p
  join public.riders r on r.user_id = p.id
  where p.page_id = token and r.on_page and r.share_id is not null
  order by r.updated_at desc;
$$;
grant execute on function public.get_band_page(text) to anon, authenticated;

-- Undo:
-- drop function public.get_band_page(text);
-- alter table public.riders drop column on_page, drop column page_label;
-- alter table public.profiles drop column page_id, drop column page_title;
