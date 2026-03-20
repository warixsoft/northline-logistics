insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token
) values
(
  '00000000-0000-0000-0000-000000000000',
  '77777777-7777-4777-8777-777777777777',
  'authenticated', 'authenticated', 'ravi@northline.test',
  crypt('northline-ravi', gen_salt('bf')),
  '2026-03-20 09:00:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Ravi Cole"}',
  '2026-03-20 09:00:00+00', '2026-03-20 09:00:00+00', '', ''
),
(
  '00000000-0000-0000-0000-000000000000',
  '88888888-8888-4888-8888-888888888888',
  'authenticated', 'authenticated', 'yard@northline.test',
  crypt('northline-yard', gen_salt('bf')),
  '2026-03-20 09:02:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Yard","role":"staff"}',
  '2026-03-20 09:02:00+00', '2026-03-20 09:02:00+00', '', ''
)
on conflict (id) do nothing;

insert into public.shipments (id, user_id, ref, origin, dest, status, created_at) values
  ('aaaa1111-1111-4111-8111-111111111111', '77777777-7777-4777-8777-777777777777', 'NL-4F21A0', 'Tilbury', 'Leeds', 'in_yard', '2026-03-21 08:00:00+00'),
  ('bbbb2222-2222-4222-8222-222222222222', '77777777-7777-4777-8777-777777777777', 'NL-9C10B2', 'Felixstowe', 'Manchester', 'booked', '2026-03-22 08:00:00+00');
