-- Starter data that needs no accounts. Safe to run more than once.

-- Five random invite codes. Read them in Table Editor > invite_codes.
insert into public.invite_codes (code)
select upper(substr(md5(gen_random_uuid()::text), 1, 6))
  from generate_series(1, 5)
 where not exists (select 1 from public.invite_codes where status = 'unused')
on conflict do nothing;

insert into public.curated_stories (title, body, theme)
select * from (values
  ('Three slow breaths',
   'Before you reply to a hard message, breathe in for four counts and out for six. Do it three times. The reply you write after will be kinder.',
   'mindfulness'::public.hi_six_theme),
  ('Say the name',
   'A thank you lands better when you say who it is for and what they did. Try it once today.',
   'thankYou'::public.hi_six_theme),
  ('An apology without a but',
   'Say what happened and how you will do better. Leave out the explanation until they ask for it.',
   'apology'::public.hi_six_theme)
) as story(title, body, theme)
 where not exists (select 1 from public.curated_stories);
