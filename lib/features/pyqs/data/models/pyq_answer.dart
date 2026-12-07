/// A model answer for a past-paper question (table `question_answers`).
class PyqAnswer {
  final String questionId;

  /// Markdown with `$LaTeX$`, `<u>`, `<sub>`, `<sup>` and diagram images.
  final String answerMd;
  final String? tipsMd;
  final List<RubricPoint> rubric;
  final double? marks;

  const PyqAnswer({
    required this.questionId,
    required this.answerMd,
    this.tipsMd,
    this.rubric = const [],
    this.marks,
  });

  factory PyqAnswer.fromJson(Map<String, dynamic> json) {
    final rubric = json['rubric'];
    return PyqAnswer(
      questionId: json['question_id'] as String,
      answerMd: json['answer_md'] as String? ?? '',
      tipsMd: (json['tips_md'] as String?)?.trim().isEmpty ?? true
          ? null
          : json['tips_md'] as String,
      rubric: rubric is List
          ? rubric
              .whereType<Map>()
              .map((r) => RubricPoint(
                    point: '${r['point'] ?? ''}',
                    marks: (r['marks'] as num?)?.toDouble() ?? 0,
                  ))
              .toList()
          : const [],
      marks: (json['marks'] as num?)?.toDouble(),
    );
  }
}

class RubricPoint {
  final String point;
  final double marks;
  const RubricPoint({required this.point, required this.marks});
}

/// 5.0 -> "5", 2.5 -> "2.5"
String formatMarks(double m) =>
    m == m.roundToDouble() ? m.toStringAsFixed(0) : m.toString();
