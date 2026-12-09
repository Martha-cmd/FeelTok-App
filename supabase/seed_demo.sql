-- Demo people and activity (all made up). Run once in the SQL Editor after
-- creating these three users in Authentication > Users with "Auto Confirm":
--   amara@example.com, okafor@example.com, tunde@example.com
-- Passwords are chosen there and never stored in this repository.

insert into public.profiles (id, display_name, story, role)
select u.id, demo.name, demo.story, demo.role
  from (values
    ('amara@example.com', 'Amara', 'A teacher who wants to thank a mentor.', 'user'),
    ('okafor@example.com', 'Mrs Okafor', 'A grandmother who loves family news.', 'user'),
    ('tunde@example.com', 'Tunde', 'A manager who logs gratitude daily.', 'super_admin')
  ) as demo(email, name, story, role)
  join auth.users u on u.email = demo.email
on conflict (id) do nothing;

insert into public.posts (author_id, theme, body, created_at)
select u.id, demo.theme::public.hi_six_theme, demo.body, now() - demo.age
  from (values
    ('amara@example.com', 'thankYou', 'Thank you to my mentor for believing in me before I did.', interval '3 days'),
    ('okafor@example.com', 'love', 'My grandchildren called today and the whole house felt warmer.', interval '1 day'),
    ('tunde@example.com', 'appreciation', 'My team carried a hard week without complaint.', interval '5 hours')
  ) as demo(email, theme, body, age)
  join auth.users u on u.email = demo.email;

-- Emotion logs over the last 30 days so the calendar and index look real.
insert into public.emotion_logs (user_id, log_date, theme)
select u.id,
       current_date - day,
       (enum_range(null::public.hi_six_theme))[1 + (day % 6)]
  from auth.users u
 cross join generate_series(0, 29) as day
 where u.email in ('amara@example.com', 'tunde@example.com')
   and day % 5 <> 4;

with new_group as (
  insert into public.groups (name, created_by)
  select 'Family and friends', id from auth.users where email = 'okafor@example.com'
  returning id
)
insert into public.group_members (group_id, user_id)
select new_group.id, u.id
  from new_group
  join auth.users u on u.email in ('amara@example.com', 'okafor@example.com');
