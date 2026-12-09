-- Deleting a post no longer deletes its emotion log (undoes 20261209030000).
alter table public.emotion_logs
  drop constraint emotion_logs_post_id_fkey,
  add constraint emotion_logs_post_id_fkey
    foreign key (post_id) references public.posts (id) on delete set null;

-- A person can delete an emotion log for 5 hours after logging it, to undo a
-- mistake. After that the log stays, so the calendar and the Emotions Index
-- stay an honest record.
drop policy "delete own logs" on public.emotion_logs;
create policy "delete own recent logs" on public.emotion_logs
  for delete to authenticated
  using (user_id = auth.uid() and created_at > now() - interval '5 hours');

-- The time of logging is set by the database, never by the app, and logs
-- cannot be edited. Otherwise the 5 hours could be stretched.
drop policy "change own logs" on public.emotion_logs;
revoke update on public.emotion_logs from authenticated;
revoke insert on public.emotion_logs from authenticated;
grant insert (log_date, theme, note, post_id) on public.emotion_logs
  to authenticated;
