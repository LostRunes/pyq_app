import 'package:flutter_test/flutter_test.dart';
import 'package:focus_fox/features/pyqs/presentation/widgets/pyq_answer_card.dart';

void main() {
  const md = 'Intro **bold** and \$x^2\$ here.\n\n| a | b |\n|---|---|\n| 1 | 2 |\n\n```\ncode line\n```\nEnd.';

  test('never shows half a bold, maths span or table row', () {
    for (var n = 0; n <= md.length; n++) {
      final s = typedMarkdown(md, n).replaceAll(' ▍', '');
      for (final line in s.split('\n')) {
        expect('**'.allMatches(line).length.isEven, isTrue, reason: 'n=$n line=$line');
        if (line.trimLeft().startsWith('|')) {
          expect(md.split('\n'), contains(line), reason: 'partial table row at n=$n');
        }
      }
      expect(RegExp(r'(?<!\$)\$(?!\$)').allMatches(s).length.isEven, isTrue, reason: 'n=$n');
      expect('```'.allMatches(s).length.isEven, isTrue, reason: 'n=$n');
    }
  });

  test('full length returns the text unchanged', () {
    expect(typedMarkdown(md, md.length), md);
  });
}
