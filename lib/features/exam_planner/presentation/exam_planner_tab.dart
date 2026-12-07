import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../pyqs/data/models/subject.dart';
import '../../pyqs/data/models/topic.dart';
import '../../pyqs/presentation/providers/pyq_providers.dart';
import '../data/exam_planner_providers.dart';
import 'exam_plan_screen.dart';
import 'saved_reports.dart';

/// "Exam Planner" tab in a subject dashboard: pick the exam and the topics
/// that are actually in it, then get a priority plan built from the PYQs.
class ExamPlannerTab extends ConsumerStatefulWidget {
  const ExamPlannerTab({super.key, required this.subject});
  final Subject subject;

  @override
  ConsumerState<ExamPlannerTab> createState() => _ExamPlannerTabState();
}

class _ExamPlannerTabState extends ConsumerState<ExamPlannerTab> with AutomaticKeepAliveClientMixin {
  late bool _midsem;
  Set<String>? _selected; // null until topics load
  bool _running = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _midsem = ref.read(plannerSelectionProvider).lastExamWasMidsem(widget.subject.id);
  }

  void _initSelection(List<Topic> topics) {
    if (_selected != null) return;
    final saved = ref.read(plannerSelectionProvider).load(widget.subject.id, _midsem);
    final ids = topics.map((t) => t.id).toSet();
    _selected = saved == null ? {...ids} : saved.where(ids.contains).toSet();
  }

  void _switchExam(bool midsem, List<Topic> topics) {
    final sel = ref.read(plannerSelectionProvider);
    setState(() {
      _midsem = midsem;
      _selected = null;
      _initSelection(topics);
    });
    sel.setLastExam(widget.subject.id, midsem);
  }

  void _setSelection(Set<String> ids) {
    setState(() => _selected = ids);
    ref.read(plannerSelectionProvider).save(widget.subject.id, _midsem, ids);
  }

  Future<void> _run(List<Topic> topics) async {
    final ids = _selected ?? {};
    if (ids.isEmpty) return;
    setState(() => _running = true);
    try {
      final plan = await ref.read(examPlannerRepositoryProvider).analyze(
            subjectId: widget.subject.id,
            topicIds: ids.toList(),
            midsem: _midsem,
          );
      if (!mounted) return;
      await Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => ExamPlanScreen(plan: plan, subject: widget.subject),
      ));
      ref.invalidate(savedReportsProvider(widget.subject.id));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Could not analyse right now. Check your connection and try again.'),
        behavior: SnackBarBehavior.floating,
      ));
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final cs = Theme.of(context).colorScheme;
    final topicsAsync = ref.watch(topicsProvider(widget.subject.id));

    return topicsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => const Center(child: Text('Could not load topics.')),
      data: (topics) {
        if (topics.isEmpty) {
          return const Center(child: Text('No topics for this subject yet.'));
        }
        _initSelection(topics);
        final selected = _selected!;
        return Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
              children: [
                _IntroCard(),
                const SizedBox(height: 16),
                Text('Which exam?', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: true, label: Text('Mid-Sem'), icon: Icon(Icons.looks_one_rounded)),
                    ButtonSegment(value: false, label: Text('End-Sem'), icon: Icon(Icons.looks_two_rounded)),
                  ],
                  selected: {_midsem},
                  onSelectionChanged: (v) => _switchExam(v.first, topics),
                ),
                const SizedBox(height: 18),
                Row(children: [
                  Expanded(
                    child: Text('Topics in your exam',
                        style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800)),
                  ),
                  TextButton(
                    onPressed: () => _setSelection(
                      selected.length == topics.length ? {} : topics.map((t) => t.id).toSet(),
                    ),
                    child: Text(selected.length == topics.length ? 'Clear all' : 'Select all'),
                  ),
                ]),
                Text(
                  'Untick the topics that are not in this ${_midsem ? 'mid-sem' : 'end-sem'}. '
                  'Check your course handout: the syllabus changes between semesters.',
                  style: GoogleFonts.outfit(fontSize: 12.5, color: cs.onSurface.withValues(alpha: .6)),
                ),
                const SizedBox(height: 8),
                Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Column(children: [
                    for (final t in topics)
                      CheckboxListTile(
                        value: selected.contains(t.id),
                        onChanged: (v) {
                          final next = {...selected};
                          v == true ? next.add(t.id) : next.remove(t.id);
                          _setSelection(next);
                        },
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(t.name, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14.5)),
                      ),
                  ]),
                ),
                const SizedBox(height: 24),
                SavedReportsSection(subjectId: widget.subject.id),
              ],
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: SafeArea(
                top: false,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: _running || selected.isEmpty ? null : () => _run(topics),
                  icon: _running
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.4))
                      : const Icon(Icons.auto_graph_rounded),
                  label: Text(
                    selected.isEmpty
                        ? 'Pick at least one topic'
                        : 'Analyse ${selected.length} topic${selected.length == 1 ? '' : 's'}',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _IntroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(children: [
        Image.asset('assets/images/owl.png', height: 64),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Exam Planner', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900)),
            const SizedBox(height: 2),
            Text(
              'We study every past paper for this subject and tell you what to study first, '
              'which topics matter most and which questions to practise.',
              style: GoogleFonts.outfit(fontSize: 13, height: 1.35, color: cs.onSurface.withValues(alpha: .75)),
            ),
          ]),
        ),
      ]),
    );
  }
}
