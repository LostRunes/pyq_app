import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'exam_plan.dart';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// 8 Dec 2026
String formatPlanDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

/// Builds the saved (in-app) PDF version of an exam plan.
class ExamPlanPdf {
  static final _primary = PdfColor.fromHex('#D37D3E');
  static final _ink = PdfColor.fromHex('#3D2F27');
  static final _muted = PdfColor.fromHex('#8A7B70');
  static final _soft = PdfColor.fromHex('#FFF4E6');
  static final _tierColor = {
    'must': PdfColor.fromHex('#D0452C'),
    'should': PdfColor.fromHex('#D37D3E'),
    'good': PdfColor.fromHex('#6E8B63'),
    'unseen': PdfColor.fromHex('#8A7B70'),
  };

  static Future<Uint8List> build(ExamPlan plan, String subjectName) async {
    final font = pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSans-Regular.ttf'));
    final math = pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSansMath-Regular.ttf'));
    final logo = pw.MemoryImage(
      (await rootBundle.load('assets/images/focus_fox_nobg.png')).buffer.asUint8List(),
    );
    final s = plan.summary;
    final doc = pw.Document(title: '$subjectName ${plan.examLabel} plan', author: 'Focus Fox');

    pw.Widget h(String t) => pw.Padding(
          padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
          child: pw.Text(t, style: pw.TextStyle(fontSize: 14, color: _primary, fontWeight: pw.FontWeight.bold)),
        );

    pw.Widget chip(String t, PdfColor c) => pw.Container(
          margin: const pw.EdgeInsets.only(right: 4),
          padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
          decoration: pw.BoxDecoration(
            color: c.shade(0.05).flatten(background: PdfColors.white),
            border: pw.Border.all(color: c, width: 0.6),
            borderRadius: pw.BorderRadius.circular(6),
          ),
          child: pw.Text(t, style: pw.TextStyle(fontSize: 7.5, color: c)),
        );

    doc.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.fromLTRB(32, 32, 32, 36),
          theme: pw.ThemeData.withFont(base: font, bold: font, fontFallback: [math]),
        ),
        footer: (ctx) => pw.Row(children: [
          pw.Text('Focus Fox · generated ${formatPlanDate(plan.generatedAt)}',
              style: pw.TextStyle(fontSize: 8, color: _muted)),
          pw.Spacer(),
          pw.Text('${ctx.pageNumber} / ${ctx.pagesCount}', style: pw.TextStyle(fontSize: 8, color: _muted)),
        ]),
        build: (ctx) => [
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
            pw.Image(logo, width: 40, height: 40),
            pw.SizedBox(width: 10),
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(subjectName, style: pw.TextStyle(fontSize: 20, color: _ink, fontWeight: pw.FontWeight.bold)),
                pw.Text('${plan.examLabel} exam plan', style: pw.TextStyle(fontSize: 12, color: _primary)),
              ]),
            ),
          ]),
          pw.SizedBox(height: 10),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(color: _soft, borderRadius: pw.BorderRadius.circular(8)),
            child: pw.Text(
              'Based on ${s.papersTotal} past papers'
              '${s.yearFrom != null ? ' (${s.yearFrom}-${s.yearTo})' : ''}, ${s.papersSameType} of them '
              '${plan.examLabel}. You chose ${s.topicsSelected} topics'
              '${s.syllabusShare != null ? ', which cover about ${s.syllabusShare}% of past ${plan.examLabel} questions' : ''}. '
              '${s.questionsInScope} past questions fall in them, ${s.repeatedQuestions} of which were asked more than once.',
              style: pw.TextStyle(fontSize: 9.5, color: _ink, lineSpacing: 2),
            ),
          ),
          h('Study in this order'),
          pw.TableHelper.fromTextArray(
            headers: ['#', 'Topic', 'Priority', 'Asked in', 'Last asked'],
            data: [
              for (final (i, t) in plan.orderedTopics.indexed)
                [
                  '${i + 1}',
                  '${t.name}${t.quickWin ? '  (quick win)' : ''}',
                  '${tierLabels[t.tier]}${t.tier == 'unseen' ? '' : ' · ${t.score.toStringAsFixed(0)}'}',
                  t.papersHit == 0 ? '-' : '${t.papersHit} papers',
                  t.lastYear?.toString() ?? '-',
                ],
            ],
            headerStyle: pw.TextStyle(fontSize: 9, color: PdfColors.white, fontWeight: pw.FontWeight.bold),
            headerDecoration: pw.BoxDecoration(color: _primary),
            cellStyle: pw.TextStyle(fontSize: 8.5, color: _ink),
            cellAlignments: {0: pw.Alignment.center},
            columnWidths: {
              0: const pw.FixedColumnWidth(20),
              1: const pw.FlexColumnWidth(5),
              2: const pw.FlexColumnWidth(2.2),
              3: const pw.FlexColumnWidth(1.5),
              4: const pw.FlexColumnWidth(1.4),
            },
            oddRowDecoration: pw.BoxDecoration(color: _soft),
            border: null,
          ),
          if (plan.tier('unseen').isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 6),
              child: pw.Text(
                'Not asked in any past paper: ${plan.tier('unseen').map((t) => t.name).join(', ')}. '
                'Study these from the course handout and notes.',
                style: pw.TextStyle(fontSize: 8.5, color: _muted),
              ),
            ),
          h('Practice these questions first'),
          for (final (i, q) in plan.practice.indexed)
            pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300, width: 0.6),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Row(children: [
                  pw.Text('Q${i + 1}', style: pw.TextStyle(fontSize: 9, color: _primary, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(width: 6),
                  if (q.timesAsked > 1) chip('asked ${q.timesAsked}×', _tierColor['must']!),
                  if (q.topics.isNotEmpty) chip(q.topics.first, _muted),
                  if (q.hasAnswer) chip('answer in app', _tierColor['good']!),
                ]),
                pw.SizedBox(height: 4),
                pw.Text(q.text, style: pw.TextStyle(fontSize: 9.5, color: _ink, lineSpacing: 1.5)),
                if (q.papers.isNotEmpty)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 3),
                    child: pw.Text(q.papers.join(' · '), style: pw.TextStyle(fontSize: 7.5, color: _muted)),
                  ),
              ]),
            ),
        ],
      ),
    );
    return doc.save();
  }
}
