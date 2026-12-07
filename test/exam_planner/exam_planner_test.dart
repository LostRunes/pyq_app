import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:focus_fox/features/exam_planner/data/exam_plan.dart';
import 'package:focus_fox/features/exam_planner/data/exam_plan_pdf.dart';
import 'package:focus_fox/features/exam_planner/data/saved_reports_store.dart';

void main() {
  group('ExamPlan.fromJson', () {
    final json = {
      'version': 1,
      'generated_at': '2026-12-08T10:00:00Z',
      'exam_type': 'midsem',
      'summary': {
        'papers_total': 7,
        'papers_same_type': 3,
        'year_from': 2019,
        'year_to': 2025,
        'topics_selected': 3,
        'topics_with_pyqs': 2,
        'questions_in_scope': 12,
        'repeated_questions': 2,
        'must_count': 1,
        'syllabus_share': 84,
      },
      'papers': ['Midsem Spring 2025'],
      'topics': [
        {'id': 'a', 'name': 'ER model', 'score': 100, 'tier': 'must', 'trend': 'steady', 'quick_win': true, 'papers_hit': 5, 'last_year': 2025, 'question_count': 6},
        {'id': 'b', 'name': 'Normalisation', 'score': 40.5, 'tier': 'should', 'trend': 'rising', 'papers_hit': 2, 'question_count': 3},
        {'id': 'c', 'name': 'Triggers', 'score': 0, 'tier': 'unseen', 'trend': 'new', 'papers_hit': 0, 'last_year': null, 'question_count': 0},
      ],
      'study_order': ['b', 'a'],
      'practice': [
        {'id': 'q1', 'text': 'Draw an ER diagram', 'times_asked': 2, 'last_year': 2025, 'papers': ['Midsem Spring 2025'], 'topics': ['ER model'], 'has_answer': true},
      ],
    };

    test('parses summary, topics and questions', () {
      final plan = ExamPlan.fromJson(json);
      expect(plan.isMidsem, isTrue);
      expect(plan.examLabel, 'Mid-Sem');
      expect(plan.summary.papersTotal, 7);
      expect(plan.summary.syllabusShare, 84);
      expect(plan.topics.first.quickWin, isTrue);
      expect(plan.topics[1].score, 40.5);
      expect(plan.topics[2].lastYear, isNull);
      expect(plan.practice.single.hasAnswer, isTrue);
      expect(plan.practice.single.timesAsked, 2);
    });

    test('orders topics by study_order, unordered ones last', () {
      final plan = ExamPlan.fromJson(json);
      expect(plan.orderedTopics.map((t) => t.id), ['b', 'a', 'c']);
      expect(plan.tier('unseen').map((t) => t.id), ['c']);
    });

    test('builds a PDF', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final bytes = await ExamPlanPdf.build(ExamPlan.fromJson(json), 'DBMS');
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    });

    test('tolerates missing fields', () {
      final plan = ExamPlan.fromJson({});
      expect(plan.examType, 'endsem');
      expect(plan.topics, isEmpty);
      expect(plan.summary.yearFrom, isNull);
    });
  });

  group('SavedReportsStore', () {
    late Directory tmp;
    final store = SavedReportsStore.instance;

    setUpAll(() async {
      tmp = await Directory.systemTemp.createTemp('saved_reports_test');
      store.baseDir = () async => tmp;
    });
    tearDownAll(() => tmp.delete(recursive: true));

    test('saves, lists, expires and deletes', () async {
      final r = await store.save(
        subjectId: 's1',
        subjectName: 'DBMS',
        title: 'End-Sem plan',
        examType: 'endsem',
        pdfBytes: Uint8List.fromList([1, 2, 3]),
      );
      expect(r.daysLeft, SavedReportsStore.keepFor.inDays);
      expect((await store.list(subjectId: 's1')).map((e) => e.id), [r.id]);
      expect(await store.list(subjectId: 'other'), isEmpty);

      // Backdate the entry so it is expired; list() must drop it and its file.
      final index = File('${tmp.path}${Platform.pathSeparator}saved_reports${Platform.pathSeparator}index.json');
      final entries = jsonDecode(await index.readAsString()) as List;
      entries.first['expiresAt'] = DateTime.now().subtract(const Duration(days: 1)).toIso8601String();
      await index.writeAsString(jsonEncode(entries));
      final file = await store.fileFor(r);
      expect(await file.exists(), isTrue);
      expect(await store.list(), isEmpty);
      expect(await file.exists(), isFalse);

      final r2 = await store.save(
        subjectId: 's1',
        subjectName: 'DBMS',
        title: 'Mid-Sem plan',
        examType: 'midsem',
        pdfBytes: Uint8List.fromList([4]),
      );
      await store.delete(r2);
      expect(await store.list(), isEmpty);
      expect(await (await store.fileFor(r2)).exists(), isFalse);
    });
  });
}
