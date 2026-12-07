# Content database (Supabase project `hoihnpzdlivaoywrshmk`)

This is the read-only question bank behind the app: subjects, topics, questions, images,
past-paper sources and, from December 2026, model answers. It is a different project from
the main one (`bjmrsrypznobolwumjhe`: users, Skulk, rooms), whose SQL lives in `supabase/sql/`.

## Migrations

Apply in filename order (Supabase MCP `apply_migration`, or the SQL editor):

| File | What |
|---|---|
| `migrations/20261208120000_create_question_answers.sql` | `question_answers` (one model answer per question) and `answer_images` (Cloudinary diagrams), read-only for the app |

Rollback for `20261208120000` (deletes all answers):

```sql
drop table if exists public.answer_images;
drop table if exists public.question_answers;
drop function if exists public.question_answers_touch();
```

## Seed data

`seed/dbms_answers.sql` holds the DBMS (CS20006) answers: 334 questions. It is generated and
idempotent: re-running it updates rows in place. Run it after the migration.

## Answer format

`answer_md` is Markdown rendered by `RichAnswerText`
(`lib/features/skulk/presentation/widgets/rich_answer_text.dart`):

- `**bold**`, `*italic*`, `### heading` for multi-part answers, lists, GFM tables, fenced code
- `$...$` / `$$...$$` LaTeX
- `<u>pk</u>`, `<sub>1</sub>`, `<sup>+</sup>`, and `<br>` inside table cells (the only HTML)
- `> **Example:** ...` callouts
- `![caption](https://res.cloudinary.com/...)` diagrams (Cloudinary folder `focus_fox/pyq_answers/<subject>`)

`tips_md` is shown as "Exam tip", and `rubric` (`[{point, marks}]`) as "Marking scheme".
