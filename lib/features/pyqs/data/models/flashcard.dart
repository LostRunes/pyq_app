/// One revision card from the `flashcards` table (content database).
class Flashcard {
  const Flashcard({
    required this.id,
    required this.deck,
    required this.front,
    required this.back,
    this.topicId,
    this.sourceRef,
  });

  final String id;

  /// 'question' (short exam question → answer) or 'key_point' (prompt → point).
  final String deck;
  final String front;
  final String back;
  final String? topicId;

  /// Where in the notes the card came from, e.g. "OS_Complete_Notes.pdf p.41".
  final String? sourceRef;

  bool get isKeyPoint => deck == 'key_point';

  factory Flashcard.fromJson(Map<String, dynamic> j) => Flashcard(
        id: j['id'] as String,
        deck: j['deck'] as String,
        front: j['front_md'] as String,
        back: j['back_md'] as String,
        topicId: j['topic_id'] as String?,
        sourceRef: j['source_ref'] as String?,
      );
}
