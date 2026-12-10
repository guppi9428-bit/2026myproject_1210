-- 배움에서 강의까지 · 참여 신청서 저장용 표
-- Supabase 대시보드 > SQL Editor 에 붙여 넣고 Run 하세요.

create table if not exists public.applications (
  id               bigint generated always as identity primary key,
  created_at       timestamptz not null default now(),
  name             text not null check (char_length(name) between 1 and 50),
  phone            text not null check (char_length(phone) between 9 and 20),
  completed_period text not null,                       -- 자격증 과정 수료 시기
  track            text not null check (track in ('심화학습만', '강의까지 도전')),
  topic            text check (char_length(topic) <= 200),   -- 강의해 보고 싶은 주제
  message          text check (char_length(message) <= 1000),
  privacy_agreed   boolean not null check (privacy_agreed = true)
);

comment on table public.applications is '배움에서 강의까지 참여 신청서';

-- 행 수준 보안: 누구나 신청(INSERT)만 가능, 조회·수정·삭제는 불가
-- (신청 목록은 Supabase 대시보드 Table Editor 에서 관리자만 확인)
alter table public.applications enable row level security;

drop policy if exists "anyone can apply" on public.applications;
create policy "anyone can apply"
  on public.applications
  for insert
  to anon, authenticated
  with check (privacy_agreed = true);

grant insert on public.applications to anon, authenticated;
