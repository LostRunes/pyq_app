-- Content project (hoihnpzdlivaoywrshmk): exam-prep analysis ("Exam Planner").
--
-- analyze_exam_prep(subject, topics the student says are in the exam, midsem|endsem)
-- ranks the chosen topics and past questions using the PYQ history only. The app sends
-- the inputs and shows the JSON; the scoring lives here so it can be tuned without an
-- app release.
--
-- Scoring (version 1)
--   Every PYQ appearance has a weight
--       w = exam_match * 0.85 ^ (latest_year - year)
--   exam_match = 1 for the chosen exam type; for an end-sem plan mid-sem papers count 0.6
--   (end-sems cover the whole syllabus), for a mid-sem plan end-sem papers count 0.35.
--   Topic raw score = sum over the papers it appeared in of w * (1 + ln(questions that paper
--   asked on it)); score = 100 * raw / best raw among the chosen topics.
--   Tier: must (score >= 60, or asked in >= 80% of same-type papers with score >= 40),
--   should (score >= 30 or asked in >= 60% of same-type papers), good,
--   unseen (never asked: read it from the handout/notes).
--   Trend: rising (first asked within the last 2 years and asked recently), fading (not asked
--   in the last 3 years), steady, new (never asked).
--   Quick win: asked in >= 3 papers but only 1-3 distinct questions (learn them, bank marks).
--   Question priority = sum(w) * (1 + 0.5 * (times_asked - 1)) * tier factor
--   (must 1.3, should 1.0, others 0.8).

create or replace function public.analyze_exam_prep(
  p_subject_id    uuid,
  p_topic_ids     uuid[],
  p_exam_type     text default 'endsem',
  p_max_questions int  default 40
) returns jsonb
language sql
stable
security invoker
set search_path = public
as $$
with params as (
  select case when lower(coalesce(p_exam_type, '')) = 'midsem' then 'midsem' else 'endsem' end as exam,
         least(greatest(coalesce(p_max_questions, 40), 5), 100) as max_q
),
src as (            -- every PYQ appearance in this subject
  select m.question_id,
         s.year,
         lower(s.exam_type::text) as exam_type,
         lower(coalesce(s.season::text, '')) as season,
         concat_ws('-', s.year, lower(s.exam_type::text), lower(coalesce(s.season::text, ''))) as paper_key,
         trim(initcap(s.exam_type::text) || ' ' || initcap(coalesce(s.season::text, '')) || ' ' || s.year) as paper_label
    from pyq_sources s
    join question_pyq_map m on m.pyq_source_id = s.id
   where s.subject_id = p_subject_id
     and s.year is not null
),
latest as (select coalesce(max(year), extract(year from now())::int) as y from src),
papers as (select distinct paper_key, paper_label, year, exam_type from src),
same_papers as (
  select count(*) as n from papers, params where papers.exam_type = params.exam
),
weighted as (
  select src.*,
         (case when src.exam_type = params.exam then 1.0
               when params.exam = 'endsem' then 0.6
               else 0.35 end)
         * power(0.85, greatest(latest.y - src.year, 0)) as w
    from src, params, latest
),
st as (             -- chosen topics (only this subject's)
  select t.id, t.name, t.summary
    from topics t
   where t.subject_id = p_subject_id
     and t.id = any (coalesce(p_topic_ids, '{}'))
),
tq as (
  select distinct qt.topic_id, qt.question_id
    from question_topics qt
    join st on st.id = qt.topic_id
),
tp as (             -- topic x paper
  select tq.topic_id, w.paper_key,
         max(w.year) as year, max(w.exam_type) as exam_type, max(w.w) as w,
         count(distinct tq.question_id) as qn
    from tq
    join weighted w on w.question_id = tq.question_id
   group by tq.topic_id, w.paper_key
),
tstat as (
  select st.id, st.name, st.summary,
         (select count(*) from tq where tq.topic_id = st.id) as q_count,
         count(tp.paper_key) as papers_hit,
         count(tp.paper_key) filter (where tp.exam_type = (select exam from params)) as same_hit,
         count(distinct tp.year) as years_hit,
         min(tp.year) as first_year,
         max(tp.year) as last_year,
         coalesce(sum(tp.w * (1 + ln(tp.qn))), 0) as raw,
         count(tp.paper_key) filter (where tp.year >= (select y from latest) - 1) as recent_hits
    from st
    left join tp on tp.topic_id = st.id
   group by st.id, st.name, st.summary
),
tscore as (
  select tstat.*,
         case when max(raw) over () > 0
              then round((100 * raw / max(raw) over ())::numeric, 1) else 0 end as score,
         case when (select n from same_papers) > 0
              then round(same_hit::numeric / (select n from same_papers), 2) else 0 end as coverage
    from tstat
),
tfinal as (
  select tscore.*,
         case when papers_hit = 0 then 'unseen'
              when score >= 60 or (coverage >= 0.8 and score >= 40) then 'must'
              when score >= 30 or coverage >= 0.6 then 'should'
              else 'good' end as tier,
         case when papers_hit = 0 then 'new'
              when recent_hits >= 1 and first_year >= (select y from latest) - 2 then 'rising'
              when last_year <= (select y from latest) - 3 then 'fading'
              else 'steady' end as trend,
         (papers_hit >= 3 and q_count between 1 and 3) as quick_win
    from tscore
),
qpapers as (        -- distinct papers per question, newest first
  select distinct w.question_id, w.year, w.paper_label
    from weighted w
   where w.question_id in (select question_id from tq)
),
qstat as (
  select w.question_id,
         count(distinct w.paper_key) as times_asked,
         sum(w.w) as qw,
         max(w.year) as last_year
    from weighted w
   where w.question_id in (select question_id from tq)
   group by w.question_id
),
qtier as (
  select tq.question_id,
         max(case f.tier when 'must' then 1.3 when 'should' then 1.0 else 0.8 end) as tm,
         array_agg(f.name order by f.score desc) as topic_names,
         array_agg(f.id::text order by f.score desc) as topic_ids
    from tq
    join tfinal f on f.id = tq.topic_id
   group by tq.question_id
),
qrank as (
  select q.id, q.question_text, qs.times_asked, qs.last_year, qt.topic_names, qt.topic_ids,
         round((qs.qw * (1 + 0.5 * (qs.times_asked - 1)) * qt.tm)::numeric, 3) as priority,
         exists (select 1 from question_answers a where a.question_id = q.id) as has_answer,
         (select array_agg(p.paper_label order by p.year desc, p.paper_label)
            from qpapers p where p.question_id = q.id) as paper_labels
    from qstat qs
    join qtier qt on qt.question_id = qs.question_id
    join questions q on q.id = qs.question_id
),
share as (          -- how much of past same-type papers the chosen topics cover
  select count(distinct w.question_id) filter (where w.question_id in (select question_id from tq)) as covered,
         count(distinct w.question_id) as total
    from weighted w, params
   where w.exam_type = params.exam
)
select jsonb_build_object(
  'version', 1,
  'generated_at', now(),
  'subject_id', p_subject_id,
  'exam_type', (select exam from params),
  'summary', jsonb_build_object(
    'papers_total', (select count(*) from papers),
    'papers_same_type', (select n from same_papers),
    'year_from', (select min(year) from papers),
    'year_to', (select max(year) from papers),
    'topics_selected', (select count(*) from st),
    'topics_with_pyqs', (select count(*) from tfinal where papers_hit > 0),
    'questions_in_scope', (select count(*) from qrank),
    'repeated_questions', (select count(*) from qrank where times_asked > 1),
    'must_count', (select count(*) from tfinal where tier = 'must'),
    'syllabus_share', (select case when total > 0 then round(100.0 * covered / total) else null end from share)
  ),
  'papers', coalesce((select jsonb_agg(paper_label order by year desc, paper_label) from papers), '[]'),
  'topics', coalesce((
    select jsonb_agg(jsonb_build_object(
             'id', id, 'name', name, 'summary', summary, 'score', score, 'tier', tier,
             'trend', trend, 'quick_win', quick_win, 'coverage', coverage,
             'papers_hit', papers_hit, 'years_hit', years_hit, 'last_year', last_year,
             'question_count', q_count)
           order by score desc, name)
      from tfinal), '[]'),
  'study_order', coalesce((
    select jsonb_agg(id order by
             case tier when 'must' then 0 when 'should' then 1 when 'good' then 2 else 3 end,
             quick_win desc, score desc, name)
      from tfinal), '[]'),
  'practice', coalesce((
    select jsonb_agg(jsonb_build_object(
             'id', id, 'text', left(question_text, 900), 'times_asked', times_asked,
             'last_year', last_year, 'papers', paper_labels, 'topics', topic_names,
             'topic_ids', topic_ids, 'priority', priority, 'has_answer', has_answer)
           order by priority desc, times_asked desc, last_year desc)
      from (select * from qrank
             order by priority desc, times_asked desc, last_year desc
             limit (select max_q from params)) top), '[]')
);
$$;

comment on function public.analyze_exam_prep(uuid, uuid[], text, int) is
  'Exam Planner v1: ranks chosen topics and PYQs for a subject (see migration 20261208150000).';

grant execute on function public.analyze_exam_prep(uuid, uuid[], text, int) to anon, authenticated;
