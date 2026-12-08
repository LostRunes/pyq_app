# Content database (Supabase project `hoihnpzdlivaoywrshmk`)

This is the read-only question bank behind the app: subjects, topics, questions, images,
past-paper sources and, from December 2026, model answers. It is a different project from
the main one (`bjmrsrypznobolwumjhe`: users, Skulk, rooms), whose SQL lives in `supabase/sql/`.

## Migrations

Apply in filename order (Supabase MCP `apply_migration`, or the SQL editor):

| File | What |
|---|---|
| `migrations/20261208120000_create_question_answers.sql` | `question_answers` (one model answer per question) and `answer_images` (Cloudinary diagrams), read-only for the app |
| `migrations/20261208150000_analyze_exam_prep.sql` | `analyze_exam_prep(subject, topic_ids, exam_type)`: the Exam Planner scoring. Returns study order, topic tiers and practice questions as JSON. The app has no copy of the algorithm |

Rollback for `20261208120000` (deletes all answers):

```sql
drop table if exists public.answer_images;
drop table if exists public.question_answers;
drop function if exists public.question_answers_touch();
```

Rollback for `20261208150000`:

```sql
drop function if exists public.analyze_exam_prep(uuid, uuid[], text, int);
```

## Exam Planner scoring (`analyze_exam_prep`)

- Each time a chosen topic appears in a paper it gets a weight of `match × 0.85^(years since the latest paper)`. `match` is 1 for the same exam type. For an end-sem plan, mid-sem papers count 0.6. For a mid-sem plan, end-sem papers count 0.35.
- Topic score: the sum over papers of `weight × (1 + ln(questions on the topic in that paper))`, scaled so the top topic is 100.
- Tiers:
  - **must**: score ≥ 60, or coverage ≥ 80% with score ≥ 40
  - **should**: score ≥ 30, or coverage ≥ 60%
  - **good**: everything else
  - **unseen**: never asked
- Quick win: asked in 3 or more papers, with only 1 to 3 questions in total.
- Practice questions are ranked by recency-weighted appearances, with repeated questions and must-do topics boosted. Tune the numbers by replacing the function; the app does not need a release.

## Seed data

Each seed file is generated and idempotent: re-running it updates rows in place. Run them after the migration.

| File | Subject | Answers | Diagrams |
|---|---|---|---|
| `seed/dbms_answers.sql` | DBMS (CS20006) | 334 | 101 |
| `seed/operating_systems_answers.sql` | Operating Systems (CS20002) | 404 | 141 |
| `seed/discrete_maths_answers.sql` | Discrete Mathematics (MA21002) | 245 | 26 |
| `seed/daa_answers.sql` | Design and Analysis of Algorithms (CS30001) | 306 | 72 |

Diagrams are PNGs on Cloudinary under `focus_fox/pyq_answers/<subject>/`.

## Answer format

`answer_md` is Markdown rendered by `RichAnswerText`
(`lib/features/skulk/presentation/widgets/rich_answer_text.dart`):

- `**bold**`, `*italic*`, `### heading` for multi-part answers, lists, GFM tables, fenced code
- `$...$` / `$$...$$` LaTeX
- `<u>pk</u>`, `<sub>1</sub>`, `<sup>+</sup>`, and `<br>` inside table cells (the only HTML)
- `> **Example:** ...` callouts
- `![caption](https://res.cloudinary.com/...)` diagrams (Cloudinary folder `focus_fox/pyq_answers/<subject>`)

`tips_md` is shown as "Exam tip", and `rubric` (`[{point, marks}]`) as "Marking scheme".
