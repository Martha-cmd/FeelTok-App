-- FeelTok schema, access rules and functions (PRD section 12).

create type public.hi_six_theme as enum
  ('love', 'gratitude', 'apology', 'appreciation', 'mindfulness', 'thankYou');

-- Tables ---------------------------------------------------------------------

create table public.profiles (
  id           uuid primary key references auth.users (id) on delete cascade,
  display_name text not null check (char_length(display_name) between 2 and 30),
  story        text not null check (char_length(story) between 10 and 500),
  role         text not null default 'user' check (role in ('user', 'super_admin')),
  status       text not null default 'active' check (status in ('active', 'suspended')),
  created_at   timestamptz not null default now()
);

create table public.invite_codes (
  code       text primary key check (code ~ '^[A-Z0-9]{6}$'),
  created_by uuid references public.profiles (id) on delete set null,
  used_by    uuid references public.profiles (id) on delete set null,
  status     text not null default 'unused' check (status in ('unused', 'used')),
  expires_at timestamptz not null default now() + interval '30 days',
  used_at    timestamptz
);

create table public.posts (
  id         uuid primary key default gen_random_uuid(),
  author_id  uuid not null default auth.uid()
             references public.profiles (id) on delete cascade,
  theme      public.hi_six_theme not null,
  body       text not null check (char_length(btrim(body)) between 1 and 280),
  created_at timestamptz not null default now()
);

create table public.curated_stories (
  id           uuid primary key default gen_random_uuid(),
  title        text not null check (char_length(title) between 1 and 120),
  body         text not null check (char_length(body) between 1 and 4000),
  theme        public.hi_six_theme not null,
  published_at timestamptz not null default now(),
  created_by   uuid references public.profiles (id) on delete set null
);

create table public.emotion_logs (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null default auth.uid()
             references public.profiles (id) on delete cascade,
  log_date   date not null,
  theme      public.hi_six_theme not null,
  note       text not null default '' check (char_length(note) <= 280),
  post_id    uuid references public.posts (id) on delete set null,
  created_at timestamptz not null default now()
);

create table public.groups (
  id         uuid primary key default gen_random_uuid(),
  name       text not null check (char_length(btrim(name)) between 1 and 40),
  created_by uuid references public.profiles (id) on delete set null,
  created_at timestamptz not null default now()
);

create table public.group_members (
  group_id  uuid not null references public.groups (id) on delete cascade,
  user_id   uuid not null references public.profiles (id) on delete cascade,
  joined_at timestamptz not null default now(),
  primary key (group_id, user_id)
);

create table public.messages (
  id         uuid primary key default gen_random_uuid(),
  group_id   uuid not null references public.groups (id) on delete cascade,
  sender_id  uuid not null default auth.uid()
             references public.profiles (id) on delete cascade,
  body       text not null check (char_length(btrim(body)) between 1 and 1000),
  created_at timestamptz not null default now()
);

create index posts_newest on public.posts (created_at desc);
create index posts_by_author on public.posts (author_id);
create index emotion_logs_by_user on public.emotion_logs (user_id, log_date);
create index group_members_by_user on public.group_members (user_id);
create index messages_by_group on public.messages (group_id, created_at);

-- Helpers. "security definer" avoids policies that call themselves. ----------

create function public.is_super_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and role = 'super_admin');
$$;

create function public.is_group_member(gid uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from group_members where group_id = gid and user_id = auth.uid());
$$;

-- Row Level Security ----------------------------------------------------------

alter table public.profiles        enable row level security;
alter table public.invite_codes    enable row level security;
alter table public.posts           enable row level security;
alter table public.curated_stories enable row level security;
alter table public.emotion_logs    enable row level security;
alter table public.groups          enable row level security;
alter table public.group_members   enable row level security;
alter table public.messages        enable row level security;

-- Profiles are created by the register function only. A person may change
-- their name and story, never their role or status.
revoke insert, update, delete on public.profiles from anon, authenticated;
grant update (display_name, story) on public.profiles to authenticated;

create policy "signed-in users read profiles" on public.profiles
  for select to authenticated using (true);
create policy "update own profile" on public.profiles
  for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

create policy "admin manages invite codes" on public.invite_codes
  for all to authenticated
  using (public.is_super_admin()) with check (public.is_super_admin());

create policy "signed-in users read posts" on public.posts
  for select to authenticated using (true);
create policy "create own posts" on public.posts
  for insert to authenticated with check (author_id = auth.uid());
create policy "delete own posts" on public.posts
  for delete to authenticated using (author_id = auth.uid());

create policy "signed-in users read stories" on public.curated_stories
  for select to authenticated using (true);
create policy "admin manages stories" on public.curated_stories
  for all to authenticated
  using (public.is_super_admin()) with check (public.is_super_admin());

create policy "read own logs" on public.emotion_logs
  for select to authenticated using (user_id = auth.uid() or public.is_super_admin());
create policy "write own logs" on public.emotion_logs
  for insert to authenticated with check (user_id = auth.uid());
create policy "change own logs" on public.emotion_logs
  for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "delete own logs" on public.emotion_logs
  for delete to authenticated using (user_id = auth.uid());

-- Groups are created and edited through the functions below.
create policy "members read their groups" on public.groups
  for select to authenticated using (public.is_group_member(id));
create policy "creator deletes group" on public.groups
  for delete to authenticated using (created_by = auth.uid());

create policy "members read membership" on public.group_members
  for select to authenticated using (public.is_group_member(group_id));

create policy "members read messages" on public.messages
  for select to authenticated using (public.is_group_member(group_id));
create policy "members send messages" on public.messages
  for insert to authenticated
  with check (sender_id = auth.uid() and public.is_group_member(group_id));

-- Feed: posts and curated stories in one list, so it can be paged. ------------

create view public.feed_items with (security_invoker = true) as
  select p.id, p.author_id, pr.display_name as author_name, p.theme,
         null::text as title, p.body, p.created_at
    from public.posts p
    join public.profiles pr on pr.id = p.author_id
  union all
  select s.id, null::uuid, 'FeelTok', s.theme, s.title, s.body, s.published_at
    from public.curated_stories s
   where s.published_at <= now();

-- Emotions Index. "today" comes from the phone so time zones are right. -------

create function public.emotion_counts(period text, today date)
returns table (theme public.hi_six_theme, total bigint)
language sql stable security invoker set search_path = public as $$
  select l.theme, count(*)
    from emotion_logs l
   where l.user_id = auth.uid()
     and l.log_date >= date_trunc(period, today)::date
     and l.log_date < (date_trunc(period, today) + ('1 ' || period)::interval)::date
   group by l.theme;
$$;

-- Days in a row ending today, or yesterday if nothing is logged today yet.
create function public.emotion_streak(today date) returns integer
language sql stable security invoker set search_path = public as $$
  with days as (
    select distinct log_date from emotion_logs
     where user_id = auth.uid() and log_date <= today
  ),
  numbered as (
    select log_date,
           log_date + (row_number() over (order by log_date desc))::integer as run
      from days
  )
  select count(*)::integer
    from numbered
   where run = (select run from numbered
                 where log_date >= today - 1
                 order by log_date desc limit 1);
$$;

-- Groups ----------------------------------------------------------------------

create function public.create_group(group_name text, member_ids uuid[]) returns uuid
language plpgsql security definer set search_path = public as $$
declare
  new_id uuid;
begin
  if auth.uid() is null then
    raise exception 'not signed in';
  end if;

  insert into groups (name, created_by)
  values (btrim(group_name), auth.uid())
  returning id into new_id;

  insert into group_members (group_id, user_id)
  select new_id, member from unnest(member_ids || auth.uid()) as member
  on conflict do nothing;

  return new_id;
end;
$$;

create function public.update_group(gid uuid, group_name text, member_ids uuid[])
returns void
language plpgsql security definer set search_path = public as $$
begin
  if not exists (select 1 from groups where id = gid and created_by = auth.uid()) then
    raise exception 'only the creator can edit this group';
  end if;

  update groups set name = btrim(group_name) where id = gid;
  delete from group_members
   where group_id = gid and user_id <> auth.uid() and user_id <> all (member_ids);
  insert into group_members (group_id, user_id)
  select gid, member from unnest(member_ids) as member
  on conflict do nothing;
end;
$$;

-- Invite codes ----------------------------------------------------------------

create function public.verify_invite_code(code text) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from invite_codes c
     where c.code = upper(verify_invite_code.code)
       and c.status = 'unused'
       and c.expires_at > now()
  );
$$;

-- Called only by the register Edge Function. It creates the profile and uses
-- up the code in one transaction, so a failure leaves the code unused.
create function public.complete_registration(
  invite text, new_user uuid, new_name text, new_story text
) returns void
language plpgsql security definer set search_path = public as $$
begin
  perform 1 from invite_codes
    where code = upper(invite) and status = 'unused' and expires_at > now()
    for update;
  if not found then
    raise exception 'invalid_code';
  end if;

  insert into profiles (id, display_name, story)
  values (new_user, btrim(new_name), btrim(new_story));

  update invite_codes
     set status = 'used', used_by = new_user, used_at = now()
   where code = upper(invite);
end;
$$;

-- Who may call what.
revoke execute on all functions in schema public from public, anon;
grant execute on function public.verify_invite_code(text) to anon, authenticated;
grant execute on function public.is_super_admin() to authenticated;
grant execute on function public.is_group_member(uuid) to authenticated;
grant execute on function public.emotion_counts(text, date) to authenticated;
grant execute on function public.emotion_streak(date) to authenticated;
grant execute on function public.create_group(text, uuid[]) to authenticated;
grant execute on function public.update_group(uuid, text, uuid[]) to authenticated;
revoke execute on function public.complete_registration(text, uuid, text, text)
  from authenticated;
grant execute on function public.complete_registration(text, uuid, text, text)
  to service_role;

-- Real-time chat. Row Level Security still applies to what each person gets.
alter publication supabase_realtime add table public.messages;
