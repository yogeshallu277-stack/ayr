create extension if not exists pgcrypto;
create table if not exists public.job_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  roles text[] not null default array['Social Media','Content Creator','Electronics and Communication','ECE Intern'],
  locations text[] not null default array['Andhra Pradesh','Remote'],
  updated_at timestamptz not null default now()
);
create table if not exists public.saved_jobs (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  external_id text not null, title text not null, company text not null default '', location text not null default '',
  apply_url text not null, description text not null default '', status text not null default 'saved'
    check(status in ('saved','applied','interviewing','offer','closed')),
  created_at timestamptz not null default now(), unique(user_id, external_id)
);
create table if not exists public.reminders (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  message text not null check(length(message) between 1 and 160), remind_at timestamptz not null,
  email_enabled boolean not null default true, sent_at timestamptz, created_at timestamptz not null default now()
);
alter table public.job_preferences enable row level security;
alter table public.saved_jobs enable row level security;
alter table public.reminders enable row level security;
grant select, insert, update, delete on public.job_preferences, public.saved_jobs, public.reminders to authenticated;
create policy "users manage own preferences" on public.job_preferences for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "users manage own jobs" on public.saved_jobs for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "users manage own reminders" on public.reminders for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create index if not exists reminders_due_idx on public.reminders(remind_at) where sent_at is null and email_enabled;
