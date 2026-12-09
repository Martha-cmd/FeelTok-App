-- A post also logs the emotion for that day, in one step, so the calendar and
-- the Emotions Index count it. The phone sends its own date, so time zones are
-- right. Both inserts run as the signed-in person, so Row Level Security applies.
create function public.create_post(
  post_theme public.hi_six_theme, post_body text, post_day date
) returns public.feed_items
language plpgsql security invoker set search_path = public as $$
declare
  new_id uuid;
  result public.feed_items;
begin
  insert into posts (theme, body)
  values (post_theme, btrim(post_body))
  returning id into new_id;

  insert into emotion_logs (log_date, theme, note, post_id)
  values (post_day, post_theme, btrim(post_body), new_id);

  select * into result from feed_items where id = new_id;
  return result;
end;
$$;

revoke execute on function public.create_post(public.hi_six_theme, text, date)
  from public, anon;
grant execute on function public.create_post(public.hi_six_theme, text, date)
  to authenticated;
