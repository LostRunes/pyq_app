-- Compiler Design (cd89a3aa-c6aa-4e36-ba7c-77b1ccf68bf0): answers rewritten from the notes.
-- Could not be applied: question_answers_origin_check does not allow origin = 'notes'.
-- Apply after the check constraint accepts 'notes'.

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.2 Phases of Compiler.pdf p.3; Lecture 1.3 Grouping Phases into passes ... Role of Lexical Analyzer.pdf p.8$a$,
answer_md=$a$**Answer: (d) Lexical Analysis**

The lexical analyzer (scanner) reads the stream of characters of the source program and groups them into meaningful sequences called **lexemes**. For each lexeme it outputs a **token** `<token-name, attribute-value>`, where the token name is the syntactic category (id, number, keyword, operator…). Example: `position = initial + rate * 60` becomes `<id,1> <=> <id,2> <+> <id,3> <*> <60>`.

Semantic analysis checks meaning, data-flow analysis gathers information for optimisation and code optimisation improves the IR, so none of them produce the token stream.$a$,
tips_md=$a$"Stream of words with syntactic categories" is the textbook description of the token stream, so the answer is always the lexical analyzer.$a$
where question_id='434a3b14-bef5-4fe5-a64a-d7003c2dffd5' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.3 Grouping Phases into passes ... Role of Lexical Analyzer.pdf p.8$a$,
answer_md=$a$**Answer: (C) Lexical analyser**

The main task of the lexical analyzer is to read the input characters of the source program, group them into **lexemes** and produce a **token** for each lexeme. The parser only calls `getNextToken()` and receives these tokens; the code generator works on intermediate code and the symbol table only stores information about identifiers.

```
Source  --> Lexical  --token--> Parser
program     Analyzer <--getNextToken()--
                \         /
               Symbol Table
```$a$,
tips_md=$a$Remember the getNextToken() interaction diagram: the scanner produces tokens, the parser consumes them.$a$
where question_id='c9e75194-14eb-4091-9112-f690a71c80ee' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.12-15$a$,
answer_md=$a$**Answer: (a) A B A**

Rule: the analyzer outputs the token matching the **longest possible prefix**. A = 0?(1∣2)*1, B = 0?(0∣2)*2. Input: 12102021.
- From the start: A matches **121** (a 0 may appear only as the first symbol, so A stops before the 0); B's longest match is only "12". → **A (121)**
- Remaining **02021**: B matches **0202** (0, then 2 0, final 2); A cannot match after "0" because the next 2 0 contains a 0. → **B (0202)**
- Remaining **1**: A matches "1". → **A**

Split: 121 ∣ 0202 ∣ 1 → **A B A**.$a$,
tips_md=$a$At each step try every pattern on the remaining input and keep the longest match; write the split in your answer.$a$
where question_id='6441d533-a4da-40ac-b950-e857c87d84f8' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.12-15$a$,
answer_md=$a$**Answer: (c) D D C**

Rule: **longest prefix match**. C = 1?(0∣2)*0, D = 2?(1∣0)*1. Input: 20121120.
- At "20121120": D matches **201** (2, then 0, final 1); it cannot continue because the next 2 is not in (1∣0)*. C matches only **20**. → **D (201)**
- At "21120": D matches **211**; C cannot accept 1 after 2. → **D (211)**
- At "20": C matches **20**. → **C**

Split: 201 ∣ 211 ∣ 20 → **D D C**.$a$,
tips_md=$a$Write the lexeme split under the input; examiners give the mark for the longest-match reasoning.$a$
where question_id='7c311872-c28f-46c3-865f-8ed7cef579eb' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.12-15$a$,
answer_md=$a$**Answer: (d) M N M**

Rule: **longest prefix match**. M = x?(y∣z)*y, N = y?(z∣x)*z. Input: yzyxxzzy.
- At "yzyxxzzy": M matches **yzy**; it cannot cross the x. N matches only **yz**. → **M (yzy)**
- At "xxzzy": N matches **xxzz** (x x z, final z); M cannot use the second x. → **N (xxzz)**
- At "y": M matches **y**. → **M**

Split: yzy ∣ xxzz ∣ y → **M N M**.$a$,
tips_md=$a$Check the optional first symbol carefully: it may appear only once, at the start of the lexeme.$a$
where question_id='9441ee47-9697-4225-8b0b-3e2ce21e24fc' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.12-15$a$,
answer_md=$a$**Longest-match result: Q Q P** (xxyz ∣ xyz ∣ y) — this sequence is **not among the given options**.

Rule (from the notes): the analyzer outputs the token that matches the **longest possible prefix**.
- P = x?(x∣z)*y can match at most **xxy** from the start (y may appear only at the end). Q = x?(y∣x)*z matches **xxyz**, which is longer → **Q**.
- On the remaining xyzy, Q matches **xyz**, P only **xy** → **Q**.
- The remaining **y** matches P → **P**.

*None of the options (a)–(d) gives QQP; the options appear to be misprinted. Write QQP with this working.*$a$,
tips_md=$a$If no option matches your longest-match trace, write your sequence with the split; examiners accept a justified answer.$a$
where question_id='fb066d06-2d78-49fa-9642-6c1ef63a713a' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.5-9$a$,
answer_md=$a$**Answer: (A) 32**

Rules: longest prefix match, a string literal is one token, comments and whitespace are removed by the scanner.

| Line | Tokens | Count |
|---|---|---|
| `main ( ) {` | main ( ) { | 4 |
| `int a = 10 , c = 0 , int b = 5 ;` | int a = 10 , c = 0 , int b = 5 ; | 14 |
| `c = a - b ;` | c = a - b ; | 6 |
| `//Difference` | comment, no token | 0 |
| `printf ( "Difference=%d" , c ) ;` | printf ( string , c ) ; | 7 |
| `}` | } | 1 |
| **Total** | | **32** |

The `, int b` is a **syntax** error, not a lexical one, so the scanner still produces all 32 tokens.

*Assumed the `//Difference` comment ends at the end of its line.*$a$,
tips_md=$a$Count line by line in a table; it avoids missed commas and semicolons.$a$
where question_id='b8fb5524-d101-4fd3-a86d-cf4e77c781e6' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.5$a$,
answer_md=$a$**Answer: (C) 26**

Using longest prefix match (`++` is one token):

| Part | Tokens | Count |
|---|---|---|
| `switch ( inputvalue ) {` | switch ( inputvalue ) { | 5 |
| `case 1 :` | case 1 : | 3 |
| `b = c * d ;` | b = c * d ; | 6 |
| `break ;` | break ; | 2 |
| `default :` | default : | 2 |
| `b = b ++ ;` | b = b ++ ; | 5 |
| `break ;` | break ; | 2 |
| `}` | } | 1 |
| **Total** | | **26** |$a$,
tips_md=$a$Treat ++ as one token (longest match), never as two + signs.$a$
where question_id='f181601a-ee53-4f10-a5a7-62be92956ff3' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.5-9$a$,
answer_md=$a$**Answer: (B) 32**

| Line | Tokens | Count |
|---|---|---|
| `main ( ) {` | main ( ) { | 4 |
| `int a = 10 , c = 0 ;` | int a = 10 , c = 0 ; | 9 |
| `int b = 20 ;` | int b = 20 ; | 5 |
| `c = a + b ;` | c = a + b ; | 6 |
| `printf ( "sum=%d" , c ) ;` | printf ( string , c ) ; | 7 |
| `}` | } | 1 |
| **Total** | | **32** |

The string literal `"sum=%d"` is a single token.$a$,
tips_md=$a$A quoted string counts as one token however many characters it has.$a$
where question_id='fb49c4c2-8fe9-48d4-a10f-8f260d867b4c' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.14-15$a$,
answer_md=$a$**Answer: T3 T3** (GATE CS 2018)

Rewrite the patterns as in the notes:
- T1: (b+c)*a + a(b+c)*a
- T2: (a+c)*b + b(a+c)*b
- T3: (b+a)*c + c(b+a)*c

Input **bbaacabc**, longest prefix match:
- From the start: T1 gives **bba**, T2 gives **bb**, T3 gives **bbaac** — the longest → **T3**.
- Remaining **abc**: T3 matches **abc** ((b+a)* = ab, then c) → **T3**.

Token sequence: **T3 T3** (option D).$a$,
tips_md=$a$Compare the prefix each pattern can match and pick the longest, as in the GATE 2018 example in the notes.$a$
where question_id='18bcaca1-7484-4dbd-94b9-cf24de0d82be' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.10-11$a$,
answer_md=$a$**Answer: 25 tokens and 14 unique lexemes** (2023 Mid Sem example in the notes)

The comment `/* find max of x and y */` is removed.

| Line | Tokens | Count |
|---|---|---|
| `int max ( x , y )` | int max ( x , y ) | 7 |
| `int x , y ;` | int x , y ; | 5 |
| `{` | { | 1 |
| `return ( x > y ? x : y ) ;` | return ( x > y ? x : y ) ; | 11 |
| `}` | } | 1 |
| **Total** | | **25** |

Unique lexemes: int, max, (, x, ",", y, ), ;, {, return, >, ?, :, } = **14**.$a$,
tips_md=$a$When a question asks for lexemes as well, list the distinct ones separately; tokens count every occurrence.$a$
where question_id='6dfdb201-be97-4e0d-a354-76b9b8133bdd' and origin='written';

update question_answers set origin='notes', rubric=null, source_ref=$a$Lecture 1.4 Lexeme, Token and Pattern.pdf p.8-9$a$,
answer_md=$a$**Answer: 33 tokens** (same as the 2023 End Sem example in the notes)

| Line | Tokens | Count |
|---|---|---|
| `main ( )` | main ( ) | 3 |
| `{` | { | 1 |
| `char c = 'B' ;` | char c = 'B' ; | 5 |
| `int a , b ;` | int a , b ; | 5 |
| `a = b = 20 ;` | a = b = 20 ; | 6 |
| `a ++ ;` | a ++ ; | 3 |
| `printf ( "%d %d" , a , b ) ;` | printf ( string , a , b ) ; | 9 |
| `}` | } | 1 |
| **Total** | | **33** |

The character constant `'B'` and the string `"%d %d"` are one token each; `++` is one token by longest prefix match.$a$,
tips_md=$a$Character constants and strings are single tokens; show a per-line table to get full marks.$a$
where question_id='fef4e176-b8f8-4748-b666-cb62bfcbb0c5' and origin='written';
