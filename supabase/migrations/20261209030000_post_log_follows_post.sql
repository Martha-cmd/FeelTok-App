-- Deleting a post also deletes the emotion log it created. Logs made on their
-- own, with no post, are not touched.
alter table public.emotion_logs
  drop constraint emotion_logs_post_id_fkey,
  add constraint emotion_logs_post_id_fkey
    foreign key (post_id) references public.posts (id) on delete cascade;
