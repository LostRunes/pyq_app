import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/exam_plan_pdf.dart';
import '../data/exam_planner_providers.dart';
import '../data/saved_reports_store.dart';

/// Opens a saved report in the in-app viewer. There is no share or
/// download action: the file stays in the app's private folder.
Future<void> openSavedReport(BuildContext context, SavedReport report) async {
  final file = await SavedReportsStore.instance.fileFor(report);
  final exists = await file.exists();
  if (!context.mounted) return;
  if (!exists) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      behavior: SnackBarBehavior.floating,
      content: Text('This report has expired or was removed.'),
    ));
    return;
  }
  await Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => _SavedReportViewer(report: report, path: file.path),
  ));
}

class _SavedReportViewer extends StatefulWidget {
  const _SavedReportViewer({required this.report, required this.path});
  final SavedReport report;
  final String path;

  @override
  State<_SavedReportViewer> createState() => _SavedReportViewerState();
}

class _SavedReportViewerState extends State<_SavedReportViewer> {
  int _page = 0;
  int _pages = 0;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final r = widget.report;
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(r.subjectName, style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 17)),
          Text(r.title, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w500)),
        ]),
        actions: [
          if (_pages > 0)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text('${_page + 1} / $_pages', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
              ),
            ),
        ],
      ),
      body: _error != null
          ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text('Could not open the report.\n$_error')))
          : PDFView(
              filePath: widget.path,
              enableSwipe: true,
              autoSpacing: true,
              pageFling: false,
              pageSnap: false,
              onRender: (n) => setState(() => _pages = n ?? 0),
              onPageChanged: (p, n) => setState(() {
                _page = p ?? 0;
                _pages = n ?? _pages;
              }),
              onError: (e) => setState(() => _error = e.toString()),
            ),
    );
  }
}

Future<void> _confirmDelete(BuildContext context, WidgetRef ref, SavedReport r) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Delete this report?'),
      content: Text(r.title),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
      ],
    ),
  );
  if (ok != true) return;
  await SavedReportsStore.instance.delete(r);
  ref.invalidate(savedReportsProvider(r.subjectId));
  ref.invalidate(savedReportsProvider(null));
}

class _ReportTile extends ConsumerWidget {
  const _ReportTile({required this.report, this.showSubject = false});
  final SavedReport report;
  final bool showSubject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final days = report.daysLeft;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: () => openSavedReport(context, report),
        leading: CircleAvatar(
          backgroundColor: cs.primary.withValues(alpha: .1),
          child: Icon(Icons.picture_as_pdf_rounded, color: cs.primary),
        ),
        title: Text(
          showSubject ? report.subjectName : report.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${showSubject ? '${report.title}\n' : 'Saved ${formatPlanDate(report.createdAt)} · '}'
          'Deletes in $days day${days == 1 ? '' : 's'}',
          style: GoogleFonts.outfit(fontSize: 12, color: days <= 3 ? cs.error : cs.onSurface.withValues(alpha: .6)),
        ),
        isThreeLine: showSubject,
        trailing: IconButton(
          tooltip: 'Delete',
          icon: const Icon(Icons.delete_outline_rounded),
          onPressed: () => _confirmDelete(context, ref, report),
        ),
      ),
    );
  }
}

/// Saved reports for one subject, shown inside the Exam Planner tab.
class SavedReportsSection extends ConsumerWidget {
  const SavedReportsSection({super.key, required this.subjectId});
  final String subjectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reports = ref.watch(savedReportsProvider(subjectId)).value ?? const <SavedReport>[];
    if (reports.isEmpty) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        child: Row(children: [
          Icon(Icons.bookmark_rounded, color: Theme.of(context).colorScheme.primary, size: 20),
          const SizedBox(width: 6),
          Text('Saved plans', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900)),
          const Spacer(),
          Text('kept 30 days', style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.grey)),
        ]),
      ),
      for (final r in reports) _ReportTile(report: r),
    ]);
  }
}

/// All saved reports across subjects, opened from the profile.
class SavedReportsScreen extends ConsumerWidget {
  const SavedReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(savedReportsProvider(null));
    return Scaffold(
      appBar: AppBar(title: Text('Saved documents', style: GoogleFonts.outfit(fontWeight: FontWeight.w800))),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Could not load saved documents.')),
        data: (reports) => reports.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    'Nothing saved yet.\nRun the Exam Planner in any subject and tap Save. '
                    'Saved plans stay in the app for 30 days.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(fontSize: 14.5),
                  ),
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [for (final r in reports) _ReportTile(report: r, showSubject: true)],
              ),
      ),
    );
  }
}
