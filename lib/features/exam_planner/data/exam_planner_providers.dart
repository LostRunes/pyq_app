import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/providers.dart';
import '../../../core/providers/prefs_provider.dart';
import 'exam_plan.dart';
import 'saved_reports_store.dart';

class ExamPlannerRepository {
  ExamPlannerRepository(this._db);
  final SupabaseClient _db;

  /// Runs the analysis in Supabase (`analyze_exam_prep`, content project).
  Future<ExamPlan> analyze({
    required String subjectId,
    required List<String> topicIds,
    required bool midsem,
    int maxQuestions = 40,
  }) async {
    final res = await _db.rpc('analyze_exam_prep', params: {
      'p_subject_id': subjectId,
      'p_topic_ids': topicIds,
      'p_exam_type': midsem ? 'midsem' : 'endsem',
      'p_max_questions': maxQuestions,
    });
    return ExamPlan.fromJson(Map<String, dynamic>.from(res as Map));
  }
}

final examPlannerRepositoryProvider = Provider<ExamPlannerRepository>(
  (ref) => ExamPlannerRepository(ref.watch(supabase1ClientProvider)),
);

/// Saved reports, optionally for one subject (null = all subjects).
final savedReportsProvider = FutureProvider.family<List<SavedReport>, String?>(
  (ref, subjectId) => SavedReportsStore.instance.list(subjectId: subjectId),
);

/// Remembers which topics a student ticked, per subject and exam, so they
/// don't have to tick them again next time.
class PlannerSelection {
  PlannerSelection(this._prefs);
  final SharedPreferences _prefs;

  String _key(String subjectId, bool midsem) =>
      'exam_planner_topics_${subjectId}_${midsem ? 'mid' : 'end'}';

  List<String>? load(String subjectId, bool midsem) =>
      _prefs.getStringList(_key(subjectId, midsem));

  Future<void> save(String subjectId, bool midsem, Iterable<String> ids) =>
      _prefs.setStringList(_key(subjectId, midsem), ids.toList());

  bool lastExamWasMidsem(String subjectId) =>
      _prefs.getBool('exam_planner_midsem_$subjectId') ?? false;

  Future<void> setLastExam(String subjectId, bool midsem) =>
      _prefs.setBool('exam_planner_midsem_$subjectId', midsem);
}

final plannerSelectionProvider = Provider<PlannerSelection>(
  (ref) => PlannerSelection(ref.watch(sharedPrefsProvider)),
);
