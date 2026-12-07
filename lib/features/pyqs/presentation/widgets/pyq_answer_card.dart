import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../skulk/presentation/widgets/rich_answer_text.dart';
import '../../data/models/pyq_answer.dart';

/// "Model answer" card under a past-paper question. Collapsed by default so
/// students can try the question first; tap to reveal.
class PyqAnswerCard extends StatefulWidget {
  const PyqAnswerCard({super.key, required this.answer});

  final PyqAnswer answer;

  @override
  State<PyqAnswerCard> createState() => _PyqAnswerCardState();
}

class _PyqAnswerCardState extends State<PyqAnswerCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final a = widget.answer;
    final body = GoogleFonts.outfit(
      fontSize: 15.5,
      height: 1.55,
      fontWeight: FontWeight.w500,
      color: cs.onSurface,
    );

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.06),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 14, 18),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: cs.primary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.menu_book_rounded, color: cs.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Model answer',
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: cs.onSurface,
                          ),
                        ),
                        Text(
                          _open ? 'Tap to hide' : 'Try it yourself first, then tap to check',
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            color: cs.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (a.marks != null)
                    Container(
                      margin: const EdgeInsets.only(right: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: cs.secondary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${formatMarks(a.marks!)} ${a.marks == 1 ? 'mark' : 'marks'}',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: cs.secondary,
                        ),
                      ),
                    ),
                  AnimatedRotation(
                    turns: _open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.expand_more_rounded),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !_open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Divider(color: cs.onSurface.withValues(alpha: 0.08)),
                        const SizedBox(height: 8),
                        RichAnswerText(
                          a.answerMd,
                          style: body,
                          blockquoteColor: cs.primary.withValues(alpha: 0.07),
                          imageBuilder: (uri, alt) => _AnswerImage(uri: uri, caption: alt),
                        ),
                        if (a.tipsMd != null) ...[
                          const SizedBox(height: 16),
                          _Callout(
                            icon: Icons.lightbulb_rounded,
                            title: 'Exam tip',
                            color: const Color(0xFFE0A030),
                            child: RichAnswerText(a.tipsMd!, style: body.copyWith(fontSize: 14.5)),
                          ),
                        ],
                        if (a.rubric.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _Callout(
                            icon: Icons.checklist_rounded,
                            title: 'Marking scheme',
                            color: cs.primary,
                            child: Column(
                              children: [
                                for (final r in a.rubric)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 3),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: RichAnswerText(r.point, style: body.copyWith(fontSize: 14)),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          formatMarks(r.marks),
                                          style: GoogleFonts.outfit(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w800,
                                            color: cs.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Callout extends StatelessWidget {
  const _Callout({required this.icon, required this.title, required this.color, required this.child});
  final IconData icon;
  final String title;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 6),
            Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w800, color: color)),
          ]),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}

/// A diagram inside an answer. Diagrams are drawn on white, so they get a
/// white card in dark mode too; tap opens a zoomable full-screen view.
class _AnswerImage extends StatelessWidget {
  const _AnswerImage({required this.uri, this.caption});
  final Uri uri;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    if (uri.scheme != 'https') return const SizedBox.shrink();
    final url = uri.toString();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GestureDetector(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                title: Text(caption ?? 'Diagram', maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              body: InteractiveViewer(
                maxScale: 5,
                child: Center(child: Image.network(url)),
              ),
            ),
          ),
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              url,
              fit: BoxFit.contain,
              semanticLabel: caption,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const SizedBox(
                      height: 160,
                      child: Center(child: CircularProgressIndicator(strokeWidth: 2.4)),
                    ),
              errorBuilder: (_, _, _) => SizedBox(
                height: 60,
                child: Center(
                  child: Text(caption ?? 'Diagram could not load',
                      style: const TextStyle(color: Colors.black54)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
