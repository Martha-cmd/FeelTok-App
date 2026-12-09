-- Likes on posts. One like per person per post; the feed counts them.

create table public.post_likes (
  post_id    uuid not null references public.posts (id) on delete cascade,
  user_id    uuid not null default auth.uid()
             references public.profiles (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

alter table public.post_likes enable row level security;

create policy "members read likes" on public.post_likes
  for select to authenticated using (public.is_member());
create policy "like as yourself" on public.post_likes
  for insert to authenticated
  with check (user_id = auth.uid() and public.is_member());
create policy "remove your own like" on public.post_likes
  for delete to authenticated using (user_id = auth.uid());

grant select, insert, delete on public.post_likes to authenticated;
grant select, insert, update, delete on public.post_likes to service_role;

-- The feed gains the like count and whether the signed-in person liked each
-- post. New columns go at the end so the existing ones keep their places.
create or replace view public.feed_items with (security_invoker = true) as
  select p.id, p.author_id, pr.display_name as author_name, p.theme,
         null::text as title, p.body, p.created_at,
         (select count(*) from public.post_likes l where l.post_id = p.id)
           as like_count,
         exists (select 1 from public.post_likes l
                  where l.post_id = p.id and l.user_id = auth.uid())
           as liked_by_me
    from public.posts p
    join public.profiles pr on pr.id = p.author_id
  union all
  select s.id, null::uuid, 'FeelTok', s.theme, s.title, s.body, s.published_at,
         0::bigint, false
    from public.curated_stories s
   where s.published_at <= now();
