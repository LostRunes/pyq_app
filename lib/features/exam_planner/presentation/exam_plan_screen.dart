import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../pyqs/data/models/subject.dart';
import '../data/exam_plan.dart';
import '../data/exam_plan_pdf.dart';
import '../data/exam_planner_providers.dart';
import '../data/saved_reports_store.dart';
import 'saved_reports.dart';

const tierColors = {
  'must': Color(0xFFD0452C),
  'should': Color(0xFFD37D3E),
  'good': Color(0xFF6E8B63),
  'unseen': Color(0xFF8A7B70),
};

/// Shows an exam plan: summary, study order, practice questions. "Save"
/// keeps a PDF copy inside the app for 30 days.
class ExamPlanScreen extends ConsumerStatefulWidget {
  const ExamPlanScreen({super.key, required this.plan, required this.subject});
  final ExamPlan plan;
  final Subject subject;

  @override
  ConsumerState<ExamPlanScreen> createState() => _ExamPlanScreenState();
}

class _ExamPlanScreenState extends ConsumerState<ExamPlanScreen> {
  bool _saving = false;
  SavedReport? _saved;

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final bytes = await ExamPlanPdf.build(widget.plan, widget.subject.name);
      final report = await SavedReportsStore.instance.save(
        subjectId: widget.subject.id,
        subjectName: widget.subject.name,
        title: '${widget.plan.examLabel} plan · ${formatPlanDate(widget.plan.generatedAt)}',
        examType: widget.plan.examType,
        pdfBytes: bytes,
      );
      ref.invalidate(savedReportsProvider(widget.subject.id));
      ref.invalidate(savedReportsProvider(null));
      if (!mounted) return;
      setState(() => _saved = report);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: const Text('Saved in the app for 30 days'),
        // A SnackBar with an action stays up until tapped unless persist is false.
        persist: false,
        duration: const Duration(seconds: 4),
        action: SnackBarAction(label: 'Open', onPressed: () => openSavedReport(context, report)),
      ));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Could not save the plan. Try again.'),
      ));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final cs = Theme.of(context).colorScheme;
    final s = plan.summary;
    final unseen = plan.tier('unseen');
    final ordered = plan.orderedTopics.where((t) => t.tier != 'unseen').toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('${plan.examLabel} plan', style: GoogleFonts.outfit(fontWeight: FontWeight.w800)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _saved != null
                ? TextButton.icon(
                    onPressed: () => openSavedReport(context, _saved!),
                    icon: const Icon(Icons.check_circle_rounded),
                    label: const Text('Saved'),
                  )
                : TextButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.download_for_offline_rounded),
                    label: const Text('Save'),
                  ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          Text(widget.subject.name, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _Stat(value: '${s.papersTotal}', label: 'past papers'),
            _Stat(value: '${s.mustCount}', label: 'must-do topics'),
            _Stat(value: '${s.repeatedQuestions}', label: 'repeated questions'),
            if (s.syllabusShare != null) _Stat(value: '${s.syllabusShare}%', label: 'of past ${plan.examLabel} Qs'),
          ]),
          const SizedBox(height: 10),
          Text(
            'From ${s.papersTotal} papers${s.yearFrom != null ? ' (${s.yearFrom}–${s.yearTo})' : ''}, '
            '${s.papersSameType} of them ${plan.examLabel}. Recent papers and ${plan.examLabel} papers count more.',
            style: GoogleFonts.outfit(fontSize: 12.5, color: cs.onSurface.withValues(alpha: .6)),
          ),
          const _Heading(icon: Icons.format_list_numbered_rounded, title: 'Study in this order'),
          for (final (i, t) in ordered.indexed) _TopicTile(index: i + 1, topic: t),
          if (unseen.isNotEmpty) ...[
            const _Heading(icon: Icons.menu_book_rounded, title: 'Not asked before'),
            Text(
              'Never asked in a past paper. Read these from the course handout and notes; '
              'a new topic can still come.',
              style: GoogleFonts.outfit(fontSize: 12.5, color: cs.onSurface.withValues(alpha: .65)),
            ),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final t in unseen) Chip(label: Text(t.name), visualDensity: VisualDensity.compact),
            ]),
          ],
          const _Heading(icon: Icons.edit_note_rounded, title: 'Practise these first'),
          if (plan.practice.isEmpty)
            const Text('No past questions in the chosen topics.')
          else
            for (final (i, q) in plan.practice.indexed) _QuestionCard(index: i + 1, q: q, subject: widget.subject),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value;
  final String label;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: cs.primary.withValues(alpha: .08), borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w900, color: cs.primary)),
        Text(label, style: GoogleFonts.outfit(fontSize: 11.5, color: cs.onSurface.withValues(alpha: .65))),
      ]),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Row(children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900)),
        ]),
      );
}

class _Badge extends StatelessWidget {
  const _Badge(this.text, this.color, {this.icon});
  final String text;
  final Color color;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(color: color.withValues(alpha: .13), borderRadius: BorderRadius.circular(10)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 12, color: color), const SizedBox(width: 3)],
          Flexible(
            child: Text(text, overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w800, color: color)),
          ),
        ]),
      );
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({required this.index, required this.topic});
  final int index;
  final PlanTopic topic;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = tierColors[topic.tier] ?? cs.primary;
    final trendIcon = switch (topic.trend) {
      'rising' => Icons.trending_up_rounded,
      'fading' => Icons.trending_down_rounded,
      _ => Icons.trending_flat_rounded,
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: .25)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: color.withValues(alpha: .15),
          child: Text('$index', style: GoogleFonts.outfit(fontWeight: FontWeight.w900, color: color)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(topic.name, style: GoogleFonts.outfit(fontSize: 15.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              _Badge(tierLabels[topic.tier] ?? topic.tier, color),
              if (topic.quickWin) const _Badge('Quick win', Color(0xFF3F8A4F), icon: Icons.bolt_rounded),
              _Badge(trendLabels[topic.trend] ?? topic.trend, cs.secondary, icon: trendIcon),
            ]),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: (topic.score / 100).clamp(0.02, 1.0),
              minHeight: 6,
              borderRadius: BorderRadius.circular(6),
              color: color,
              backgroundColor: color.withValues(alpha: .12),
            ),
            const SizedBox(height: 4),
            Text(
              'Asked in ${topic.papersHit} paper${topic.papersHit == 1 ? '' : 's'}'
              '${topic.lastYear != null ? ' · last in ${topic.lastYear}' : ''}'
              ' · ${topic.questionCount} question${topic.questionCount == 1 ? '' : 's'}',
              style: GoogleFonts.outfit(fontSize: 12, color: cs.onSurface.withValues(alpha: .6)),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({required this.index, required this.q, required this.subject});
  final int index;
  final PlanQuestion q;
  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, '/question_detail', arguments: {
          'questionId': q.id,
          'subjectId': subject.id,
          'subjectName': subject.name,
        }),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 6, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text('Q$index', style: GoogleFonts.outfit(fontWeight: FontWeight.w900, color: cs.primary)),
              if (q.timesAsked > 1)
                _Badge('Asked ${q.timesAsked}×', tierColors['must']!, icon: Icons.replay_rounded),
              if (q.hasAnswer) const _Badge('Answer', Color(0xFF3F8A4F), icon: Icons.menu_book_rounded),
              if (q.topics.isNotEmpty) _Badge(q.topics.first, cs.secondary),
            ]),
            const SizedBox(height: 8),
            Text(q.text, maxLines: 5, overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(fontSize: 14.5, height: 1.45, fontWeight: FontWeight.w500)),
            if (q.papers.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(q.papers.join(' · '), maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(fontSize: 11.5, color: cs.onSurface.withValues(alpha: .55))),
            ],
          ]),
        ),
      ),
    );
  }
}
