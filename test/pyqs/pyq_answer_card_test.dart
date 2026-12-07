import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focus_fox/features/pyqs/data/models/pyq_answer.dart';
import 'package:focus_fox/features/pyqs/presentation/widgets/pyq_answer_card.dart';

const _md = r'''
| Strong entity set | Weak entity set |
|---|---|
| Has its own **primary key** | Only a **discriminator**<br>borrows the owner's key |

1. Compute {A}<sup>+</sup> for EMP(<u>emp\_id</u>, name).
2. T<sub>1</sub> reads X, then $x^2 + 1$.

> **Example:** DEPENDENT is identified by (emp\_id, dep\_name).

```
SELECT * FROM emp;
```
''';

void main() {
  testWidgets('model answer card is collapsed, then renders the answer', (tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    final answer = PyqAnswer.fromJson({
      'question_id': 'q1',
      'answer_md': _md,
      'tips_md': 'Mention the **double diamond**.',
      'rubric': [
        {'point': 'Definition', 'marks': 2},
        {'point': 'Example', 'marks': 3},
      ],
      'marks': 5,
    });
    expect(answer.rubric.length, 2);
    expect(formatMarks(answer.marks!), '5');

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: PyqAnswerCard(answer: answer))),
    ));
    expect(find.text('Model answer'), findsOneWidget);
    expect(find.text('5 marks'), findsOneWidget);
    expect(find.textContaining('Strong entity set'), findsNothing);

    await tester.tap(find.text('Model answer'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Strong entity set', findRichText: true), findsWidgets);
    expect(find.textContaining('emp_id', findRichText: true), findsWidgets);
    expect(find.textContaining('<u>', findRichText: true), findsNothing);
    expect(find.textContaining('<br>', findRichText: true), findsNothing);
    expect(find.text('Exam tip'), findsOneWidget);
    expect(find.text('Marking scheme'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
