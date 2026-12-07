-- Content project (hoihnpzdlivaoywrshmk): model answers for past-paper questions.
--
-- question_answers  one model answer per question (Markdown + $LaTeX$), with exam tip,
--                   marking rubric and marks. Read-only for the app.
-- answer_images     diagrams used inside an answer (Cloudinary). The answer Markdown embeds
--                   the same URLs as ![caption](url); this table keeps the Cloudinary
--                   public_id so images can be listed, re-rendered or deleted later.
--
-- Answers are written by the content team only (service role / SQL editor); the app's
-- anon and authenticated roles can only read.

begin;

create table if not exists public.question_answers (
  question_id uuid primary key references public.questions (id) on delete cascade,
  answer_md   text not null check (length(btrim(answer_md)) > 0),
  tips_md     text,
  rubric      jsonb check (rubric is null or jsonb_typeof(rubric) = 'array'),
  marks       numeric(4, 1) check (marks is null or marks > 0),
  -- website: copied from the Focus Fox study website unchanged
  -- adapted: based on a website answer, changed to fit this question
  -- written: written for this question
  origin      text not null default 'written' check (origin in ('website', 'adapted', 'written')),
  source_ref  text,          -- id of the website answer it came from, if any
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

comment on table public.question_answers is
  'Model answer per past-paper question. answer_md is Markdown with $LaTeX$, <u>, <sub>, <sup>; images are Cloudinary URLs.';
comment on column public.question_answers.rubric is
  'Marking scheme: [{"point": text, "marks": number}], marks sum to the question''s marks.';

create table if not exists public.answer_images (
  id          uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.question_answers (question_id) on delete cascade,
  public_id   text not null,          -- Cloudinary public_id (one image can serve several answers)
  image_url   text not null,
  caption     text,
  width       int,
  height      int,
  order_index int not null default 0,
  created_at  timestamptz not null default now(),
  unique (question_id, public_id)
);

create index if not exists answer_images_question_id_idx on public.answer_images (question_id, order_index);

-- Keep updated_at current.
create or replace function public.question_answers_touch()
returns trigger language plpgsql set search_path = public as $$
begin
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists question_answers_touch on public.question_answers;
create trigger question_answers_touch
  before update on public.question_answers
  for each row execute function public.question_answers_touch();

-- Read-only for the app.
alter table public.question_answers enable row level security;
alter table public.answer_images enable row level security;

drop policy if exists "Answers are readable by everyone" on public.question_answers;
create policy "Answers are readable by everyone"
  on public.question_answers for select to anon, authenticated using (true);

drop policy if exists "Answer images are readable by everyone" on public.answer_images;
create policy "Answer images are readable by everyone"
  on public.answer_images for select to anon, authenticated using (true);

revoke insert, update, delete, truncate on public.question_answers from anon, authenticated;
revoke insert, update, delete, truncate on public.answer_images from anon, authenticated;
grant select on public.question_answers to anon, authenticated;
grant select on public.answer_images to anon, authenticated;

commit;
