-- Data for the Super Admin panel (FA-11). Both functions check the role on the
-- server and refuse anyone else, so hiding a menu in the app is not the only
-- protection. Private group messages are never included.

create function public.admin_users() returns table (
  id uuid, display_name text, role text, status text, created_at timestamptz,
  post_count bigint, log_count bigint, last_active timestamptz
)
language plpgsql stable security definer set search_path = public as $$
begin
  if not is_super_admin() then
    raise exception 'not_admin';
  end if;

  return query
  select p.id, p.display_name, p.role, p.status, p.created_at,
         (select count(*) from posts x where x.author_id = p.id),
         (select count(*) from emotion_logs l where l.user_id = p.id),
         greatest(
           (select max(x.created_at) from posts x where x.author_id = p.id),
           (select max(l.created_at) from emotion_logs l where l.user_id = p.id)
         )
    from profiles p
   order by p.created_at desc;
end;
$$;

-- A person's 30 most recent posts and emotion logs, newest first.
create function public.admin_user_activity(uid uuid) returns table (
  kind text, theme public.hi_six_theme, body text, created_at timestamptz
)
language plpgsql stable security definer set search_path = public as $$
begin
  if not is_super_admin() then
    raise exception 'not_admin';
  end if;

  return query
  select * from (
    select 'post'::text, x.theme, x.body, x.created_at
      from posts x where x.author_id = uid
    union all
    select 'emotion'::text, l.theme, l.note, l.created_at
      from emotion_logs l where l.user_id = uid
  ) as activity
  order by 4 desc
  limit 30;
end;
$$;

revoke execute on function public.admin_users() from public, anon;
revoke execute on function public.admin_user_activity(uuid) from public, anon;
grant execute on function public.admin_users() to authenticated;
grant execute on function public.admin_user_activity(uuid) to authenticated;
