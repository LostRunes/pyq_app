import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../skulk/presentation/widgets/rich_answer_text.dart';
import '../../data/models/flashcard.dart';
import '../../data/models/topic.dart';
import '../providers/pyq_providers.dart';

/// Rapid-revision flashcards, in the style of the Focus Fox Study Hub's
/// "Rapid Revision" tab: pick a deck (1-mark questions or key points), filter
/// by topic, shuffle, then tap the card to flip it and move with Prev / Next
/// (or swipe).
class FlashcardsTab extends ConsumerStatefulWidget {
  const FlashcardsTab({super.key, required this.subjectId});
  final String subjectId;

  @override
  ConsumerState<FlashcardsTab> createState() => _FlashcardsTabState();
}

class _FlashcardsTabState extends ConsumerState<FlashcardsTab> {
  bool _keyPoints = false;
  String? _topicId;
  List<Flashcard>? _deck;
  List<Flashcard>? _source;
  int _i = 0;
  bool _flipped = false;

  void _rebuildDeck(List<Flashcard> all) {
    _source = all;
    _deck = all
        .where((c) => c.isKeyPoint == _keyPoints)
        .where((c) => _topicId == null || c.topicId == _topicId)
        .toList();
    _i = 0;
    _flipped = false;
  }

  void _go(int delta) {
    final n = _deck?.length ?? 0;
    if (n == 0) return;
    final next = (_i + delta).clamp(0, n - 1);
    if (next == _i) return;
    HapticFeedback.selectionClick();
    setState(() {
      _i = next;
      _flipped = false;
    });
  }

  void _flip() {
    HapticFeedback.lightImpact();
    setState(() => _flipped = !_flipped);
  }

  @override
  Widget build(BuildContext context) {
    final cardsAsync = ref.watch(subjectFlashcardsProvider(widget.subjectId));
    final topics = ref.watch(dashboardTopicsProvider(widget.subjectId)).maybeWhen(
          data: (t) => t,
          orElse: () => const <Topic>[],
        );

    return cardsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => _Empty(
        icon: Icons.wifi_off_rounded,
        text: 'Could not load the flashcards. Pull to retry later.',
      ),
      data: (all) {
        if (all.isEmpty) {
          return const _Empty(
            icon: Icons.style_outlined,
            text: 'Flashcards for this subject are being written from your notes.\nCheck back soon!',
          );
        }
        if (!identical(_source, all)) _rebuildDeck(all);
        final deck = _deck!;
        final topicNames = {for (final t in topics) t.id: t.name};
        final usedTopics = all
            .where((c) => c.isKeyPoint == _keyPoints && c.topicId != null)
            .map((c) => c.topicId!)
            .toSet()
            .where(topicNames.containsKey)
            .toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _Controls(
              keyPoints: _keyPoints,
              onDeck: (v) => setState(() {
                _keyPoints = v;
                _topicId = null;
                _rebuildDeck(all);
              }),
              topicId: _topicId,
              topics: [for (final id in usedTopics) (id, topicNames[id]!)],
              onTopic: (id) => setState(() {
                _topicId = id;
                _rebuildDeck(all);
              }),
              onShuffle: deck.length < 2
                  ? null
                  : () => setState(() {
                        _deck = [...deck]..shuffle();
                        _i = 0;
                        _flipped = false;
                      }),
            ),
            const SizedBox(height: 14),
            if (deck.isEmpty)
              const _Empty(icon: Icons.filter_alt_off_outlined, text: 'Empty deck.', compact: true)
            else
              GestureDetector(
                onHorizontalDragEnd: (d) {
                  final v = d.primaryVelocity ?? 0;
                  if (v < -200) _go(1);
                  if (v > 200) _go(-1);
                },
                child: _FlipCard(
                  key: ValueKey(deck[_i].id),
                  card: deck[_i],
                  topicName: topicNames[deck[_i].topicId],
                  flipped: _flipped,
                  onTap: _flip,
                ),
              ),
            const SizedBox(height: 14),
            _Pager(
              index: _i,
              count: deck.length,
              flipped: _flipped,
              onPrev: _i > 0 ? () => _go(-1) : null,
              onNext: _i < deck.length - 1 ? () => _go(1) : null,
              onFlip: deck.isEmpty ? null : _flip,
            ),
          ],
        );
      },
    );
  }
}

class _Controls extends StatelessWidget {
  const _Controls({
    required this.keyPoints,
    required this.onDeck,
    required this.topicId,
    required this.topics,
    required this.onTopic,
    required this.onShuffle,
  });

  final bool keyPoints;
  final ValueChanged<bool> onDeck;
  final String? topicId;
  final List<(String, String)> topics;
  final ValueChanged<String?> onTopic;
  final VoidCallback? onShuffle;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text('Deck:', style: GoogleFonts.outfit(fontWeight: FontWeight.w700, color: cs.onSurface.withValues(alpha: 0.7))),
        _Seg(
          labels: const ['1-mark questions', 'Key points'],
          selected: keyPoints ? 1 : 0,
          onSelect: (i) => onDeck(i == 1),
        ),
        if (topics.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: cs.surface.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cs.primary.withValues(alpha: 0.25)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String?>(
                value: topicId,
                isDense: true,
                borderRadius: BorderRadius.circular(12),
                style: GoogleFonts.outfit(color: cs.onSurface, fontWeight: FontWeight.w600, fontSize: 13),
                items: [
                  const DropdownMenuItem(value: null, child: Text('All topics')),
                  for (final (id, name) in topics)
                    DropdownMenuItem(
                      value: id,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 200),
                        child: Text(name, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                ],
                onChanged: onTopic,
              ),
            ),
          ),
        _PillButton(icon: Icons.shuffle_rounded, label: 'Shuffle', onTap: onShuffle),
      ],
    );
  }
}

class _Seg extends StatelessWidget {
  const _Seg({required this.labels, required this.selected, required this.onSelect});
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < labels.length; i++)
            GestureDetector(
              onTap: () => onSelect(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: i == selected ? cs.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  labels[i],
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: i == selected ? cs.onPrimary : cs.onSurface.withValues(alpha: 0.75),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({required this.label, this.icon, this.trailingIcon, this.onTap, this.filled = false});
  final String label;
  final IconData? icon;
  final IconData? trailingIcon;
  final VoidCallback? onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final enabled = onTap != null;
    final fg = filled ? cs.onPrimary : cs.primary;
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: filled ? cs.primary : cs.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[Icon(icon, size: 17, color: fg), const SizedBox(width: 6)],
                Text(label, style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13, color: fg)),
                if (trailingIcon != null) ...[const SizedBox(width: 4), Icon(trailingIcon, size: 17, color: fg)],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The card: front shows the prompt, back the answer; flipping turns it over
/// in 3D around the vertical axis.
class _FlipCard extends StatelessWidget {
  const _FlipCard({
    super.key,
    required this.card,
    required this.topicName,
    required this.flipped,
    required this.onTap,
  });

  final Flashcard card;
  final String? topicName;
  final bool flipped;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: flipped ? 1 : 0),
      duration: reduce ? Duration.zero : const Duration(milliseconds: 420),
      curve: Curves.easeInOutCubic,
      builder: (context, t, _) {
        final angle = t * math.pi;
        final showBack = t >= 0.5;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(angle),
          child: Transform(
            alignment: Alignment.center,
            // un-mirror the back face
            transform: showBack ? (Matrix4.identity()..rotateY(math.pi)) : Matrix4.identity(),
            child: _Face(card: card, topicName: topicName, back: showBack, onTap: onTap),
          ),
        );
      },
    );
  }
}

class _Face extends StatelessWidget {
  const _Face({required this.card, required this.topicName, required this.back, required this.onTap});
  final Flashcard card;
  final String? topicName;
  final bool back;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final accent = back ? cs.secondary : cs.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          constraints: const BoxConstraints(minHeight: 280),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          decoration: BoxDecoration(
            color: isDark ? cs.surface.withValues(alpha: 0.92) : cs.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: accent.withValues(alpha: back ? 0.55 : 0.35), width: 1.4),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: isDark ? 0.20 : 0.16),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _Tag(card.isKeyPoint ? 'Key point' : '1-mark question', color: cs.primary),
                  if (topicName != null) _Tag(topicName!, color: cs.onSurface.withValues(alpha: 0.6)),
                  _Tag(
                    back ? 'Answer' : 'Think, then flip',
                    color: back ? const Color(0xFF4CAF7A) : const Color(0xFFE0A030),
                    icon: back ? Icons.check_circle_outline_rounded : Icons.psychology_outlined,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 150),
                child: RichAnswerText(
                  back ? card.back : card.front,
                  key: ValueKey(back),
                  style: GoogleFonts.outfit(
                    fontSize: back ? 16 : 18,
                    height: 1.45,
                    fontWeight: back ? FontWeight.w500 : FontWeight.w600,
                    color: cs.onSurface,
                  ),
                ),
              ),
              if (back && (card.sourceRef?.isNotEmpty ?? false)) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.menu_book_rounded, size: 14, color: cs.onSurface.withValues(alpha: 0.5)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'From your notes: ${card.sourceRef}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.55)),
                      ),
                    ),
                  ],
                ),
              ],
              if (!back) ...[
                const SizedBox(height: 22),
                Center(
                  child: Text(
                    'Tap the card to flip',
                    style: GoogleFonts.outfit(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.45)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text, {required this.color, this.icon});
  final String text;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 13, color: color), const SizedBox(width: 4)],
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(fontSize: 11.5, fontWeight: FontWeight.w700, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pager extends StatelessWidget {
  const _Pager({
    required this.index,
    required this.count,
    required this.flipped,
    required this.onPrev,
    required this.onNext,
    required this.onFlip,
  });

  final int index;
  final int count;
  final bool flipped;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final VoidCallback? onFlip;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: count == 0 ? 0 : (index + 1) / count),
            duration: const Duration(milliseconds: 250),
            builder: (_, v, _) => LinearProgressIndicator(
              value: v,
              minHeight: 5,
              backgroundColor: cs.primary.withValues(alpha: 0.12),
              valueColor: AlwaysStoppedAnimation(cs.primary),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _PillButton(icon: Icons.chevron_left_rounded, label: 'Prev', onTap: onPrev),
            Expanded(
              child: Text(
                '${count == 0 ? 0 : index + 1} / $count',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(fontWeight: FontWeight.w700, color: cs.onSurface.withValues(alpha: 0.7)),
              ),
            ),
            _PillButton(icon: Icons.flip_rounded, label: flipped ? 'Front' : 'Flip', onTap: onFlip, filled: true),
            const SizedBox(width: 8),
            _PillButton(label: 'Next', trailingIcon: Icons.chevron_right_rounded, onTap: onNext),
          ],
        ),
      ],
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.icon, required this.text, this.compact = false});
  final IconData icon;
  final String text;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? 40 : 80, horizontal: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: cs.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(fontSize: 15, color: cs.onSurface.withValues(alpha: 0.7)),
          ),
        ],
      ),
    );
  }
}
