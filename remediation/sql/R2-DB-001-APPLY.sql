-- ============================================================================
-- R2-DB-001-APPLY.sql
-- Standardisasi search_path untuk 3 admin RPC function
-- search_path = '' → search_path = public
--
-- Hanya 3 function. Body tidak berubah. Signature tidak berubah.
-- Safe to run: CREATE OR REPLACE FUNCTION — idempotent.
-- ============================================================================

-- ============================================================================
-- 1. update_admin_report (10 parameter — versi lama, tanpa event_time)
-- ============================================================================
create or replace function public.update_admin_report(
  p_report_id        uuid,
  p_type             text,
  p_title            text,
  p_category         text,
  p_location         text,
  p_description      text default null,
  p_custody_point    text default null,
  p_photo_url        text default null,
  p_reporter_name    text default null,
  p_reporter_nim     text default null,
  p_reporter_faculty text default null
)
returns public.reports
language plpgsql
security definer
set search_path = public
as $$
declare
  v_report public.reports;
begin
  if not public.is_admin() then
    raise exception 'Hanya admin yang boleh mengubah laporan.';
  end if;

  if p_type not in ('lost', 'found') then
    raise exception 'Jenis laporan tidak valid.';
  end if;

  if nullif(btrim(p_title), '') is null then
    raise exception 'Nama barang wajib diisi.';
  end if;

  if p_category not in (
    'elektronik', 'dokumen', 'dompet_tas', 'kunci',
    'aksesoris', 'pakaian', 'buku_atk', 'lainnya'
  ) then
    raise exception 'Kategori laporan tidak valid.';
  end if;

  if nullif(btrim(p_location), '') is null then
    raise exception 'Lokasi wajib diisi.';
  end if;

  if p_type = 'found' and nullif(btrim(coalesce(p_custody_point, '')), '') is null then
    raise exception 'Titik penitipan wajib diisi untuk barang temuan.';
  end if;

  update public.reports
  set type = p_type,
      title = btrim(p_title),
      description = nullif(btrim(coalesce(p_description, '')), ''),
      category = p_category,
      location = btrim(p_location),
      custody_point = case
        when p_type = 'found'
          then nullif(btrim(coalesce(p_custody_point, '')), '')
        else null
      end,
      photo_url = nullif(btrim(coalesce(p_photo_url, '')), ''),
      reporter_name = case
        when created_by_admin
          then nullif(btrim(coalesce(p_reporter_name, '')), '')
        else reporter_name
      end,
      reporter_nim = case
        when created_by_admin
          then nullif(btrim(coalesce(p_reporter_nim, '')), '')
        else reporter_nim
      end,
      reporter_faculty = case
        when created_by_admin
          then nullif(btrim(coalesce(p_reporter_faculty, '')), '')
        else reporter_faculty
      end
  where id = p_report_id
  returning * into v_report;

  if not found then
    raise exception 'Laporan tidak ditemukan.';
  end if;

  return v_report;
end;
$$;

-- ============================================================================
-- 2. admin_mark_report_resolved
-- ============================================================================
create or replace function public.admin_mark_report_resolved(p_report_id uuid)
returns public.reports
language plpgsql
security definer
set search_path = public
as $$
declare
  v_report public.reports;
begin
  if not public.is_admin() then
    raise exception 'Hanya admin yang boleh menyelesaikan laporan.';
  end if;

  update public.reports
  set status = 'resolved',
      resolved_at = now()
  where id = p_report_id
    and status = 'approved'
  returning * into v_report;

  if not found then
    raise exception 'Laporan tidak ditemukan atau statusnya bukan aktif.';
  end if;

  return v_report;
end;
$$;

-- ============================================================================
-- 3. update_admin_report (12 parameter — versi baru, dengan event_time)
-- ============================================================================
create or replace function public.update_admin_report(
  p_report_id        uuid,
  p_type             text,
  p_title            text,
  p_category         text,
  p_location         text,
  p_description      text default null,
  p_custody_point    text default null,
  p_photo_url        text default null,
  p_event_time       timestamptz default null,
  p_reporter_name    text default null,
  p_reporter_nim     text default null,
  p_reporter_faculty text default null
)
returns public.reports
language plpgsql
security definer
set search_path = public
as $$
declare
  v_report public.reports;
begin
  if not public.is_admin() then
    raise exception 'Hanya admin yang boleh mengubah laporan.';
  end if;

  if p_type not in ('lost', 'found') then
    raise exception 'Jenis laporan tidak valid.';
  end if;

  if nullif(btrim(p_title), '') is null then
    raise exception 'Nama barang wajib diisi.';
  end if;

  if p_category not in (
    'elektronik', 'dokumen', 'dompet_tas', 'kunci',
    'aksesoris', 'pakaian', 'buku_atk', 'lainnya'
  ) then
    raise exception 'Kategori laporan tidak valid.';
  end if;

  if nullif(btrim(p_location), '') is null then
    raise exception 'Lokasi wajib diisi.';
  end if;

  if p_type = 'found' and nullif(btrim(coalesce(p_custody_point, '')), '') is null then
    raise exception 'Titik penitipan wajib diisi untuk barang temuan.';
  end if;

  update public.reports
  set type = p_type,
      title = btrim(p_title),
      description = nullif(btrim(coalesce(p_description, '')), ''),
      category = p_category,
      location = btrim(p_location),
      custody_point = case
        when p_type = 'found'
          then nullif(btrim(coalesce(p_custody_point, '')), '')
        else null
      end,
      photo_url = nullif(btrim(coalesce(p_photo_url, '')), ''),
      event_time = p_event_time,
      reporter_name = case
        when created_by_admin
          then nullif(btrim(coalesce(p_reporter_name, '')), '')
        else reporter_name
      end,
      reporter_nim = case
        when created_by_admin
          then nullif(btrim(coalesce(p_reporter_nim, '')), '')
        else reporter_nim
      end,
      reporter_faculty = case
        when created_by_admin
          then nullif(btrim(coalesce(p_reporter_faculty, '')), '')
        else reporter_faculty
      end
  where id = p_report_id
  returning * into v_report;

  if not found then
    raise exception 'Laporan tidak ditemukan.';
  end if;

  return v_report;
end;
$$;
