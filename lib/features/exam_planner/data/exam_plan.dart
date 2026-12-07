/// Result of the `analyze_exam_prep` database function (content project).
/// The scoring lives in Supabase; the app only reads this JSON.
class ExamPlan {
  final Map<String, dynamic> raw;
  final String examType; // midsem | endsem
  final DateTime generatedAt;
  final PlanSummary summary;
  final List<String> papers;
  final List<PlanTopic> topics;
  final List<String> studyOrder; // topic ids
  final List<PlanQuestion> practice;

  ExamPlan._(this.raw, this.examType, this.generatedAt, this.summary,
      this.papers, this.topics, this.studyOrder, this.practice);

  factory ExamPlan.fromJson(Map<String, dynamic> j) => ExamPlan._(
        j,
        j['exam_type'] as String? ?? 'endsem',
        DateTime.tryParse('${j['generated_at']}')?.toLocal() ?? DateTime.now(),
        PlanSummary.fromJson(Map<String, dynamic>.from(j['summary'] as Map? ?? {})),
        [for (final p in (j['papers'] as List? ?? [])) '$p'],
        [
          for (final t in (j['topics'] as List? ?? []))
            PlanTopic.fromJson(Map<String, dynamic>.from(t as Map))
        ],
        [for (final id in (j['study_order'] as List? ?? [])) '$id'],
        [
          for (final q in (j['practice'] as List? ?? []))
            PlanQuestion.fromJson(Map<String, dynamic>.from(q as Map))
        ],
      );

  bool get isMidsem => examType == 'midsem';
  String get examLabel => isMidsem ? 'Mid-Sem' : 'End-Sem';

  /// Topics in the recommended study order.
  List<PlanTopic> get orderedTopics {
    final byId = {for (final t in topics) t.id: t};
    final out = [for (final id in studyOrder) if (byId[id] != null) byId[id]!];
    // Anything the server did not order (should not happen) goes last.
    out.addAll(topics.where((t) => !studyOrder.contains(t.id)));
    return out;
  }

  List<PlanTopic> tier(String tier) => orderedTopics.where((t) => t.tier == tier).toList();
}

class PlanSummary {
  final int papersTotal;
  final int papersSameType;
  final int? yearFrom;
  final int? yearTo;
  final int topicsSelected;
  final int topicsWithPyqs;
  final int questionsInScope;
  final int repeatedQuestions;
  final int mustCount;

  /// % of past same-type exam questions that fall in the chosen topics.
  final int? syllabusShare;

  PlanSummary.fromJson(Map<String, dynamic> j)
      : papersTotal = _int(j['papers_total']),
        papersSameType = _int(j['papers_same_type']),
        yearFrom = j['year_from'] == null ? null : _int(j['year_from']),
        yearTo = j['year_to'] == null ? null : _int(j['year_to']),
        topicsSelected = _int(j['topics_selected']),
        topicsWithPyqs = _int(j['topics_with_pyqs']),
        questionsInScope = _int(j['questions_in_scope']),
        repeatedQuestions = _int(j['repeated_questions']),
        mustCount = _int(j['must_count']),
        syllabusShare = j['syllabus_share'] == null ? null : _int(j['syllabus_share']);
}

class PlanTopic {
  final String id;
  final String name;
  final String? summary;
  final double score; // 0-100, relative to the chosen topics
  final String tier; // must | should | good | unseen
  final String trend; // rising | steady | fading | new
  final bool quickWin;
  final double coverage; // share of same-type papers that asked it
  final int papersHit;
  final int? lastYear;
  final int questionCount;

  PlanTopic.fromJson(Map<String, dynamic> j)
      : id = '${j['id']}',
        name = '${j['name'] ?? ''}',
        summary = j['summary'] as String?,
        score = (j['score'] as num?)?.toDouble() ?? 0,
        tier = '${j['tier'] ?? 'good'}',
        trend = '${j['trend'] ?? 'steady'}',
        quickWin = j['quick_win'] == true,
        coverage = (j['coverage'] as num?)?.toDouble() ?? 0,
        papersHit = _int(j['papers_hit']),
        lastYear = j['last_year'] == null ? null : _int(j['last_year']),
        questionCount = _int(j['question_count']);
}

class PlanQuestion {
  final String id;
  final String text;
  final int timesAsked;
  final int? lastYear;
  final List<String> papers;
  final List<String> topics;
  final bool hasAnswer;

  PlanQuestion.fromJson(Map<String, dynamic> j)
      : id = '${j['id']}',
        text = '${j['text'] ?? ''}',
        timesAsked = _int(j['times_asked']),
        lastYear = j['last_year'] == null ? null : _int(j['last_year']),
        papers = [for (final p in (j['papers'] as List? ?? [])) '$p'],
        topics = [for (final t in (j['topics'] as List? ?? [])) '$t'],
        hasAnswer = j['has_answer'] == true;
}

int _int(Object? v) => v is num ? v.toInt() : int.tryParse('$v') ?? 0;

const tierLabels = {
  'must': 'Must do',
  'should': 'Should do',
  'good': 'Good to know',
  'unseen': 'Not in past papers',
};

const trendLabels = {
  'rising': 'Rising',
  'steady': 'Steady',
  'fading': 'Fading',
  'new': 'New',
};
