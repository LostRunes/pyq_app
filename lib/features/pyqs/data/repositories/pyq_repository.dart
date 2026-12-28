import 'dart:developer';
import 'package:hive/hive.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
import '../models/topic.dart';
import '../models/topic_resource.dart';
import '../models/question.dart';
import '../models/pyq_source.dart';
import '../models/image_item.dart';
import '../models/pyq_answer.dart';
import '../models/flashcard.dart';
import '../models/question_full.dart';
import '../models/topic_with_questions.dart';
import '../../../../core/network/supabase_rest_client.dart';

class PyqRepository {
  final SupabaseClient _supabase;
  final SupabaseRestClient _rest = SupabaseRestClient.instance;

  PyqRepository(this._supabase);

  Box<Topic> get _topicBox => Hive.box<Topic>('topics');

  Future<List<Topic>> getTopics(String subjectId) async {
    // Cache-aside: return local first, refresh in background
    final cached = _topicBox.values
        .where((t) => t.subjectId == subjectId)
        .toList();

    if (cached.isNotEmpty) {
      _refreshTopics(subjectId); // fire-and-forget
      return cached;
    }
    return _refreshTopics(subjectId);
  }

  Future<List<Topic>> _refreshTopics(String subjectId) async {
    try {
      final raw = await _rest.getList(
        'topics?subject_id=eq.$subjectId&select=id,subject_id,name,summary',
      );
      final fresh = raw.map((e) => Topic.fromJson(e as Map<String, dynamic>)).toList();
      // Delete stale entries for this subject, then write fresh ones
      for (final k in _topicBox.keys
          .where((k) => _topicBox.get(k)?.subjectId == subjectId)
          .toList()) {
        await _topicBox.delete(k);
      }
      await _topicBox.putAll({for (var t in fresh) t.id: t});
      return fresh;
    } catch (e) {
      log('Topics background sync failed for $subjectId: $e');
      return _topicBox.values.where((t) => t.subjectId == subjectId).toList();
    }
  }

  Future<List<Topic>> getTopicsWithImportance(String subjectId) async {
    // 1. Fetch topics
    final topics = await getTopics(subjectId);
    if (topics.isEmpty) return [];

    final topicIds = topics.map((t) => t.id).toList();

    final List qtList;
    final List qpmList;
    try {
      // 2. Fetch all question_topics for these topics
      final qtRes = await _supabase
          .from('question_topics')
          .select('topic_id, question_id')
          .filter('topic_id', 'in', topicIds);
      qtList = qtRes as List;

      final allQuestionIds =
          qtList.map((e) => e['question_id']).toSet().toList();
      if (allQuestionIds.isEmpty) return topics;

      // 3. Fetch all question_pyq_map with source years for these questions
      final qpmRes = await _supabase
          .from('question_pyq_map')
          .select('question_id, pyq_sources(year, exam_type)')
          .filter('question_id', 'in', allQuestionIds);
      qpmList = qpmRes as List;
    } catch (e) {
      // Scoring is best-effort: still show (cached) topics when offline.
      log('Topic importance fetch failed for $subjectId: $e');
      return topics;
    }

    // 4. Calculate scores for each topic, for both exam views.
    //    score = questions*2 + unique_years*3 + pyq_rows
    //    Endsem view: every PYQ row (midsem + endsem); questions = all
    //    questions linked to the topic. Midsem view: only rows from midsem
    //    papers; questions = those with at least one midsem row.
    Map? sourceOf(dynamic qpm) {
      final source = qpm['pyq_sources'];
      if (source is Map) return source;
      if (source is List && source.isNotEmpty && source[0] is Map) {
        return source[0] as Map;
      }
      return null;
    }

    bool isMidsem(dynamic qpm) =>
        sourceOf(qpm)?['exam_type']?.toString().trim().toLowerCase() ==
        'midsem';

    int uniqueYears(Iterable rows) => rows
        .map((qpm) => sourceOf(qpm)?['year'])
        .where((y) => y != null)
        .map((y) => y.toString())
        .toSet()
        .length;

    for (var topic in topics) {
      final topicQuestionIds = qtList
          .where((qt) => qt['topic_id'] == topic.id)
          .map((qt) => qt['question_id'])
          .toSet();

      final relatedPyqs = qpmList
          .where((qpm) => topicQuestionIds.contains(qpm['question_id']))
          .toList();
      topic.importanceScore = topicQuestionIds.length * 2.0 +
          uniqueYears(relatedPyqs) * 3.0 +
          relatedPyqs.length;

      final midsemPyqs = relatedPyqs.where(isMidsem).toList();
      final midsemQuestions =
          midsemPyqs.map((qpm) => qpm['question_id']).toSet().length;
      topic.midsemImportanceScore = midsemQuestions * 2.0 +
          uniqueYears(midsemPyqs) * 3.0 +
          midsemPyqs.length;
    }

    return topics;
  }

  Future<List<TopicResource>> getTopicResources(String topicId) async {
    final res = await _supabase
        .from('topic_resources')
        .select()
        .eq('topic_id', topicId);
    return (res as List).map((e) => TopicResource.fromJson(e)).toList();
  }

  Future<List<Question>> getQuestionsByTopic(String topicId) async {
    final res = await _supabase
        .from('question_topics')
        .select(
          'questions(id, question_text, difficulty, question_pyq_map(pyq_sources(id, year, exam_type, season, question_number)))',
        )
        .eq('topic_id', topicId);
    return (res as List)
        .where((e) => e['questions'] != null)
        .map((e) => Question.fromJson(e['questions']))
        .toList();
  }

  Future<Question> getQuestionDetail(String questionId) async {
    final res = await _supabase
        .from('questions')
        .select()
        .eq('id', questionId)
        .single();
    return Question.fromJson(res);
  }

  Future<List<PyqSource>> getPyqSourcesForQuestion(String questionId) async {
    final res = await _supabase
        .from('question_pyq_map')
        .select('pyq_sources(id, year, exam_type, season, question_number)')
        .eq('question_id', questionId);
    return (res as List)
        .where((e) => e['pyq_sources'] is Map)
        .map((e) => PyqSource.fromJson(e['pyq_sources']))
        .toList();
  }

  /// The model answer for a question, or null if none has been written yet.
  Future<PyqAnswer?> getAnswerForQuestion(String questionId) async {
    final res = await _supabase
        .from('question_answers')
        .select('question_id, answer_md, tips_md, rubric, marks')
        .eq('question_id', questionId)
        .maybeSingle();
    return res == null ? null : PyqAnswer.fromJson(res);
  }

  Future<List<Flashcard>> getFlashcardsForSubject(String subjectId) async {
    final res = await _supabase
        .from('flashcards')
        .select('id, deck, front_md, back_md, topic_id, source_ref')
        .eq('subject_id', subjectId)
        .order('deck')
        .order('sort_order');
    return (res as List)
        .map((e) => Flashcard.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<List<ImageItem>> getImagesForQuestion(String questionId) async {
    final res = await _supabase
        .from('images')
        .select()
        .eq('question_id', questionId)
        .order('order_index');
    return (res as List).map((e) => ImageItem.fromJson(e)).toList();
  }

  // Optimized Fetch for PDF using RPC functions
  Future<List<QuestionFull>> getQuestionsWithDetails(String topicId) async {
    try {
      final response = await _supabase.rpc(
        'get_topic_pdf_data',
        params: {'topic_uuid': topicId},
      );

      if (response == null) return [];

      final data = Map<String, dynamic>.from(response as Map);
      final questionsList = data['questions'] as List? ?? [];

      return questionsList.map((qJson) {
        final qMap = Map<String, dynamic>.from(qJson as Map);

        final images = qMap['images'] as List? ?? [];
        final imageUrls = images
            .map((i) {
              final iMap = Map<String, dynamic>.from(i as Map);
              return iMap['image_url']?.toString() ?? '';
            })
            .where((url) => url.isNotEmpty)
            .toList();

        final pyqs = qMap['pyq_meta'] as List? ?? [];
        final pyqMeta = pyqs.map((p) {
          final pMap = Map<String, dynamic>.from(p as Map);
          return PyqSource(
            id: '',
            year: pMap['year']?.toString() ?? '',
            examType: pMap['exam_type']?.toString() ?? '',
            season: pMap['season']?.toString() ?? '',
            questionNumber: pMap['question_number']?.toString() ?? '',
          );
        }).toList();

        return QuestionFull(
          text: qMap['text']?.toString() ?? '',
          difficulty: qMap['difficulty']?.toString() ?? '',
          imageUrls: imageUrls,
          pyqMeta: pyqMeta,
        );
      }).toList();
    } catch (e) {
      debugPrint(
        'RPC get_topic_pdf_data failed, falling back to legacy query: $e',
      );
      // Fallback in case RPC is not deployed yet or has error
      final questions = await getQuestionsByTopic(topicId);
      // Future.wait preserves input order, so questions keep the topic order.
      return Future.wait(
        questions.map((q) async {
          final pyqs = await getPyqSourcesForQuestion(q.id);
          final images = await getImagesForQuestion(q.id);
          return QuestionFull(
            text: q.questionText,
            difficulty: q.difficulty,
            imageUrls: images.map((i) => i.imageUrl).toList(),
            pyqMeta: pyqs,
          );
        }),
      );
    }
  }

  Future<List<TopicWithQuestions>> getFullSubjectData(String subjectId) async {
    try {
      final response = await _supabase.rpc(
        'get_subject_pdf_data',
        params: {'subject_uuid': subjectId},
      );

      if (response == null) return [];

      final List topicsList = response as List;

      return topicsList.map((tJson) {
        final tMap = Map<String, dynamic>.from(tJson as Map);
        final topicName = tMap['topic_name']?.toString() ?? '';

        final questionsList = tMap['questions'] as List? ?? [];
        final questions = questionsList.map((qJson) {
          final qMap = Map<String, dynamic>.from(qJson as Map);

          final images = qMap['images'] as List? ?? [];
          final imageUrls = images
              .map((i) {
                final iMap = Map<String, dynamic>.from(i as Map);
                return iMap['image_url']?.toString() ?? '';
              })
              .where((url) => url.isNotEmpty)
              .toList();

          final pyqs = qMap['pyq_meta'] as List? ?? [];
          final pyqMeta = pyqs.map((p) {
            final pMap = Map<String, dynamic>.from(p as Map);
            return PyqSource(
              id: '',
              year: pMap['year']?.toString() ?? '',
              examType: pMap['exam_type']?.toString() ?? '',
              season: pMap['season']?.toString() ?? '',
              questionNumber: pMap['question_number']?.toString() ?? '',
            );
          }).toList();

          return QuestionFull(
            text: qMap['text']?.toString() ?? '',
            difficulty: qMap['difficulty']?.toString() ?? '',
            imageUrls: imageUrls,
            pyqMeta: pyqMeta,
          );
        }).toList();

        return TopicWithQuestions(topicName: topicName, questions: questions);
      }).toList();
    } catch (e) {
      debugPrint(
        'RPC get_subject_pdf_data failed, falling back to legacy query: $e',
      );
      // Fallback to legacy behavior
      final topics = await getTopics(subjectId);
      final futures = topics.map((topic) async {
        final questions = await getQuestionsWithDetails(topic.id);
        return TopicWithQuestions(topicName: topic.name, questions: questions);
      }).toList();
      return await Future.wait(futures);
    }
  }
}
