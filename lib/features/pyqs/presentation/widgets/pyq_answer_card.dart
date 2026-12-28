import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../skulk/presentation/widgets/rich_answer_text.dart';
import '../../data/models/pyq_answer.dart';

/// "Model answer" card under a past-paper question.
///
/// The answer is hidden behind a "Generate answer" button so students can try
/// the question first. Tapping it plays a short "AI is working" sequence
/// (fetching notes, analysing materials, writing) and then types the stored
/// answer out like a chat reply. Nothing is generated: the text is the
/// `question_answers` row that is already loaded. Tap the answer while it is
/// typing to show all of it at once.
class PyqAnswerCard extends StatefulWidget {
  const PyqAnswerCard({super.key, required this.answer});

  final PyqAnswer answer;

  @override
  State<PyqAnswerCard> createState() => _PyqAnswerCardState();
}

enum _Phase { idle, thinking, typing, done }

/// The steps shown while "generating". Durations add up to about 3 seconds.
const _steps = <(IconData, String, Duration)>[
  (Icons.folder_open_rounded, 'Fetching from your notes', Duration(milliseconds: 1000)),
  (Icons.auto_stories_rounded, 'Analysing your materials and resources', Duration(milliseconds: 1200)),
  (Icons.edit_note_rounded, 'Writing your answer', Duration(milliseconds: 800)),
];

class _PyqAnswerCardState extends State<PyqAnswerCard> with TickerProviderStateMixin {
  _Phase _phase = _Phase.idle;
  int _step = 0;
  Timer? _stepTimer;

  /// Drives the typing; value 0..1 is the share of the answer shown.
  late final AnimationController _typing = AnimationController(vsync: this)
    ..addListener(_onTypingTick)
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) setState(() => _phase = _Phase.done);
    });
  int _shown = 0;

  /// Shimmer for the "thinking" state.
  late final AnimationController _shimmer =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

  String get _text => widget.answer.answerMd;

  @override
  void dispose() {
    _stepTimer?.cancel();
    _typing.dispose();
    _shimmer.dispose();
    super.dispose();
  }

  void _generate() {
    if (MediaQuery.disableAnimationsOf(context)) {
      setState(() => _phase = _Phase.done);
      return;
    }
    setState(() {
      _phase = _Phase.thinking;
      _step = 0;
    });
    _shimmer.repeat();
    _runStep();
  }

  void _runStep() {
    _stepTimer = Timer(_steps[_step].$3, () {
      if (!mounted) return;
      if (_step < _steps.length - 1) {
        setState(() => _step++);
        _runStep();
      } else {
        _shimmer.stop();
        _startTyping();
      }
    });
  }

  void _startTyping() {
    // About 650 characters a second, kept between 2 and 7 seconds.
    final ms = (_text.length / 0.65).clamp(2000, 7000).round();
    _typing.duration = Duration(milliseconds: ms);
    setState(() {
      _phase = _Phase.typing;
      _shown = 0;
    });
    _typing.forward(from: 0);
  }

  void _onTypingTick() {
    final n = (Curves.easeOutSine.transform(_typing.value) * _text.length).round();
    // Rebuilding the Markdown every frame is costly; step a few characters.
    if (n - _shown >= 6 || n == _text.length) setState(() => _shown = n);
  }

  void _skipTyping() {
    if (_phase != _Phase.typing) return;
    _typing.stop();
    setState(() => _phase = _Phase.done);
  }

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

    final subtitle = switch (_phase) {
      _Phase.idle => 'Try it yourself first, then generate the answer',
      _Phase.thinking => 'Generating…',
      _Phase.typing => 'Tap the answer to show it all',
      _Phase.done => 'Generated from your notes and resources',
    };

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
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _Orb(active: _phase == _Phase.thinking || _phase == _Phase.typing),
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
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          subtitle,
                          key: ValueKey(subtitle),
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            color: cs.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (a.marks != null)
                  Container(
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
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: switch (_phase) {
                _Phase.idle => Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: _GenerateButton(onTap: _generate),
                  ),
                _Phase.thinking => Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: _Thinking(step: _step, shimmer: _shimmer),
                  ),
                _ => _answerBody(a, body, cs),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _answerBody(PyqAnswer a, TextStyle body, ColorScheme cs) {
    final typing = _phase == _Phase.typing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 10),
        Divider(color: cs.onSurface.withValues(alpha: 0.08)),
        const SizedBox(height: 8),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: typing ? _skipTyping : null,
          child: RichAnswerText(
            typing ? typedMarkdown(_text, _shown) : _text,
            style: body,
            blockquoteColor: cs.primary.withValues(alpha: 0.07),
            imageBuilder: (uri, alt) => _AnswerImage(uri: uri, caption: alt),
          ),
        ),
        if (!typing) ...[
          if (a.tipsMd != null) ...[
            const SizedBox(height: 16),
            _FadeIn(
              child: _Callout(
                icon: Icons.lightbulb_rounded,
                title: 'Exam tip',
                color: const Color(0xFFE0A030),
                child: RichAnswerText(a.tipsMd!, style: body.copyWith(fontSize: 14.5)),
              ),
            ),
          ],
          if (a.rubric.isNotEmpty) ...[
            const SizedBox(height: 12),
            _FadeIn(
              delay: const Duration(milliseconds: 120),
              child: _Callout(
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
            ),
          ],
        ],
      ],
    );
  }
}

/// The first [n] characters of [md], trimmed so half-typed Markdown never
/// shows raw symbols: table rows, code blocks, display maths and images
/// appear a whole line at a time, and an open `$...`, `**` or backtick on the
/// last line is held back or closed. A caret is added at the end.
@visibleForTesting
String typedMarkdown(String md, int n) {
  if (n >= md.length) return md;
  var cut = n;
  // Finish the current line if it is a table row, image, or display maths,
  // or if we are inside a code block (a whole-line reveal reads better there).
  final lineStart = md.lastIndexOf('\n', cut > 0 ? cut - 1 : 0) + 1;
  final lineEnd = md.indexOf('\n', cut);
  final line = md.substring(lineStart, lineEnd == -1 ? md.length : lineEnd);
  final t = line.trimLeft();
  final fencesBefore = '```'.allMatches(md.substring(0, lineStart)).length;
  final inFence = fencesBefore.isOdd || t.startsWith('```');
  if (t.startsWith('|') || t.startsWith('![') || t.startsWith(r'$$') || inFence) {
    cut = lineStart; // hold the line back until it can show whole
    // ...but reveal it once typing reaches its end.
    if (n >= (lineEnd == -1 ? md.length : lineEnd)) cut = lineEnd == -1 ? md.length : lineEnd;
  }
  var out = md.substring(0, cut);
  // Close an open code block so the rest doesn't render as code text.
  if ('```'.allMatches(out).length.isOdd) out = '$out\n```';
  // Hold back an unclosed inline-maths `$` on the last line.
  final last = out.substring(out.lastIndexOf('\n') + 1);
  final singles = RegExp(r'(?<!\$)\$(?!\$)').allMatches(last).length;
  if (singles.isOdd) out = out.substring(0, out.lastIndexOf(r'$'));
  // Close an open bold or inline-code span on the last line.
  final last2 = out.substring(out.lastIndexOf('\n') + 1);
  if ('**'.allMatches(last2).length.isOdd) out = '$out**';
  if (RegExp(r'(?<!`)`(?!`)').allMatches(last2).length.isOdd) out = '$out`';
  final lastT = last2.trimLeft();
  final caretOk = !lastT.startsWith('|') && !out.endsWith('```');
  return caretOk ? '$out ▍' : out;
}

class _GenerateButton extends StatelessWidget {
  const _GenerateButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [cs.primary, Color.lerp(cs.primary, cs.tertiary, 0.55)!]),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: cs.primary.withValues(alpha: 0.25), blurRadius: 14, offset: const Offset(0, 6)),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Generate answer',
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The step list and shimmering placeholder lines shown while "generating".
class _Thinking extends StatelessWidget {
  const _Thinking({required this.step, required this.shimmer});
  final int step;
  final Animation<double> shimmer;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FetchScene(scanning: step >= 1),
        const SizedBox(height: 10),
        for (var i = 0; i < _steps.length; i++)
          AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: i <= step ? 1 : 0.35,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  SizedBox(
                    width: 22,
                    height: 22,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                      child: i < step
                          ? Icon(Icons.check_circle_rounded, key: const ValueKey('done'), size: 20, color: cs.primary)
                          : i == step
                              ? Padding(
                                  key: const ValueKey('busy'),
                                  padding: const EdgeInsets.all(3),
                                  child: CircularProgressIndicator(strokeWidth: 2.2, color: cs.primary),
                                )
                              : Icon(_steps[i].$1, key: const ValueKey('todo'), size: 19,
                                  color: cs.onSurface.withValues(alpha: 0.5)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: i == step
                        ? _ShimmerText(_steps[i].$2, shimmer: shimmer)
                        : Text(
                            _steps[i].$2,
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: cs.onSurface.withValues(alpha: i < step ? 0.75 : 0.6),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Three document cards pop in and fan out while hollow bubbles rise, wobble,
/// swell and pop around them (ported from Ora's first-run bubbles). Once
/// [scanning] is on, a highlight sweeps down the front document. Colours come
/// from the theme, so it is lavender in dark mode and toffee/rose in light.
class _FetchScene extends StatefulWidget {
  const _FetchScene({required this.scanning});
  final bool scanning;

  @override
  State<_FetchScene> createState() => _FetchSceneState();
}

class _FetchSceneState extends State<_FetchScene> with TickerProviderStateMixin {
  late final AnimationController _intro =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
  late final AnimationController _loop =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 4200))..repeat();

  @override
  void dispose() {
    _intro.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: 150,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _FetchPainter(
            intro: _intro,
            loop: _loop,
            scanning: widget.scanning,
            cs: cs,
          ),
        ),
      ),
    );
  }
}

/// x position (share of width), start height (share of height), size,
/// delay (share of a loop), and whether it uses the second colour.
const _bubbles = <(double, double, double, double, bool)>[
  (0.18, 0.80, 14, 0.00, false),
  (0.26, 0.40, 8, 0.55, true),
  (0.33, 0.92, 10, 0.30, false),
  (0.44, 0.15, 7, 0.78, true),
  (0.58, 0.95, 12, 0.12, true),
  (0.66, 0.30, 9, 0.66, false),
  (0.74, 0.85, 16, 0.42, false),
  (0.82, 0.50, 8, 0.90, true),
  (0.12, 0.45, 9, 0.22, true),
  (0.88, 0.75, 11, 0.05, false),
  (0.50, 0.98, 6, 0.60, false),
  (0.38, 0.62, 5, 0.85, true),
];

class _FetchPainter extends CustomPainter {
  _FetchPainter({
    required this.intro,
    required this.loop,
    required this.scanning,
    required this.cs,
  }) : super(repaint: Listenable.merge([intro, loop]));

  final Animation<double> intro;
  final Animation<double> loop;
  final bool scanning;
  final ColorScheme cs;

  @override
  void paint(Canvas canvas, Size size) {
    final t = loop.value;
    _paintBubbles(canvas, size, t, front: false);
    final c = Offset(size.width / 2, size.height / 2 + 4);
    // left, right, then the front one so it overlaps both
    _paintDoc(canvas, c, index: 0, dx: -46, angle: -0.26, w: 58, h: 74, t: t);
    _paintDoc(canvas, c, index: 2, dx: 46, angle: 0.18, w: 58, h: 74, t: t);
    _paintDoc(canvas, c, index: 1, dx: 0, angle: 0, w: 66, h: 86, t: t, front: true);
    _paintBubbles(canvas, size, t, front: true);
  }

  void _paintDoc(Canvas canvas, Offset c,
      {required int index,
      required double dx,
      required double angle,
      required double w,
      required double h,
      required double t,
      bool front = false}) {
    // Each document pops in 150 ms after the one before.
    final ms = intro.value * 900 - index * 150;
    final p = (ms / 450).clamp(0.0, 1.0);
    if (p == 0) return;
    final pop = Curves.easeOutBack.transform(p);
    final bob = math.sin((t + index * 0.21) * 2 * math.pi) * 3;

    canvas.save();
    canvas.translate(c.dx + dx * pop, c.dy + bob);
    canvas.rotate(angle * pop);
    canvas.scale(0.4 + 0.6 * pop);

    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: w, height: h),
      const Radius.circular(10),
    );
    canvas.drawRRect(
      rect.shift(const Offset(0, 4)),
      Paint()
        ..color = cs.primary.withValues(alpha: 0.18 * p)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawRRect(
      rect,
      Paint()..color = Color.alphaBlend(cs.primary.withValues(alpha: front ? 0.10 : 0.06), cs.surface),
    );
    canvas.drawRRect(
      rect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = cs.primary.withValues(alpha: 0.55 * p),
    );

    // text lines
    final line = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3
      ..color = cs.onSurface.withValues(alpha: 0.18);
    final left = -w / 2 + 11;
    var y = -h / 2 + 15.0;
    var i = 0;
    while (y < h / 2 - 10) {
      final len = (w - 22) * const [0.55, 0.9, 0.75, 0.85, 0.6][i % 5];
      canvas.drawLine(Offset(left, y), Offset(left + len, y), line);
      if (front && i == 0) {
        // a heading line in the accent colour
        canvas.drawLine(
          Offset(left, y),
          Offset(left + len, y),
          Paint()
            ..strokeCap = StrokeCap.round
            ..strokeWidth = 3.4
            ..color = cs.tertiary.withValues(alpha: 0.7),
        );
      }
      y += 10;
      i++;
    }

    // A highlight band sweeps down the front document while analysing.
    if (front && scanning) {
      final sy = -h / 2 + (h * ((t * 2) % 1));
      canvas.save();
      canvas.clipRRect(rect);
      canvas.drawRect(
        Rect.fromLTWH(-w / 2, sy - 10, w, 20),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              cs.primary.withValues(alpha: 0),
              cs.primary.withValues(alpha: 0.28),
              cs.primary.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromLTWH(-w / 2, sy - 10, w, 20)),
      );
      canvas.restore();
    }
    canvas.restore();
  }

  /// Hollow bubbles: rise with a wobble for 80% of their cycle, then swell,
  /// fade and leave a dashed ring as they pop. Small ones go in front.
  void _paintBubbles(Canvas canvas, Size size, double t, {required bool front}) {
    final appear = intro.value;
    for (final (xf, yf, s, delay, alt) in _bubbles) {
      if ((s < 9) != front) continue;
      final p = (t + delay) % 1.0;
      final color = alt ? cs.tertiary : cs.primary;
      final rise = 26 + s * 2.2;
      final base = Offset(size.width * xf, size.height * (0.12 + 0.8 * yf));

      double scale, opacity, y;
      if (p < 0.8) {
        final q = p / 0.8;
        y = -rise * Curves.easeOut.transform(q);
        scale = 0.5 + 0.55 * q;
        opacity = (q < 0.15 ? q / 0.15 : 1.0) * 0.85;
      } else {
        final q = ((p - 0.8) / 0.08).clamp(0.0, 1.0);
        y = -rise;
        scale = 1.05 + 0.45 * q;
        opacity = 0.85 * (1 - q);
      }
      final x = math.sin(p * 2 * math.pi * 1.5 + delay * 6) * 6;
      final center = base + Offset(x, y);
      final r = s / 2 * scale;
      final a = opacity * appear;
      if (a > 0.01) {
        canvas.drawCircle(
          center,
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = p < 0.8 ? 1.6 : 1.6 * (1 - (p - 0.8) / 0.08).clamp(0.3, 1.0)
            ..color = color.withValues(alpha: a),
        );
      }
      // the dashed "pop" ring
      if (p > 0.78 && p < 0.9) {
        final q = (p - 0.78) / 0.12;
        final ringA = (q < 0.3 ? q / 0.3 : (1 - q) / 0.7) * 0.75 * appear;
        _dashedCircle(canvas, center, r + 3 + 6 * q, color.withValues(alpha: ringA));
      }
    }
  }

  void _dashedCircle(Canvas canvas, Offset c, double r, Color color) {
    const dashes = 10;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..color = color;
    final rect = Rect.fromCircle(center: c, radius: r);
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect, i * 2 * math.pi / dashes, math.pi / dashes, false, paint);
    }
  }

  @override
  bool shouldRepaint(_FetchPainter old) => old.scanning != scanning || old.cs != cs;
}

LinearGradient _sweep(double t, Color base, Color hi) => LinearGradient(
      colors: [base, hi, base],
      stops: const [0.35, 0.5, 0.65],
      begin: Alignment(-2.2 + 4.4 * t, 0),
      end: Alignment(-0.2 + 4.4 * t, 0),
    );

class _ShimmerText extends StatelessWidget {
  const _ShimmerText(this.text, {required this.shimmer});
  final String text;
  final Animation<double> shimmer;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: shimmer,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (r) => _sweep(shimmer.value, cs.onSurface, cs.primary).createShader(r),
        child: child,
      ),
      child: Text(text, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700)),
    );
  }
}

/// The round icon in the header; it slowly spins and glows while working.
class _Orb extends StatefulWidget {
  const _Orb({required this.active});
  final bool active;

  @override
  State<_Orb> createState() => _OrbState();
}

class _OrbState extends State<_Orb> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));

  @override
  void initState() {
    super.initState();
    if (widget.active) _c.repeat();
  }

  @override
  void didUpdateWidget(_Orb old) {
    super.didUpdateWidget(old);
    if (widget.active && !_c.isAnimating) {
      _c.repeat();
    } else if (!widget.active && _c.isAnimating) {
      _c.animateTo(1, duration: const Duration(milliseconds: 300)).then((_) => _c.value = 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final glow = widget.active ? 0.25 + 0.2 * math.sin(_c.value * 2 * math.pi).abs() : 0.0;
        return Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: SweepGradient(
              transform: GradientRotation(_c.value * 2 * math.pi),
              colors: [
                cs.primary.withValues(alpha: 0.18),
                cs.tertiary.withValues(alpha: 0.28),
                cs.primary.withValues(alpha: 0.18),
              ],
            ),
            boxShadow: [BoxShadow(color: cs.primary.withValues(alpha: glow), blurRadius: 14)],
          ),
          child: Icon(Icons.auto_awesome_rounded, color: cs.primary, size: 20),
        );
      },
    );
  }
}

/// Fades and slides its child in once, after [delay].
class _FadeIn extends StatelessWidget {
  const _FadeIn({required this.child, this.delay = Duration.zero});
  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final total = const Duration(milliseconds: 350) + delay;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      builder: (context, v, child) {
        final t = Curves.easeOutCubic.transform(((v - start) / (1 - start)).clamp(0.0, 1.0));
        return Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, 10 * (1 - t)), child: child),
        );
      },
      child: child,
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
