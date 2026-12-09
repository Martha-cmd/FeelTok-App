-- This project does not grant table access automatically, so grant exactly what
-- each role needs. Row Level Security still decides which rows they get.

grant select on public.profiles, public.posts, public.curated_stories,
  public.emotion_logs, public.invite_codes, public.groups,
  public.group_members, public.messages, public.feed_items to authenticated;

grant insert on public.posts, public.emotion_logs, public.messages,
  public.curated_stories, public.invite_codes to authenticated;
grant update on public.emotion_logs, public.curated_stories,
  public.invite_codes to authenticated;
grant update (display_name, story) on public.profiles to authenticated;
grant delete on public.posts, public.emotion_logs, public.groups,
  public.curated_stories, public.invite_codes to authenticated;

grant select, insert, update, delete on all tables in schema public to service_role;
-- The register function checks the code before creating the account.
grant execute on function public.verify_invite_code(text) to service_role;

-- Only invited people, who have a profile, may read shared content. This holds
-- even if public sign-up is switched on by mistake.
create function public.is_member() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid());
$$;
revoke execute on function public.is_member() from public, anon;
grant execute on function public.is_member() to authenticated;

alter policy "signed-in users read profiles" on public.profiles using (public.is_member());
alter policy "signed-in users read posts" on public.posts using (public.is_member());
alter policy "signed-in users read stories" on public.curated_stories using (public.is_member());
