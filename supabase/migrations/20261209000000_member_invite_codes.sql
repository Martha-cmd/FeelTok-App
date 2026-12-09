-- FA-13: every member has one invite code at a time, and it works once. Their
-- code is created the first time they ask for it. When someone has used it, or
-- it has expired, asking again creates a new one.
create function public.my_invite_code() returns text
language plpgsql security definer set search_path = public as $$
declare
  me uuid := auth.uid();
  current_code text;
  candidate text;
begin
  if not is_member() then
    raise exception 'not_a_member';
  end if;

  -- One request at a time per member, so two taps cannot make two codes.
  perform pg_advisory_xact_lock(hashtext(me::text));

  select code into current_code
    from invite_codes
   where created_by = me and status = 'unused' and expires_at > now()
   order by expires_at desc
   limit 1;
  if current_code is not null then
    return current_code;
  end if;

  loop
    candidate := upper(substr(md5(random()::text || clock_timestamp()::text), 1, 6));
    begin
      insert into invite_codes (code, created_by, expires_at)
      values (candidate, me, now() + interval '7 days');
      return candidate;
    exception when unique_violation then
      -- Another code has this value: try a different one.
    end;
  end loop;
end;
$$;

revoke execute on function public.my_invite_code() from public, anon;
grant execute on function public.my_invite_code() to authenticated;
