-- ============================================================================
-- Cari.In Mobile — Supabase Schema (Synced from Remote)
-- Project: kytsksnyoyffwbksotps
-- Sync Date: 2026-07-28
--
-- Schema ini dihasilkan dari remote Supabase yang AKTIF dan TERVERIFIKASI
-- berjalan. JANGAN mengubah file ini dengan definisi lokal lama.
--
-- Tables: 5 (profiles, reports, conversations, messages, notifications)
-- Functions: 14 (6 admin RPC, 2 mahasiswa RPC, 2 helper, 4 trigger)
-- RLS Policies: 14
-- Triggers: 6
-- ============================================================================

-- ============================================================================
-- 1. TABLES
-- ============================================================================

create table if not exists public.profiles (
  id              uuid        primary key references auth.users(id) on delete cascade,
  name            text        not null,
  nim             text        unique,
  email           text        not null unique,
  role            text        not null default 'mahasiswa',
  faculty         text,
  department      text,
  avatar_url      text,
  is_verified     boolean     not null default false,
  expo_push_token text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

create table if not exists public.reports (
  id               uuid        primary key default gen_random_uuid(),
  user_id          uuid        references public.profiles(id) on delete set null,
  type             text        not null,
  title            text        not null,
  description      text,
  category         text        not null,
  location         text        not null,
  custody_point    text,
  photo_url        text,
  status           text        not null default 'pending',
  admin_note       text,
  created_by_admin boolean     not null default false,
  reporter_name    text,
  reporter_nim     text,
  reporter_faculty text,
  resolved_at      timestamptz,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  event_time       timestamptz
);

create table if not exists public.conversations (
  id           uuid        primary key default gen_random_uuid(),
  report_id    uuid        not null references public.reports(id) on delete cascade,
  user_a_id    uuid        not null references public.profiles(id) on delete cascade,
  user_b_id    uuid        not null references public.profiles(id) on delete cascade,
  last_message text,
  last_at      timestamptz,
  created_at   timestamptz not null default now(),
  unique (report_id, user_a_id, user_b_id),
  check (user_a_id <> user_b_id)
);

create table if not exists public.messages (
  id              uuid        primary key default gen_random_uuid(),
  conversation_id uuid        not null references public.conversations(id) on delete cascade,
  sender_id       uuid        not null references public.profiles(id) on delete cascade,
  content         text        not null,
  is_read         boolean     not null default false,
  created_at      timestamptz not null default now()
);

create table if not exists public.notifications (
  id         uuid        primary key default gen_random_uuid(),
  user_id    uuid        not null references public.profiles(id) on delete cascade,
  type       text        not null,
  title      text        not null,
  body       text        not null,
  is_read    boolean     not null default false,
  ref_id     uuid,
  created_at timestamptz not null default now()
);

-- ============================================================================
-- 2. INDEXES
-- ============================================================================

create index if not exists idx_reports_created_at on public.reports (created_at desc);
create index if not exists idx_reports_status     on public.reports (status);
create index if not exists idx_reports_type       on public.reports (type);
create index if not exists idx_reports_user_id    on public.reports (user_id);
create index if not exists idx_profiles_email_unique on public.profiles (lower(email));
create index if not exists idx_profiles_nim_unique   on public.profiles (nim) where nim is not null;
create index if not exists idx_conversations_user_a  on public.conversations (user_a_id);
create index if not exists idx_conversations_user_b  on public.conversations (user_b_id);
create index if not exists idx_messages_conversation  on public.messages (conversation_id, created_at);
create index if not exists idx_messages_sender_id     on public.messages (sender_id);
create index if not exists idx_notifications_user     on public.notifications (user_id, is_read, created_at desc);

-- ============================================================================
-- 3. RLS POLICIES
-- ============================================================================

alter table public.reports        enable row level security;
alter table public.profiles       enable row level security;
alter table public.conversations  enable row level security;
alter table public.messages       enable row level security;
alter table public.notifications  enable row level security;

-- reports
create policy reports_select_approved on public.reports
  for select to authenticated using (status = any (array['approved', 'resolved']));
create policy reports_select_admin    on public.reports
  for select to authenticated using (is_admin());
create policy reports_select_own      on public.reports
  for select to authenticated using (user_id = auth.uid());
create policy reports_insert_own      on public.reports
  for insert to authenticated with check (user_id = auth.uid());
create policy reports_update_self     on public.reports
  for update to authenticated
  using (user_id = auth.uid() and status = any (array['pending', 'approved']))
  with check (user_id = auth.uid());
create policy reports_delete_own      on public.reports
  for delete to authenticated using (user_id = auth.uid());

-- profiles
create policy profiles_select_own on public.profiles
  for select to authenticated using (id = auth.uid());
create policy profiles_update_own on public.profiles
  for update to authenticated
  using (id = auth.uid())
  with check (id = auth.uid() and role = (select role from public.profiles where id = auth.uid()));

-- conversations
create policy conversations_select_participant on public.conversations
  for select to authenticated using (user_a_id = auth.uid() or user_b_id = auth.uid());
create policy conversations_insert_participant on public.conversations
  for insert to authenticated with check (user_a_id = auth.uid() or user_b_id = auth.uid());

-- messages
create policy messages_select_conversation on public.messages
  for select to authenticated
  using (exists (select 1 from public.conversations c
    where c.id = messages.conversation_id and (c.user_a_id = auth.uid() or c.user_b_id = auth.uid())));
create policy messages_insert_conversation on public.messages
  for insert to authenticated
  with check (exists (select 1 from public.conversations c
    where c.id = messages.conversation_id and (c.user_a_id = auth.uid() or c.user_b_id = auth.uid())));

-- notifications
create policy notifications_select_own on public.notifications
  for select to authenticated using (user_id = auth.uid());
create policy notifications_update_own on public.notifications
  for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- ============================================================================
-- 4. FUNCTIONS (synced from remote — SEARCH_PATH = public di semua)
-- ============================================================================

-- Helper: cek role admin
create or replace function public.is_admin()
  returns boolean
  language sql
  stable
  security definer
  set search_path = public
as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin');
$$;

-- Mahasiswa: lihat profil sendiri (bypass column GRANT)
create or replace function public.get_my_profile()
  returns setof public.profiles
  language sql
  stable
  security definer
  set search_path = public
as $$
  select * from public.profiles where id = auth.uid();
$$;

-- Mahasiswa: tandai laporan selesai
create or replace function public.mark_report_resolved(p_report_id uuid)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  update public.reports set status = 'resolved', resolved_at = now()
  where id = p_report_id and user_id = auth.uid() and status = 'approved'
  returning * into v_report;
  if not found then raise exception 'Laporan tidak ditemukan, bukan milik Anda, atau belum disetujui.'; end if;
  return v_report;
end;
$$;

-- Admin: approve report
create or replace function public.approve_report(p_report_id uuid, p_admin_note text default null)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  if not is_admin() then raise exception 'Hanya admin yang bisa approve laporan.'; end if;
  update public.reports set status = 'approved', admin_note = coalesce(p_admin_note, admin_note)
  where id = p_report_id and status = 'pending' returning * into v_report;
  if not found then raise exception 'Laporan tidak ditemukan atau sudah diproses.'; end if;
  insert into public.notifications (user_id, type, title, body, ref_id)
  values (v_report.user_id, 'report_approved', 'Laporan Disetujui',
    'Laporan "' || v_report.title || '" telah disetujui dan tampil di feed.', v_report.id);
  return v_report;
end;
$$;

-- Admin: reject report
create or replace function public.reject_report(p_report_id uuid, p_admin_note text)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  if not is_admin() then raise exception 'Hanya admin yang bisa reject laporan.'; end if;
  if p_admin_note is null or p_admin_note = '' then raise exception 'Alasan penolakan wajib diisi.'; end if;
  update public.reports set status = 'rejected', admin_note = p_admin_note
  where id = p_report_id and status = 'pending' returning * into v_report;
  if not found then raise exception 'Laporan tidak ditemukan atau sudah diproses.'; end if;
  insert into public.notifications (user_id, type, title, body, ref_id)
  values (v_report.user_id, 'report_rejected', 'Laporan Ditolak',
    'Laporan "' || v_report.title || '" ditolak. Alasan: ' || p_admin_note, v_report.id);
  return v_report;
end;
$$;

-- Admin: update status (generic approve/reject — backwards compatible)
create or replace function public.update_report_status(p_report_id uuid, p_new_status text, p_admin_note text default null)
  returns void
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_user_id uuid;
begin
  if not public.is_admin() then raise exception 'Hanya admin yang boleh mengubah status laporan.'; end if;
  if p_new_status not in ('approved','rejected') then raise exception 'Status tidak valid: %',p_new_status; end if;
  update public.reports set status=p_new_status,admin_note=p_admin_note where id=p_report_id and status<>'resolved' returning user_id into v_user_id;
  if not found then raise exception 'Laporan tidak ditemukan.'; end if;
  if v_user_id is not null then
    if p_new_status='approved' then insert into public.notifications(user_id,type,title,body,ref_id) values(v_user_id,'report_approved','Laporan Disetujui','Laporan "'||(select title from public.reports where id=p_report_id)||'" telah disetujui.',p_report_id);
    elsif p_new_status='rejected' then insert into public.notifications(user_id,type,title,body,ref_id) values(v_user_id,'report_rejected','Laporan Ditolak',case when p_admin_note is not null then 'Laporan "'||(select title from public.reports where id=p_report_id)||'" ditolak. Alasan: '||p_admin_note else 'Laporan "'||(select title from public.reports where id=p_report_id)||'" ditolak.' end,p_report_id); end if;
  end if;
end;
$$;

-- Admin: buat walk-in report
create or replace function public.create_admin_report(
  p_type text, p_title text, p_description text, p_category text, p_location text,
  p_custody_point text default null, p_photo_url text default null,
  p_reporter_name text default null, p_reporter_nim text default null,
  p_reporter_faculty text default null, p_event_time timestamptz default null
)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  if not is_admin() then raise exception 'Hanya admin yang bisa membuat walk-in report.'; end if;
  insert into public.reports (user_id, type, title, description, category, location, custody_point, photo_url, status, created_by_admin, reporter_name, reporter_nim, reporter_faculty)
  values (auth.uid(), p_type, p_title, p_description, p_category, p_location, p_custody_point, p_photo_url, 'approved', true, p_reporter_name, p_reporter_nim, p_reporter_faculty)
  returning * into v_report;
  return v_report;
end;
$$;

-- Admin: edit laporan
create or replace function public.update_admin_report(
  p_report_id uuid, p_type text, p_title text, p_description text, p_category text, p_location text,
  p_custody_point text default null, p_photo_url text default null, p_status text default null,
  p_reporter_name text default null, p_reporter_nim text default null,
  p_reporter_faculty text default null, p_event_time timestamptz default null
)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  if not is_admin() then raise exception 'Hanya admin yang bisa edit laporan.'; end if;
  update public.reports set
    type = p_type, title = p_title, description = p_description,
    category = p_category, location = p_location,
    custody_point = coalesce(p_custody_point, custody_point),
    photo_url = coalesce(p_photo_url, photo_url),
    reporter_name = coalesce(p_reporter_name, reporter_name),
    reporter_nim = coalesce(p_reporter_nim, reporter_nim),
    reporter_faculty = coalesce(p_reporter_faculty, reporter_faculty)
  where id = p_report_id returning * into v_report;
  return v_report;
end;
$$;

-- Admin: tandai laporan selesai
create or replace function public.admin_mark_report_resolved(p_report_id uuid)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  if not is_admin() then raise exception 'Hanya admin yang bisa menyelesaikan laporan.'; end if;
  update public.reports set status = 'resolved', resolved_at = now()
  where id = p_report_id and status = 'approved' returning * into v_report;
  if not found then raise exception 'Laporan tidak ditemukan atau bukan berstatus aktif.'; end if;
  return v_report;
end;
$$;

-- Admin: resolve report (alias)
create or replace function public.admin_resolve_report(p_report_id uuid)
  returns public.reports
  language plpgsql
  security definer
  set search_path = public
as $$
declare v_report public.reports;
begin
  if not is_admin() then raise exception 'Hanya admin yang bisa menyelesaikan laporan.'; end if;
  update public.reports set status = 'resolved', resolved_at = now()
  where id = p_report_id and status = 'approved' returning * into v_report;
  if not found then raise exception 'Laporan tidak ditemukan atau bukan berstatus aktif.'; end if;
  return v_report;
end;
$$;

-- ============================================================================
-- 5. TRIGGER FUNCTIONS + TRIGGERS
-- ============================================================================

create or replace function public.set_updated_at()
  returns trigger
  language plpgsql
  set search_path = public
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists trg_profiles_updated_at on public.profiles;
create trigger trg_profiles_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

drop trigger if exists trg_reports_updated_at on public.reports;
create trigger trg_reports_updated_at
  before update on public.reports
  for each row execute function public.set_updated_at();

create or replace function public.handle_new_user()
  returns trigger
  language plpgsql
  security definer
  set search_path = public
as $$
declare
  v_is_admin_invite boolean;
begin
  v_is_admin_invite := coalesce(new.raw_app_meta_data ->> 'role', '') = 'admin';
  if split_part(lower(new.email), '@', 2) <> 'student.unu-jogja.ac.id' and not v_is_admin_invite then
    raise exception 'Registrasi hanya menerima email kampus @student.unu-jogja.ac.id.';
  end if;
  insert into public.profiles (id, email, name, nim, faculty, department, role, is_verified)
  values (
    new.id, lower(new.email),
    coalesce(new.raw_user_meta_data ->> 'name', split_part(new.email, '@', 1)),
    nullif(new.raw_user_meta_data ->> 'nim', ''),
    nullif(new.raw_user_meta_data ->> 'faculty', ''),
    nullif(new.raw_user_meta_data ->> 'department', ''),
    case when v_is_admin_invite then 'admin' else 'mahasiswa' end,
    new.email_confirmed_at is not null
  ) on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists trg_on_auth_user_created on auth.users;
create trigger trg_on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

create or replace function public.update_conversation_last_message()
  returns trigger
  language plpgsql
  security definer
  set search_path = public
as $$
begin
  update public.conversations set last_message = new.content, last_at = new.created_at
  where id = new.conversation_id;
  return new;
end;
$$;

drop trigger if exists trg_messages_update_conversation on public.messages;
create trigger trg_messages_update_conversation
  after insert on public.messages
  for each row execute function public.update_conversation_last_message();

create or replace function public.notify_new_message()
  returns trigger
  language plpgsql
  security definer
  set search_path = public
as $$
declare
  v_receiver_id uuid;
  v_sender_name text;
begin
  select case when c.user_a_id = new.sender_id then c.user_b_id else c.user_a_id end
  into v_receiver_id from public.conversations c where c.id = new.conversation_id;
  select name into v_sender_name from public.profiles where id = new.sender_id;
  if v_receiver_id is not null then
    insert into public.notifications (user_id, type, title, body, ref_id)
    values (v_receiver_id, 'new_message', 'Pesan Baru',
      coalesce(v_sender_name, 'Seseorang') || ': ' || left(new.content, 80), new.conversation_id);
  end if;
  return new;
end;
$$;

drop trigger if exists trg_notify_new_message on public.messages;
create trigger trg_notify_new_message
  after insert on public.messages
  for each row execute function public.notify_new_message();

-- ============================================================================
-- 6. GRANTS
-- ============================================================================

grant execute on function public.get_my_profile()              to anon, authenticated;
grant execute on function public.is_admin()                    to anon, authenticated;
grant execute on function public.mark_report_resolved(uuid)    to authenticated;
grant execute on function public.update_report_status(uuid, text, text) to authenticated;
grant execute on function public.approve_report(uuid, text)    to authenticated;
grant execute on function public.reject_report(uuid, text)     to authenticated;
grant execute on function public.create_admin_report(text, text, text, text, text, text, text, text, text, text, timestamptz) to authenticated;
grant execute on function public.update_admin_report(uuid, text, text, text, text, text, text, text, text, text, text, text, timestamptz) to authenticated;
grant execute on function public.admin_mark_report_resolved(uuid) to authenticated;
grant execute on function public.admin_resolve_report(uuid)    to authenticated;

-- ============================================================================
-- DONE
-- ============================================================================
