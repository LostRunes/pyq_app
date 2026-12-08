-- Seed: Discrete Mathematics (MA21002) model answers. Generated; re-running it updates in place.
-- Content project hoihnpzdlivaoywrshmk. Apply after 20261208120000_create_question_answers.sql.
begin;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a639f7543$5d52a772-9afd-475a-9116-98115b04244c$a639f7543$::uuid, $a759f7108$**Contrapositive:** for a conditional $p \rightarrow q$, the contrapositive is $\neg q \rightarrow \neg p$. It is logically equivalent to the original statement.

- $p$: a positive integer is prime.
- $q$: it has no divisor other than 1 and itself.

**Contrapositive ($\neg q \rightarrow \neg p$):**
"If a positive integer has a divisor other than 1 and itself, then it is not prime."$a759f7108$, $a84592275$Negate both parts AND swap them; only negating (without swapping) gives the inverse, which is a common mistake.$a84592275$, null, 2, $ac064d5ad$written$ac064d5ad$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1ced1bd0$41003881-2677-4b1d-b9a8-b81aa65ac816$a1ced1bd0$::uuid, $a84742196$**Rules of inference** are valid argument forms used to derive a conclusion from premises. Any three:

| Rule | Premises | Conclusion | Tautology |
|---|---|---|---|
| Modus ponens | $p$, $p \rightarrow q$ | $q$ | $(p \wedge (p \rightarrow q)) \rightarrow q$ |
| Modus tollens | $\neg q$, $p \rightarrow q$ | $\neg p$ | $(\neg q \wedge (p \rightarrow q)) \rightarrow \neg p$ |
| Hypothetical syllogism | $p \rightarrow q$, $q \rightarrow r$ | $p \rightarrow r$ | $((p \rightarrow q) \wedge (q \rightarrow r)) \rightarrow (p \rightarrow r)$ |

Others: disjunctive syllogism ($p \vee q$, $\neg p$ $\therefore q$), addition, simplification, conjunction, resolution.$a84742196$, $a9c4385f9$Write each rule with its premises, conclusion and the tautology behind it; names alone get partial credit.$a9c4385f9$, null, 2, $a004abbbc$written$a004abbbc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af8c1db97$b86ecb88-37fc-4786-9e36-c3a02482651b$af8c1db97$::uuid, $ab57e4348$**No.** $\forall x\,(p(x) \vee q(x))$ is **not** logically equivalent to $\forall x\, p(x) \vee \forall x\, q(x)$.

Only one direction holds: $\forall x\, p(x) \vee \forall x\, q(x) \Rightarrow \forall x\,(p(x) \vee q(x))$.

**Counterexample.** Domain = all integers, $p(x)$: "$x$ is even", $q(x)$: "$x$ is odd".
- $\forall x\,(p(x) \vee q(x))$ is **true**, because every integer is even or odd.
- $\forall x\, p(x)$ is false (3 is not even) and $\forall x\, q(x)$ is false (2 is not odd), so $\forall x\, p(x) \vee \forall x\, q(x)$ is **false**.

The two statements have different truth values, so they are not equivalent.

> **Note:** $\forall$ distributes over $\wedge$, i.e. $\forall x\,(p(x) \wedge q(x)) \equiv \forall x\, p(x) \wedge \forall x\, q(x)$, but not over $\vee$.$ab57e4348$, $a4f4ae9bd$A single counterexample with a stated domain is enough to disprove an equivalence.$a4f4ae9bd$, null, 2, $a82946dca$written$a82946dca$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aba8b7032$733c2a0b-3a5d-4484-9a2d-4b6365bcc773$aba8b7032$::uuid, $a3ecd016a$$R = \{(x, y) \in \mathbb{Z} \times \mathbb{Z} : x - y \text{ is even}\}$.

- **Reflexive: Yes.** For every integer $x$, $x - x = 0 = 2 \cdot 0$ is even, so $(x, x) \in R$.
- **Symmetric: Yes.** If $(x, y) \in R$ then $x - y = 2k$ for some integer $k$. Then $y - x = 2(-k)$ is even, so $(y, x) \in R$.

> **Note:** $R$ is also transitive ($x - z = (x - y) + (y - z)$ is even), so it is an equivalence relation (congruence mod 2).$a3ecd016a$, $a19e46080$Give the general argument with $x - y = 2k$; a numerical example alone does not prove reflexive or symmetric.$a19e46080$, null, 2, $afdd4ea76$written$afdd4ea76$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a65f9ff9b$adeb53cc-a4d0-48d6-b42f-f3ed1a2fdc71$a65f9ff9b$::uuid, $a065c8aac$$A = \{1, 2, 3\}$, $R = \{(x, y) : x + y \text{ is even}\} = \{(1,1), (1,3), (2,2), (3,1), (3,3)\}$.

$$M_R = \begin{bmatrix} 1 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 1 \end{bmatrix}$$

$M_{R^2} = M_R \odot M_R$ (Boolean product: entry $(i, j)$ is 1 if some $k$ has $m_{ik} = m_{kj} = 1$).

$$M_{R^2} = \begin{bmatrix} 1 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 1 \end{bmatrix}$$

So $R^2 = R$, as expected, because $R$ is an equivalence relation (it is transitive, so $R^2 \subseteq R$, and reflexive, so $R \subseteq R^2$).$a065c8aac$, $a769c1774$Use the Boolean product (OR of ANDs), not ordinary matrix multiplication; entries must be 0 or 1.$a769c1774$, null, 2, $a447bf6fa$written$a447bf6fa$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af20edee2$099086ea-5fdc-4d73-9fce-67b851ebc66a$af20edee2$::uuid, $afda44d50$Let $X = (p \rightarrow r) \vee (q \rightarrow r)$ and $Y = (p \wedge q) \rightarrow r$.

| p | q | r | p→r | q→r | X | p∧q | Y |
|---|---|---|---|---|---|---|---|
| T | T | T | T | T | T | T | T |
| T | T | F | F | F | **F** | T | **F** |
| T | F | T | T | T | T | F | T |
| T | F | F | F | T | T | F | T |
| F | T | T | T | T | T | F | T |
| F | T | F | T | F | T | F | T |
| F | F | T | T | T | T | F | T |
| F | F | F | T | T | T | F | T |

The columns for $X$ and $Y$ are identical in all 8 rows (both are false only when $p = T, q = T, r = F$).

Hence $(p \rightarrow r) \vee (q \rightarrow r) \equiv (p \wedge q) \rightarrow r$.$afda44d50$, $a9fcd8bd7$Show all 8 rows and the intermediate columns, then state clearly that the final columns match.$a9fcd8bd7$, null, 2.5, $ae930d9ff$written$ae930d9ff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afedf97c9$4a6039eb-7487-4db7-8445-eff3e431a4c8$afedf97c9$::uuid, $a9a8aa7bf$Let $G(x)$: "$x$ is a good food" and $C(x)$: "$x$ is cheap" (domain: all foods).

- "Good foods are not cheap": $\forall x\,(G(x) \rightarrow \neg C(x))$
- "Cheap foods are not good": $\forall x\,(C(x) \rightarrow \neg G(x))$

For each $x$, $C(x) \rightarrow \neg G(x)$ is the **contrapositive** of $G(x) \rightarrow \neg C(x)$:
$$G(x) \rightarrow \neg C(x) \equiv \neg\neg C(x) \rightarrow \neg G(x) \equiv C(x) \rightarrow \neg G(x)$$

Both also simplify to $\forall x\,(\neg G(x) \vee \neg C(x)) \equiv \neg \exists x\,(G(x) \wedge C(x))$, i.e. "no food is both good and cheap".

**Yes, the two propositions are logically equivalent.**$a9a8aa7bf$, $a447dbb6d$Translate both into predicate logic first; then use the contrapositive law to justify equivalence.$a447dbb6d$, null, 2.5, $add754102$written$add754102$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43fb7e85$b7531b2e-aa3b-4b38-b76b-41aa36548370$a43fb7e85$::uuid, $a9ef40dc4$**Symbols** (domain: all people): $S(x)$: $x$ is a soldier; $W(x)$: $x$ is strong-willed; $N(x)$: $x$ is sincere; $C(x)$: $x$ is successful in career; $v$ = Veerapan.

Premises: (i) $\forall x\,(S(x) \rightarrow W(x))$, (ii) $\forall x\,((W(x) \wedge N(x)) \rightarrow C(x))$, (iii) $S(v)$, (iv) $N(v)$. Conclusion: $C(v)$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $\forall x\,(S(x) \rightarrow W(x))$ | Premise (i) |
| 2 | $S(v) \rightarrow W(v)$ | Universal instantiation on 1 |
| 3 | $S(v)$ | Premise (iii) |
| 4 | $W(v)$ | Modus ponens on 2, 3 |
| 5 | $N(v)$ | Premise (iv) |
| 6 | $W(v) \wedge N(v)$ | Conjunction on 4, 5 |
| 7 | $\forall x\,((W(x) \wedge N(x)) \rightarrow C(x))$ | Premise (ii) |
| 8 | $(W(v) \wedge N(v)) \rightarrow C(v)$ | Universal instantiation on 7 |
| 9 | $C(v)$ | Modus ponens on 6, 8 |

**Conclusion is valid:** Veerapan will be successful in his career.$a9ef40dc4$, $a76459eb8$Number every step and name the rule (UI, MP, conjunction); examiners deduct for skipped justifications.$a76459eb8$, null, 2.5, $a35cd23a4$written$a35cd23a4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a776c4fa4$7045a958-fea6-4e1a-aeea-d65347b1ce1d$a776c4fa4$::uuid, $aea2ba690$Use $a \rightarrow b \equiv \neg a \vee b$ and simplify:

$$(p \wedge q) \rightarrow (p \rightarrow q)$$
$$\equiv \neg(p \wedge q) \vee (\neg p \vee q) \quad \text{(implication law, twice)}$$
$$\equiv (\neg p \vee \neg q) \vee (\neg p \vee q) \quad \text{(De Morgan's law)}$$
$$\equiv (\neg p \vee \neg p) \vee (\neg q \vee q) \quad \text{(commutative and associative laws)}$$
$$\equiv \neg p \vee T \quad \text{(idempotent law, negation law)}$$
$$\equiv T \quad \text{(domination law)}$$

The expression is equivalent to $T$, so $(p \wedge q) \rightarrow (p \rightarrow q)$ is a **tautology**.$aea2ba690$, $adf473034$Name the law used at every step; a chain of equivalences without reasons loses marks.$adf473034$, null, 2.5, $a00db7114$written$a00db7114$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7a066ee9$9b341ed8-c56b-4bb3-910a-841e44a56665$a7a066ee9$::uuid, $a4c0f1fcb$> **Note:** As printed, the $k$-th term $\frac{k}{k(k+1)} = \frac{1}{k+1}$, and the statement is false: for $n = 2$, LHS $= \frac12 + \frac13 = \frac56$ but RHS $= \frac23$. The intended (standard) result is $\frac{1}{1\cdot 2} + \frac{1}{2\cdot 3} + \dots + \frac{1}{n(n+1)} = \frac{n}{n+1}$, which is proved below.

Let $P(n)$: $\displaystyle\sum_{k=1}^{n} \frac{1}{k(k+1)} = \frac{n}{n+1}$.

**Basis step ($n = 1$):** LHS $= \frac{1}{1 \cdot 2} = \frac12$, RHS $= \frac{1}{2}$. So $P(1)$ is true.

**Inductive hypothesis:** assume $P(k)$ is true for some $k \ge 1$:
$$\frac{1}{1\cdot 2} + \dots + \frac{1}{k(k+1)} = \frac{k}{k+1}$$

**Inductive step:** add the $(k+1)$-th term to both sides:
$$\sum_{i=1}^{k+1} \frac{1}{i(i+1)} = \frac{k}{k+1} + \frac{1}{(k+1)(k+2)} = \frac{k(k+2) + 1}{(k+1)(k+2)} = \frac{(k+1)^2}{(k+1)(k+2)} = \frac{k+1}{k+2}$$

This is $P(k+1)$. By the principle of mathematical induction, $P(n)$ is true for all $n \ge 1$.$a4c0f1fcb$, $adb751dfc$State the basis, the inductive hypothesis and the inductive step separately, and show the algebra that turns the left side into $\frac{k+1}{k+2}$.$adb751dfc$, null, 2.5, $a40f1a388$written$a40f1a388$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1c178477$047aed14-9deb-4992-8941-670db04118c0$a1c178477$::uuid, $aeecccf94$> **Note:** For $a_n = 2^n + 3^n$, $a_0 = 2^0 + 3^0 = 2$ (not 1 as printed) and $a_1 = 5$. With $a_0 = 1$ the recurrence gives $a_2 = 19 \ne 13$, so the proof uses the correct values $a_0 = 2, a_1 = 5$.

**Claim:** the sequence defined by $a_0 = 2$, $a_1 = 5$, $a_n = 5a_{n-1} - 6a_{n-2}$ ($n \ge 2$) satisfies $a_n = 2^n + 3^n$ for all $n \ge 0$. Since the recurrence and two initial values fix every term, the expression is unique.

Let $P(n)$: $a_n = 2^n + 3^n$. Use **strong induction**.

**Basis:** $P(0)$: $2^0 + 3^0 = 2 = a_0$. $P(1)$: $2 + 3 = 5 = a_1$.

**Inductive step:** let $k \ge 1$ and assume $P(j)$ for all $0 \le j \le k$. Then
$$a_{k+1} = 5a_k - 6a_{k-1} = 5(2^k + 3^k) - 6(2^{k-1} + 3^{k-1})$$
$$= 2^{k-1}(10 - 6) + 3^{k-1}(15 - 6) = 2^{k-1} \cdot 4 + 3^{k-1} \cdot 9 = 2^{k+1} + 3^{k+1}$$

So $P(k+1)$ holds. By strong induction, $a_n = 2^n + 3^n$ for all $n \ge 0$.

Check: $a_2 = 5(5) - 6(2) = 13 = 4 + 9$, $a_3 = 5(13) - 6(5) = 35 = 8 + 27$.$aeecccf94$, $a05c4ecd9$Two basis cases are needed because the recurrence uses the two previous terms; check the initial values against the formula first.$a05c4ecd9$, null, 2.5, $a1e0421fb$written$a1e0421fb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ed49fc7$42f15233-6da9-423b-b2e0-e5e1df71654c$a4ed49fc7$::uuid, $a0d543df2$$R = \{(x, y) \in \mathbb{Z} \times \mathbb{Z} : x = y^2\}$, i.e. $(x, y) \in R$ when $x$ is the square of $y$.

**Reflexive? No.** Reflexive needs $x = x^2$ for every integer $x$, but $x = x^2$ only for $x = 0, 1$. E.g. $(2, 2) \notin R$ since $2 \ne 4$.

**Antisymmetric? Yes.** Suppose $(x, y) \in R$ and $(y, x) \in R$. Then $x = y^2 \ge 0$ and $y = x^2 \ge 0$, so $x = x^4$, giving $x(x^3 - 1) = 0$, so $x = 0$ or $x = 1$.
- $x = 0 \Rightarrow y = x^2 = 0 = x$.
- $x = 1 \Rightarrow y = 1 = x$.

In every case $x = y$, so $R$ is antisymmetric.

**Transitive? No.** $(16, 4) \in R$ ($16 = 4^2$) and $(4, 2) \in R$ ($4 = 2^2$), but $(16, 2) \notin R$ since $16 \ne 2^2$.$a0d543df2$, $a273857da$Use a concrete counterexample for 'No' answers and a general argument for 'Yes' answers.$a273857da$, null, 2.5, $af66171d7$written$af66171d7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae96ebe51$45aacf56-7cf7-4fbd-8fc4-6da709517caa$ae96ebe51$::uuid, $ae9337c3e$Let $R$ be reflexive on $A$. Show: $R$ is an equivalence relation $\iff$ [$(a, b) \in R$ and $(a, c) \in R \Rightarrow (b, c) \in R$].

**($\Rightarrow$)** Let $R$ be an equivalence relation and $(a, b), (a, c) \in R$.
1. $(a, b) \in R \Rightarrow (b, a) \in R$ (symmetry).
2. $(b, a) \in R$ and $(a, c) \in R \Rightarrow (b, c) \in R$ (transitivity).

**($\Leftarrow$)** Assume $R$ is reflexive and has the property. We need symmetry and transitivity.

*Symmetric:* let $(a, b) \in R$. By reflexivity $(a, a) \in R$. Apply the property to $(a, b)$ and $(a, a)$: $(b, a) \in R$.

*Transitive:* let $(a, b) \in R$ and $(b, c) \in R$. By symmetry (just shown) $(b, a) \in R$. Apply the property to $(b, a)$ and $(b, c)$: $(a, c) \in R$.

So $R$ is reflexive, symmetric and transitive, i.e. an equivalence relation. $\blacksquare$$ae9337c3e$, $acf603975$Prove both directions; in the reverse direction prove symmetry first, because the transitivity proof uses it.$acf603975$, null, 2.5, $afe0139bb$written$afe0139bb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac05c57e7$07f41e84-23bf-4007-987c-f8a49d96099f$ac05c57e7$::uuid, $a75a067ae$$A = \{a, b, c, d\}$, $R = \{(a,b), (b,a), (b,c), (c,d), (d,a)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730840/focus_fox/pyq_answers/discrete_maths/07f41e84-1.png)
*Digraph of R*

**Warshall's algorithm:** $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$. Rows and columns in order $a, b, c, d$.

```
W0 = M_R      W1 (via a)    W2 (via b)    W3 (via c)    W4 (via d)
0 1 0 0       0 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
1 0 1 0       1 1 1 0       1 1 1 0       1 1 1 1       1 1 1 1
0 0 0 1       0 0 0 1       0 0 0 1       0 0 0 1       1 1 1 1
1 0 0 0       1 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
```

- $k = a$: column $a$ has 1s in rows $b, d$; row $a$ has 1 in column $b$. Add $(b,b), (d,b)$.
- $k = b$: column $b$ has rows $a, b, d$; row $b$ has columns $a, b, c$. Add $(a,a), (a,c), (d,a)$ (already), $(d,c)$.
- $k = c$: column $c$ has rows $a, b, d$; row $c$ has column $d$. Add $(a,d), (b,d), (d,d)$.
- $k = d$: column $d$ has rows $a, b, c, d$; row $d$ has all columns. Add $(c,a), (c,b), (c,c)$.

**Transitive closure** $R^* = A \times A$ (all 16 ordered pairs), because the digraph is strongly connected: $a \to b \to c \to d \to a$ is a cycle through every vertex.$a75a067ae$, $a3087f56d$Show every intermediate matrix W1 to W4 and say which row/column you used; the final matrix alone gets little credit.$a3087f56d$, null, 2.5, $a76fbf13a$written$a76fbf13a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa0fa4ef4$fcf2671d-6bd7-4f0a-a7dd-7db425965329$aa0fa4ef4$::uuid, $a53b6deda$**Partition:** a partition of a non-empty set $A$ is a collection of subsets $A_1, A_2, \dots$ such that
1. each $A_i \ne \emptyset$;
2. $A_i \cap A_j = \emptyset$ for $i \ne j$ (pairwise disjoint);
3. $\bigcup_i A_i = A$.

**Congruence modulo 2:** $a \equiv b \pmod 2 \iff 2 \mid (a - b)$. It is an equivalence relation:
- reflexive: $2 \mid 0 = a - a$;
- symmetric: $2 \mid (a - b) \Rightarrow 2 \mid (b - a)$;
- transitive: $2 \mid (a - b)$, $2 \mid (b - c) \Rightarrow 2 \mid (a - c) = (a - b) + (b - c)$.

**Classes.** By the division algorithm every integer $a = 2q + r$ with $r \in \{0, 1\}$, and $a \equiv r \pmod 2$.
- $[0] = \{\dots, -4, -2, 0, 2, 4, \dots\}$ (even integers)
- $[1] = \{\dots, -3, -1, 1, 3, 5, \dots\}$ (odd integers)

Both are non-empty, $[0] \cap [1] = \emptyset$ (no integer is both even and odd, since $0 \not\equiv 1 \pmod 2$), and $[0] \cup [1] = \mathbb{Z}$. Hence congruence mod 2 splits $\mathbb{Z}$ into exactly **two disjoint equivalence classes**, which form a partition of $\mathbb{Z}$.$a53b6deda$, $a55d81f93$State all three partition conditions and check each for [0] and [1].$a55d81f93$, null, 2.5, $a4519105d$written$a4519105d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8797ef61$6e414e76-8cdd-4fea-bc29-f340c037043c$a8797ef61$::uuid, $a63a41652$**Partially ordered set (poset):** a set $S$ with a relation $R$ that is **reflexive**, **antisymmetric** and **transitive**. It is written $(S, R)$ or $(S, \preceq)$.

**Claim:** $(\mathbb{Z}^+, \mid)$ is a poset, where $a \mid b$ means $b = ak$ for some integer $k$.

1. **Reflexive:** $a = a \cdot 1$, so $a \mid a$ for every positive integer $a$.
2. **Antisymmetric:** if $a \mid b$ and $b \mid a$, then $b = ak$ and $a = bl$ for positive integers $k, l$. So $a = akl$, giving $kl = 1$, hence $k = l = 1$ and $a = b$.
3. **Transitive:** if $a \mid b$ and $b \mid c$, then $b = ak$, $c = bl$, so $c = a(kl)$, hence $a \mid c$.

All three properties hold, so $(\mathbb{Z}^+, \mid)$ is a partially ordered set.

> **Note:** It is not a total order: $2 \nmid 3$ and $3 \nmid 2$, so 2 and 3 are incomparable.$a63a41652$, $a2c4e1496$Antisymmetry needs positivity: on all integers, $2 \mid -2$ and $-2 \mid 2$ but $2 \ne -2$.$a2c4e1496$, null, 2.5, $ab7ada141$written$ab7ada141$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae7281932$3ed86e9f-d708-4b0e-9543-a9e6c26696c7$ae7281932$::uuid, $a46a1e2f3$**Poset:** a set with a relation that is reflexive, antisymmetric and transitive.

Let $S$ be any set and $P(S)$ its power set. Show $(P(S), \subseteq)$ is a poset. Let $A, B, C \in P(S)$.

1. **Reflexive:** every element of $A$ is in $A$, so $A \subseteq A$.
2. **Antisymmetric:** if $A \subseteq B$ and $B \subseteq A$, then $A = B$ (definition of set equality).
3. **Transitive:** if $A \subseteq B$ and $B \subseteq C$, then for every $x \in A$: $x \in B$, so $x \in C$. Hence $A \subseteq C$.

So $(P(S), \subseteq)$ is a poset.

**Hasse diagram for $S = \{a, b, c\}$.**
$P(S) = \{\emptyset, \{a\}, \{b\}, \{c\}, \{a,b\}, \{a,c\}, \{b,c\}, \{a,b,c\}\}$ (8 elements).

Draw an edge from $X$ up to $Y$ only when $Y$ **covers** $X$, i.e. $X \subset Y$ and $|Y| = |X| + 1$. Loops (reflexive) and transitive edges are omitted.

![Hasse diagram of (P({a,b,c}), ⊆)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730854/focus_fox/pyq_answers/discrete_maths/3ed86e9f-1.png)
*Hasse diagram of (P({a,b,c}), ⊆)*

**Features:**
- Least element $\emptyset$, greatest element $\{a, b, c\}$.
- It is a lattice: $A \vee B = A \cup B$, $A \wedge B = A \cap B$. It is also complemented and distributive (a Boolean algebra).$a46a1e2f3$, $a3725f98b$Prove all three poset properties for general sets, and draw only covering edges (12 edges for the cube); including loops or the edge ∅ to {a,b,c} loses marks.$a3725f98b$, $a149c3a71$[{"point": "Reflexive proof", "marks": 1}, {"point": "Antisymmetric proof", "marks": 1}, {"point": "Transitive proof", "marks": 1}, {"point": "Correct Hasse diagram with 8 elements and covering edges only", "marks": 2}]$a149c3a71$::jsonb, 5, $a1a731c9f$written$a1a731c9f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac6f843df$360b1a11-c767-47d4-bea6-58eca0ffa6a7$ac6f843df$::uuid, $a43fa546c$In $(A, \ge)$ with $A = \{1, 2, 3, 4, 5\}$, we have $x \preceq y$ when $x \ge y$. So a "smaller" element in the order is a larger number.

- $\ge$ is reflexive, antisymmetric and transitive, so $(A, \ge)$ is a poset.
- Every pair is comparable, so it is a **total order (chain)**.
- Covering pairs: 4 covers 5, 3 covers 4, 2 covers 3, 1 covers 2.

![Hasse diagram of (A, ≥): a chain](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730849/focus_fox/pyq_answers/discrete_maths/360b1a11-1.png)
*Hasse diagram of (A, ≥): a chain*

Minimal (least) element = 5 (bottom); maximal (greatest) element = 1 (top).$a43fa546c$, $ad3694d57$Under ≥ the order is reversed: 5 is at the bottom and 1 at the top. Drawing 1 at the bottom is the usual mistake.$ad3694d57$, null, 2.5, $a398bb4c6$written$a398bb4c6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a395f5524$b137e698-9508-4eea-a239-5d9c761f1533$a395f5524$::uuid, $a10a2a4d9$**Converse:** for $p \rightarrow q$, the converse is $q \rightarrow p$.

Write the statement as a conditional: "If two integers are odd, then their sum is even."
- $p$: two integers are odd; $q$: their sum is even.

**Converse ($q \rightarrow p$):** "If the sum of two integers is even, then the two integers are odd."

> **Note:** The converse is false (e.g. $2 + 4 = 6$ is even, but 2 and 4 are not odd), while the original is true. A conditional and its converse are not equivalent.$a10a2a4d9$, $abb48ec69$First rewrite the sentence in 'if p then q' form, then swap p and q.$abb48ec69$, null, 2, $af671b2b6$written$af671b2b6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a91c6718f$2b98c27d-74f6-4fc7-81b0-bc16acbcda23$a91c6718f$::uuid, $a6b904489$$p \rightarrow q$ is false only when $p$ is **T** and $q$ is **F**.

So $p = T$ and $(p \rightarrow q) = F$, giving
$$p \wedge (p \rightarrow q) = T \wedge F = F$$

**Truth value: False.**$a6b904489$, $a6f57bdcb$Recall the single row where an implication is false, then substitute.$a6f57bdcb$, null, 2, $a29099cc6$written$a29099cc6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af2386b1b$27afdb46-28ad-4514-8439-8daa82c43d1e$af2386b1b$::uuid, $ae895c16a$$R = \{(a, b) \in \mathbb{N} \times \mathbb{N} : a \mid b\}$.

- **Irreflexive? No.** Irreflexive needs $(a, a) \notin R$ for every $a$. But $a \mid a$ for all $a$ (e.g. $1 \mid 1$), so $R$ is in fact reflexive.
- **Antisymmetric? Yes.** If $a \mid b$ and $b \mid a$, then $b = ak$, $a = bl$ with $k, l \in \mathbb{N}$; so $kl = 1$, $k = l = 1$ and $a = b$.$ae895c16a$, $a43bd04c5$Irreflexive is not the same as 'not reflexive'; it requires no element to be related to itself.$a43bd04c5$, null, 2, $aa95577b6$written$aa95577b6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae6033cd1$c04263a1-8fa3-4c15-bb95-68a703a55e5f$ae6033cd1$::uuid, $a4a405568$For a partition, $(x, y) \in R$ exactly when $x$ and $y$ lie in the **same block**. So $R = \bigcup (B \times B)$ over the blocks $B$.

Blocks: $\{a, b\}$ and $\{c, d\}$.
$$R = \{a,b\} \times \{a,b\} \cup \{c,d\} \times \{c,d\}$$
$$R = \{(a,a), (a,b), (b,a), (b,b), (c,c), (c,d), (d,c), (d,d)\}$$

$R$ is reflexive, symmetric and transitive, and its equivalence classes are $[a] = \{a, b\}$ and $[c] = \{c, d\}$.$a4a405568$, $a500d2c15$Remember the pairs (x, x): each block B contributes all |B|² pairs.$a500d2c15$, null, 2, $a669f99c4$written$a669f99c4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a05b500f3$66ef08e3-3196-4f18-86b9-1447bb474d20$a05b500f3$::uuid, $a42e009fb$A relation is **symmetric** if $(a,b) \in R \Rightarrow (b,a) \in R$, and **antisymmetric** if $(a,b) \in R$ and $(b,a) \in R \Rightarrow a = b$.

**Example:** on $A = \{1, 2, 3\}$, the equality relation
$$R = \{(1,1), (2,2), (3,3)\}$$

- Symmetric: each pair $(a, a)$ reversed is itself.
- Antisymmetric: the only pairs with $(a,b), (b,a) \in R$ have $a = b$.

> **Note:** A relation is both symmetric and antisymmetric exactly when it contains only pairs of the form $(a, a)$ (any subset of the diagonal, including $\emptyset$).$a42e009fb$, $a3e624396$Any subset of the diagonal works; check both definitions explicitly.$a3e624396$, null, 2, $a3d04fb76$written$a3d04fb76$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f370dad$069e9eb2-750f-4142-85e0-878921d60ed8$a1f370dad$::uuid, $a7995d45d$Fibonacci numbers: $f_0 = 0$, $f_1 = 1$, $f_n = f_{n-1} + f_{n-2}$. So $f_3 = 2$, $f_4 = 3$, $f_5 = 5$.

**Key fact:** $\alpha = \frac{1 + \sqrt5}{2}$ is a root of $x^2 - x - 1 = 0$, so $\alpha^2 = \alpha + 1$.

Let $P(n)$: $f_n > \alpha^{n-2}$, for $n \ge 3$.

**Basis:**
- $n = 3$: $f_3 = 2 > \alpha = 1.618\ldots$ ✓
- $n = 4$: $f_4 = 3 > \alpha^2 = \frac{3 + \sqrt5}{2} = 2.618\ldots$ ✓

**Inductive hypothesis (strong):** for some $k \ge 4$, $P(j)$ is true for all $3 \le j \le k$.

**Inductive step:** show $f_{k+1} > \alpha^{k-1}$.
$$\alpha^{k-1} = \alpha^2 \cdot \alpha^{k-3} = (\alpha + 1)\alpha^{k-3} = \alpha^{k-2} + \alpha^{k-3}$$
By the hypothesis with $j = k$ and $j = k - 1$ (both $\ge 3$): $\alpha^{k-2} < f_k$ and $\alpha^{k-3} < f_{k-1}$. Hence
$$\alpha^{k-1} < f_k + f_{k-1} = f_{k+1}$$

So $P(k+1)$ is true. By strong induction, $f_n > \alpha^{n-2}$ for all $n \ge 3$. $\blacksquare$$a7995d45d$, $a48e2edd9$Two basis cases are needed because the step uses $P(k)$ and $P(k-1)$; state $\alpha^2 = \alpha + 1$ explicitly.$a48e2edd9$, null, 2.5, $ad53b0319$written$ad53b0319$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a66783a4c$cb9fbc86-afa9-4083-88a2-6e3423e5777d$a66783a4c$::uuid, $a17690223$Let $A = (p \vee q) \wedge (\neg p \vee r)$ and $S = A \rightarrow (q \vee r)$.

| p | q | r | p∨q | ¬p∨r | A | q∨r | S |
|---|---|---|---|---|---|---|---|
| T | T | T | T | T | T | T | T |
| T | T | F | T | F | F | T | T |
| T | F | T | T | T | T | T | T |
| T | F | F | T | F | F | F | T |
| F | T | T | T | T | T | T | T |
| F | T | F | T | T | T | T | T |
| F | F | T | F | T | F | T | T |
| F | F | F | F | T | F | F | T |

The last column is **T in every row**, so the statement **is a tautology**.

> **Note:** This is the **resolution** rule of inference: from $p \vee q$ and $\neg p \vee r$ we may conclude $q \vee r$.$a17690223$, $a9b04c6ed$Show all 8 rows; mention that the result is the resolution rule for an extra touch.$a9b04c6ed$, null, 2.5, $ab3325aeb$written$ab3325aeb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a7fc60a$50a30c26-fe39-4d85-aa34-1650105ffb3c$a9a7fc60a$::uuid, $a15cfd03a$Let $P(n)$: $1 + r + r^2 + \dots + r^n = \dfrac{1 - r^{n+1}}{1 - r}$, where $r \ne 1$, for $n \ge 0$.

**Basis ($n = 0$):** LHS $= 1$; RHS $= \frac{1 - r}{1 - r} = 1$. True. (For $n = 1$: $1 + r = \frac{(1 - r)(1 + r)}{1 - r} = \frac{1 - r^2}{1 - r}$, also true.)

**Inductive hypothesis:** assume $P(k)$: $1 + r + \dots + r^k = \dfrac{1 - r^{k+1}}{1 - r}$.

**Inductive step:** add $r^{k+1}$ to both sides:
$$1 + r + \dots + r^k + r^{k+1} = \frac{1 - r^{k+1}}{1 - r} + r^{k+1} = \frac{1 - r^{k+1} + r^{k+1} - r^{k+2}}{1 - r} = \frac{1 - r^{k+2}}{1 - r}$$

This is $P(k+1)$. By mathematical induction, $P(n)$ holds for all $n \ge 0$. $\blacksquare$$a15cfd03a$, $a1493a6e5$Write the common denominator step explicitly; that is where the marks for the inductive step are.$a1493a6e5$, null, 2.5, $a46252244$written$a46252244$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61eddcf0$ecde7c34-90d0-4295-bfb8-73c273dcd512$a61eddcf0$::uuid, $ae8cf7d80$**Method 1: laws of logic.** Use $a \rightarrow b \equiv \neg a \vee b$.

$$(p \rightarrow q) \rightarrow (\neg q \rightarrow \neg p)$$
$$\equiv \neg(\neg p \vee q) \vee (\neg\neg q \vee \neg p) \quad \text{(implication law)}$$
$$\equiv \neg(\neg p \vee q) \vee (q \vee \neg p) \quad \text{(double negation)}$$
$$\equiv \neg(\neg p \vee q) \vee (\neg p \vee q) \quad \text{(commutative law)}$$
$$\equiv T \quad \text{(negation law: } \neg x \vee x \equiv T\text{)}$$

**Method 2: truth table.**

| p | q | p→q | ¬q | ¬p | ¬q→¬p | (p→q)→(¬q→¬p) |
|---|---|---|---|---|---|---|
| T | T | T | F | F | T | T |
| T | F | F | T | F | F | T |
| F | T | T | F | T | T | T |
| F | F | T | T | T | T | T |

The final column is all T, so the statement is a **tautology**. It says that an implication implies its **contrapositive** (in fact they are equivalent).$ae8cf7d80$, $afc7d0cfe$Either method earns full marks if every step is justified; the truth table is the safest under time pressure.$afc7d0cfe$, $a844df0d8$[{"point": "Correct use of implication/contrapositive laws or truth table set-up", "marks": 2}, {"point": "Correct simplification or all rows correct", "marks": 2}, {"point": "Conclusion that it is a tautology", "marks": 1}]$a844df0d8$::jsonb, 5, $ae7dfa673$written$ae7dfa673$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d08855c$1d81b5aa-b30b-4837-85f3-51637d32f0f9$a5d08855c$::uuid, $ac940cdec$Let the domain be all students in this class. $B(x)$: "$x$ has read this book", $P(x)$: "$x$ passed the first exam".

Premises: (1) $\exists x\, \neg B(x)$, (2) $\forall x\, P(x)$. Conclusion: $\exists x\, \neg B(x)$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $\exists x\, \neg B(x)$ | Premise 1 |
| 2 | $\neg B(a)$ for some student $a$ | Existential instantiation on 1 |
| 3 | $\exists x\, \neg B(x)$ | Existential generalisation on 2 |

**The argument is valid** (the conclusion follows from premise 1 alone; premise 2 is not needed).

> **Note:** The standard textbook version (Rosen) has the conclusion "Someone who passed the first exam has not read the book", $\exists x\,(P(x) \wedge \neg B(x))$. It is also valid: from step 2, universal instantiation on premise 2 gives $P(a)$; conjunction gives $P(a) \wedge \neg B(a)$; existential generalisation gives $\exists x\,(P(x) \wedge \neg B(x))$.$ac940cdec$, $a9d3152c1$Name each rule (EI, UI, conjunction, EG). Instantiate the existential premise first, so the same constant a can be used in the universal one.$a9d3152c1$, null, 2.5, $a957e7e24$written$a957e7e24$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a016f524f$ae956ae3-8f92-4d18-8890-b91d7c7bc340$a016f524f$::uuid, $ae8c9e291$Domain: all people. $B(x)$: $x$ is a baby; $L(x)$: $x$ is logical; $D(x)$: $x$ is despised; $M(x)$: $x$ can manage a crocodile.

Premises: (i) $\forall x\,(B(x) \rightarrow \neg L(x))$; (ii) $\forall x\,(M(x) \rightarrow \neg D(x))$; (iii) $\forall x\,(\neg L(x) \rightarrow D(x))$.
Conclusion: $\forall x\,(B(x) \rightarrow \neg M(x))$.

Let $c$ be an arbitrary person.

| Step | Statement | Reason |
|---|---|---|
| 1 | $B(c) \rightarrow \neg L(c)$ | UI on (i) |
| 2 | $\neg L(c) \rightarrow D(c)$ | UI on (iii) |
| 3 | $B(c) \rightarrow D(c)$ | Hypothetical syllogism on 1, 2 |
| 4 | $M(c) \rightarrow \neg D(c)$ | UI on (ii) |
| 5 | $D(c) \rightarrow \neg M(c)$ | Contrapositive of 4 |
| 6 | $B(c) \rightarrow \neg M(c)$ | Hypothetical syllogism on 3, 5 |
| 7 | $\forall x\,(B(x) \rightarrow \neg M(x))$ | Universal generalisation ($c$ arbitrary) |

**The conclusion is valid:** babies cannot manage crocodiles.$ae8c9e291$, $a720a32ed$Translate 'Nobody is despised who can manage a crocodile' correctly as M(x) → ¬D(x), then chain with hypothetical syllogism.$a720a32ed$, null, 2.5, $a77359c9c$written$a77359c9c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6192264a$d620d211-ced1-482f-9383-156728828f0f$a6192264a$::uuid, $a06729c4f$**Closure of a relation:** let $\mathbf{P}$ be a property (reflexive, symmetric, transitive). The $\mathbf{P}$-closure of $R$ on $A$ is the **smallest** relation $S \supseteq R$ that has property $\mathbf{P}$ (it is a subset of every relation with $\mathbf{P}$ that contains $R$).

- Reflexive closure: $R \cup \Delta$, where $\Delta = \{(a, a) : a \in A\}$.
- Symmetric closure: $R \cup R^{-1}$.
- Transitive closure: $R^* = R \cup R^2 \cup R^3 \cup \dots$ (connectivity relation).

**Symmetric closure of $R = \{(a, b) \in \mathbb{N} \times \mathbb{N} : a > b\}$:**
$R^{-1} = \{(a, b) : b > a\} = \{(a, b) : a < b\}$.
$$R \cup R^{-1} = \{(a, b) \in \mathbb{N} \times \mathbb{N} : a > b \text{ or } a < b\} = \{(a, b) \in \mathbb{N} \times \mathbb{N} : a \ne b\}$$$a06729c4f$, $ac3aa29aa$Define closure as the SMALLEST relation containing R with the property, and give the formula R ∪ R⁻¹.$ac3aa29aa$, null, 2.5, $a98410b4e$written$a98410b4e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af7c931a7$6c6a2679-0895-4864-8232-4af32e086f3a$af7c931a7$::uuid, $a4a1cd559$$S = \{(a, b) \in \mathbb{Z} \times \mathbb{Z} : a = b \text{ or } a = -b\}$, i.e. $a\,S\,b \iff |a| = |b|$.

1. **Reflexive:** $a = a$, so $(a, a) \in S$ for all $a$.
2. **Symmetric:** if $a = b$ then $b = a$; if $a = -b$ then $b = -a$. So $(a, b) \in S \Rightarrow (b, a) \in S$.
3. **Transitive:** if $|a| = |b|$ and $|b| = |c|$ then $|a| = |c|$, so $a = c$ or $a = -c$, i.e. $(a, c) \in S$.

So $S$ is an **equivalence relation**.

**Equivalence classes:** $[a] = \{b : |b| = |a|\} = \{a, -a\}$.
- $[0] = \{0\}$: **1 element**.
- For $a \ne 0$: $[a] = \{a, -a\}$: **2 elements** (e.g. $[3] = \{3, -3\}$).$a4a1cd559$, $a263d45fb$Do not forget the special class [0] = {0} with only one element.$a263d45fb$, null, 2.5, $ac1199b25$written$ac1199b25$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af3bc1e7c$073f4c78-a292-4c1c-b9ba-6c768fcd8b61$af3bc1e7c$::uuid, $aa0f82d06$$A = \{1, 2, 3, 4\}$, $R = \{(1,2), (2,1), (2,3), (3,4), (4,1)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730839/focus_fox/pyq_answers/discrete_maths/073f4c78-1.png)
*Digraph of R*

**Warshall:** $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$.

```
W0 = M_R      W1 (k=1)      W2 (k=2)      W3 (k=3)      W4 (k=4)
0 1 0 0       0 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
1 0 1 0       1 1 1 0       1 1 1 0       1 1 1 1       1 1 1 1
0 0 0 1       0 0 0 1       0 0 0 1       0 0 0 1       1 1 1 1
1 0 0 0       1 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
```

- $k = 1$: rows with 1 in column 1: $\{2, 4\}$; columns with 1 in row 1: $\{2\}$. Add $(2,2), (4,2)$.
- $k = 2$: rows $\{1, 2, 4\}$ × columns $\{1, 2, 3\}$. Add $(1,1), (1,3), (4,3)$.
- $k = 3$: rows $\{1, 2, 4\}$ × column $\{4\}$. Add $(1,4), (2,4), (4,4)$.
- $k = 4$: rows $\{1, 2, 3, 4\}$ × columns $\{1, 2, 3, 4\}$. Add $(3,1), (3,2), (3,3)$.

**Transitive closure** $= A \times A$ (all 16 pairs), since $1 \to 2 \to 3 \to 4 \to 1$ is a cycle through every vertex.$aa0f82d06$, $a15c952ad$Show W1 to W4, not just the final matrix, and name the pivot k at each step.$a15c952ad$, null, 2.5, $a1b989d5e$written$a1b989d5e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeae04236$40c8bb08-99d9-4251-934a-0fd34c288482$aeae04236$::uuid, $acba9ad29$$A = \{1, 2, 3, 4, 9, 16\}$, $R = \{(a, b) : a = b^2\} = \{(1,1), (4,2), (9,3), (16,4)\}$.
Rows and columns in order $1, 2, 3, 4, 9, 16$.

| $M_R$ | 1 | 2 | 3 | 4 | 9 | 16 |
|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 0 | 1 | 0 | 0 | 0 | 0 |
| 9 | 0 | 0 | 1 | 0 | 0 | 0 |
| 16 | 0 | 0 | 0 | 1 | 0 | 0 |

$M_{R^{-1}} = (M_R)^T$, with $R^{-1} = \{(1,1), (2,4), (3,9), (4,16)\}$:

| $M_{R^{-1}}$ | 1 | 2 | 3 | 4 | 9 | 16 |
|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 1 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 | 1 | 0 |
| 4 | 0 | 0 | 0 | 0 | 0 | 1 |
| 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| 16 | 0 | 0 | 0 | 0 | 0 | 0 |

$M_{R^c}$: swap 0 and 1 in $M_R$ ($R^c = A \times A - R$, 32 pairs):

| $M_{R^c}$ | 1 | 2 | 3 | 4 | 9 | 16 |
|---|---|---|---|---|---|---|
| 1 | 0 | 1 | 1 | 1 | 1 | 1 |
| 2 | 1 | 1 | 1 | 1 | 1 | 1 |
| 3 | 1 | 1 | 1 | 1 | 1 | 1 |
| 4 | 1 | 0 | 1 | 1 | 1 | 1 |
| 9 | 1 | 1 | 0 | 1 | 1 | 1 |
| 16 | 1 | 1 | 1 | 0 | 1 | 1 |

$M_{R^2} = M_R \odot M_R$. $(a, c) \in R^2$ when $a = b^2$ and $b = c^2$: $(1,1)$ via $b = 1$, and $(16, 2)$ via $b = 4$. So $R^2 = \{(1,1), (16,2)\}$:

| $M_{R^2}$ | 1 | 2 | 3 | 4 | 9 | 16 |
|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| 16 | 0 | 1 | 0 | 0 | 0 | 0 |$acba9ad29$, $a0f18a371$List R as ordered pairs first; then the inverse is the transpose, the complement flips bits and R² uses the Boolean product.$a0f18a371$, null, 2.5, $abeb013c1$written$abeb013c1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae3f4bfea$59754a07-b14c-41f5-bcff-79ee358829e7$ae3f4bfea$::uuid, $a17306bde$On $P(A)$: $X\,R\,Y \iff Y \subseteq X$ (i.e. $X \supseteq Y$). Let $X, Y, Z \in P(A)$.

1. **Reflexive: Yes.** $X \subseteq X$, so $X\,R\,X$.
2. **Symmetric: No.** $\emptyset \subseteq A$ gives $A\,R\,\emptyset$, but $A \not\subseteq \emptyset$ (as $A \ne \emptyset$), so $\emptyset\,R\,A$ fails.
3. **Antisymmetric: Yes.** $X\,R\,Y$ and $Y\,R\,X$ mean $Y \subseteq X$ and $X \subseteq Y$, so $X = Y$.
4. **Transitive: Yes.** $X\,R\,Y$, $Y\,R\,Z$ give $Z \subseteq Y \subseteq X$, so $Z \subseteq X$, i.e. $X\,R\,Z$.

Hence $R$ (the superset relation $\supseteq$) is a **partial order** on $P(A)$, but not an equivalence relation. It is not a total order when $|A| \ge 2$: for $a \ne b$ in $A$, $\{a\}$ and $\{b\}$ are incomparable.$a17306bde$, $a0426c82d$Check all four standard properties and conclude what kind of relation it is (partial order).$a0426c82d$, null, 2.5, $a30cc9c2f$written$a30cc9c2f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2cc3e4ae$8b673c51-9368-4644-9b7e-fa6bd49cb6df$a2cc3e4ae$::uuid, $aca7c56cd$**No, not in general.** The union $R_1 \cup R_2$ of two equivalence relations is always **reflexive** and **symmetric**, but it may fail to be **transitive**.

- Reflexive: $(a, a) \in R_1 \subseteq R_1 \cup R_2$.
- Symmetric: if $(a, b) \in R_1 \cup R_2$, it lies in $R_1$ or $R_2$, each symmetric, so $(b, a) \in R_1 \cup R_2$.

**Counterexample (transitivity fails):** $A = \{1, 2, 3\}$.
- $R_1 = \{(1,1), (2,2), (3,3), (1,2), (2,1)\}$ (partition $\{\{1,2\}, \{3\}\}$)
- $R_2 = \{(1,1), (2,2), (3,3), (2,3), (3,2)\}$ (partition $\{\{1\}, \{2,3\}\}$)

$R_1 \cup R_2 = \{(1,1), (2,2), (3,3), (1,2), (2,1), (2,3), (3,2)\}$.
$(1, 2) \in R_1 \cup R_2$ and $(2, 3) \in R_1 \cup R_2$, but $(1, 3) \notin R_1 \cup R_2$. So $R_1 \cup R_2$ is **not transitive** and not an equivalence relation.

> **Note:** The intersection of two equivalence relations is always an equivalence relation.$aca7c56cd$, $adde0ff02$Prove what does hold (reflexive, symmetric) and give an explicit counterexample for transitivity.$adde0ff02$, null, 2.5, $a5cd06189$written$a5cd06189$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8666192a$5864b547-af6b-4e8b-acab-7c91367e31ea$a8666192a$::uuid, $a6e8e71b6$**(i)** Domain: all integers. $P(x)$: $x > 0$, $N(x)$: $x < 0$.
$$\forall x\,(P(x) \vee N(x)) \quad \text{i.e. } \forall x\,(x > 0 \vee x < 0)$$
(As a statement about integers it is false, because of $x = 0$; but this is its translation.)

**(ii)** Domain: all people. $S(x)$: $x$ is a student, $C(x)$: $x$ is successful.
$$\exists x\,(S(x) \wedge \neg C(x))$$
If the domain is only students: $\exists x\, \neg C(x)$.$a6e8e71b6$, $a69bafd67$Use ∧ (not →) with ∃: ∃x(S(x) → ¬C(x)) is a common wrong translation.$a69bafd67$, null, 2, $ab589898f$written$ab589898f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad80c4bb1$ba8e9d6c-4ead-46c0-b8d3-8ad0592cd67c$ad80c4bb1$::uuid, $a84f4a800$Let $r$: "it is raining", $s$: "the sun will come out".

Premises: $\neg r \rightarrow s$, and $\neg s$.

By **modus tollens** ($p \rightarrow q$, $\neg q$ $\therefore \neg p$): $\neg(\neg r)$, i.e. $r$.

**Valid conclusion:** "It is raining."$a84f4a800$, $a88107e6a$Name the rule (modus tollens) and remove the double negation.$a88107e6a$, null, 2, $af4203e6e$written$af4203e6e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61c02cd2$4208a845-d850-47b3-82cd-7be9ccfd88f2$a61c02cd2$::uuid, $a20469005$For $|A| = n$, $A \times A$ has $n^2$ ordered pairs.

**(i) Reflexive relations:** all $n$ diagonal pairs $(a, a)$ must be present; each of the other $n^2 - n$ pairs is free.
$$2^{n^2 - n} = 2^{100 - 10} = 2^{90}$$

**(ii) Symmetric relations:** choose freely each diagonal pair ($n$ choices) and each unordered pair $\{(a,b), (b,a)\}$ with $a \ne b$ ($\frac{n^2 - n}{2}$ choices).
$$2^{n + \frac{n^2 - n}{2}} = 2^{\frac{n(n+1)}{2}} = 2^{55}$$$a20469005$, $ab381e4b1$Quote the general formulas 2^(n²−n) and 2^(n(n+1)/2), then substitute n = 10.$ab381e4b1$, null, 2, $a4b955bb0$written$a4b955bb0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8bf2e541$68e84340-f2f7-4432-bd98-74ac6871e9fa$a8bf2e541$::uuid, $a3dd98d4d$$x\,R\,y \iff x \equiv y \pmod 4$, i.e. $4 \mid (x - y)$, on positive integers.

$$[2] = \{x \in \mathbb{Z}^+ : x \equiv 2 \pmod 4\} = \{2, 6, 10, 14, \dots\} = \{4k + 2 : k \ge 0\}$$$a3dd98d4d$, $aef691064$Since the set is positive integers, the class starts at 2; do not list negative values.$aef691064$, null, 2, $aca3542e0$written$aca3542e0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab0284a33$d5de592a-42ed-49cd-a7c5-596baace1d16$ab0284a33$::uuid, $a85106ee9$Two elements are related exactly when they lie in the **same block**: $R = \bigcup B \times B$.

$$R = \{(a,a), (a,b), (b,a), (b,b), (c,c), (d,d), (d,e), (e,d), (e,e)\}$$

Number of pairs $= 2^2 + 1^2 + 2^2 = 9$.$a85106ee9$, $a31f7bfc5$Include the diagonal pairs (x, x); each block of size k gives k² pairs.$a31f7bfc5$, null, 1, $aa0bdec28$written$aa0bdec28$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a380a77d8$f685f19a-b7c4-4d41-a023-15edc3e3bfb0$a380a77d8$::uuid, $a97e898b7$**(i)** $A(z) = \dfrac{1}{z^2 - 3z + 2} = \dfrac{1}{(1 - z)(2 - z)} = \dfrac{1}{1 - z} - \dfrac{1}{2 - z}$ (partial fractions).

$\dfrac{1}{1 - z} = \sum z^r$ and $\dfrac{1}{2 - z} = \dfrac12 \cdot \dfrac{1}{1 - z/2} = \sum \dfrac{1}{2^{r+1}} z^r$.
$$a_r = 1 - \frac{1}{2^{r+1}}, \quad r \ge 0 \quad (\tfrac12, \tfrac34, \tfrac78, \dots)$$

**(ii)** $A(z) = \dfrac{1}{z^2 - 6z + 9} = \dfrac{1}{(3 - z)^2} = \dfrac19 \cdot \dfrac{1}{(1 - z/3)^2}$.

Using $\dfrac{1}{(1 - x)^2} = \sum (r + 1) x^r$:
$$a_r = \frac19 (r + 1) \frac{1}{3^r} = \frac{r + 1}{3^{r+2}}, \quad r \ge 0 \quad (\tfrac19, \tfrac{2}{27}, \tfrac{1}{27}, \dots)$$$a97e898b7$, $a9fd852e6$Rewrite each factor in the form 1/(1 − cz) before expanding; check a_0 by putting z = 0.$a9fd852e6$, null, 2, $a6e5f284f$written$a6e5f284f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeffb39a8$beb8be3e-8264-4962-b1f1-aae4700d27fd$aeffb39a8$::uuid, $aa1d1fff6$**No.** By the **handshaking theorem**, $\sum \deg(v) = 2|E|$, so the sum of degrees must be **even**.

Here $4 + 4 + 4 + 3 + 2 = 17$, which is **odd**. Hence no graph (simple or not) has this degree sequence.

> **Note:** Equivalently, a graph has an even number of odd-degree vertices; this sequence has exactly one (the 3).$aa1d1fff6$, $aa7543a00$Quote the handshaking theorem and compute the degree sum.$aa7543a00$, null, 2, $a3d412c59$written$a3d412c59$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a615701bc$dee57efd-17a9-4ad7-80a5-71edb830d7be$a615701bc$::uuid, $a78b0b554$$(\{a, b\}, \#)$ is a semigroup, so $\#$ is closed and **associative**, and $a \# a = b$.

**(i)** $a \# b = a \# (a \# a) = (a \# a) \# a = b \# a$ (associativity).

**(ii)** By closure, $a \# b \in \{a, b\}$.
- If $a \# b = a$: $b \# b = (a \# a) \# b = a \# (a \# b) = a \# a = b$.
- If $a \# b = b$: $b \# b = (a \# a) \# b = a \# (a \# b) = a \# b = b$.

In both cases $b \# b = b$. $\blacksquare$$a78b0b554$, $a59ef5e7c$Substitute b = a # a and use associativity; for (ii) split into the two possible values of a # b.$a59ef5e7c$, null, 2, $afb93b3dc$written$afb93b3dc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a59ab3327$2ee568b0-3e44-4159-ae67-abe13385cb31$a59ab3327$::uuid, $ab252c765$An element $a$ is **idempotent** if $a * a = a$. Let $(G, *)$ be a group with identity $e$.

Suppose $a * a = a$. Multiply both sides on the left by $a^{-1}$ (exists in a group):
$$a^{-1} * (a * a) = a^{-1} * a$$
$$(a^{-1} * a) * a = e \quad \text{(associativity)}$$
$$e * a = e \Rightarrow a = e$$

So the only idempotent element of a group is the identity (and $e * e = e$, so $e$ is idempotent). $\blacksquare$$ab252c765$, $a0d6f49bb$Justify each step with the group axiom used (inverse, associativity, identity).$a0d6f49bb$, null, 2, $a2c952686$written$a2c952686$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a63b607$12026357-809d-4b69-a6e2-91bacab09984$a0a63b607$::uuid, $a2fb5f554$**Regular graph:** a graph in which every vertex has the same degree. If each vertex has degree $k$, it is called $k$-**regular**.

A complete graph $K_n$ is $(n - 1)$-regular. Degree 8 $\Rightarrow n - 1 = 8 \Rightarrow n = 9$.

By the handshaking theorem, $2|E| = \sum \deg(v) = 9 \times 8 = 72$, so
$$|E| = 36 = \binom{9}{2}$$$a2fb5f554$, $acd007155$Find n first from deg = n − 1, then use 2|E| = n·k.$acd007155$, null, 2, $a5ce8fb87$written$a5ce8fb87$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae0f63567$5d2f0d96-2e14-4c3c-b277-11ffaee6515f$ae0f63567$::uuid, $a984a0c99$Let $P(n)$: $133 \mid 11^{n+2} + 12^{2n+1}$, for $n \ge 0$. Let $f(n) = 11^{n+2} + 12^{2n+1}$.

**Basis ($n = 0$):** $f(0) = 11^2 + 12^1 = 121 + 12 = 133 = 133 \times 1$. True.

**Inductive hypothesis:** assume $133 \mid f(k)$, i.e. $11^{k+2} + 12^{2k+1} = 133m$ for some integer $m$.

**Inductive step:**
$$f(k+1) = 11^{k+3} + 12^{2k+3} = 11 \cdot 11^{k+2} + 144 \cdot 12^{2k+1}$$
$$= 11 \cdot 11^{k+2} + (11 + 133) \cdot 12^{2k+1}$$
$$= 11\,(11^{k+2} + 12^{2k+1}) + 133 \cdot 12^{2k+1}$$
$$= 11 \cdot 133m + 133 \cdot 12^{2k+1} = 133\,(11m + 12^{2k+1})$$

Since $11m + 12^{2k+1}$ is an integer, $133 \mid f(k+1)$.

By mathematical induction, $11^{n+2} + 12^{2n+1}$ is divisible by 133 for all $n \ge 0$. $\blacksquare$

Check: $f(1) = 1331 + 1728 = 3059 = 133 \times 23$.$a984a0c99$, $a5e5868c2$The key trick is writing 144 = 11 + 133 so that f(k) appears; state it clearly.$a5e5868c2$, $abd0ed34b$[{"point": "Basis step n = 0", "marks": 1}, {"point": "Inductive hypothesis stated", "marks": 1}, {"point": "Splitting 144 = 11 + 133 to bring in f(k)", "marks": 2}, {"point": "Conclusion", "marks": 1}]$abd0ed34b$::jsonb, 5, $aa5e746bc$written$aa5e746bc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a579055a5$4888d81e-da2a-4d5e-bab1-192b4c89c498$a579055a5$::uuid, $ac816ca2a$Let $A = (p \rightarrow q) \wedge (q \rightarrow r)$ and $S = A \rightarrow (p \rightarrow r)$.

| p | q | r | p→q | q→r | A | p→r | S |
|---|---|---|---|---|---|---|---|
| T | T | T | T | T | T | T | T |
| T | T | F | T | F | F | F | T |
| T | F | T | F | T | F | T | T |
| T | F | F | F | T | F | F | T |
| F | T | T | T | T | T | T | T |
| F | T | F | T | F | F | T | T |
| F | F | T | T | T | T | T | T |
| F | F | F | T | T | T | T | T |

The last column is all **T**, so $[(p \rightarrow q) \wedge (q \rightarrow r)] \rightarrow (p \rightarrow r)$ **is a tautology**.

> **Note:** This tautology is the basis of the rule of inference **hypothetical syllogism** (transitivity of implication). Whenever $A$ is true, $p \rightarrow r$ is also true (rows 1, 5, 7, 8).$ac816ca2a$, $a978d438e$Fill every intermediate column; examiners check each row of the final column.$a978d438e$, $ab5e4f745$[{"point": "Correct intermediate columns", "marks": 2}, {"point": "Correct final column (all 8 rows)", "marks": 2}, {"point": "Conclusion: tautology", "marks": 1}]$ab5e4f745$::jsonb, 5, $a5fc5bafe$written$a5fc5bafe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abaaaef2c$5087d373-bec1-4f4f-b4a2-3287ac0de223$abaaaef2c$::uuid, $a8408d51b$A **permutation** of $\{1, 2, 3, 4\}$ is a bijection from the set to itself; there are $4! = 24$. A permutation is **even** if it is a product of an even number of transpositions and **odd** otherwise. A $k$-cycle is a product of $k - 1$ transpositions, e.g. $(1\,2\,3) = (1\,3)(1\,2)$.

| Cycle type | Permutations | Transpositions | Parity | Count |
|---|---|---|---|---|
| identity | $e$ | 0 | even | 1 |
| 2-cycle | $(12), (13), (14), (23), (24), (34)$ | 1 | odd | 6 |
| 3-cycle | $(123), (132), (124), (142), (134), (143), (234), (243)$ | 2 | even | 8 |
| two 2-cycles | $(12)(34), (13)(24), (14)(23)$ | 2 | even | 3 |
| 4-cycle | $(1234), (1243), (1324), (1342), (1423), (1432)$ | 3 | odd | 6 |

**Even permutations (12):** $e$, the eight 3-cycles, and $(12)(34), (13)(24), (14)(23)$. They form the alternating group $A_4$.

**Odd permutations (12):** the six transpositions and the six 4-cycles.

> **Example:** in two-row form, $(1\,2\,3\,4) = \begin{pmatrix} 1 & 2 & 3 & 4 \\ 2 & 3 & 4 & 1 \end{pmatrix} = (1\,4)(1\,3)(1\,2)$: 3 transpositions, so it is odd.$a8408d51b$, $a1cc595db$Group the 24 permutations by cycle type and use parity = (k − 1) per k-cycle; check that the counts add up to 24 and split 12/12.$a1cc595db$, $a4d683d5d$[{"point": "All 24 permutations listed", "marks": 2}, {"point": "Rule for parity via transpositions", "marks": 1}, {"point": "Correct even/odd classification (12 each)", "marks": 2}]$a4d683d5d$::jsonb, 5, $a5e8c37c6$written$a5e8c37c6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac1c98b6c$964fc5d3-266a-4d18-89af-6529ee959982$ac1c98b6c$::uuid, $a1da91c5d$$A = \{1, 2, 3, 4\}$, $R = \{(1,2), (2,1), (2,3), (3,4), (4,1)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730872/focus_fox/pyq_answers/discrete_maths/964fc5d3-1.png)
*Digraph of R*

**Reflexive closure** $= R \cup \Delta$:
$$\{(1,1), (2,2), (3,3), (4,4), (1,2), (2,1), (2,3), (3,4), (4,1)\}$$

**Symmetric closure** $= R \cup R^{-1}$, with $R^{-1} = \{(2,1), (1,2), (3,2), (4,3), (1,4)\}$:
$$\{(1,2), (2,1), (2,3), (3,2), (3,4), (4,3), (4,1), (1,4)\}$$

**Transitive closure** by Warshall's algorithm ($W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$):

```
W0 = M_R      W1 (k=1)      W2 (k=2)      W3 (k=3)      W4 (k=4)
0 1 0 0       0 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
1 0 1 0       1 1 1 0       1 1 1 0       1 1 1 1       1 1 1 1
0 0 0 1       0 0 0 1       0 0 0 1       0 0 0 1       1 1 1 1
1 0 0 0       1 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
```

Transitive closure $R^* = A \times A$ (all 16 pairs). This is expected because $1 \to 2 \to 3 \to 4 \to 1$ is a directed cycle through every vertex, so every vertex reaches every vertex.$a1da91c5d$, $a8c564370$Use the formulas R ∪ Δ, R ∪ R⁻¹ and Warshall (or R ∪ R² ∪ R³ ∪ R⁴), and show the working for the transitive closure.$a8c564370$, $a0f157618$[{"point": "Reflexive closure", "marks": 1}, {"point": "Symmetric closure", "marks": 1}, {"point": "Transitive closure working (Warshall/powers)", "marks": 2}, {"point": "Correct final transitive closure", "marks": 1}]$a0f157618$::jsonb, 5, $a97c53abb$written$a97c53abb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39aeaf73$acbafc3e-2678-4569-9941-fc9fcccdc3a5$a39aeaf73$::uuid, $acc04c6da$$$a_r - 5a_{r-1} + 6a_{r-2} = 5^r, \quad r \ge 2$$

**Step 1: homogeneous solution.** Characteristic equation $x^2 - 5x + 6 = 0 \Rightarrow (x - 2)(x - 3) = 0 \Rightarrow x = 2, 3$.
$$a_r^{(h)} = C_1 2^r + C_2 3^r$$

**Step 2: particular solution.** The right side is $5^r$ and 5 is not a characteristic root, so try $a_r^{(p)} = A \cdot 5^r$. Substitute:
$$A 5^r - 5A 5^{r-1} + 6A 5^{r-2} = 5^r$$
$$A 5^{r-2}(25 - 25 + 6) = 5^r \Rightarrow 6A = 25 \Rightarrow A = \frac{25}{6}$$

**Step 3: general solution.**
$$a_r = C_1 2^r + C_2 3^r + \frac{25}{6} \cdot 5^r = C_1 2^r + C_2 3^r + \frac{5^{r+2}}{6}$$

$C_1, C_2$ are fixed by initial values (none are given in the question).

**Check** (with $C_1 = C_2 = 0$): $a_2 - 5a_1 + 6a_0 = \frac{625 - 625 + 150}{6} = 25 = 5^2$ ✓.

> **Note:** "Substitution method" here means substituting the trial form $A \cdot 5^r$ into the recurrence to find $A$. Since no initial conditions are given, the answer is the general solution.$acc04c6da$, $a56ebd733$Show the substitution of A·5^r clearly and say why that trial form is allowed (5 is not a root).$a56ebd733$, $af30f7f71$[{"point": "Characteristic equation and roots", "marks": 1}, {"point": "Homogeneous solution", "marks": 1}, {"point": "Particular solution A = 25/6", "marks": 2}, {"point": "General solution", "marks": 1}]$af30f7f71$::jsonb, 5, $a32ea6d65$written$a32ea6d65$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aae710c2f$f636230c-78ab-49e0-8224-3195bd3bc9f6$aae710c2f$::uuid, $a22a6f1ac$$$a_n - 4a_{n-1} + 4a_{n-2} = 0, \quad a_0 = 1, \; a_1 = 0$$

Let $A(z) = \sum_{n \ge 0} a_n z^n$.

**Step 1.** Multiply the recurrence by $z^n$ and sum over $n \ge 2$:
$$\sum_{n \ge 2} a_n z^n - 4z \sum_{n \ge 2} a_{n-1} z^{n-1} + 4z^2 \sum_{n \ge 2} a_{n-2} z^{n-2} = 0$$
$$[A(z) - a_0 - a_1 z] - 4z[A(z) - a_0] + 4z^2 A(z) = 0$$

**Step 2.** Substitute $a_0 = 1$, $a_1 = 0$:
$$A(z)(1 - 4z + 4z^2) = 1 - 4z \Rightarrow A(z) = \frac{1 - 4z}{(1 - 2z)^2}$$

**Step 3.** Partial fractions: $\dfrac{1 - 4z}{(1 - 2z)^2} = \dfrac{2}{1 - 2z} - \dfrac{1}{(1 - 2z)^2}$
(check: $2(1 - 2z) - 1 = 1 - 4z$ ✓).

**Step 4.** Expand: $\dfrac{1}{1 - 2z} = \sum 2^n z^n$ and $\dfrac{1}{(1 - 2z)^2} = \sum (n + 1) 2^n z^n$.
$$a_n = 2 \cdot 2^n - (n + 1) 2^n = (1 - n)\, 2^n$$

**Check:** $a_0 = 1$, $a_1 = 0$, $a_2 = -4 = 4(0) - 4(1)$ ✓, $a_3 = -16 = 4(-4) - 4(0)$ ✓.$a22a6f1ac$, $a0786e69f$Write the shifted sums carefully (subtract a_0 and a_1 terms); verify a_0, a_1, a_2 from your final formula.$a0786e69f$, $a3648f62d$[{"point": "Setting up generating function equation", "marks": 2}, {"point": "A(z) = (1−4z)/(1−2z)²", "marks": 1}, {"point": "Partial fractions and expansion", "marks": 1}, {"point": "Final a_n = (1−n)2^n", "marks": 1}]$a3648f62d$::jsonb, 5, $a1902d669$written$a1902d669$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac70924aa$a50712dd-4d07-4828-a571-9216427e9a87$ac70924aa$::uuid, $a90ec17c5$Domain: all people. $G(x)$: $x$ is a graduate; $R(x)$: $x$ can read and write; $s$ = Shayam.

Premises: $\forall x\,(G(x) \rightarrow R(x))$ and $R(s)$. Conclusion: $G(s)$.

1. $\forall x\,(G(x) \rightarrow R(x))$ (premise)
2. $G(s) \rightarrow R(s)$ (universal instantiation)
3. $R(s)$ (premise)
4. From $G(s) \rightarrow R(s)$ and $R(s)$ we try to conclude $G(s)$.

Step 4 has the form $[(p \rightarrow q) \wedge q] \rightarrow p$, which is **not a tautology**:

| p | q | p→q | (p→q)∧q | [(p→q)∧q]→p |
|---|---|---|---|---|
| T | T | T | T | T |
| T | F | F | F | T |
| F | T | T | T | **F** |
| F | F | T | F | T |

It is the fallacy of **affirming the conclusion** (affirming the consequent).

**Counterexample:** Shayam may have learnt to read and write without graduating. Then both premises are true and the conclusion is false.

**The argument is invalid.**$a90ec17c5$, $a2857d609$Name the fallacy (affirming the conclusion) and show the row of the truth table where premises are true and the conclusion false.$a2857d609$, $aa8b3a9e0$[{"point": "Symbolic form of premises and conclusion", "marks": 1}, {"point": "Identify form ((p→q)∧q)→p", "marks": 1}, {"point": "Show it is not a tautology", "marks": 2}, {"point": "Conclusion: invalid (fallacy named)", "marks": 1}]$aa8b3a9e0$::jsonb, 5, $acf0ce76e$written$acf0ce76e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7716a88$86ef9b31-0953-475b-ac1e-3c4bfe4b1217$ad7716a88$::uuid, $acfbf0cdc$**Lattice:** a poset in which every pair of elements has a least upper bound (join $\vee$) and a greatest lower bound (meet $\wedge$).
**Complemented lattice:** a bounded lattice (least element 0, greatest element 1) in which every $a$ has a complement $b$ with $a \vee b = 1$ and $a \wedge b = 0$.

**$(P(S), \subseteq)$ is a poset:** $\subseteq$ is reflexive ($A \subseteq A$), antisymmetric ($A \subseteq B$, $B \subseteq A \Rightarrow A = B$) and transitive.

**It is a lattice:** for $A, B \in P(S)$,
- $A \cup B$ is an upper bound of $A, B$, and any upper bound $C$ contains both, so $A \cup B \subseteq C$. Hence $A \vee B = A \cup B$.
- Similarly $A \wedge B = A \cap B$.

**It is bounded:** $0 = \emptyset$, $1 = S = \{a, b, c\}$.

**It is complemented:** for any $A$, take $A' = S - A$. Then $A \cup A' = S = 1$ and $A \cap A' = \emptyset = 0$.

![Hasse diagram of (P({a,b,c}), ⊆)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730870/focus_fox/pyq_answers/discrete_maths/86ef9b31-1.png)
*Hasse diagram of (P({a,b,c}), ⊆)*

**Complements:**

| Element | Complement |
|---|---|
| ∅ | {a, b, c} |
| {a} | {b, c} |
| {b} | {a, c} |
| {c} | {a, b} |
| {a, b} | {c} |
| {a, c} | {b} |
| {b, c} | {a} |
| {a, b, c} | ∅ |

Each complement is unique, since this lattice is also distributive (it is a Boolean algebra).$acfbf0cdc$, $a941a94bf$Show join = union and meet = intersection, give the bounds, and list the complement of every one of the 8 elements.$a941a94bf$, $a34a179f4$[{"point": "Poset and lattice (join = ∪, meet = ∩)", "marks": 1.5}, {"point": "Bounds and complement S − A argument", "marks": 1}, {"point": "Correct Hasse diagram", "marks": 1.5}, {"point": "Complements of all 8 elements", "marks": 1}]$a34a179f4$::jsonb, 5, $a83e3f07f$written$a83e3f07f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a32ff0c6d$c1ef87fb-2e07-40e6-a7cb-bf7564e0ae3b$a32ff0c6d$::uuid, $a0a207571$**Abelian group:** a group with $a * b = b * a$ for all $a, b$. Write $a^2 = a * a$.

**($\Rightarrow$)** Let $G$ be abelian. Then
$$(a * b)^2 = (a * b) * (a * b) = a * (b * a) * b = a * (a * b) * b = (a * a) * (b * b) = a^2 * b^2$$
using associativity and $b * a = a * b$.

**($\Leftarrow$)** Suppose $(a * b)^2 = a^2 * b^2$ for all $a, b \in G$. Then
$$a * b * a * b = a * a * b * b$$
Multiply on the **left** by $a^{-1}$ (left cancellation):
$$b * a * b = a * b * b$$
Multiply on the **right** by $b^{-1}$ (right cancellation):
$$b * a = a * b$$
This holds for all $a, b \in G$, so $G$ is abelian. $\blacksquare$$a0a207571$, $a791325d4$In the converse, cancel a on the left and b on the right, naming the cancellation law or inverse used.$a791325d4$, $ab54976c5$[{"point": "Forward direction using commutativity", "marks": 2}, {"point": "Converse: expand (ab)² = a²b²", "marks": 1}, {"point": "Left and right cancellation to get ba = ab", "marks": 2}]$ab54976c5$::jsonb, 5, $acde4fa17$written$acde4fa17$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acccbec94$2e5047ba-8740-4492-b23a-ced6e93ba4dd$acccbec94$::uuid, $a0c69621d$**Lagrange's theorem:** if $G$ is a finite group and $H$ is a subgroup of $G$, then $|H|$ divides $|G|$.

**Definitions.** For $a \in G$, the **left coset** $aH = \{a * h : h \in H\}$.

**Proof.** Let $|H| = m$, $H = \{h_1, h_2, \dots, h_m\}$.

**Step 1: every coset has $m$ elements.** The map $H \to aH$, $h \mapsto a * h$ is onto by definition, and one-to-one: $a * h_i = a * h_j \Rightarrow h_i = h_j$ (left cancellation). So $|aH| = |H| = m$.

**Step 2: two cosets are equal or disjoint.** Suppose $x \in aH \cap bH$, so $x = a * h_1 = b * h_2$. Then $a = b * h_2 * h_1^{-1}$. For any $a * h \in aH$:
$$a * h = b * (h_2 * h_1^{-1} * h) \in bH$$
since $H$ is closed under products and inverses. So $aH \subseteq bH$; by symmetry $bH \subseteq aH$, hence $aH = bH$.

**Step 3: the cosets cover $G$.** Every $a \in G$ lies in $aH$, because $a = a * e$ and $e \in H$.

**Step 4: count.** By Steps 2 and 3, the distinct left cosets form a **partition** of $G$. If there are $k$ distinct cosets, each with $m$ elements (Step 1), then
$$|G| = k \cdot m = k\,|H|$$

So $|H|$ divides $|G|$. The number $k = |G|/|H|$ is called the **index** of $H$ in $G$. $\blacksquare$

> **Example:** in $(\mathbb{Z}_6, +_6)$, $H = \{0, 3\}$ has cosets $\{0,3\}, \{1,4\}, \{2,5\}$, so $6 = 3 \times 2$.

**Consequences:** the order of every element divides $|G|$; a group of prime order is cyclic.$a0c69621d$, $a976751b9$The three facts examiners look for: every coset has |H| elements, cosets are equal or disjoint, and the cosets cover G.$a976751b9$, $a3c49d07f$[{"point": "Statement and coset definition", "marks": 1}, {"point": "|aH| = |H| (bijection)", "marks": 1}, {"point": "Cosets equal or disjoint", "marks": 1.5}, {"point": "Cosets partition G and counting |G| = k|H|", "marks": 1.5}]$a3c49d07f$::jsonb, 5, $adae4abb8$written$adae4abb8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26f97458$cd996e76-f6d9-47a1-af7b-c73e6e3fb466$a26f97458$::uuid, $af239a5fa$Let $G = \{0, 1, 2, 3, 4\}$ and $a +_5 b$ = remainder of $a + b$ on division by 5.

**Cayley table:**

| $+_5$ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| **0** | 0 | 1 | 2 | 3 | 4 |
| **1** | 1 | 2 | 3 | 4 | 0 |
| **2** | 2 | 3 | 4 | 0 | 1 |
| **3** | 3 | 4 | 0 | 1 | 2 |
| **4** | 4 | 0 | 1 | 2 | 3 |

1. **Closure:** every entry of the table is in $G$.
2. **Associativity:** $(a +_5 b) +_5 c$ and $a +_5 (b +_5 c)$ are both the remainder of $a + b + c$ mod 5, since ordinary addition is associative.
3. **Identity:** $0$, since $a +_5 0 = 0 +_5 a = a$ (row and column of 0 repeat the headings).
4. **Inverses:** $0^{-1} = 0$, $1^{-1} = 4$, $2^{-1} = 3$, $3^{-1} = 2$, $4^{-1} = 1$ (each row contains 0).
5. **Commutativity:** $a +_5 b = b +_5 a$, as $a + b = b + a$; the table is symmetric about the main diagonal.

Hence $(G, +_5)$ is a **finite abelian group of order 5**. (It is cyclic, generated by 1.)$af239a5fa$, $a6ed486dc$Draw the Cayley table and check all four group axioms plus commutativity, citing the table for each.$a6ed486dc$, $a15d58f9e$[{"point": "Cayley table", "marks": 1}, {"point": "Closure and associativity", "marks": 1}, {"point": "Identity", "marks": 1}, {"point": "Inverses of all elements", "marks": 1}, {"point": "Commutativity", "marks": 1}]$a15d58f9e$::jsonb, 5, $ab3a7ae0a$written$ab3a7ae0a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8cff4b5$237f1f79-b35b-431c-a6b3-f41e7fb7c90f$ad8cff4b5$::uuid, $a887bd4b5$$F(x, y, z) = (x + z)\,y = xy + yz$.

**Truth table:**

| x | y | z | x+z | F |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**DNF (sum of minterms):** take the rows where $F = 1$ (011, 110, 111):
$$F = \bar{x}yz + xy\bar{z} + xyz = \sum m(3, 6, 7)$$
(Algebraically: $xy = xy(z + \bar z) = xyz + xy\bar z$ and $yz = (x + \bar x)yz = xyz + \bar x yz$.)

**CNF (product of maxterms):** take the rows where $F = 0$ (000, 001, 010, 100, 101). A 0 gives the plain variable and a 1 gives its complement:
$$F = (x + y + z)(x + y + \bar{z})(x + \bar{y} + z)(\bar{x} + y + z)(\bar{x} + y + \bar{z}) = \prod M(0, 1, 2, 4, 5)$$$a887bd4b5$, $a61602583$Build the truth table first; minterms come from the 1-rows and maxterms from the 0-rows, with opposite literal rules.$a61602583$, $a04d38563$[{"point": "Truth table", "marks": 1}, {"point": "DNF with 3 minterms", "marks": 2}, {"point": "CNF with 5 maxterms", "marks": 2}]$a04d38563$::jsonb, 5, $a6b663816$written$a6b663816$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a40508255$255cb125-fa2f-414f-9e2b-44c77429b2ed$a40508255$::uuid, $a658c8b2d$**Minimum spanning tree (MST):** a spanning tree of a connected weighted graph with the least possible total weight. Use **Kruskal's algorithm**: take edges in increasing order of weight, keeping an edge unless it forms a cycle.

Edges sorted by weight: AB 1, EB 1, EF 1, BC 2, ED 2, AE 3, CD 4, EC 5, FD 6.

| Step | Edge | Weight | Action |
|---|---|---|---|
| 1 | AB | 1 | accept |
| 2 | EB | 1 | accept |
| 3 | EF | 1 | accept |
| 4 | BC | 2 | accept |
| 5 | ED | 2 | accept (now 5 edges = 6 − 1, stop) |
| – | AE | 3 | would form cycle A–B–E–A (reject) |
| – | CD, EC, FD | 4, 5, 6 | would form cycles (reject) |

![Graph with MST edges solid (red) and other edges dashed](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730846/focus_fox/pyq_answers/discrete_maths/255cb125-1.png)
*Graph with MST edges solid (red) and other edges dashed*

**MST edges:** $\{AB, BE, EF, BC, ED\}$.
**Total weight** $= 1 + 1 + 1 + 2 + 2 = 7$.

> **Note:** Prim's algorithm from A gives the same tree: A–B (1), B–E (1), E–F (1), B–C (2), E–D (2). The MST is unique here because no rejected edge ties with an accepted one in its cycle.$a658c8b2d$, $a9b7ef6d8$Show the sorted edge list and justify each rejection by naming the cycle; the tree must have n − 1 = 5 edges.$a9b7ef6d8$, $accfa9f1d$[{"point": "Method stated (Kruskal/Prim)", "marks": 1}, {"point": "Correct step-by-step selection with cycle checks", "marks": 2}, {"point": "Correct MST drawn/listed", "marks": 1}, {"point": "Total weight 7", "marks": 1}]$accfa9f1d$::jsonb, 5, $a58bdc643$written$a58bdc643$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a30cec5bb$1ffa74a5-e616-4452-98f3-3fec1907d029$a30cec5bb$::uuid, $a17155967$**Dijkstra's algorithm:** keep a label $L(v)$ = length of the shortest known path from $a$. At each step add to $S$ the vertex not in $S$ with the smallest label, then update its neighbours: $L(v) = \min(L(v),\, L(u) + w(u, v))$.

![Weighted graph; shortest a–z path shown solid](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730844/focus_fox/pyq_answers/discrete_maths/1ffa74a5-1.png)
*Weighted graph; shortest a–z path shown solid*

Labels are shown as *distance (predecessor)*; "—" means already in $S$.

| Step | Added to S | a | b | c | d | e | f | g | z |
|---|---|---|---|---|---|---|---|---|---|
| init | — | 0 | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ |
| 1 | a (0) | — | 5 (a) | 2 (a) | ∞ | ∞ | ∞ | ∞ | ∞ |
| 2 | c (2) | — | 4 (c) | — | 7 (c) | 8 (c) | ∞ | ∞ | ∞ |
| 3 | b (4) | — | — | — | 6 (b) | 8 (c) | ∞ | ∞ | ∞ |
| 4 | d (6) | — | — | — | — | 7 (d) | 12 (d) | ∞ | ∞ |
| 5 | e (7) | — | — | — | — | — | 12 (d) | 9 (e) | ∞ |
| 6 | g (9) | — | — | — | — | — | 11 (g) | — | 16 (g) |
| 7 | f (11) | — | — | — | — | — | — | — | 15 (f) |
| 8 | z (15) | — | — | — | — | — | — | — | — |

**Trace back** the predecessors from $z$: $z \leftarrow f \leftarrow g \leftarrow e \leftarrow d \leftarrow b \leftarrow c \leftarrow a$.

**Shortest path:** $a \to c \to b \to d \to e \to g \to f \to z$, **length** $2 + 2 + 2 + 1 + 2 + 2 + 4 = 15$.

> **Note:** The direct edge $g$–$z$ (7) gives length 16, so going round through $f$ is shorter.$a17155967$, $a5bec998f$Show the label table at every iteration and the final back-tracking of predecessors; the path and its length are both required.$a5bec998f$, $a7f265701$[{"point": "Correct initialisation and method", "marks": 1}, {"point": "Iteration table with correct labels", "marks": 2}, {"point": "Shortest path", "marks": 1}, {"point": "Length 15", "marks": 1}]$a7f265701$::jsonb, 5, $a937bdab2$written$a937bdab2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a10543530$281b0d04-7b98-4274-846d-349a1ed34706$a10543530$::uuid, $a408bff4e$$\neg p \vee (p \wedge q)$, with $p$: "I bought a lottery ticket this week", $q$: "I won the million dollar jackpot on Friday".

**English sentence:** "Either I did not buy a lottery ticket this week, or I bought a lottery ticket this week and I won the million dollar jackpot on Friday."

> **Note:** $\neg p \vee (p \wedge q) \equiv \neg p \vee q \equiv p \rightarrow q$: "If I bought a lottery ticket this week, then I won the million dollar jackpot on Friday."$a408bff4e$, $a8b881ce8$Translate the connectives literally (¬ as 'not', ∨ as 'or', ∧ as 'and').$a8b881ce8$, null, 2, $a37a08aa4$written$a37a08aa4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abe0dc200$183035a7-4fdc-46db-b7ba-8f087f21e1a4$abe0dc200$::uuid, $a4fef3d81$A **semigroup** is a non-empty set with a closed, associative binary operation.

- **Closure:** for real $a, b$, $a + b + 2$ is real.
- **Associativity:** $(a * b) * c = (a + b + 2) + c + 2 = a + b + c + 4$ and $a * (b * c) = a + (b + c + 2) + 2 = a + b + c + 4$. Equal.

So **$(\mathbb{R}, *)$ is a semigroup.** (It is even a group: identity $-2$, inverse of $a$ is $-a - 4$.)$a4fef3d81$, $a4f50e743$Check closure and associativity by expanding both sides fully.$a4f50e743$, null, 2, $ab3e92dbc$written$ab3e92dbc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab13b0650$0426e1aa-670c-41a5-a8d0-24f08a5965cf$ab13b0650$::uuid, $abd9986f4$**Not necessarily.** Symmetric + transitive does **not** imply reflexive.

**Counterexample:** $A = \{1, 2\}$, $R = \{(1, 1)\}$. $R$ is symmetric and transitive, but $(2, 2) \notin R$, so $R$ is not reflexive.

> **Common mistake:** "$(a,b) \in R \Rightarrow (b,a) \in R \Rightarrow (a,a) \in R$" only works for an $a$ related to **some** element; an element related to nothing breaks it.$abd9986f4$, $a5992ed9e$Give a concrete counterexample and point out the flaw in the usual 'proof'.$a5992ed9e$, null, 2, $abac8f864$written$abac8f864$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ee9cab7$0ce6c018-b8dc-46da-86b9-41aac59c73cb$a4ee9cab7$::uuid, $ad4e7c04c$The contrapositive of $X \rightarrow Y$ is $\neg Y \rightarrow \neg X$.

$$\text{Contrapositive of } (p \wedge q) \rightarrow r: \quad \neg r \rightarrow \neg(p \wedge q) \equiv \neg r \rightarrow (\neg p \vee \neg q)$$$ad4e7c04c$, $ac7eb89c5$Negate and swap; apply De Morgan's law to the negated conjunction.$ac7eb89c5$, null, 2, $aceb33e3e$written$aceb33e3e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8eb06a5c$d46dec3b-edbf-4804-abbb-85abd43a74e7$a8eb06a5c$::uuid, $ab5c54a3f$For positive integers $< 1000$ (i.e. $1$ to $999$):
- divisible by 7: $\lfloor 999/7 \rfloor = 142$
- divisible by 11: $\lfloor 999/11 \rfloor = 90$
- divisible by both (by 77): $\lfloor 999/77 \rfloor = 12$

Exactly one of them $= |A| + |B| - 2|A \cap B| = 142 + 90 - 24 = $ **208**.$ab5c54a3f$, $ac8c9ef50$Subtract the common part twice (once from each set) for 'exactly one'.$ac8c9ef50$, null, 2, $aeefcdb1f$written$aeefcdb1f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9decf242$f4788af3-ebb6-41cf-af4e-69e3c6af1f82$a9decf242$::uuid, $a92d7b59e$$a_n + 4a_{n-1} + 4a_{n-2} = 0$. Characteristic equation:
$$r^2 + 4r + 4 = 0 \Rightarrow (r + 2)^2 = 0 \Rightarrow r = -2 \text{ (repeated)}$$

**General solution:** $a_n = (C_1 + C_2 n)(-2)^n$, where $C_1, C_2$ depend on initial values.$a92d7b59e$, $af3845a30$For a repeated root r, the solution has the form (C₁ + C₂n)rⁿ.$af3845a30$, null, 2, $a76d2ea96$written$a76d2ea96$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e959d55$8d1b5d69-bbff-42ad-9721-eafd3e84aa3e$a4e959d55$::uuid, $ac2732a78$On a set with $n$ elements:
- **Reflexive** fixes all $n$ diagonal pairs (must be present).
- **Symmetric** means each off-diagonal pair $\{(a,b), (b,a)\}$ is chosen together; there are $\frac{n(n-1)}{2}$ such pairs.

$$\text{Number} = 2^{\frac{n(n-1)}{2}}$$$ac2732a78$, $ae69e8ea2$Count unordered off-diagonal pairs; the diagonal contributes no choice.$ae69e8ea2$, null, 2, $aefca7435$written$aefca7435$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($add0c5331$50f34c9f-0324-4b55-9f0b-5917b5d4082b$add0c5331$::uuid, $ad13038a0$**No.** A bounded lattice needs a least element 0 and a greatest element 1.

In $(\mathbb{Z}^+, \mid)$, 1 is the least element ($1 \mid n$ for all $n$), but there is **no greatest element**: no positive integer $m$ is divisible by every $n$ (e.g. $2m \nmid m$).

So it is a lattice (join = lcm, meet = gcd) but **not bounded**.$ad13038a0$, $ac361b5ad$Check both bounds; one missing bound is enough to say 'not bounded'.$ac361b5ad$, null, 2, $a014a2b9b$written$a014a2b9b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad48dea99$0b33e503-28e1-40bf-8e6e-369ac925c7be$ad48dea99$::uuid, $a9208c6df$Let $e$ be the identity of $(G, *)$ and suppose $b$ and $c$ are both inverses of $a$: $a * b = b * a = e$ and $a * c = c * a = e$. Then
$$b = b * e = b * (a * c) = (b * a) * c = e * c = c$$
(identity, $a * c = e$, associativity, $b * a = e$, identity). So the inverse is **unique**. $\blacksquare$$a9208c6df$, $a33ceddd6$Name each axiom used in the chain b = b*e = ... = c.$a33ceddd6$, null, 2, $a7c36d992$written$a7c36d992$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a052526b8$7fc82428-640b-4db4-8488-753e609638b8$a052526b8$::uuid, $a4f38974d$Let $G = \{A : A \text{ a } 2 \times 2 \text{ real matrix}, \det A \ne 0\}$ with matrix multiplication.

1. **Closure:** for $A, B \in G$, $\det(AB) = \det A \cdot \det B \ne 0$, so $AB \in G$.
2. **Associativity:** matrix multiplication is associative: $(AB)C = A(BC)$.
3. **Identity:** $I = \begin{bmatrix} 1 & 0 \\ 0 & 1 \end{bmatrix}$, $\det I = 1 \ne 0$, so $I \in G$ and $AI = IA = A$.
4. **Inverse:** for $A = \begin{bmatrix} a & b \\ c & d \end{bmatrix}$ with $\det A = ad - bc \ne 0$,
$$A^{-1} = \frac{1}{ad - bc} \begin{bmatrix} d & -b \\ -c & a \end{bmatrix}, \quad AA^{-1} = A^{-1}A = I$$
and $\det(A^{-1}) = \frac{1}{\det A} \ne 0$, so $A^{-1} \in G$.

Hence $G$ is a **group** (called $GL(2, \mathbb{R})$).

**It is not abelian:** with $A = \begin{bmatrix} 1 & 1 \\ 0 & 1 \end{bmatrix}$, $B = \begin{bmatrix} 1 & 0 \\ 1 & 1 \end{bmatrix}$: $AB = \begin{bmatrix} 2 & 1 \\ 1 & 1 \end{bmatrix} \ne BA = \begin{bmatrix} 1 & 1 \\ 1 & 2 \end{bmatrix}$.$a4f38974d$, $a11a87aa1$Use det(AB) = det A · det B for closure, and show A⁻¹ itself is non-singular.$a11a87aa1$, $aa6c46268$[{"point": "Closure via determinant", "marks": 1.5}, {"point": "Associativity", "marks": 1}, {"point": "Identity", "marks": 1}, {"point": "Inverse exists in G", "marks": 1.5}]$aa6c46268$::jsonb, 5, $a2c634ba8$written$a2c634ba8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab98504c2$8a7623d3-ca2d-4d3a-987a-163f8d54cf3d$ab98504c2$::uuid, $af9ab36a4$**Claim:** a non-empty $H \subseteq G$ is a subgroup $\iff$ $a * b^{-1} \in H$ for all $a, b \in H$.

**($\Rightarrow$)** If $H$ is a subgroup and $a, b \in H$, then $b^{-1} \in H$ (inverses) and $a * b^{-1} \in H$ (closure).

**($\Leftarrow$)** Assume $a * b^{-1} \in H$ for all $a, b \in H$.

1. **Identity:** $H \ne \emptyset$, so pick $a \in H$. With $b = a$: $a * a^{-1} = e \in H$.
2. **Inverses:** for $b \in H$, use the pair $(e, b)$: $e * b^{-1} = b^{-1} \in H$.
3. **Closure:** for $a, b \in H$, $b^{-1} \in H$ (step 2), so using the pair $(a, b^{-1})$: $a * (b^{-1})^{-1} = a * b \in H$.
4. **Associativity:** holds in $H$ because it holds for all elements of $G$.

So $H$ is a group under $*$, i.e. a **subgroup** of $G$. $\blacksquare$$af9ab36a4$, $ad00cb5cf$Derive identity, then inverses, then closure, in that order, each from the single condition.$ad00cb5cf$, $a5579bc40$[{"point": "Forward direction", "marks": 1}, {"point": "Identity e ∈ H", "marks": 1}, {"point": "Inverses in H", "marks": 1}, {"point": "Closure", "marks": 1}, {"point": "Associativity inherited", "marks": 1}]$a5579bc40$::jsonb, 5, $a9ed6caec$written$a9ed6caec$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b68db9b$b19a9a89-0542-4ca1-9593-52b25c3882c7$a1b68db9b$::uuid, $aa0d96065$Edges read from the figure: $ab = 4$, $ac = 3$, $bc = 2$, $bd = 5$, $cd = 3$, $ce = 6$, $de = 1$, $df = 5$, $eg = 5$, $fg = 2$, $fz = 7$, $gz = 4$.

![Given graph; shortest a–z path shown solid](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730874/focus_fox/pyq_answers/discrete_maths/b19a9a89-1.png)
*Given graph; shortest a–z path shown solid*

**Dijkstra's algorithm:** repeatedly add to $S$ the unvisited vertex with the smallest label, then update $L(v) = \min(L(v), L(u) + w(u, v))$ for its neighbours. Labels: *distance (predecessor)*.

| Step | Added to S | a | b | c | d | e | f | g | z |
|---|---|---|---|---|---|---|---|---|---|
| init | — | 0 | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ |
| 1 | a (0) | — | 4 (a) | 3 (a) | ∞ | ∞ | ∞ | ∞ | ∞ |
| 2 | c (3) | — | 4 (a) | — | 6 (c) | 9 (c) | ∞ | ∞ | ∞ |
| 3 | b (4) | — | — | — | 6 (c) | 9 (c) | ∞ | ∞ | ∞ |
| 4 | d (6) | — | — | — | — | 7 (d) | 11 (d) | ∞ | ∞ |
| 5 | e (7) | — | — | — | — | — | 11 (d) | 12 (e) | ∞ |
| 6 | f (11) | — | — | — | — | — | — | 12 (e) | 18 (f) |
| 7 | g (12) | — | — | — | — | — | — | — | 16 (g) |
| 8 | z (16) | — | — | — | — | — | — | — | — |

**Back-track:** $z \leftarrow g \leftarrow e \leftarrow d \leftarrow c \leftarrow a$.

**Shortest path:** $a \to c \to d \to e \to g \to z$, **length** $3 + 3 + 1 + 5 + 4 = 16$.$aa0d96065$, $a1d7d4ce4$Keep a clear table of labels after every step, then back-track predecessors to state the path and its length.$a1d7d4ce4$, $affa13e4b$[{"point": "Initialisation and method", "marks": 1}, {"point": "Correct label updates at each step", "marks": 2}, {"point": "Shortest path a-c-d-e-g-z", "marks": 1}, {"point": "Length 16", "marks": 1}]$affa13e4b$::jsonb, 5, $a4b63f0ea$written$a4b63f0ea$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a65485414$e79577a0-37fa-41ac-bc2c-1e6e19c0d51f$a65485414$::uuid, $afab889cc$$$a_n = 3a_{n-1} + 2 \;(n \ge 1), \quad a_0 = 1$$

Let $A(z) = \sum_{n \ge 0} a_n z^n$. Multiply by $z^n$ and sum over $n \ge 1$:
$$\sum_{n \ge 1} a_n z^n = 3z \sum_{n \ge 1} a_{n-1} z^{n-1} + 2\sum_{n \ge 1} z^n$$
$$A(z) - a_0 = 3z A(z) + \frac{2z}{1 - z}$$

Substitute $a_0 = 1$:
$$A(z)(1 - 3z) = 1 + \frac{2z}{1 - z} = \frac{1 + z}{1 - z} \Rightarrow A(z) = \frac{1 + z}{(1 - z)(1 - 3z)}$$

**Partial fractions:** $\dfrac{1 + z}{(1 - z)(1 - 3z)} = \dfrac{P}{1 - z} + \dfrac{Q}{1 - 3z}$, so $1 + z = P(1 - 3z) + Q(1 - z)$.
- $z = 1$: $2 = -2P \Rightarrow P = -1$.
- $z = \frac13$: $\frac43 = \frac23 Q \Rightarrow Q = 2$.

$$A(z) = \frac{2}{1 - 3z} - \frac{1}{1 - z} = \sum (2 \cdot 3^n - 1) z^n$$

$$a_n = 2 \cdot 3^n - 1$$

**Check:** $a_0 = 1$, $a_1 = 5 = 3(1) + 2$, $a_2 = 17 = 3(5) + 2$ ✓.$afab889cc$, $a9d8b44b7$Remember the 2∑zⁿ term becomes 2z/(1 − z), not 2/(1 − z), since the sum starts at n = 1.$a9d8b44b7$, $a9eef0019$[{"point": "GF equation set up", "marks": 2}, {"point": "A(z) in closed form", "marks": 1}, {"point": "Partial fractions", "marks": 1}, {"point": "a_n = 2·3^n − 1 with check", "marks": 1}]$a9eef0019$::jsonb, 5, $a9409bb43$written$a9409bb43$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9be27e96$a4a32d69-25b7-412b-b7a9-c9383f0f1c60$a9be27e96$::uuid, $a3076f776$$$\neg(p \vee (\neg p \wedge q))$$
$$\equiv \neg p \wedge \neg(\neg p \wedge q) \quad \text{(De Morgan's law)}$$
$$\equiv \neg p \wedge (\neg\neg p \vee \neg q) \quad \text{(De Morgan's law)}$$
$$\equiv \neg p \wedge (p \vee \neg q) \quad \text{(double negation law)}$$
$$\equiv (\neg p \wedge p) \vee (\neg p \wedge \neg q) \quad \text{(distributive law)}$$
$$\equiv F \vee (\neg p \wedge \neg q) \quad \text{(negation law: } \neg p \wedge p \equiv F\text{)}$$
$$\equiv \neg p \wedge \neg q \quad \text{(identity law)}$$

Hence $\neg(p \vee (\neg p \wedge q)) \equiv \neg p \wedge \neg q$. $\blacksquare$

> **Note:** A truth table would also work, but the question asks for a chain of equivalences, so every step must name a law.$a3076f776$, $a0eac31d0$Name the law at every step; using a truth table instead does not answer this question.$a0eac31d0$, $ae46c00f8$[{"point": "De Morgan's law steps", "marks": 2}, {"point": "Double negation and distributive law", "marks": 1.5}, {"point": "Negation and identity laws to finish", "marks": 1.5}]$ae46c00f8$::jsonb, 5, $a95abb404$written$a95abb404$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00c41408$5f94b786-14f5-419a-a0c7-ee26643f95a3$a00c41408$::uuid, $a589e15c8$Let $p$: "Randy works hard", $q$: "Randy is a dull boy", $r$: "Randy will get the job".

Hypotheses: $p$, $p \rightarrow q$, $q \rightarrow \neg r$. Conclusion: $\neg r$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $p$ | Hypothesis |
| 2 | $p \rightarrow q$ | Hypothesis |
| 3 | $q$ | Modus ponens on 1, 2 |
| 4 | $q \rightarrow \neg r$ | Hypothesis |
| 5 | $\neg r$ | Modus ponens on 3, 4 |

So the hypotheses imply "Randy will not get the job". $\blacksquare$

(Alternatively: hypothetical syllogism on 2, 4 gives $p \rightarrow \neg r$; then modus ponens with 1 gives $\neg r$.)$a589e15c8$, $a99c7949f$Define the propositional variables first, then give a numbered derivation naming each rule.$a99c7949f$, $af36f86e6$[{"point": "Translation into propositions", "marks": 1.5}, {"point": "Correct derivation steps", "marks": 2.5}, {"point": "Conclusion", "marks": 1}]$af36f86e6$::jsonb, 5, $a75e43dfc$written$a75e43dfc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adf31e656$832972f2-71d5-4af3-a9c8-af48b308a758$adf31e656$::uuid, $aa262f7b2$$A = \{1, 2, 3, 4\}$, $R = \{(2,1), (2,3), (3,1), (3,4), (4,1), (4,3)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730867/focus_fox/pyq_answers/discrete_maths/832972f2-1.png)
*Digraph of R*

**Warshall's algorithm:** $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$, rows/columns $1, 2, 3, 4$.

```
W0 = M_R      W1 (k=1)      W2 (k=2)      W3 (k=3)      W4 (k=4)
0 0 0 0       0 0 0 0       0 0 0 0       0 0 0 0       0 0 0 0
1 0 1 0       1 0 1 0       1 0 1 0       1 0 1 1       1 0 1 1
1 0 0 1       1 0 0 1       1 0 0 1       1 0 0 1       1 0 1 1
1 0 1 0       1 0 1 0       1 0 1 0       1 0 1 1       1 0 1 1
```

- $k = 1$: row 1 is all 0, so nothing is added.
- $k = 2$: column 2 is all 0, so nothing is added.
- $k = 3$: rows with 1 in column 3: $\{2, 4\}$; columns with 1 in row 3: $\{1, 4\}$. Add $(2,4)$, $(4,4)$.
- $k = 4$: rows with 1 in column 4: $\{2, 3, 4\}$; columns with 1 in row 4: $\{1, 3, 4\}$. Add $(3,3)$.

**Transitive closure:**
$$R^* = \{(2,1), (2,3), (2,4), (3,1), (3,3), (3,4), (4,1), (4,3), (4,4)\}$$$aa262f7b2$, $a6560bc71$At each k, list the rows having 1 in column k and the columns having 1 in row k; their products are the new pairs.$a6560bc71$, $aeb442ef0$[{"point": "Initial matrix", "marks": 1}, {"point": "W1 to W4 correctly computed", "marks": 3}, {"point": "Final closure listed", "marks": 1}]$aeb442ef0$::jsonb, 5, $a211eb32b$written$a211eb32b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a88391208$8628b7cc-30ee-4a15-8f5d-087c695b32ee$a88391208$::uuid, $af1dc3245$**Poset check.** On $A = \{1, 2, \dots, 8\}$ with $a \mid b$ ($b = ka$ for an integer $k$):
1. **Reflexive:** $a = 1 \cdot a$, so $a \mid a$.
2. **Antisymmetric:** $a \mid b$ and $b \mid a$ give $b = ka$, $a = lb$ with positive integers $k, l$; so $kl = 1$, $k = l = 1$, $a = b$.
3. **Transitive:** $a \mid b$, $b \mid c$ give $b = ka$, $c = lb = (kl)a$, so $a \mid c$.

So $(A, \mid)$ **is a POSET**.

**Covering pairs** ($b$ covers $a$ if $a \mid b$, $a \ne b$, and no $c$ lies strictly between):
$1 \to 2, 3, 5, 7$; $2 \to 4, 6$; $3 \to 6$; $4 \to 8$.
(Pairs such as $1 \mid 4$ or $2 \mid 8$ follow by transitivity and are not drawn.)

![Hasse diagram of ({1,…,8}, |)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730869/focus_fox/pyq_answers/discrete_maths/8628b7cc-1.png)
*Hasse diagram of ({1,…,8}, |)*

- Minimal (least) element: 1. Maximal elements: 5, 6, 7, 8 (no greatest element).$af1dc3245$, $a2d0bce77$Draw only covering edges, with the smaller element lower; omit loops and transitive edges like 1–4.$a2d0bce77$, $a9b4e4c64$[{"point": "Reflexive, antisymmetric, transitive shown", "marks": 2}, {"point": "Correct covering relations", "marks": 1.5}, {"point": "Correct Hasse diagram", "marks": 1.5}]$a9b4e4c64$::jsonb, 5, $af1d3b776$written$af1d3b776$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa839cfbb$d3794130-3281-40a1-bff7-0cb75a3faa3e$aa839cfbb$::uuid, $a7e9b6f44$**Zero divisor:** in a commutative ring $R$, a non-zero element $a$ is a **zero divisor** if there is a non-zero $b \in R$ with $a \cdot b = 0$. A ring with no zero divisors (commutative, with $1 \ne 0$) is an *integral domain*.

**In $(\mathbb{Z}_{12}, +_{12}, \times_{12})$:** a non-zero $a$ is a zero divisor exactly when $\gcd(a, 12) > 1$. Then $b = 12/\gcd(a, 12)$ is non-zero and $a \cdot b \equiv 0$.

| a | gcd(a,12) | partner b with a·b ≡ 0 (mod 12) |
|---|---|---|
| 2 | 2 | 6 (2·6 = 12) |
| 3 | 3 | 4 (3·4 = 12) |
| 4 | 4 | 3 (4·3 = 12) |
| 6 | 6 | 2 (6·2 = 12) |
| 8 | 4 | 3 (8·3 = 24) |
| 9 | 3 | 4 (9·4 = 36) |
| 10 | 2 | 6 (10·6 = 60) |

The remaining non-zero elements $1, 5, 7, 11$ are coprime to 12, so they are **units** (have inverses) and are not zero divisors.

**Zero divisors of $\mathbb{Z}_{12}$:** $\{2, 3, 4, 6, 8, 9, 10\}$.$a7e9b6f44$, $aa17f9fb3$Give the definition with 'non-zero a and b', then show a partner for each zero divisor.$aa17f9fb3$, $ae457e8f6$[{"point": "Definition of zero divisor", "marks": 1.5}, {"point": "Method (gcd test or multiplication table)", "marks": 1}, {"point": "All 7 zero divisors with partners", "marks": 2.5}]$ae457e8f6$::jsonb, 5, $a5085a224$written$a5085a224$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa89bbc15$78776d78-099a-416d-8847-5a51faf6b2ec$aa89bbc15$::uuid, $a0369e60e$**Prim's algorithm:** start from any vertex; at each step add the **cheapest edge** joining a vertex in the tree to a vertex not yet in the tree. Stop after $n - 1$ edges.

Start at $a$ (9 vertices, so 8 edges are needed).

| Step | Tree vertices | Cheapest crossing edge | Weight |
|---|---|---|---|
| 1 | {a} | a–d | 2 |
| 2 | {a, d} | d–b | 3 |
| 3 | {a, b, d} | b–c | 4 |
| 4 | {a, b, c, d} | c–f | 3 |
| 5 | {a, b, c, d, f} | f–e | 1 |
| 6 | {a, b, c, d, e, f} | e–h | 3 |
| 7 | {a, …, f, h} | h–i | 2 |
| 8 | {a, …, f, h, i} | h–g | 4 |

(At step 3 the candidates were b–c 4, a–b 5, b–e 5, b–f 6, d–g 6, d–e 7, d–h 8; at step 8 they were g–h 4, d–g 6.)

![Weighted graph with the MST edges solid (red)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730863/focus_fox/pyq_answers/discrete_maths/78776d78-1.png)
*Weighted graph with the MST edges solid (red)*

**MST edges:** $ad, bd, bc, cf, ef, eh, hi, gh$.
**Total weight** $= 2 + 3 + 4 + 3 + 1 + 3 + 2 + 4 = 22$.$a0369e60e$, $ae343c752$Show the tree growing one vertex at a time and the cheapest crossing edge at each step; check n − 1 = 8 edges and the total weight.$ae343c752$, $a4316f4df$[{"point": "Prim's method stated", "marks": 1}, {"point": "Correct edge chosen at each step", "marks": 2}, {"point": "MST drawn/listed", "marks": 1}, {"point": "Total weight 22", "marks": 1}]$a4316f4df$::jsonb, 5, $a51f47b61$written$a51f47b61$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a15d24014$9d5c4a0f-e911-40da-90a7-81930deffe64$a15d24014$::uuid, $af2808fc7$**Tree:** a connected undirected graph with no simple circuits.

**Theorem:** a tree with $n$ vertices has $n - 1$ edges.

**Lemma:** every tree with $n \ge 2$ vertices has a **leaf** (vertex of degree 1).
*Proof:* take a longest simple path $v_0 v_1 \dots v_k$. If $v_k$ had a neighbour other than $v_{k-1}$, it would either be on the path (giving a circuit) or off it (giving a longer path). Both are impossible, so $\deg(v_k) = 1$.

**Proof by induction on $n$.** Let $P(n)$: every tree with $n$ vertices has $n - 1$ edges.

**Basis ($n = 1$):** a tree with one vertex has no edges, and $1 - 1 = 0$. ✓

**Inductive hypothesis:** assume every tree with $k$ vertices has $k - 1$ edges.

**Inductive step:** let $T$ be a tree with $k + 1$ vertices. By the lemma $T$ has a leaf $v$. Remove $v$ and its single edge to get $T'$.
- $T'$ is connected: no path between two other vertices passes through $v$, as $v$ has degree 1.
- $T'$ has no circuit, since $T$ has none.

So $T'$ is a tree with $k$ vertices and, by the hypothesis, $k - 1$ edges. Hence $T$ has $(k - 1) + 1 = k$ edges $= (k + 1) - 1$.

By induction, a tree with $n$ vertices has $n - 1$ edges. $\blacksquare$$af2808fc7$, $a919cf40a$Prove (or at least state) that a tree has a leaf, and explain why removing it leaves a tree.$a919cf40a$, $aee4e8565$[{"point": "Definition of tree", "marks": 0.5}, {"point": "Existence of a leaf", "marks": 1.5}, {"point": "Basis", "marks": 0.5}, {"point": "Inductive step: removing a leaf leaves a tree", "marks": 2}, {"point": "Conclusion", "marks": 0.5}]$aee4e8565$::jsonb, 5, $ac95109ab$written$ac95109ab$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acbad740d$84510e67-f967-4919-9cf8-2f6425a83414$acbad740d$::uuid, $a625da3c8$**Homomorphism:** $\phi : (G, *) \to (\bar G, \#)$ with $\phi(a * b) = \phi(a) \# \phi(b)$ for all $a, b \in G$.

**(i) $\phi(e) = \bar e$.**
Since $e * e = e$,
$$\phi(e) = \phi(e * e) = \phi(e) \# \phi(e)$$
Also $\phi(e) = \phi(e) \# \bar e$. So $\phi(e) \# \phi(e) = \phi(e) \# \bar e$. By **left cancellation** in the group $\bar G$:
$$\phi(e) = \bar e$$

**(ii) $\phi(a^{-1}) = (\phi(a))^{-1}$.**
For $a \in G$, $a * a^{-1} = e = a^{-1} * a$. Applying $\phi$ and using (i):
$$\phi(a) \# \phi(a^{-1}) = \phi(a * a^{-1}) = \phi(e) = \bar e$$
$$\phi(a^{-1}) \# \phi(a) = \phi(a^{-1} * a) = \phi(e) = \bar e$$
So $\phi(a^{-1})$ is an inverse of $\phi(a)$ in $\bar G$. Since inverses in a group are unique,
$$\phi(a^{-1}) = (\phi(a))^{-1} \quad \blacksquare$$$a625da3c8$, $ae9534e4a$Use e*e = e and cancellation for (i), and uniqueness of inverses for (ii); quote (i) inside (ii).$ae9534e4a$, $ab1bde906$[{"point": "Definition of homomorphism", "marks": 1}, {"point": "Proof of (i) with cancellation", "marks": 2}, {"point": "Proof of (ii) using (i) and uniqueness of inverse", "marks": 2}]$ab1bde906$::jsonb, 5, $af864ad65$written$af864ad65$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a052d0576$c70440f0-f149-410d-bce7-f65570801404$a052d0576$::uuid, $a5e2132e9$Read the edges from the adjacency matrices (vertices 1–4; entry 1 means an edge).

- **$G_1$:** $\{1,2\}, \{1,3\}, \{2,4\}, \{3,4\}$ → **4 edges**; degrees $(2, 2, 2, 2)$. It is the cycle $C_4$: $1 - 2 - 4 - 3 - 1$.
- **$G_2$:** $\{1,2\}, \{1,4\}, \{3,4\}$ → **3 edges**; degrees $(2, 1, 1, 2)$. It is the path $2 - 1 - 4 - 3$.

![G1 is a 4-cycle; G2 is a path with 3 edges](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730877/focus_fox/pyq_answers/discrete_maths/c70440f0-1.png)
*G1 is a 4-cycle; G2 is a path with 3 edges*

**Isomorphism invariants** must agree for isomorphic graphs: number of vertices, number of edges, degree sequence, existence of circuits, etc.

| Invariant | G1 | G2 |
|---|---|---|
| Vertices | 4 | 4 |
| Edges | 4 | 3 |
| Degree sequence | 2, 2, 2, 2 | 2, 2, 1, 1 |
| Contains a circuit | yes ($C_4$) | no |

The number of edges differs (4 ≠ 3), so **$G_1$ and $G_2$ are not isomorphic**.$a5e2132e9$, $a006f31e5$Convert each matrix to an edge list, then compare invariants; one differing invariant is enough to prove non-isomorphism.$a006f31e5$, $a40990a7b$[{"point": "Edges read from G1", "marks": 1}, {"point": "Edges read from G2", "marks": 1}, {"point": "Invariants compared", "marks": 2}, {"point": "Conclusion: not isomorphic", "marks": 1}]$a40990a7b$::jsonb, 5, $a23afa03b$written$a23afa03b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa8afe6ab$a57504fe-89f3-460b-9406-71eea0a05e67$aa8afe6ab$::uuid, $ab1fd1c98$For $p \rightarrow q$, the **inverse** is $\neg p \rightarrow \neg q$.

$p$: it is below freezing; $q$: it is snowing.

**Inverse:** "If it is not below freezing, then it is not snowing."$ab1fd1c98$, $aa77200c8$Inverse negates both parts without swapping them.$aa77200c8$, null, 2, $a265ad533$written$a265ad533$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3fe14911$f7280f23-8186-4c49-9243-0a8db0da38e6$a3fe14911$::uuid, $a88e2ec58$Let $B(x)$: $x$ is a bird, $F(x)$: $x$ can fly.

"Some birds cannot fly": $\exists x\,(B(x) \wedge \neg F(x))$.

**Negation:** $\neg\exists x\,(B(x) \wedge \neg F(x)) \equiv \forall x\,(\neg B(x) \vee F(x)) \equiv \forall x\,(B(x) \rightarrow F(x))$.

In English: **"All birds can fly."**$a88e2ec58$, $ae64be5c7$Use De Morgan's law for quantifiers: ¬∃ becomes ∀ and the inside is negated.$ae64be5c7$, null, 2, $a482f5df4$written$a482f5df4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a19c17104$8fac0611-6d50-4c8b-93b0-084be5fe5a2d$a19c17104$::uuid, $a082f6535$$\neg(p \vee q) \leftrightarrow r$, with $p$: today is Monday, $q$: it is raining, $r$: it is hot.

$\neg(p \vee q)$ = "today is not Monday and it is not raining" (De Morgan).

**Sentence:** "It is not the case that today is Monday or it is raining, if and only if it is hot", i.e. "Today is neither Monday nor raining if and only if it is hot."$a082f6535$, $a376ee28f$Translate ↔ as 'if and only if' and treat ¬(p ∨ q) as 'neither … nor'.$a376ee28f$, null, 2, $aaac272ae$written$aaac272ae$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abbb65e56$2e53d71e-2e57-42fc-b5d0-5b2ef239e264$abbb65e56$::uuid, $a8b1a62a9$$[(p \rightarrow q) \wedge \neg q] \rightarrow \neg p$ is the tautology behind **modus tollens** (denying the consequent):
$$\frac{p \rightarrow q, \quad \neg q}{\therefore \neg p}$$$a8b1a62a9$, $aa9e7e4de$Name the rule and show its premises and conclusion.$aa9e7e4de$, null, 2, $a8342ca05$written$a8342ca05$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a37c01e19$2a5a932a-7c8c-43b8-b839-ae5aa7920d13$a37c01e19$::uuid, $a2da85158$$R = \{(a, b) \in \mathbb{R}^2 : a > b\}$.

**Reflexive closure** $= R \cup \Delta$, where $\Delta = \{(a, a) : a \in \mathbb{R}\}$:
$$R \cup \Delta = \{(a, b) : a > b \text{ or } a = b\} = \{(a, b) : a \ge b\}$$

**Symmetric closure** $= R \cup R^{-1}$, with $R^{-1} = \{(a, b) : a < b\}$:
$$R \cup R^{-1} = \{(a, b) : a > b \text{ or } a < b\} = \{(a, b) : a \ne b\}$$$a2da85158$, $aee9a8e77$Use R ∪ Δ and R ∪ R⁻¹ and describe the result as a simple condition.$aee9a8e77$, null, 2, $a0937973c$written$a0937973c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa254b908$9d23e9a3-8fb2-41e5-8652-649688b2724d$aa254b908$::uuid, $a7bdd28ce$$$[\neg p \wedge (p \vee q)] \rightarrow q$$
$$\equiv \neg[\neg p \wedge (p \vee q)] \vee q \quad \text{(implication law: } a \rightarrow b \equiv \neg a \vee b\text{)}$$
$$\equiv [\neg\neg p \vee \neg(p \vee q)] \vee q \quad \text{(De Morgan's law)}$$
$$\equiv [p \vee (\neg p \wedge \neg q)] \vee q \quad \text{(double negation, De Morgan's law)}$$
$$\equiv [(p \vee \neg p) \wedge (p \vee \neg q)] \vee q \quad \text{(distributive law)}$$
$$\equiv [T \wedge (p \vee \neg q)] \vee q \quad \text{(negation law)}$$
$$\equiv (p \vee \neg q) \vee q \quad \text{(identity law)}$$
$$\equiv p \vee (\neg q \vee q) \quad \text{(associative law)}$$
$$\equiv p \vee T \quad \text{(negation law)}$$
$$\equiv T \quad \text{(domination law)}$$

Hence $[\neg p \wedge (p \vee q)] \rightarrow q$ is a **tautology**. (It is the basis of **disjunctive syllogism**.)$a7bdd28ce$, $a2b9b9c5f$Name a law for every line; the question asks for equivalences, so a truth table alone will not score full marks.$a2b9b9c5f$, $a36691eae$[{"point": "Implication law and De Morgan", "marks": 2}, {"point": "Distributive/negation/identity steps", "marks": 2}, {"point": "Reaching T and conclusion", "marks": 1}]$a36691eae$::jsonb, 5, $ade2d2ad2$written$ade2d2ad2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2b84f106$7f68de52-f073-4598-ac7b-39598e7d7e29$a2b84f106$::uuid, $abc0e7d76$Hypotheses: $\neg p \leftrightarrow q$, $q \rightarrow r$, $\neg r$. Conclusion: $p$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $q \rightarrow r$ | Hypothesis |
| 2 | $\neg r$ | Hypothesis |
| 3 | $\neg q$ | Modus tollens on 1, 2 |
| 4 | $\neg p \leftrightarrow q$ | Hypothesis |
| 5 | $(\neg p \rightarrow q) \wedge (q \rightarrow \neg p)$ | Biconditional equivalence on 4 |
| 6 | $\neg p \rightarrow q$ | Simplification on 5 |
| 7 | $\neg\neg p$ | Modus tollens on 6, 3 |
| 8 | $p$ | Double negation on 7 |

So the argument is **valid**. $\blacksquare$$abc0e7d76$, $ad4a9f613$Split the biconditional into two conditionals before applying modus tollens.$ad4a9f613$, null, 2.5, $a640f8d68$written$a640f8d68$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abb5a48db$6f758268-1b2d-4f88-b38f-5eacf2b764ed$abb5a48db$::uuid, $afbfcf41e$Domain: all creatures. $I(x)$: $x$ is an insect; $S(x)$: $x$ has six legs; $D(x)$: $x$ is a dragonfly; $P(x)$: $x$ is a spider.

Hypotheses: (1) $\forall x\,(I(x) \rightarrow S(x))$, (2) $\forall x\,(D(x) \rightarrow I(x))$, (3) $\forall x\,(P(x) \rightarrow \neg S(x))$.

**Conclusion 1: Dragonflies have six legs.** For arbitrary $c$:
1. $D(c) \rightarrow I(c)$ (UI on 2)
2. $I(c) \rightarrow S(c)$ (UI on 1)
3. $D(c) \rightarrow S(c)$ (hypothetical syllogism on 1, 2)
4. $\forall x\,(D(x) \rightarrow S(x))$ (universal generalisation)

**Conclusion 2: Spiders are not insects.** For arbitrary $c$:
1. $P(c) \rightarrow \neg S(c)$ (UI on 3)
2. $I(c) \rightarrow S(c)$ (UI on 1), so $\neg S(c) \rightarrow \neg I(c)$ (contrapositive)
3. $P(c) \rightarrow \neg I(c)$ (hypothetical syllogism)
4. $\forall x\,(P(x) \rightarrow \neg I(x))$ (universal generalisation)

**Relevant conclusions:** "Dragonflies have six legs" and "Spiders are not insects" (hence spiders are not dragonflies).$afbfcf41e$, $aa22d69e8$Give both conclusions with a justified derivation each; contrapositive plus hypothetical syllogism gives the spider one.$aa22d69e8$, null, 2.5, $a97f55623$written$a97f55623$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a07eb24e0$185b559a-46ec-47b3-bfe1-58ce55189dc9$a07eb24e0$::uuid, $a9284620c$Let $U = \{1, \dots, 500\}$; $A, B, C$ = multiples of 3, 7, 11.

- $|A| = \lfloor 500/3 \rfloor = 166$, $|B| = \lfloor 500/7 \rfloor = 71$, $|C| = \lfloor 500/11 \rfloor = 45$
- $|A \cap B| = \lfloor 500/21 \rfloor = 23$, $|A \cap C| = \lfloor 500/33 \rfloor = 15$, $|B \cap C| = \lfloor 500/77 \rfloor = 6$
- $|A \cap B \cap C| = \lfloor 500/231 \rfloor = 2$

**Inclusion–exclusion:**
$$|A \cup B \cup C| = 166 + 71 + 45 - 23 - 15 - 6 + 2 = 240$$

Divisible by **none** of 3, 7, 11:
$$500 - 240 = \mathbf{260}$$

![Venn diagram with counts of each region](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730842/focus_fox/pyq_answers/discrete_maths/185b559a-1.png)
*Venn diagram with counts of each region*$a9284620c$, $ae64805c0$Use lcm values (21, 33, 77, 231) for the intersections and subtract the union from 500.$ae64805c0$, null, 2.5, $aaab7c8ba$written$aaab7c8ba$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7827befc$fc75cb8b-2d7c-49df-a016-07c34973470b$a7827befc$::uuid, $a91dbc6ca$$A = \{1, 2, 3\}$, $R = \{(1,1), (1,2), (2,2), (2,3), (3,1), (3,2), (3,3)\}$.

- **Reflexive: Yes.** $(1,1), (2,2), (3,3) \in R$.
- **Symmetric: No.** $(1, 2) \in R$ but $(2, 1) \notin R$.
- **Antisymmetric: No.** $(2, 3) \in R$ and $(3, 2) \in R$ but $2 \ne 3$.
- **Transitive: No.** $(1, 2) \in R$ and $(2, 3) \in R$ but $(1, 3) \notin R$.

$$M_R = \begin{bmatrix} 1 & 1 & 0 \\ 0 & 1 & 1 \\ 1 & 1 & 1 \end{bmatrix}$$$a91dbc6ca$, $a07925fdf$Every 'No' needs a specific pair as counterexample.$a07925fdf$, null, 2.5, $a6deb86a7$written$a6deb86a7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a711efb70$39de55ec-ba7a-41e5-926c-d58fa5132ee8$a711efb70$::uuid, $ae6268034$Let $P(n)$: $\displaystyle\sum_{k=1}^{n} k\,2^k = (n - 1)\,2^{n+1} + 2$.

**Basis ($n = 1$):** LHS $= 1 \cdot 2 = 2$; RHS $= 0 \cdot 4 + 2 = 2$. ✓

**Inductive hypothesis:** assume $\sum_{k=1}^{m} k\,2^k = (m - 1)\,2^{m+1} + 2$.

**Inductive step:**
$$\sum_{k=1}^{m+1} k\,2^k = (m - 1)\,2^{m+1} + 2 + (m + 1)\,2^{m+1}$$
$$= 2^{m+1}\,[(m - 1) + (m + 1)] + 2 = 2m \cdot 2^{m+1} + 2 = m\,2^{m+2} + 2$$
$$= ((m + 1) - 1)\,2^{(m+1)+1} + 2$$

This is $P(m + 1)$. By induction, $P(n)$ holds for all positive integers $n$. $\blacksquare$$ae6268034$, $a7c924b3f$Factor out 2^(m+1) in the inductive step and rewrite the result in the exact form of P(m+1).$a7c924b3f$, null, 2.5, $a461d6dc5$written$a461d6dc5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aea2ea72a$e9b1050e-7ae7-444c-8324-5f9df15a4582$aea2ea72a$::uuid, $ad6373e33$$a_0 = 1$, $a_n = a_{n-1} + a_{n-2} + \dots + a_0 + 1$. Let $P(n)$: $a_n = 2^n$ (it also holds for $n = 0$).

**Basis ($n = 1$):** $a_1 = a_0 + 1 = 2 = 2^1$. ✓ (And $a_0 = 1 = 2^0$.)

**Strong inductive hypothesis:** assume $a_j = 2^j$ for all $0 \le j \le k$, where $k \ge 1$.

**Inductive step:**
$$a_{k+1} = a_k + a_{k-1} + \dots + a_0 + 1 = (2^k + 2^{k-1} + \dots + 2^0) + 1$$
By the geometric series sum $2^0 + 2^1 + \dots + 2^k = 2^{k+1} - 1$:
$$a_{k+1} = (2^{k+1} - 1) + 1 = 2^{k+1}$$

So $P(k + 1)$ holds. By strong induction, $a_n = 2^n$ for all $n \ge 1$. $\blacksquare$$ad6373e33$, $a30d84722$Strong induction is needed because a_(k+1) uses all earlier terms; quote the geometric sum formula.$a30d84722$, null, 2.5, $a2e969f18$written$a2e969f18$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02840c8e$49d248ef-6b67-40e9-892b-85973f49ad63$a02840c8e$::uuid, $a8c697430$Let $L(x)$: $x$ lives in Los Angeles, $B(x)$: $x$ has blue eyes, $W(x)$: $x$ will win the lottery, $R(x)$: $x$ will retire before 50.

Statement: $\forall x\,[(L(x) \wedge B(x)) \rightarrow (W(x) \wedge R(x))]$.

Negation: $\exists x\,[L(x) \wedge B(x) \wedge \neg(W(x) \wedge R(x))] \equiv \exists x\,[L(x) \wedge B(x) \wedge (\neg W(x) \vee \neg R(x))]$.

**In English:** "There is someone living in Los Angeles who has blue eyes and who will not win the lottery or will not retire before the age of 50."$a8c697430$, $a9fc16a13$Negating ∀(P → Q) gives ∃(P ∧ ¬Q); then apply De Morgan to ¬(W ∧ R).$a9fc16a13$, null, 2, $aa300afa5$written$aa300afa5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a15152454$18184a84-a87e-43b4-9c27-a7703ec7d4b0$a15152454$::uuid, $a92ae779c$Let $P(x)$: "$x$ is perfect", domain: all people.

$$\neg\forall x\, P(x) \;\equiv\; \exists x\, \neg P(x)$$

("There is someone who is not perfect.")$a92ae779c$, $afc9ec1f2$Either form is accepted; showing both with the quantifier negation law is safest.$afc9ec1f2$, null, 2, $af8aba01a$written$af8aba01a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a06da5677$63f42071-eced-4187-be80-1657b19b0e58$a06da5677$::uuid, $aa1fd4635$Let $p$: it rains (snows) today; $q$: the university will close.

Argument: $p \rightarrow q$, $\neg q$, $\therefore \neg p$.

This is **modus tollens**, based on the tautology $[(p \rightarrow q) \wedge \neg q] \rightarrow \neg p$.$aa1fd4635$, $a035e13b7$Write the argument in symbols first, then name the rule.$a035e13b7$, null, 2, $a6897ef22$written$a6897ef22$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a220a3d23$48505ee6-861e-44d8-af8e-a905ad99c072$a220a3d23$::uuid, $a671f22a6$**Method 1: laws of logic.**
$$(p \rightarrow r) \wedge (q \rightarrow r)$$
$$\equiv (\neg p \vee r) \wedge (\neg q \vee r) \quad \text{(implication law)}$$
$$\equiv (\neg p \wedge \neg q) \vee r \quad \text{(distributive law, in reverse)}$$
$$\equiv \neg(p \vee q) \vee r \quad \text{(De Morgan's law)}$$
$$\equiv (p \vee q) \rightarrow r \quad \text{(implication law)}$$

**Method 2: truth table.**

| p | q | r | p→r | q→r | (p→r)∧(q→r) | p∨q | (p∨q)→r |
|---|---|---|---|---|---|---|---|
| T | T | T | T | T | T | T | T |
| T | T | F | F | F | F | T | F |
| T | F | T | T | T | T | T | T |
| T | F | F | F | T | F | T | F |
| F | T | T | T | T | T | T | T |
| F | T | F | T | F | F | T | F |
| F | F | T | T | T | T | F | T |
| F | F | F | T | T | T | F | T |

The two final columns agree in every row, so $(p \rightarrow r) \wedge (q \rightarrow r) \equiv (p \vee q) \rightarrow r$. $\blacksquare$$a671f22a6$, $ae5ab5b1d$Either method gets full marks; with laws, name each law; with a table, show all 8 rows and compare the two columns.$ae5ab5b1d$, $a9b89dfe6$[{"point": "Correct method set up", "marks": 1}, {"point": "Correct working (laws or all 8 rows)", "marks": 3}, {"point": "Conclusion of equivalence", "marks": 1}]$a9b89dfe6$::jsonb, 5, $a24985e19$written$a24985e19$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a099731be$ddbe18e9-66c5-455d-ad36-7190e5eeda0d$a099731be$::uuid, $a394e2fa3$$$(p \wedge q) \rightarrow (p \vee q)$$
$$\equiv \neg(p \wedge q) \vee (p \vee q) \quad \text{(implication law)}$$
$$\equiv (\neg p \vee \neg q) \vee (p \vee q) \quad \text{(De Morgan's law)}$$
$$\equiv (\neg p \vee p) \vee (\neg q \vee q) \quad \text{(associative and commutative laws)}$$
$$\equiv T \vee T \quad \text{(negation law)}$$
$$\equiv T \quad \text{(domination law)}$$

So $(p \wedge q) \rightarrow (p \vee q)$ is a **tautology**. $\blacksquare$$a394e2fa3$, $afb5ca570$State the law used at each step; regroup with associative and commutative laws explicitly.$afb5ca570$, null, 2.5, $a769acd71$written$a769acd71$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acac16fb2$96bd461f-01d3-4c22-acbd-316db07a1a1c$acac16fb2$::uuid, $af345ffdf$Let $s$: I eat spicy foods; $d$: I have strange dreams; $t$: there is thunder while I sleep.

Hypotheses: $s \rightarrow d$, $t \rightarrow d$ ("I have strange dreams if there is thunder"), $\neg d$.
Conclusion: $\neg t \wedge \neg s$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $s \rightarrow d$ | Hypothesis |
| 2 | $\neg d$ | Hypothesis |
| 3 | $\neg s$ | Modus tollens on 1, 2 |
| 4 | $t \rightarrow d$ | Hypothesis |
| 5 | $\neg t$ | Modus tollens on 4, 2 |
| 6 | $\neg t \wedge \neg s$ | Conjunction on 5, 3 |

So the argument is **valid**: it did not thunder and I did not eat spicy food. $\blacksquare$$af345ffdf$, $a56f05461$Translate 'q if p' as p → q (thunder → dreams), then use modus tollens twice.$a56f05461$, $a90e40d58$[{"point": "Correct propositional translation", "marks": 1.5}, {"point": "Modus tollens steps", "marks": 2.5}, {"point": "Conjunction and conclusion", "marks": 1}]$a90e40d58$::jsonb, 5, $ae183d818$written$ae183d818$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afae8022e$105cca31-f72c-45a6-adf3-56492cab12b1$afae8022e$::uuid, $a15c27e28$Let $r$: it rains; $f$: it is foggy; $s$: the sailing race is held; $l$: the lifesaving demonstration goes on; $t$: the trophy is awarded.

Hypotheses: $(\neg r \vee \neg f) \rightarrow (s \wedge l)$, $s \rightarrow t$, $\neg t$. Conclusion: $r$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $\neg t$ | Hypothesis |
| 2 | $s \rightarrow t$ | Hypothesis |
| 3 | $\neg s$ | Modus tollens on 1, 2 |
| 4 | $\neg s \vee \neg l$ | Addition on 3 |
| 5 | $\neg(s \wedge l)$ | De Morgan's law on 4 |
| 6 | $(\neg r \vee \neg f) \rightarrow (s \wedge l)$ | Hypothesis |
| 7 | $\neg(\neg r \vee \neg f)$ | Modus tollens on 6, 5 |
| 8 | $r \wedge f$ | De Morgan's law and double negation on 7 |
| 9 | $r$ | Simplification on 8 |

So the hypotheses imply "It rained". $\blacksquare$$a15c27e28$, $abc8db02b$The key step is turning ¬s into ¬(s ∧ l) by addition and De Morgan, so modus tollens applies to the first hypothesis.$abc8db02b$, $a791019f9$[{"point": "Translation into propositions", "marks": 1}, {"point": "Modus tollens to get ¬s", "marks": 1}, {"point": "Addition/De Morgan to get ¬(s∧l)", "marks": 1.5}, {"point": "Modus tollens, De Morgan, simplification to r", "marks": 1.5}]$a791019f9$::jsonb, 5, $a311908f5$written$a311908f5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a28476f49$2c40ad1b-92b7-49f9-b84a-0c1399d25470$a28476f49$::uuid, $aecefcb81$Let $P(n)$: $21 \mid 4^{n+1} + 5^{2n-1}$, for $n \ge 1$. Let $f(n) = 4^{n+1} + 5^{2n-1}$.

**Basis ($n = 1$):** $f(1) = 4^2 + 5^1 = 16 + 5 = 21$, divisible by 21. ✓

**Inductive hypothesis:** assume $21 \mid f(k)$, i.e. $4^{k+1} + 5^{2k-1} = 21m$ for some integer $m$.

**Inductive step:**
$$f(k+1) = 4^{k+2} + 5^{2k+1} = 4 \cdot 4^{k+1} + 25 \cdot 5^{2k-1}$$
$$= 4 \cdot 4^{k+1} + (4 + 21) \cdot 5^{2k-1}$$
$$= 4\,(4^{k+1} + 5^{2k-1}) + 21 \cdot 5^{2k-1}$$
$$= 4 \cdot 21m + 21 \cdot 5^{2k-1} = 21\,(4m + 5^{2k-1})$$

So $21 \mid f(k+1)$. By mathematical induction, $21 \mid 4^{n+1} + 5^{2n-1}$ for every positive integer $n$. $\blacksquare$

Check: $f(2) = 64 + 125 = 189 = 21 \times 9$.$aecefcb81$, $abd8abcea$Write 25 = 4 + 21 to make f(k) appear; state the basis at n = 1 (n is a positive integer).$abd8abcea$, $a0f42f19b$[{"point": "Basis n = 1", "marks": 1}, {"point": "Inductive hypothesis", "marks": 1}, {"point": "Algebra using 25 = 4 + 21", "marks": 2}, {"point": "Conclusion", "marks": 1}]$a0f42f19b$::jsonb, 5, $ae144cd16$written$ae144cd16$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3a488674$6e6028ff-872b-41f3-a6f6-62766b61d369$a3a488674$::uuid, $a5e2c49d4$Let $P, F, C$ be the sets of students who took PASCAL, FORTRAN and C. $|U| = 2504$.

**Inclusion–exclusion:**
$$|P \cup F \cup C| = |P| + |F| + |C| - |P \cap F| - |F \cap C| - |P \cap C| + |P \cap F \cap C|$$
$$= 1876 + 999 + 345 - 876 - 231 - 290 + 189 = 2012$$

**Students who took none of the three:**
$$2504 - 2012 = \mathbf{492}$$$a5e2c49d4$, $a8c1aa6f0$Write the three-set inclusion–exclusion formula first, then substitute; subtract the union from the total.$a8c1aa6f0$, null, 2.5, $ac64473e5$written$ac64473e5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae6583b9f$fa2b1e9d-1341-46c9-abee-d54844240842$ae6583b9f$::uuid, $a8086caaa$Let $P(n)$: $1 + 2 + \dots + n = \dfrac{n(n+1)}{2}$.

**Basis ($n = 1$):** LHS $= 1$, RHS $= \frac{1 \cdot 2}{2} = 1$. ✓

**Inductive hypothesis:** assume $1 + 2 + \dots + k = \dfrac{k(k+1)}{2}$.

**Inductive step:** add $k + 1$ to both sides:
$$1 + 2 + \dots + k + (k + 1) = \frac{k(k+1)}{2} + (k + 1) = \frac{(k+1)(k + 2)}{2}$$

This is $P(k+1)$. By mathematical induction, $P(n)$ is true for every positive integer $n$. $\blacksquare$$a8086caaa$, $ac2a5bc13$Factor out (k + 1) in the inductive step to match the form of P(k + 1).$ac2a5bc13$, null, 2.5, $a20ea982c$written$a20ea982c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af8024ac9$972150db-85a9-4a94-87a4-0ab675cdd4d8$af8024ac9$::uuid, $acaa92569$Let $H(x)$: "$x$ is honest", domain: all people.

$$\neg\forall x\, H(x) \equiv \exists x\, \neg H(x)$$

("There is a person who is not honest.")$acaa92569$, $a1fdbf591$Show the negated universal and its equivalent existential form.$a1fdbf591$, null, 2, $a1313f354$written$a1313f354$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a263ee292$26937fd7-8d5c-498c-a08e-3375346c70d6$a263ee292$::uuid, $a772233c6$Put $a = \neg p$ and $b = \neg q$. The tautology becomes
$$[(a \rightarrow b) \wedge a] \rightarrow b$$
which is **modus ponens**: from $\neg p \rightarrow \neg q$ and $\neg p$, conclude $\neg q$.$a772233c6$, $a550c61bb$Do not be misled by the negations: the form 'p → q, p, therefore q' is modus ponens.$a550c61bb$, null, 2, $a09dfa8c0$written$a09dfa8c0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aad5f1bcc$0d1a478c-551f-4a6e-9012-942d58393aa6$aad5f1bcc$::uuid, $aed3769ce$"$q$ is sufficient for $p$" means $q \rightarrow p$. Here:
- Original: "If you were born in India, then you are a citizen of this country."

**Converse:** "If you are a citizen of this country, then you were born in India."$aed3769ce$, $a5745accf$First rewrite 'sufficient' as 'if … then', then swap hypothesis and conclusion.$a5745accf$, null, 2, $a7cb78072$written$a7cb78072$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad9b98775$f7ff62ac-aae5-40e1-8980-09f0305a24f2$ad9b98775$::uuid, $ab30815b1$Elements are related exactly when they lie in the same block: $R = (A_1 \times A_1) \cup (A_2 \times A_2) \cup (A_3 \times A_3)$.

$$R = \{(a,a), (a,b), (b,a), (b,b), (c,c), (d,d), (d,e), (e,d), (e,e)\}$$

($4 + 1 + 4 = 9$ ordered pairs.)$ab30815b1$, $a43d71816$Each block of size k contributes k² pairs, including the diagonal pairs.$a43d71816$, null, 2, $a3580bd0d$written$a3580bd0d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abea41d17$126aca4d-2958-4d69-800a-745337fb25ce$abea41d17$::uuid, $a3f3d190b$Let $A$ = multiples of 7, $B$ = multiples of 11 in $\{1, \dots, 1000\}$.

- $|A| = \lfloor 1000/7 \rfloor = 142$, $|B| = \lfloor 1000/11 \rfloor = 90$, $|A \cap B| = \lfloor 1000/77 \rfloor = 12$.

$$|A \cup B| = 142 + 90 - 12 = \mathbf{220}$$$a3f3d190b$, $a2a91bd2d$Use the floor function and subtract the multiples of lcm(7, 11) = 77.$a2a91bd2d$, null, 2, $a7f90b739$written$a7f90b739$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a03dda238$d3bc2985-f7fa-42d4-9b5c-cf72d7ecd098$a03dda238$::uuid, $a77307f9a$**Normal subgroup:** a subgroup $H$ of a group $G$ is **normal** ($H \trianglelefteq G$) if $gH = Hg$ for every $g \in G$, equivalently $g h g^{-1} \in H$ for all $g \in G$, $h \in H$.

**Example:** in $S_3$, the alternating group $A_3 = \{e, (1\,2\,3), (1\,3\,2)\}$ is normal (it has index 2). Also, every subgroup of an abelian group is normal, e.g. $2\mathbb{Z}$ in $(\mathbb{Z}, +)$.$a77307f9a$, $ae0662d72$Give the definition gHg⁻¹ ⊆ H (or gH = Hg) and a concrete example.$ae0662d72$, null, 2, $a8b677c78$written$a8b677c78$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43e0e118$c95dfaba-4107-4837-896b-9fe521041fbd$a43e0e118$::uuid, $abbbf57ef$$a_n - 5a_{n-1} + 6a_{n-2} = 0$. Characteristic equation:
$$r^2 - 5r + 6 = 0 \Rightarrow (r - 2)(r - 3) = 0 \Rightarrow r = 2, 3$$

**General solution:** $a_n = C_1\, 2^n + C_2\, 3^n$ ($C_1, C_2$ fixed by initial conditions).$abbbf57ef$, $a748f167e$Distinct roots r₁, r₂ give C₁r₁ⁿ + C₂r₂ⁿ.$a748f167e$, null, 2, $a9417b5d5$written$a9417b5d5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab633fcd9$ca9c368c-aad6-4e13-a4f3-bb186dd36c19$ab633fcd9$::uuid, $a282a9398$$f = \begin{pmatrix} 1 & 2 & 3 & 4 & 5 & 6 & 7 \\ 5 & 1 & 3 & 2 & 4 & 7 & 6 \end{pmatrix}$

**Cycles:** $1 \to 5 \to 4 \to 2 \to 1$, $3 \to 3$, $6 \to 7 \to 6$. So $f = (1\,5\,4\,2)(6\,7)$.

A $k$-cycle is a product of $k - 1$ transpositions:
$(1\,5\,4\,2) = (1\,2)(1\,4)(1\,5)$ (3 transpositions), $(6\,7)$ (1 transposition).

Total $= 3 + 1 = 4$ transpositions, which is even, so **$f$ is an even permutation**.$a282a9398$, $a71bfa49b$Write f as disjoint cycles first and add up (length − 1) for each cycle.$a71bfa49b$, null, 2, $a8ab6b906$written$a8ab6b906$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a97addc65$f684e751-f728-4db0-a864-d1fbc1d4f7f2$a97addc65$::uuid, $afed064b7$$G = \{1, -1, i, -i\}$ under multiplication (order 4).

- $i^1 = i$, $i^2 = -1$, $i^3 = -i$, $i^4 = 1$: all four elements, so $i$ is a generator.
- $(-i)^1 = -i$, $(-i)^2 = -1$, $(-i)^3 = i$, $(-i)^4 = 1$: $-i$ is a generator.
- $1$ has order 1, and $-1$ has order 2 ($(-1)^2 = 1$), so they are not generators.

**Generators:** $i$ and $-i$. The group is cyclic.$afed064b7$, $aa6ce4dfc$Compute successive powers; a generator must have order equal to |G| = 4.$aa6ce4dfc$, null, 2, $aef52ed13$written$aef52ed13$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4dc33170$8f262ef0-e15c-403a-8e6c-e4ff3e16f6f6$a4dc33170$::uuid, $a9b96305f$$R = \{(a, b) \in \mathbb{R}^2 : a < b\}$.

- **Complement** $R^c = \mathbb{R}^2 - R = \{(a, b) : a \ge b\}$.
- **Inverse** $R^{-1} = \{(b, a) : a < b\} = \{(a, b) : a > b\}$.$a9b96305f$, $aba851b32$The complement of < is ≥ (not >); the inverse of < is >.$aba851b32$, null, 2, $a4e2e86e4$written$a4e2e86e4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a286e0343$48ccde6c-5105-41c1-ba8e-40b57d649d65$a286e0343$::uuid, $ad90ce839$Poset $(S, \mid)$ with $S = \{2, 4, 6, 9, 12, 18, 27, 36, 48, 60, 72\}$.

Covering pairs: $2 \to 4, 6$; $4 \to 12$; $6 \to 12, 18$; $9 \to 18, 27$; $12 \to 36, 48, 60$; $18 \to 36$; $36 \to 72$.

![Hasse diagram of the poset](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730857/focus_fox/pyq_answers/discrete_maths/48ccde6c-1.png)
*Hasse diagram of the poset*

| Part | Question | Answer | Reason |
|---|---|---|---|
| (i) | Maximal elements | 27, 48, 60, 72 | none of them divides another element of S |
| (ii) | Minimal elements | 2, 9 | no other element of S divides them |
| (iii) | Greatest element? | No | there are 4 maximal elements (e.g. 27 ∤ 72) |
| (iv) | Least element? | No | 2 and 9 are both minimal and incomparable |
| (v) | Upper bounds of {2, 9} | 18, 36, 72 | elements divisible by both 2 and 9, i.e. by 18 |
| (vi) | LUB of {2, 9} | 18 | least of 18, 36, 72 (18 divides the others) |
| (vii) | Lower bounds of {60, 72} | 2, 4, 6, 12 | elements dividing both 60 and 72 |
| (viii) | GLB of {60, 72} | 12 | greatest of 2, 4, 6, 12 (all divide 12) |$ad90ce839$, $ac5244753$Draw the Hasse diagram first and read each answer from it; give a one-line reason for every part.$ac5244753$, $a6996ba59$[{"point": "Hasse diagram / covering relations", "marks": 1}, {"point": "Maximal and minimal elements", "marks": 1}, {"point": "Greatest and least elements", "marks": 1}, {"point": "Upper bounds and LUB", "marks": 1}, {"point": "Lower bounds and GLB", "marks": 1}]$a6996ba59$::jsonb, 5, $a0df092e9$written$a0df092e9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa4638bb3$73cedb78-4ce8-4114-94f1-a974d4023ee9$aa4638bb3$::uuid, $ac15d7148$$R = \{(a, b) \in \mathbb{Z} \times \mathbb{Z} : a \equiv b \pmod 5\}$, i.e. $5 \mid (a - b)$.

1. **Reflexive:** $a - a = 0 = 5 \cdot 0$, so $a \equiv a \pmod 5$.
2. **Symmetric:** if $a - b = 5k$ then $b - a = 5(-k)$, so $b \equiv a \pmod 5$.
3. **Transitive:** if $a - b = 5k$ and $b - c = 5l$, then $a - c = 5(k + l)$, so $a \equiv c \pmod 5$.

Hence $R$ is an **equivalence relation**.

**Equivalence classes.** By the division algorithm, every integer is $5q + r$ with $r \in \{0, 1, 2, 3, 4\}$, and $a\,R\,r$. So there are exactly 5 classes:

| Class | Elements |
|---|---|
| [0] | {…, −10, −5, 0, 5, 10, …} |
| [1] | {…, −9, −4, 1, 6, 11, …} |
| [2] | {…, −8, −3, 2, 7, 12, …} |
| [3] | {…, −7, −2, 3, 8, 13, …} |
| [4] | {…, −6, −1, 4, 9, 14, …} |

They are pairwise disjoint and their union is $\mathbb{Z}$, so they form a partition of $\mathbb{Z}$.$ac15d7148$, $a0199621d$Prove the three properties with k and l, then list all five classes including negative members.$a0199621d$, $aadce846d$[{"point": "Reflexive", "marks": 1}, {"point": "Symmetric", "marks": 1}, {"point": "Transitive", "marks": 1}, {"point": "Five equivalence classes listed", "marks": 2}]$aadce846d$::jsonb, 5, $a2219d3a5$written$a2219d3a5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a40eb2da7$f641653d-9885-4dba-9778-9c7b9122bf2b$a40eb2da7$::uuid, $a6381a108$$$a_n - 6a_{n-1} + 9a_{n-2} = 0, \quad a_0 = 1, \; a_1 = 6$$

Let $G(z) = \sum_{n \ge 0} a_n z^n$. Multiply by $z^n$ and sum for $n \ge 2$:
$$[G(z) - a_0 - a_1 z] - 6z\,[G(z) - a_0] + 9z^2 G(z) = 0$$
$$G(z)(1 - 6z + 9z^2) = a_0 + (a_1 - 6a_0)z = 1 + (6 - 6)z = 1$$
$$G(z) = \frac{1}{(1 - 3z)^2}$$

Using $\dfrac{1}{(1 - az)^2} = \sum_{n \ge 0} (n + 1) a^n z^n$:
$$a_n = (n + 1)\, 3^n$$

**Check:** $a_0 = 1$, $a_1 = 6$, $a_2 = 27 = 6(6) - 9(1)$ ✓, $a_3 = 108 = 6(27) - 9(6)$ ✓.$a6381a108$, $a8cd7a8d0$Simplify the numerator carefully; here it collapses to 1, leaving a standard series.$a8cd7a8d0$, $a950abdd2$[{"point": "GF equation from the recurrence", "marks": 2}, {"point": "G(z) = 1/(1−3z)²", "marks": 1}, {"point": "Expansion and a_n = (n+1)3^n", "marks": 1.5}, {"point": "Check", "marks": 0.5}]$a950abdd2$::jsonb, 5, $aa84c18ae$written$aa84c18ae$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aac39b39a$22597cfa-161d-41bb-841e-ab5a8a1368e6$aac39b39a$::uuid, $ae0684d3a$$$a_n = 3a_{n-1} + 4^n \;(n \ge 1), \quad a_0 = 1$$

Let $G(z) = \sum_{n \ge 0} a_n z^n$. Multiply by $z^n$ and sum for $n \ge 1$:
$$G(z) - a_0 = 3z\,G(z) + \sum_{n \ge 1} 4^n z^n = 3z\,G(z) + \frac{1}{1 - 4z} - 1$$
With $a_0 = 1$:
$$G(z)(1 - 3z) = \frac{1}{1 - 4z} \Rightarrow G(z) = \frac{1}{(1 - 3z)(1 - 4z)}$$

**Partial fractions:** $\dfrac{1}{(1 - 3z)(1 - 4z)} = \dfrac{A}{1 - 4z} + \dfrac{B}{1 - 3z}$, so $1 = A(1 - 3z) + B(1 - 4z)$.
- $z = \frac14$: $1 = \frac14 A \Rightarrow A = 4$.
- $z = \frac13$: $1 = -\frac13 B \Rightarrow B = -3$.

$$G(z) = \frac{4}{1 - 4z} - \frac{3}{1 - 3z} = \sum (4 \cdot 4^n - 3 \cdot 3^n) z^n$$

$$a_n = 4^{n+1} - 3^{n+1}$$

**Check:** $a_0 = 4 - 3 = 1$, $a_1 = 16 - 9 = 7 = 3(1) + 4$ ✓, $a_2 = 64 - 27 = 37 = 3(7) + 16$ ✓.$ae0684d3a$, $ababe77e6$The sum of 4ⁿzⁿ from n = 1 is 1/(1 − 4z) − 1; missing the −1 is the common slip.$ababe77e6$, $ac72d497b$[{"point": "GF equation", "marks": 2}, {"point": "G(z) closed form", "marks": 1}, {"point": "Partial fractions", "marks": 1}, {"point": "a_n = 4^(n+1) − 3^(n+1)", "marks": 1}]$ac72d497b$::jsonb, 5, $ac72f0048$written$ac72f0048$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a57beb21c$34ec8228-e3e9-45a5-9c0e-7d6e3e9e7240$a57beb21c$::uuid, $a0e5383c9$$$a_n = 4a_{n-1} - 4a_{n-2} + n\,2^n$$

**Step 1: homogeneous part.** $r^2 - 4r + 4 = 0 \Rightarrow (r - 2)^2 = 0 \Rightarrow r = 2$ (multiplicity 2).
$$a_n^{(h)} = (C_1 + C_2 n)\, 2^n$$

**Step 2: particular solution.** $F(n) = n\,2^n$: 2 is a root of multiplicity $m = 2$, so try
$$a_n^{(p)} = n^2 (An + B)\, 2^n$$

Write $a_n^{(p)} = 2^n g(n)$ with $g(n) = An^3 + Bn^2$. Substituting and dividing by $2^n$:
$$g(n) - 2g(n-1) + g(n-2) = n$$
Using $n^3 - 2(n-1)^3 + (n-2)^3 = 6n - 6$ and $n^2 - 2(n-1)^2 + (n-2)^2 = 2$:
$$A(6n - 6) + 2B = n$$
Compare coefficients: $6A = 1 \Rightarrow A = \frac16$; $-6A + 2B = 0 \Rightarrow B = \frac12$.
$$a_n^{(p)} = \left(\frac{n^3}{6} + \frac{n^2}{2}\right) 2^n = \frac{n^2(n + 3)}{6}\, 2^n$$

**Step 3: general solution.**
$$a_n = \left(C_1 + C_2 n + \frac{n^2}{2} + \frac{n^3}{6}\right) 2^n$$

**Check** ($C_1 = C_2 = 0$, $n = 2$): $a_0 = 0$, $a_1 = \frac{4}{6} \cdot 2 = \frac43$, $a_2 = \frac{20}{6} \cdot 4 = \frac{40}{3}$; $4a_1 - 4a_0 + 2 \cdot 4 = \frac{16}{3} + 8 = \frac{40}{3}$ ✓.$a0e5383c9$, $aa2b039c5$Because 2 is a double root, multiply the trial (An + B)2ⁿ by n²; forgetting this factor is the classic error.$aa2b039c5$, $a09c876f1$[{"point": "Characteristic root 2 (double) and homogeneous solution", "marks": 1.5}, {"point": "Correct trial form n²(An+B)2^n", "marks": 1}, {"point": "Solving A = 1/6, B = 1/2", "marks": 1.5}, {"point": "General solution", "marks": 1}]$a09c876f1$::jsonb, 5, $a6ea428ea$written$a6ea428ea$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4cbe33aa$4baf1d07-4686-4c63-82b6-1c9b17db25c0$a4cbe33aa$::uuid, $a266436cb$$A = \{1, 2, 3, 4\}$, $R = \{(1,4), (2,1), (2,3), (3,1), (3,4), (4,3)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730859/focus_fox/pyq_answers/discrete_maths/4baf1d07-1.png)
*Digraph of R*

**Warshall:** $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$.

```
W0 = M_R      W1 (k=1)      W2 (k=2)      W3 (k=3)      W4 (k=4)
0 0 0 1       0 0 0 1       0 0 0 1       0 0 0 1       1 0 1 1
1 0 1 0       1 0 1 1       1 0 1 1       1 0 1 1       1 0 1 1
1 0 0 1       1 0 0 1       1 0 0 1       1 0 0 1       1 0 1 1
0 0 1 0       0 0 1 0       0 0 1 0       1 0 1 1       1 0 1 1
```

- $k = 1$: column 1 has rows $\{2, 3\}$; row 1 has column $\{4\}$. Add $(2,4)$; $(3,4)$ already there.
- $k = 2$: column 2 is all 0. No change.
- $k = 3$: column 3 has rows $\{2, 4\}$; row 3 has columns $\{1, 4\}$. Add $(4,1), (4,4)$.
- $k = 4$: column 4 has rows $\{1, 2, 3, 4\}$; row 4 has columns $\{1, 3, 4\}$. Add $(1,1), (1,3), (3,3)$.

**Transitive closure:**
$$R^* = \{(1,1), (1,3), (1,4), (2,1), (2,3), (2,4), (3,1), (3,3), (3,4), (4,1), (4,3), (4,4)\}$$
(Every vertex reaches 1, 3 and 4; no vertex reaches 2.)$a266436cb$, $a37177828$Show each W_k and which pairs are added; a final answer without intermediate matrices loses most marks.$a37177828$, $a87a8ef34$[{"point": "Initial matrix", "marks": 1}, {"point": "Correct W1–W4", "marks": 3}, {"point": "Final closure", "marks": 1}]$a87a8ef34$::jsonb, 5, $aa04a640c$written$aa04a640c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aee8ba38e$0635154d-6c34-47b3-969a-6903d3f1f16f$aee8ba38e$::uuid, $aa715cc08$Let $a$: Ajaya learns DM; $b$: Bijaya learns Calculus; $c$: Chinmay learns Calculus; $d$: Deb learns Calculus.

Hypotheses: $a \rightarrow (b \vee c)$, $b \rightarrow \neg a$, $d \rightarrow \neg c$. Conclusion: $a \rightarrow \neg d$.

Use a **conditional proof**: assume $a$ and derive $\neg d$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $a$ | Assumption (for conditional proof) |
| 2 | $a \rightarrow (b \vee c)$ | Hypothesis |
| 3 | $b \vee c$ | Modus ponens on 1, 2 |
| 4 | $b \rightarrow \neg a$ | Hypothesis |
| 5 | $a \rightarrow \neg b$ | Contrapositive of 4 |
| 6 | $\neg b$ | Modus ponens on 1, 5 |
| 7 | $c$ | Disjunctive syllogism on 3, 6 |
| 8 | $d \rightarrow \neg c$ | Hypothesis |
| 9 | $c \rightarrow \neg d$ | Contrapositive of 8 |
| 10 | $\neg d$ | Modus ponens on 7, 9 |
| 11 | $a \rightarrow \neg d$ | Conditional proof (1–10) |

Hence the argument is **valid**. $\blacksquare$$aa715cc08$, $a768f1af4$Assume the hypothesis of the conclusion (a) and derive ¬d; mention the conditional-proof rule at the end.$a768f1af4$, $a03e4c21f$[{"point": "Propositional translation", "marks": 1}, {"point": "Conditional proof set-up", "marks": 1}, {"point": "Correct chain with named rules", "marks": 2}, {"point": "Conclusion", "marks": 1}]$a03e4c21f$::jsonb, 5, $af9809cc3$written$af9809cc3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa3d81728$b57cec5a-201b-45af-bd6e-591a1e1649dc$aa3d81728$::uuid, $a05b49f18$**Zero divisor:** in a commutative ring $R$, a non-zero element $a$ is a zero divisor if $a \cdot b = 0$ for some non-zero $b \in R$.

**In $(\mathbb{Z}_8, +_8, \times_8)$:** check products of non-zero elements.

| a | non-zero b with a·b ≡ 0 (mod 8) | zero divisor? |
|---|---|---|
| 1 | none | no (unit) |
| 2 | 4 (2·4 = 8) | yes |
| 3 | none (3·3 = 9 ≡ 1) | no (unit) |
| 4 | 2, 4, 6 (4·2 = 8, 4·4 = 16, 4·6 = 24) | yes |
| 5 | none (5·5 = 25 ≡ 1) | no (unit) |
| 6 | 4 (6·4 = 24) | yes |
| 7 | none (7·7 = 49 ≡ 1) | no (unit) |

**Zero divisors of $\mathbb{Z}_8$:** $\{2, 4, 6\}$, exactly the non-zero elements with $\gcd(a, 8) > 1$.$a05b49f18$, $ad47ba442$Use the rule 'a ≠ 0 is a zero divisor in Zₙ iff gcd(a, n) > 1' and show a partner b for each.$ad47ba442$, $a21cb0a74$[{"point": "Definition", "marks": 1.5}, {"point": "Systematic check of elements", "marks": 2}, {"point": "Zero divisors 2, 4, 6", "marks": 1.5}]$a21cb0a74$::jsonb, 5, $abcf8b55e$written$abcf8b55e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a62807956$4c7ab2ac-e886-46af-a4a5-fa70dd18e908$a62807956$::uuid, $a531c4c9e$$1 < x \le 5$ means "$1 < x$ and ($x < 5$ or $x = 5$)".

$$p \wedge (q \vee r)$$$a531c4c9e$, $a9d0c7b30$≤ is 'less than OR equal', so q ∨ r is needed inside.$a9d0c7b30$, null, 2, $a2f2e2fce$written$a2f2e2fce$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a724056d1$772574e6-0ea5-40c7-b547-ab236b8d3c82$a724056d1$::uuid, $a26204fd5$Domain: all real numbers.

**(i) $\exists x\,(x^2 = 2)$: True.** $x = \sqrt2$ is real and $(\sqrt2)^2 = 2$.

**(ii) $\forall x\,(2x \ge x)$: False.** $2x \ge x \iff x \ge 0$; counterexample $x = -1$: $2(-1) = -2 < -1$.$a26204fd5$, $a00c49322$One witness proves an existential; one counterexample disproves a universal.$a00c49322$, null, 2, $aed40a3be$written$aed40a3be$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0152e19d$136527b9-df56-4821-8706-cc2e483b222b$a0152e19d$::uuid, $a43abef9b$$p$: this computer program has a logical error; $q$: it is being run with an incomplete data set.

Statement: $p \vee q$. By De Morgan's law, $\neg(p \vee q) \equiv \neg p \wedge \neg q$.

**Negation:** "This computer program does not have a logical error and it is not being run with an incomplete data set."$a43abef9b$, $ac8980421$De Morgan turns 'or' into 'and' when negating.$ac8980421$, null, 2, $a241b3ce6$written$a241b3ce6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad4bb42ba$0e72c8dd-b55f-4cc5-a519-a0816451af1b$ad4bb42ba$::uuid, $a89fef9bc$$p$: it is hotter than 40 degrees today; $q$: the pollution is dangerous.

Argument: $p \vee q$, $\neg p$, $\therefore q$.

This is **disjunctive syllogism**, based on the tautology $[(p \vee q) \wedge \neg p] \rightarrow q$.$a89fef9bc$, $aa94a66aa$Write the argument symbolically, then name the rule.$aa94a66aa$, null, 2, $a08d9b5f5$written$a08d9b5f5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac9a7fd6c$a6a5263a-6a73-423d-8e25-f92317935da7$ac9a7fd6c$::uuid, $aa16f7f1b$"$p$ only if $q$" means $p \rightarrow q$.
- $p$: an integer is divisible by 5; $q$: it is divisible by 15.
- Statement: "If an integer is divisible by 5, then it is divisible by 15."

**Inverse ($\neg p \rightarrow \neg q$):** "If an integer is not divisible by 5, then it is not divisible by 15."$aa16f7f1b$, $af5911b57$'p only if q' is p → q (not q → p); then negate both parts without swapping.$af5911b57$, null, 2, $a6a585f83$written$a6a585f83$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a57af029b$82b804de-90ca-4838-ae68-12e73db90b86$a57af029b$::uuid, $ac8a7c277$"$p$ is sufficient for $q$" means "if $p$ then $q$".

$$p \rightarrow q$$$ac8a7c277$, $a8eb279c5$Sufficient condition = hypothesis of the implication; necessary condition = conclusion.$a8eb279c5$, null, 2, $a8c43d49b$written$a8c43d49b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6f7073b1$9a3bf827-c72f-4c3a-8d8c-fb847939a376$a6f7073b1$::uuid, $a1b8e7b45$Let $p$: it rains; $q$: the prices of vegetables go up.

Argument: $p \rightarrow q$, $q$, $\therefore p$, i.e. $[(p \rightarrow q) \wedge q] \rightarrow p$.

When $p = F$, $q = T$: both premises are true but the conclusion is false, so the form is **not a tautology**.

**The argument is invalid** (fallacy of affirming the conclusion): prices can rise for other reasons.$a1b8e7b45$, $a4413fe54$Show the single row (p false, q true) that breaks the argument and name the fallacy.$a4413fe54$, null, 2, $a80ae5895$written$a80ae5895$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43eb610d$dec8f02d-9ae5-4863-9af1-b3b26e372fb9$a43eb610d$::uuid, $af51f774d$$|A| = 3$, so $|A \times A| = 9$.

- Reflexive relations: $2^{n^2 - n} = 2^6 = 64$.
- Symmetric relations: $2^{n(n+1)/2} = 2^6 = 64$.
- Both reflexive and symmetric: $2^{n(n-1)/2} = 2^3 = 8$.

By inclusion–exclusion:
$$|\text{reflexive or symmetric}| = 64 + 64 - 8 = \mathbf{120}$$$af51f774d$, $ae789f199$'Or' needs inclusion–exclusion: subtract the relations that are both.$ae789f199$, null, 2, $ab67b725c$written$ab67b725c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a65868fff$10144619-7f59-4b52-8db4-7a41d351cc97$a65868fff$::uuid, $a4ffc3b0d$Domain: all integers.

$$\exists x\,(P(x) \wedge Q(x))$$

("There is an integer that is odd and prime.")$a4ffc3b0d$, $ab92411aa$Use ∧ with ∃; ∃x(P(x) → Q(x)) would be the wrong translation.$ab92411aa$, null, 2, $a9a5b0322$written$a9a5b0322$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2369e57e$49ff7440-6648-4de9-bc5b-75cbf1f0b7a3$a2369e57e$::uuid, $a91e220d4$For a propositional function $P(n)$ over positive integers, mathematical induction is the rule of inference
$$[P(1) \wedge \forall k\,(P(k) \rightarrow P(k+1))] \rightarrow \forall n\, P(n)$$
where the domain is the positive integers.

- $P(1)$: basis step.
- $\forall k\,(P(k) \rightarrow P(k+1))$: inductive step.$a91e220d4$, $ac9f64f0b$Write the full implication with quantifiers and label the basis and inductive step.$ac9f64f0b$, null, 2, $af5b18b25$written$af5b18b25$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae888a8cd$4e98a232-a9af-4c4a-a4d7-a63ac738f3c1$ae888a8cd$::uuid, $ad076de7f$**No, they are not equivalent.**

Take $p = F$, $q = F$, $r = T$:
- $p \wedge (q \vee r) = F \wedge T = F$
- $(p \wedge q) \vee r = F \vee T = T$

Full truth table:

| p | q | r | q∨r | p∧(q∨r) | p∧q | (p∧q)∨r |
|---|---|---|---|---|---|---|
| T | T | T | T | T | T | T |
| T | T | F | T | T | T | T |
| T | F | T | T | T | F | T |
| T | F | F | F | F | F | F |
| F | T | T | T | F | F | **T** |
| F | T | F | T | F | F | F |
| F | F | T | T | F | F | **T** |
| F | F | F | F | F | F | F |

The columns differ in two rows, so the statements are **not logically equivalent**.

> **Note:** The correct distributive law is $p \wedge (q \vee r) \equiv (p \wedge q) \vee (p \wedge r)$.$ad076de7f$, $acbde4ede$Point to a specific row where the two columns differ.$acbde4ede$, null, 2.5, $ab3d5de99$written$ab3d5de99$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a40f93e63$40a8db2a-e6c2-496d-aa37-95eca77eeaf4$a40f93e63$::uuid, $a1763a6ef$Let $u$: the system software is being upgraded; $a$: users can access the file system; $s$: users can save new files.

Specifications: (1) $u \rightarrow \neg a$, (2) $a \rightarrow s$, (3) $\neg s \rightarrow \neg u$.

**Consistent** means some assignment makes all three true.

Try $u = F$, $a = T$, $s = T$:
- (1) $F \rightarrow F$ = T
- (2) $T \rightarrow T$ = T
- (3) $F \rightarrow T$ = T

All three are true, so **the specifications are consistent**.

| u | a | s | u→¬a | a→s | ¬s→¬u | all true? |
|---|---|---|---|---|---|---|
| T | T | T | F | T | T | no |
| T | T | F | F | F | F | no |
| T | F | T | T | T | T | **yes** |
| T | F | F | T | T | F | no |
| F | T | T | T | T | T | **yes** |
| F | T | F | T | F | T | no |
| F | F | T | T | T | T | **yes** |
| F | F | F | T | T | T | **yes** |$a1763a6ef$, $ad172b8ed$One assignment making every specification true is enough; show it explicitly.$ad172b8ed$, null, 2.5, $a283625c6$written$a283625c6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8887e698$94a127b7-b7ff-4b03-a13f-cb3d0f8af891$a8887e698$::uuid, $a7e522dab$Let $A(x)$: "$x$ has a good attitude", domain: students in this class.

Original: $\exists x\, \neg A(x)$.

**Negation:**
$$\neg\exists x\, \neg A(x) \equiv \forall x\, \neg\neg A(x) \equiv \forall x\, A(x)$$

**In English:** "Every student in this class has a good attitude."$a7e522dab$, $a21eb0347$Apply the quantifier negation law, then remove the double negation.$a21eb0347$, null, 2.5, $afc2a5a44$written$afc2a5a44$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aebb713a2$1fa5ac91-2c1b-4398-81c1-77d842188937$aebb713a2$::uuid, $a5946487a$Premises: $p \rightarrow q$ and $\neg(p \vee r)$. Conclusion: $\neg p$.

| p | q | r | p→q | p∨r | ¬(p∨r) | ¬p |
|---|---|---|---|---|---|---|
| T | T | T | T | T | F | F |
| T | T | F | T | T | F | F |
| T | F | T | F | T | F | F |
| T | F | F | F | T | F | F |
| F | T | T | T | T | F | T |
| F | T | F | T | F | **T** | **T** |
| F | F | T | T | T | F | T |
| F | F | F | T | F | **T** | **T** |

The **critical rows** (both premises true) are rows 6 and 8. In both, the conclusion $\neg p$ is **T**.

So the argument form is **valid**.$a5946487a$, $a1ed44e74$Mark the rows where all premises are true and check the conclusion only in those rows.$a1ed44e74$, null, 2.5, $ad1e92ef6$written$ad1e92ef6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($accbc1644$e3f46262-6b17-428b-bcbd-c85bdc1b703e$accbc1644$::uuid, $a02915159$**Principle of strong induction:** to prove $P(n)$ for all positive integers $n$:
1. **Basis:** prove $P(1)$.
2. **Inductive step:** prove $[P(1) \wedge P(2) \wedge \dots \wedge P(k)] \rightarrow P(k+1)$ for every $k \ge 1$.

As a rule of inference: $[P(1) \wedge \forall k\,((P(1) \wedge \dots \wedge P(k)) \rightarrow P(k+1))] \rightarrow \forall n\, P(n)$.

**Claim:** every positive integer is a sum of distinct powers of 2.

Let $P(n)$: $n$ can be written as a sum of distinct powers of 2.

**Basis:** $1 = 2^0$. ✓

**Inductive hypothesis:** assume $P(j)$ for all $1 \le j \le k$.

**Inductive step:** consider $k + 1$.

*Case 1: $k + 1$ is even.* Then $\frac{k+1}{2}$ is an integer with $1 \le \frac{k+1}{2} \le k$, so by hypothesis $\frac{k+1}{2} = 2^{a_1} + 2^{a_2} + \dots + 2^{a_t}$ with distinct $a_i$. Multiply by 2:
$$k + 1 = 2^{a_1 + 1} + 2^{a_2 + 1} + \dots + 2^{a_t + 1}$$
The exponents $a_i + 1$ are still distinct.

*Case 2: $k + 1$ is odd.* Then $k$ is even, $k \ge 2$, and by hypothesis $k$ is a sum of distinct powers of 2. This sum does not contain $2^0 = 1$: every other power of 2 is even, so a sum of distinct powers of 2 that contains $2^0$ (exactly once) is odd, but $k$ is even. So
$$k + 1 = (\text{sum for } k) + 2^0$$
is a sum of distinct powers of 2.

In both cases $P(k+1)$ holds. By strong induction, $P(n)$ holds for all positive integers $n$. $\blacksquare$

> **Example:** $13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0$ (its binary form 1101).$a02915159$, $a161c4f98$Split into even and odd cases; for odd k + 1 explain why 2⁰ is not already used in the representation of even k.$a161c4f98$, $a49a343c3$[{"point": "Statement of strong induction", "marks": 1}, {"point": "Basis", "marks": 0.5}, {"point": "Even case", "marks": 1.5}, {"point": "Odd case with distinctness argument", "marks": 1.5}, {"point": "Conclusion", "marks": 0.5}]$a49a343c3$::jsonb, 5, $ae8213460$written$ae8213460$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a51b659f4$907e8403-3ced-4c46-a8e6-07eb438fabd1$a51b659f4$::uuid, $ae7628d55$Domain: all real numbers. $Q(x)$: "$x$ is rational".

$$\neg\forall x\, Q(x) \equiv \exists x\, \neg Q(x)$$

("There is a real number that is not rational", e.g. $\sqrt2$.)

> **Note:** With domain "all numbers" and $R(x)$: "$x$ is real", write $\neg\forall x\,(R(x) \rightarrow Q(x)) \equiv \exists x\,(R(x) \wedge \neg Q(x))$.$ae7628d55$, $a84c1e318$Give both the negated-universal form and the existential form.$a84c1e318$, null, 2.5, $aa92eb36d$written$aa92eb36d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a67d99cda$80f12a88-956b-45d8-92fc-09505352cd71$a67d99cda$::uuid, $a133f78fd$Let
- $p$: I was reading the newspaper in the kitchen;
- $q$: my glasses are on the kitchen table;
- $r$: I saw my glasses at breakfast;
- $s$: I was reading the newspaper in the living room;
- $t$: my glasses are on the coffee table.

Hypotheses: $p \rightarrow q$, $q \rightarrow r$, $\neg r$, $s \vee p$, $s \rightarrow t$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $q \rightarrow r$ | Hypothesis |
| 2 | $\neg r$ | Hypothesis |
| 3 | $\neg q$ | Modus tollens on 1, 2 |
| 4 | $p \rightarrow q$ | Hypothesis |
| 5 | $\neg p$ | Modus tollens on 4, 3 |
| 6 | $s \vee p$ | Hypothesis |
| 7 | $s$ | Disjunctive syllogism on 6, 5 |
| 8 | $s \rightarrow t$ | Hypothesis |
| 9 | $t$ | Modus ponens on 8, 7 |

**Conclusion: the glasses are on the coffee table.**$a133f78fd$, $ae5036e7f$Assign letters to all five statements first, then chain modus tollens, disjunctive syllogism and modus ponens.$ae5036e7f$, $a0dc92b0c$[{"point": "Propositional translation", "marks": 1}, {"point": "Modus tollens steps", "marks": 1.5}, {"point": "Disjunctive syllogism", "marks": 1}, {"point": "Modus ponens and conclusion", "marks": 1.5}]$a0dc92b0c$::jsonb, 5, $aad19d9a2$written$aad19d9a2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa2b252ca$0a6eb480-40c9-4bb8-b8c4-ffc8994eba5c$aa2b252ca$::uuid, $a2f429dad$On $\mathbb{Z}$: $R = \{(x, y) : x > y\}$, $S = \{(x, y) : x < y\}$.

- **$R \cup S$** $= \{(x, y) : x > y \text{ or } x < y\} = \{(x, y) : x \ne y\}$.
- **$R \cap S$** $= \{(x, y) : x > y \text{ and } x < y\} = \emptyset$.
- **$R - S$** $= \{(x, y) : x > y \text{ and not } x < y\} = \{(x, y) : x > y\} = R$.
- **$S \circ R$** $= \{(x, z) : \exists y \text{ with } (x, y) \in R \text{ and } (y, z) \in S\} = \{(x, z) : \exists y,\; y < x \text{ and } y < z\}$.
For any integers $x, z$, choose $y = \min(x, z) - 1$; then $y < x$ and $y < z$. So $S \circ R = \mathbb{Z} \times \mathbb{Z}$.$a2f429dad$, $a85ae3a12$For the composite, write the defining condition with the middle element y and show such a y always exists.$a85ae3a12$, null, 2.5, $ac9a3adda$written$ac9a3adda$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae27583cd$3cedbed3-bfe9-4d0e-ab37-e059c881b5d7$ae27583cd$::uuid, $a53942ece$Let $A, B, C$ = positive integers $\le 600$ divisible by 4, 6, 7.

- $|A| = \lfloor 600/4 \rfloor = 150$, $|B| = \lfloor 600/6 \rfloor = 100$, $|C| = \lfloor 600/7 \rfloor = 85$
- $|A \cap B| = \lfloor 600/\text{lcm}(4,6) \rfloor = \lfloor 600/12 \rfloor = 50$
- $|A \cap C| = \lfloor 600/28 \rfloor = 21$, $|B \cap C| = \lfloor 600/42 \rfloor = 14$
- $|A \cap B \cap C| = \lfloor 600/84 \rfloor = 7$

$$|A \cup B \cup C| = 150 + 100 + 85 - 50 - 21 - 14 + 7 = \mathbf{257}$$

![Venn diagram with counts of each region](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730851/focus_fox/pyq_answers/discrete_maths/3cedbed3-1.png)
*Venn diagram with counts of each region*

> **Common mistake:** using $4 \times 6 = 24$ instead of $\text{lcm}(4, 6) = 12$ for "divisible by both 4 and 6".$a53942ece$, $aa14720cb$Intersections use the lcm (12, 28, 42, 84), not the product.$aa14720cb$, null, 2.5, $aff5c3c99$written$aff5c3c99$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaea68691$5bcb662b-e686-49bc-b433-b24e60554d54$aaea68691$::uuid, $af88a347d$"$q$ is necessary for $p$" means $p \rightarrow q$: "If you log on to the server, then you have a valid password."

**Contrapositive ($\neg q \rightarrow \neg p$):** "If you do not have a valid password, then you cannot log on to the server."$af88a347d$, $a7c4cf4ce$Necessary condition goes in the conclusion; then negate and swap.$a7c4cf4ce$, null, 1, $a7c9e8aa4$written$a7c9e8aa4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7e756703$93622913-74ed-4639-b257-459227c41093$a7e756703$::uuid, $af91cba4d$Let $F(x)$: "$x$ is your friend", $P(x)$: "$x$ is perfect", domain: all people.

$$\exists x\,(F(x) \wedge P(x))$$
(If the domain is your friends: $\exists x\, P(x)$.)$af91cba4d$, $a1cfd1813$'At least one' is ∃, and the restriction to friends is joined with ∧.$a1cfd1813$, null, 1, $a1bef43a7$written$a1bef43a7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afc5cb143$083da736-8471-4c12-b1ba-200a6b3c2e80$afc5cb143$::uuid, $aa27015c9$$A = \{1, 2, 3\}$, $R = \{(1,1), (1,3), (3,3)\}$.

- **Reflexive closure** $R \cup \Delta = \{(1,1), (1,3), (2,2), (3,3)\}$.
- **Symmetric closure** $R \cup R^{-1} = \{(1,1), (1,3), (3,1), (3,3)\}$.

(The smallest relation that is both reflexive and symmetric: $\{(1,1), (2,2), (3,3), (1,3), (3,1)\}$.)$aa27015c9$, $ad79dbc87$Reflexive closure adds the missing diagonal pairs; symmetric closure adds the reverse of each pair.$ad79dbc87$, null, 1, $ada9f6fbb$written$ada9f6fbb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afca86b6b$3405db21-5bd2-496e-abce-441559d20a94$afca86b6b$::uuid, $adc6b0b74$Let $S$ = system programmers, $A$ = application programmers. $|S| = 20$, $|A| = 30$, $|S \cap A| = 5$.

$$|S \cup A| = |S| + |A| - |S \cap A| = 20 + 30 - 5 = \mathbf{45}$$$adc6b0b74$, $a9c817f65$Use the two-set inclusion–exclusion principle.$a9c817f65$, null, 1, $a2062a358$written$a2062a358$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4cd01a78$c3f5bfeb-356e-4d16-a738-20712ba8abdc$a4cd01a78$::uuid, $a9955323b$**Poset:** a set $S$ with a relation $R$ that is **reflexive, antisymmetric and transitive** (a partial order), written $(S, R)$.

**Example:** $(\mathbb{Z}, \le)$, or $(\mathbb{Z}^+, \mid)$, or $(P(S), \subseteq)$.$a9955323b$, $a02c3c037$Name all three properties; any standard example works.$a02c3c037$, null, 1, $ac43cf211$written$ac43cf211$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad3aafd9e$b6d64af0-c857-4957-9a6e-54fae8dfa9fb$ad3aafd9e$::uuid, $ab12fcf2d$$$G(x) = 1 - x + x^2 - x^3 + \dots = \sum_{n \ge 0} (-1)^n x^n = \frac{1}{1 + x}$$$ab12fcf2d$, $aa70c7715$Recognise a geometric series with ratio −x.$aa70c7715$, null, 1, $ad0b2aba2$written$ad0b2aba2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ace6d86a8$d0799b66-0814-4100-990d-55e33acbd71f$ace6d86a8$::uuid, $a57273b8a$$351 = 9 \times 39$, so $9 \mid 351$.

**Yes, 9 and 351 are comparable** ($9 \preceq 351$).$a57273b8a$, $a309b8ea2$Two elements are comparable if one divides the other.$a309b8ea2$, null, 1, $ae428e552$written$ae428e552$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0380b6b0$ff87aaf9-0b02-4e19-9953-74449ba9dee2$a0380b6b0$::uuid, $a8a9ca131$**Cyclic group:** a group $G$ is cyclic if some $a \in G$ generates it: $G = \langle a \rangle = \{a^n : n \in \mathbb{Z}\}$. $a$ is called a generator.

**Example:** $(\mathbb{Z}_4, +_4)$ is cyclic, generated by 1: $1, 2, 3, 0$. Also $(\{1, -1, i, -i\}, \times)$ is generated by $i$.$a8a9ca131$, $a09ceb3b8$Give the definition with a generator and verify the example's powers.$a09ceb3b8$, null, 1, $a61aa4a37$written$a61aa4a37$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f1cf508$81362655-a632-4307-9d25-f1e79b68fb1e$a1f1cf508$::uuid, $ae694b73c$A **self-inverse** element satisfies $a * a = e$, i.e. $a^{-1} = a$. Here $e = 1$.

- $1 \cdot 1 = 1$ ✓, $(-1)(-1) = 1$ ✓
- $i \cdot i = -1$, $(-i)(-i) = -1$ ✗ (the inverse of $i$ is $-i$)

**Self-inverse elements: $1$ and $-1$.**$ae694b73c$, $a0633a660$Check a·a = identity for each element.$a0633a660$, null, 1, $a38bf7761$written$a38bf7761$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad808cc2e$a7820e2b-d292-4527-8217-2269046daf7b$ad808cc2e$::uuid, $a7add740d$$(\mathbb{Z}_n, +_n, \times_n)$ is a **field if and only if $n$ is a prime**.

If $n = ab$ with $1 < a, b < n$, then $a \cdot b \equiv 0$, so $a$ is a zero divisor and has no inverse. If $n$ is prime, every non-zero $a$ has $\gcd(a, n) = 1$ and so has a multiplicative inverse.$a7add740d$, $a4803f0b1$State 'n prime' and give the one-line reason using zero divisors.$a4803f0b1$, null, 1, $a590ec14a$written$a590ec14a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a584a6776$5ab0dffa-f22d-489d-803f-91aef97bbc70$a584a6776$::uuid, $af574ac70$Let $X = \neg p \rightarrow (q \rightarrow r)$ and $Y = q \rightarrow (p \vee r)$.

| p | q | r | ¬p | q→r | X | p∨r | Y |
|---|---|---|---|---|---|---|---|
| T | T | T | F | T | T | T | T |
| T | T | F | F | F | T | T | T |
| T | F | T | F | T | T | T | T |
| T | F | F | F | T | T | T | T |
| F | T | T | T | T | T | T | T |
| F | T | F | T | F | **F** | F | **F** |
| F | F | T | T | T | T | T | T |
| F | F | F | T | T | T | F | T |

The columns for $X$ and $Y$ are identical (both false only when $p = F, q = T, r = F$).

So **$\neg p \rightarrow (q \rightarrow r) \equiv q \rightarrow (p \vee r)$**: they are logically equivalent.

> **Note:** Algebraically both reduce to $p \vee \neg q \vee r$.$af574ac70$, $adbc85767$Include the intermediate columns ¬p, q→r and p∨r, then compare the final two columns row by row.$adbc85767$, $af0f78a26$[{"point": "Correct intermediate columns", "marks": 2}, {"point": "Correct X and Y columns", "marks": 2}, {"point": "Conclusion: equivalent", "marks": 1}]$af0f78a26$::jsonb, 5, $ab586c46c$written$ab586c46c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a59fe5c8d$d26d8011-727e-4061-9033-ee5e7b075ada$a59fe5c8d$::uuid, $ad7764e71$$$F_n = 6F_{n-1} - 9F_{n-2}, \quad F_0 = 1, \; F_1 = 6$$

**Characteristic equation:** $r^2 - 6r + 9 = 0 \Rightarrow (r - 3)^2 = 0 \Rightarrow r = 3$ (repeated root).

**General solution:** $F_n = (\alpha_1 + \alpha_2 n)\, 3^n$.

**Initial conditions:**
- $n = 0$: $F_0 = \alpha_1 = 1$.
- $n = 1$: $F_1 = (\alpha_1 + \alpha_2) \cdot 3 = 6 \Rightarrow \alpha_1 + \alpha_2 = 2 \Rightarrow \alpha_2 = 1$.

$$F_n = (n + 1)\, 3^n$$

**Check:** $F_2 = 6(6) - 9(1) = 27 = 3 \cdot 9$ ✓; $F_3 = 6(27) - 9(6) = 108 = 4 \cdot 27$ ✓.$ad7764e71$, $a074c8bc3$A repeated root needs the (α₁ + α₂n)rⁿ form; verify F₂ and F₃ from the formula.$a074c8bc3$, $aeb29a112$[{"point": "Characteristic equation and repeated root", "marks": 1.5}, {"point": "General solution form", "marks": 1}, {"point": "Using initial conditions", "marks": 1.5}, {"point": "Final answer with check", "marks": 1}]$aeb29a112$::jsonb, 5, $aaa673dfe$written$aaa673dfe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a05771704$8a71a778-e5c2-4e62-a3a4-621871df0433$a05771704$::uuid, $a30ccb4b0$Let $C$ = students taking computer science, $M$ = students taking mathematics. $|U| = 1807$.

$|C| = 453$, $|M| = 567$, $|C \cap M| = 299$.

**Inclusion–exclusion:**
$$|C \cup M| = |C| + |M| - |C \cap M| = 453 + 567 - 299 = 721$$

**Students taking neither:**
$$|U| - |C \cup M| = 1807 - 721 = \mathbf{1086}$$

Breakdown: only CS $= 453 - 299 = 154$; only Maths $= 567 - 299 = 268$; both $= 299$; neither $= 1086$. Total $154 + 268 + 299 + 1086 = 1807$ ✓.$a30ccb4b0$, $a9dfed8ac$Write the principle |A ∪ B| = |A| + |B| − |A ∩ B| and subtract from the total; a region-wise check adds confidence.$a9dfed8ac$, $aa16419c5$[{"point": "Inclusion–exclusion formula", "marks": 2}, {"point": "|C ∪ M| = 721", "marks": 1.5}, {"point": "Answer 1086", "marks": 1.5}]$aa16419c5$::jsonb, 5, $ae4ae5948$written$ae4ae5948$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acffd5494$f995be80-8596-4185-a5d6-22d96a881656$acffd5494$::uuid, $ac1ea232a$$\mathbb{Z}_n = \{0, 1, \dots, n - 1\}$, and $a +_n b$ = remainder when $a + b$ is divided by $n$.

1. **Closure:** the remainder on division by $n$ lies in $\{0, \dots, n - 1\}$, so $a +_n b \in \mathbb{Z}_n$.
2. **Associativity:** $(a +_n b) +_n c$ and $a +_n (b +_n c)$ are both $\equiv a + b + c \pmod n$ and both lie in $\mathbb{Z}_n$, so they are equal.
3. **Identity:** $0 \in \mathbb{Z}_n$ and $a +_n 0 = 0 +_n a = a$.
4. **Inverse:** the inverse of $0$ is $0$; for $a \ne 0$, $n - a \in \mathbb{Z}_n$ and $a +_n (n - a) = n \bmod n = 0$.
5. **Commutativity:** $a + b = b + a$, so $a +_n b = b +_n a$.

Hence $(\mathbb{Z}_n, +_n)$ is an **abelian group** (of order $n$; it is cyclic, generated by 1).

> **Example:** in $\mathbb{Z}_5$: $3 +_5 4 = 2$, and the inverse of 3 is 2.$ac1ea232a$, $a2f35e9e6$Check all five properties (closure, associativity, identity, inverse, commutativity) with a one-line reason each.$a2f35e9e6$, $a4703ad9e$[{"point": "Closure", "marks": 1}, {"point": "Associativity", "marks": 1}, {"point": "Identity 0", "marks": 1}, {"point": "Inverse n − a", "marks": 1}, {"point": "Commutativity", "marks": 1}]$a4703ad9e$::jsonb, 5, $ad24d9a4a$written$ad24d9a4a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a104d9e$a4907609-735f-40ea-b87c-581e55a0ce38$a0a104d9e$::uuid, $aaa9c5b97$Domain: all people. $C(x)$: $x$ is a student in this class; $L(x)$: $x$ understands logic.

Premises: $\forall x\,(C(x) \rightarrow L(x))$ and $C(\text{Xavier})$. Conclusion: $L(\text{Xavier})$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $\forall x\,(C(x) \rightarrow L(x))$ | Premise |
| 2 | $C(\text{Xavier}) \rightarrow L(\text{Xavier})$ | Universal instantiation from 1 |
| 3 | $C(\text{Xavier})$ | Premise |
| 4 | $L(\text{Xavier})$ | Modus ponens from 2, 3 |

So the argument is **valid**: Xavier understands logic. Steps 2–4 together form the rule **universal modus ponens**.$aaa9c5b97$, $a1b84558c$Write premises with quantifiers, then show universal instantiation before modus ponens.$a1b84558c$, $a6d552794$[{"point": "Predicates defined and premises symbolised", "marks": 2}, {"point": "Universal instantiation", "marks": 1.5}, {"point": "Modus ponens and conclusion", "marks": 1.5}]$a6d552794$::jsonb, 5, $a41975061$written$a41975061$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab0e53127$7d865f28-8b40-4c2a-b222-4e970081e3ee$ab0e53127$::uuid, $aa72378d0$$A = \{a_1, \dots, a_5\}$, $R = \{(a_1,a_1), (a_1,a_2), (a_1,a_4), (a_2,a_3), (a_3,a_3), (a_3,a_5), (a_4,a_4), (a_5,a_2)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730866/focus_fox/pyq_answers/discrete_maths/7d865f28-1.png)
*Digraph of R*

**Warshall:** $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$, order $a_1, \dots, a_5$.

```
W0 = M_R       W1 (k=a1)      W2 (k=a2)      W3 (k=a3)      W4 (k=a4)      W5 (k=a5)
1 1 0 1 0      1 1 0 1 0      1 1 1 1 0      1 1 1 1 1      1 1 1 1 1      1 1 1 1 1
0 0 1 0 0      0 0 1 0 0      0 0 1 0 0      0 0 1 0 1      0 0 1 0 1      0 1 1 0 1
0 0 1 0 1      0 0 1 0 1      0 0 1 0 1      0 0 1 0 1      0 0 1 0 1      0 1 1 0 1
0 0 0 1 0      0 0 0 1 0      0 0 0 1 0      0 0 0 1 0      0 0 0 1 0      0 0 0 1 0
0 1 0 0 0      0 1 0 0 0      0 1 1 0 0      0 1 1 0 1      0 1 1 0 1      0 1 1 0 1
```

- $k = a_1$: only row $a_1$ has a 1 in column $a_1$; row $a_1$ already contains itself. No change.
- $k = a_2$: rows $\{a_1, a_5\}$ × column $\{a_3\}$: add $(a_1,a_3), (a_5,a_3)$.
- $k = a_3$: rows $\{a_1, a_2, a_3, a_5\}$ × columns $\{a_3, a_5\}$: add $(a_1,a_5), (a_2,a_5), (a_5,a_5)$.
- $k = a_4$: rows $\{a_1, a_4\}$ × column $\{a_4\}$: no change.
- $k = a_5$: rows $\{a_1, a_2, a_3, a_5\}$ × columns $\{a_2, a_3, a_5\}$: add $(a_2,a_2), (a_3,a_2)$.

**Transitive closure:**
$$R^* = \{(a_1,a_1), (a_1,a_2), (a_1,a_3), (a_1,a_4), (a_1,a_5), (a_2,a_2), (a_2,a_3), (a_2,a_5), (a_3,a_2), (a_3,a_3), (a_3,a_5), (a_4,a_4), (a_5,a_2), (a_5,a_3), (a_5,a_5)\}$$$aa72378d0$, $abfbfdbf4$Show all five intermediate matrices and the pairs added at each k.$abfbfdbf4$, $a04488930$[{"point": "Initial matrix", "marks": 1}, {"point": "Correct W1–W5", "marks": 3}, {"point": "Final closure listed", "marks": 1}]$a04488930$::jsonb, 5, $aed7a3521$written$aed7a3521$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e56a42b$80a0589e-4efc-47d7-9b25-76029a1a0327$a4e56a42b$::uuid, $a45f20e66$Let $P(n)$: $n$ can be written as a product of primes (a prime itself counts as a product of one prime), for $n \ge 2$.

**Basis ($n = 2$):** 2 is prime, so it is a product of one prime. ✓

**Strong inductive hypothesis:** assume $P(j)$ is true for all integers $j$ with $2 \le j \le k$, where $k \ge 2$.

**Inductive step:** consider $k + 1$.

*Case 1: $k + 1$ is prime.* Then it is a product of one prime, so $P(k+1)$ holds.

*Case 2: $k + 1$ is composite.* Then $k + 1 = a \cdot b$ with $2 \le a \le b \le k$. By the strong hypothesis, $P(a)$ and $P(b)$ are true:
$$a = p_1 p_2 \cdots p_s, \quad b = q_1 q_2 \cdots q_t \quad (\text{all } p_i, q_j \text{ prime})$$
So $k + 1 = p_1 \cdots p_s\, q_1 \cdots q_t$ is a product of primes.

In both cases $P(k + 1)$ holds. By strong induction, every integer $n > 1$ is a product of primes. $\blacksquare$

> **Note:** Ordinary induction does not work here: knowing $P(k)$ says nothing about $k + 1 = ab$. We need $P(a)$ and $P(b)$ for smaller $a, b$, which is why strong induction is used.$a45f20e66$, $a733dfb29$Split into prime and composite cases, and say why 2 ≤ a, b ≤ k so the strong hypothesis applies.$a733dfb29$, $a23cef3e8$[{"point": "Basis n = 2", "marks": 1}, {"point": "Strong inductive hypothesis", "marks": 1}, {"point": "Prime case", "marks": 1}, {"point": "Composite case using hypothesis on factors", "marks": 2}]$a23cef3e8$::jsonb, 5, $aa5390797$written$aa5390797$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa10cc573$1602b251-4773-4d54-ac96-c8e97a399a3b$aa10cc573$::uuid, $ab94da550$**Unit:** in a ring $R$ with unity 1, an element $a$ is a **unit** if it has a multiplicative inverse: some $b \in R$ with $a \cdot b = b \cdot a = 1$.

**In $(\mathbb{Z}_6, +_6, \times_6)$:** unity is 1. Multiplication table of non-zero elements:

| ×₆ | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| **1** | 1 | 2 | 3 | 4 | 5 |
| **2** | 2 | 4 | 0 | 2 | 4 |
| **3** | 3 | 0 | 3 | 0 | 3 |
| **4** | 4 | 2 | 0 | 4 | 2 |
| **5** | 5 | 4 | 3 | 2 | 1 |

A row containing 1 gives a unit:
- $1 \times_6 1 = 1$: 1 is a unit (self-inverse).
- $5 \times_6 5 = 25 \bmod 6 = 1$: 5 is a unit (self-inverse).
- Rows 2, 3, 4 never contain 1 (these are zero divisors).

**Units of $\mathbb{Z}_6$:** $\{1, 5\}$, exactly the elements with $\gcd(a, 6) = 1$.$ab94da550$, $a8f4f4c39$Define unit using the multiplicative identity, then show the product that gives 1 for each unit.$a8f4f4c39$, $a3d367901$[{"point": "Definition of unit", "marks": 1.5}, {"point": "Multiplication table or gcd test", "marks": 2}, {"point": "Units 1 and 5", "marks": 1.5}]$a3d367901$::jsonb, 5, $a09dab702$written$a09dab702$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aba251020$17dfdf14-578e-4c83-b754-9744bb474484$aba251020$::uuid, $afc0c6f3e$Let $P(n)$: $3 \mid n^3 - n$, for positive integers $n$.

**Basis ($n = 1$):** $1^3 - 1 = 0 = 3 \cdot 0$, divisible by 3. ✓

**Inductive hypothesis:** assume $3 \mid k^3 - k$, i.e. $k^3 - k = 3m$ for some integer $m$.

**Inductive step:**
$$(k + 1)^3 - (k + 1) = k^3 + 3k^2 + 3k + 1 - k - 1$$
$$= (k^3 - k) + 3k^2 + 3k$$
$$= 3m + 3(k^2 + k) = 3(m + k^2 + k)$$

So $3 \mid (k+1)^3 - (k+1)$, i.e. $P(k+1)$ is true.

By mathematical induction, $n^3 - n$ is divisible by 3 for every positive integer $n$. $\blacksquare$$afc0c6f3e$, $a5865f230$Expand (k+1)³ fully and regroup so that k³ − k appears.$a5865f230$, $a0483899b$[{"point": "Basis", "marks": 1}, {"point": "Inductive hypothesis", "marks": 1}, {"point": "Expansion and regrouping", "marks": 2}, {"point": "Conclusion", "marks": 1}]$a0483899b$::jsonb, 5, $a0e1749fe$written$a0e1749fe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae0299ef9$3e435b1c-0236-43d9-b455-70bb1c7b0a83$ae0299ef9$::uuid, $a06f99da7$Poset $(S, \mid)$, $S = \{3, 5, 9, 15, 24, 45\}$.

Covering pairs: $3 \to 9, 15, 24$; $5 \to 15$; $9 \to 45$; $15 \to 45$.

![Hasse diagram of ({3,5,9,15,24,45}, |)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730852/focus_fox/pyq_answers/discrete_maths/3e435b1c-1.png)
*Hasse diagram of ({3,5,9,15,24,45}, |)*

| Part | Question | Answer | Reason |
|---|---|---|---|
| (i) | Maximal elements | 24, 45 | no element of S is a proper multiple of them |
| (ii) | Minimal elements | 3, 5 | no other element of S divides them |
| (iii) | Greatest element? | No | 24 and 45 are both maximal and incomparable |
| (iv) | Least element? | No | 3 and 5 are both minimal and incomparable |
| (v) | Upper bounds of {3, 5} | 15, 45 | multiples of both 3 and 5 in S |
| (vi) | LUB of {3, 5} | 15 | 15 divides 45 |
| (vii) | Lower bounds of {15, 45} | 3, 5, 15 | divisors of both 15 and 45 in S |
| (viii) | GLB of {15, 45} | 15 | 3 and 5 both divide 15 |$a06f99da7$, $af2ed5ec7$Use the Hasse diagram and remember an element can be its own bound (15 is a lower bound of {15, 45}).$af2ed5ec7$, $a8e1ec7ff$[{"point": "Hasse diagram", "marks": 1}, {"point": "Maximal/minimal elements", "marks": 1}, {"point": "Greatest/least element", "marks": 1}, {"point": "Upper bounds and LUB", "marks": 1}, {"point": "Lower bounds and GLB", "marks": 1}]$a8e1ec7ff$::jsonb, 5, $af173739b$written$af173739b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad92a2957$0366cb1c-17ad-4494-9e65-add8eeaa6101$ad92a2957$::uuid, $aa262e535$$S$ = all bit strings. $s\,R_3\,t$ iff $s = t$, or both $s, t$ have length $\ge 3$ and the same first three bits.

1. **Reflexive:** $s = s$, so $s\,R_3\,s$ for every string $s$.
2. **Symmetric:** if $s = t$ then $t = s$; if $s$ and $t$ have length $\ge 3$ and agree in the first three bits, so do $t$ and $s$. Hence $s\,R_3\,t \Rightarrow t\,R_3\,s$.
3. **Transitive:** let $s\,R_3\,t$ and $t\,R_3\,u$.
   - If $s = t$ or $t = u$, the result is immediate ($s\,R_3\,u$ is one of the given relations).
   - Otherwise all three have length $\ge 3$, $s$ and $t$ share the first three bits, and $t$ and $u$ share the first three bits, so $s$ and $u$ share them. Hence $s\,R_3\,u$.

So $R_3$ is an **equivalence relation**.

**Equivalence classes:**
- Strings of length less than 3 are related only to themselves. They give **7 singleton classes**: $\{\lambda\}$ (empty string), $\{0\}$, $\{1\}$, $\{00\}$, $\{01\}$, $\{10\}$, $\{11\}$.
- Strings of length $\ge 3$ are grouped by their first three bits. That gives **8 classes**:
  $[000], [001], [010], [011], [100], [101], [110], [111]$, where e.g. $[010] = \{010, 0100, 0101, 01000, \dots\}$.

**Total: 15 distinct equivalence classes.**$aa262e535$, $aa8c86b99$Handle the 'or' cases separately in transitivity, and do not forget the 7 classes of short strings.$aa8c86b99$, $af8d710dd$[{"point": "Reflexive", "marks": 1}, {"point": "Symmetric", "marks": 1}, {"point": "Transitive (both cases)", "marks": 1}, {"point": "Equivalence classes: 7 short + 8 long = 15", "marks": 2}]$af8d710dd$::jsonb, 5, $a8a1db26b$written$a8a1db26b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39b87d6f$9731ceb0-a6ff-4546-a27b-c2733330cd52$a39b87d6f$::uuid, $a1671aa51$> **Note:** As printed, $F_n = F_{n-1} - 2F_{n-2}$ has complex characteristic roots. The textbook version of this problem (Rosen) is $F_n = F_{n-1} + 2F_{n-2}$ with $F_0 = 2$, $F_1 = 7$. Both are solved below.

### As printed: $F_n = F_{n-1} - 2F_{n-2}$
Characteristic equation $r^2 - r + 2 = 0$:
$$r = \frac{1 \pm i\sqrt7}{2} = \sqrt2\,(\cos\theta \pm i\sin\theta), \quad \cos\theta = \frac{1}{2\sqrt2}, \; \tan\theta = \sqrt7$$
General solution: $F_n = (\sqrt2)^n (A\cos n\theta + B\sin n\theta)$.
- $F_0 = A = 2$.
- $F_1 = \sqrt2\left(2 \cdot \frac{1}{2\sqrt2} + B \cdot \frac{\sqrt7}{2\sqrt2}\right) = 1 + \frac{\sqrt7}{2}B = 7 \Rightarrow B = \frac{12}{\sqrt7}$.

$$F_n = 2^{n/2}\left(2\cos n\theta + \frac{12}{\sqrt7}\sin n\theta\right), \quad \theta = \tan^{-1}\sqrt7$$
Terms: $2, 7, 3, -11, -17, 5, 39, \dots$ (matches $F_2 = 7 - 4 = 3$, $F_3 = 3 - 14 = -11$).

### Textbook version: $F_n = F_{n-1} + 2F_{n-2}$
Characteristic equation $r^2 - r - 2 = 0 \Rightarrow (r - 2)(r + 1) = 0 \Rightarrow r = 2, -1$.
General solution: $F_n = \alpha_1 2^n + \alpha_2 (-1)^n$.
- $F_0 = \alpha_1 + \alpha_2 = 2$
- $F_1 = 2\alpha_1 - \alpha_2 = 7$

Adding: $3\alpha_1 = 9 \Rightarrow \alpha_1 = 3$, $\alpha_2 = -1$.
$$F_n = 3 \cdot 2^n - (-1)^n$$
Check: $F_2 = 12 - 1 = 11 = 7 + 2(2)$ ✓, $F_3 = 24 + 1 = 25 = 11 + 2(7)$ ✓.$a1671aa51$, $ac3efd877$Find the characteristic roots, write the general solution, then solve the two equations from F₀ and F₁; always check F₂.$ac3efd877$, $af9769c10$[{"point": "Characteristic equation and roots", "marks": 1.5}, {"point": "General solution", "marks": 1}, {"point": "Constants from initial conditions", "marks": 1.5}, {"point": "Final answer and check", "marks": 1}]$af9769c10$::jsonb, 5, $a01462a40$written$a01462a40$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae3af295b$c8399273-9374-4d2e-a98d-783c707c913a$ae3af295b$::uuid, $a6a37fefc$$G = \mathbb{R} \setminus \{0\}$, $a * b = \dfrac{ab}{2}$.

1. **Closure:** $a, b \ne 0 \Rightarrow ab \ne 0 \Rightarrow \frac{ab}{2} \ne 0$, so $a * b \in G$.
2. **Associativity:**
$$(a * b) * c = \frac{ab}{2} * c = \frac{abc}{4}, \quad a * (b * c) = a * \frac{bc}{2} = \frac{abc}{4}$$
Equal.
3. **Identity:** find $e$ with $a * e = a$: $\frac{ae}{2} = a \Rightarrow e = 2$ ($2 \in G$). Also $2 * a = a$.
4. **Inverse:** find $a'$ with $a * a' = 2$: $\frac{a a'}{2} = 2 \Rightarrow a' = \frac{4}{a}$, which is non-zero, so $a' \in G$.
5. **Commutativity:** $a * b = \frac{ab}{2} = \frac{ba}{2} = b * a$.

Hence $(G, *)$ is an **abelian group**, with identity 2 and $a^{-1} = \frac4a$.

> **Example:** $3 * \frac43 = \frac{3 \cdot \frac43}{2} = 2 = e$ ✓.$a6a37fefc$, $a0981c2a5$Find the identity (2, not 1) before computing inverses; inverse is 4/a.$a0981c2a5$, $a7cc3aa5e$[{"point": "Closure", "marks": 1}, {"point": "Associativity", "marks": 1}, {"point": "Identity e = 2", "marks": 1}, {"point": "Inverse 4/a", "marks": 1}, {"point": "Commutativity", "marks": 1}]$a7cc3aa5e$::jsonb, 5, $a326d3485$written$a326d3485$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac7185521$50c4d143-ea91-4b7d-8a0b-437f6ee90fad$ac7185521$::uuid, $a07fcaa2c$Let $P(x)$: $x$ is poor, $S(x)$: $x$ is sad. Statement: $\forall x\,(P(x) \rightarrow S(x))$.

Negation: $\neg\forall x\,(P(x) \rightarrow S(x)) \equiv \exists x\,(P(x) \wedge \neg S(x))$.

**In English:** "Some poor people are not sad" (there is a poor person who is not sad).$a07fcaa2c$, $a54009ed8$The negation of 'All A are B' is 'Some A are not B', not 'No A are B'.$a54009ed8$, null, 2, $a703bf61b$written$a703bf61b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a40b5d7f4$2b054877-1570-42da-8772-cfeb5794a9ed$a40b5d7f4$::uuid, $a27c7ab68$Let $d$: Fido is a dog; $c$: Fido is a cat; $g$: Fido is a goose.

"Neither a dog nor a cat, but rather a goose" ("but" means "and"):
$$\neg d \wedge \neg c \wedge g \quad (\equiv \neg(d \vee c) \wedge g)$$$a27c7ab68$, $a7c10424d$'Neither … nor' is ¬d ∧ ¬c, and 'but' is translated as ∧.$a7c10424d$, null, 2, $a773e1db0$written$a773e1db0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad50600ae$978ca1f4-9f04-455c-b534-312a1def64ce$ad50600ae$::uuid, $a4e0f1fb6$$p$: $x^2 = 4$; $q$: $x = 2$ ($x$ real). Statement $p \rightarrow q$: "If $x^2 = 4$, then $x = 2$."

| Form | Statement | Truth value |
|---|---|---|
| Original $p \rightarrow q$ | If $x^2 = 4$, then $x = 2$. | **False** ($x = -2$: $x^2 = 4$ but $x \ne 2$) |
| Converse $q \rightarrow p$ | If $x = 2$, then $x^2 = 4$. | **True** |
| Inverse $\neg p \rightarrow \neg q$ | If $x^2 \ne 4$, then $x \ne 2$. | **True** (it is the contrapositive of the converse) |
| Contrapositive $\neg q \rightarrow \neg p$ | If $x \ne 2$, then $x^2 \ne 4$. | **False** ($x = -2$) |

The original and its contrapositive always share a truth value, as do the converse and the inverse.$a4e0f1fb6$, $a9f8d4aa6$Give each truth value with a reason (x = −2 is the counterexample); check that statement/contrapositive and converse/inverse agree.$a9f8d4aa6$, null, 2.5, $ab34f5022$written$ab34f5022$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02a34098$f8a4db1b-391e-40ad-a8e0-d6d3f67d6763$a02a34098$::uuid, $a008a236a$**Strong induction:** to prove $P(n)$ for all $n \ge 1$, prove the basis $P(1)$ (and any further base cases needed) and show that $[P(1) \wedge \dots \wedge P(k)] \rightarrow P(k+1)$ for every $k$.

**Claim:** $a_n = 2n - 1$, where $a_1 = 1$, $a_2 = 3$, $a_n = 2a_{n-1} - a_{n-2}$ ($n \ge 3$).

**Basis:** $a_1 = 1 = 2(1) - 1$ ✓; $a_2 = 3 = 2(2) - 1$ ✓.

**Inductive hypothesis:** for some $k \ge 2$, assume $a_j = 2j - 1$ for all $1 \le j \le k$.

**Inductive step:** for $n = k + 1 \ge 3$,
$$a_{k+1} = 2a_k - a_{k-1} = 2(2k - 1) - (2(k - 1) - 1) = 4k - 2 - 2k + 3 = 2k + 1 = 2(k + 1) - 1$$

So $P(k+1)$ holds. By strong induction, $a_n = 2n - 1$ for all $n \in \mathbb{N}$. $\blacksquare$$a008a236a$, $a87883673$Two base cases are needed because the recurrence looks back two steps.$a87883673$, null, 2.5, $af04edb1c$written$af04edb1c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a342ddb93$1fc1a5cb-5ca5-4118-934e-fd3b6f335b00$a342ddb93$::uuid, $a27deb302$$p$: Phoebe buys a pizza; $q$: Calvin buys popcorn. Statement: $p \rightarrow q$.

$$\neg(p \rightarrow q) \equiv \neg(\neg p \vee q) \equiv \neg\neg p \wedge \neg q \equiv p \wedge \neg q$$
(implication law, De Morgan's law, double negation).

**Negation:** "Phoebe buys a pizza and Calvin does not buy popcorn."$a27deb302$, $a5fd06487$Convert the implication to ¬p ∨ q first, then apply De Morgan; the negation of an 'if…then' is never another 'if…then'.$a5fd06487$, null, 2.5, $a35e148b1$written$a35e148b1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9605baa$f2eeecfe-6a6f-42d2-b4be-90e38f05fb3e$aa9605baa$::uuid, $a249bdca0$$R = \{(x, y) \in \mathbb{Z}^2 : x^2 \equiv y^2 \pmod 4\}$.

**Key fact:** if $x$ is even, $x = 2k$, $x^2 = 4k^2 \equiv 0$; if $x$ is odd, $x = 2k + 1$, $x^2 = 4k^2 + 4k + 1 \equiv 1 \pmod 4$. So $x\,R\,y$ iff $x$ and $y$ have the **same parity**.

- **Reflexive: Yes.** $x^2 - x^2 = 0$ is divisible by 4.
- **Symmetric: Yes.** $4 \mid x^2 - y^2 \Rightarrow 4 \mid y^2 - x^2$.
- **Antisymmetric: No.** $(2, 4) \in R$ ($4 \equiv 16 \equiv 0$) and $(4, 2) \in R$, but $2 \ne 4$.
- **Transitive: Yes.** $4 \mid x^2 - y^2$ and $4 \mid y^2 - z^2 \Rightarrow 4 \mid (x^2 - y^2) + (y^2 - z^2) = x^2 - z^2$.

So $R$ is an equivalence relation with two classes: even integers and odd integers.$a249bdca0$, $a0e29ecba$Work out squares mod 4 (only 0 or 1); then each property is quick, and antisymmetry fails with a concrete pair.$a0e29ecba$, null, 2.5, $ab1e02b85$written$ab1e02b85$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acb9f2530$aea0eaff-99f7-4f68-a23d-afa1fa82c343$acb9f2530$::uuid, $a7ba5cc69$Integers $1$ to $1000$. Let $A_2, A_3, A_5, A_7$ be the multiples of 2, 3, 5, 7.

**Single sets:** $500 + 333 + 200 + 142 = 1175$

**Pairs:** $\lfloor 1000/6 \rfloor + \lfloor 1000/10 \rfloor + \lfloor 1000/14 \rfloor + \lfloor 1000/15 \rfloor + \lfloor 1000/21 \rfloor + \lfloor 1000/35 \rfloor = 166 + 100 + 71 + 66 + 47 + 28 = 478$

**Triples:** $\lfloor 1000/30 \rfloor + \lfloor 1000/42 \rfloor + \lfloor 1000/70 \rfloor + \lfloor 1000/105 \rfloor = 33 + 23 + 14 + 9 = 79$

**All four:** $\lfloor 1000/210 \rfloor = 4$

$$|A_2 \cup A_3 \cup A_5 \cup A_7| = 1175 - 478 + 79 - 4 = 772$$

**Not divisible by 2, 3, 5 or 7:**
$$1000 - 772 = \mathbf{228}$$$a7ba5cc69$, $a05fac9ce$List all 4 + 6 + 4 + 1 intersection terms with their floor values; alternate the signs.$a05fac9ce$, null, 2.5, $a6101f673$written$a6101f673$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab1ecc140$0164e4f7-227f-4765-b94b-494dd1e132b0$ab1ecc140$::uuid, $a5d59648a$Domain: all people. $C(x)$: $x$ is in this class; $B(x)$: $x$ has read the book; $P(x)$: $x$ passed the first exam.

Premises: $\exists x\,(C(x) \wedge \neg B(x))$, $\forall x\,(C(x) \rightarrow P(x))$. Conclusion: $\exists x\,(P(x) \wedge \neg B(x))$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $\exists x\,(C(x) \wedge \neg B(x))$ | Premise |
| 2 | $C(a) \wedge \neg B(a)$ | Existential instantiation from 1 |
| 3 | $C(a)$ | Simplification from 2 |
| 4 | $\forall x\,(C(x) \rightarrow P(x))$ | Premise |
| 5 | $C(a) \rightarrow P(a)$ | Universal instantiation from 4 |
| 6 | $P(a)$ | Modus ponens from 3, 5 |
| 7 | $\neg B(a)$ | Simplification from 2 |
| 8 | $P(a) \wedge \neg B(a)$ | Conjunction from 6, 7 |
| 9 | $\exists x\,(P(x) \wedge \neg B(x))$ | Existential generalisation from 8 |

So the premises imply the conclusion. $\blacksquare$$a5d59648a$, $adbf6731d$Do existential instantiation before universal instantiation so the same individual a is used.$adbf6731d$, null, 2.5, $a7c9c47ae$written$a7c9c47ae$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a36bfe552$d3365d13-0e3e-4b31-88d2-e805589c336b$a36bfe552$::uuid, $a479a4e7a$On $\mathbb{Z}$: $R = \{(x, y) : x > y\}$, $S = \{(x, y) : x < y\}$.

- **$R \cup S$** $= \{(x, y) : x > y \text{ or } x < y\} = \{(x, y) : x \ne y\}$.
- **$R \cap S$** $= \{(x, y) : x > y \text{ and } x < y\} = \emptyset$.
- **$R - S$** $= \{(x, y) : x > y\} = R$ (no pair of $R$ is in $S$).
- **$R \oplus S$** $= (R \cup S) - (R \cap S) = \{(x, y) : x \ne y\}$.$a479a4e7a$, $adc921f39$Since R and S are disjoint, R − S = R and the symmetric difference equals the union.$adc921f39$, null, 2.5, $aae7c2a89$written$aae7c2a89$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aac078b4b$75c6aabc-0aba-407d-a8c1-db47458727ba$aac078b4b$::uuid, $a475060a5$"Good foods are not cheap": "If a food is good, then it is not cheap" ($p \rightarrow \neg q$, with $p$: food is good, $q$: food is cheap).

- **Converse** ($\neg q \rightarrow p$): "If a food is not cheap, then it is good."
- **Inverse** ($\neg p \rightarrow q$): "If a food is not good, then it is cheap."$a475060a5$, $a017cc29c$Rewrite as 'if … then' first; the converse swaps, the inverse negates both parts.$a017cc29c$, null, 1, $aa24874b6$written$aa24874b6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac6283fd0$32d86b00-debe-4235-8735-7940c2df4699$ac6283fd0$::uuid, $a08c8db77$Domain: all integers.

**(i) $\forall n\,(n + 1 > n)$: True**, since $n + 1 - n = 1 > 0$ for every integer.

**(ii) $\exists n\,(2n = 3n)$: True**, $n = 0$ gives $0 = 0$.$a08c8db77$, $aed867b55$Give the reason for the universal and the witness for the existential.$aed867b55$, null, 1, $a46e84938$written$a46e84938$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7951e165$5d3fbd8a-184a-4c66-8292-2d8f0fc7efed$a7951e165$::uuid, $ab8a1e000$$|A_4| = \lfloor 100/4 \rfloor = 25$, $|A_9| = \lfloor 100/9 \rfloor = 11$, $|A_4 \cap A_9| = \lfloor 100/36 \rfloor = 2$.

$$|A_4 \cup A_9| = 25 + 11 - 2 = \mathbf{34}$$$ab8a1e000$, $a77e2d044$Divisible by both 4 and 9 means divisible by lcm = 36.$a77e2d044$, null, 1, $ad6cbdb99$written$ad6cbdb99$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae49cf3d8$feeec4cb-b939-4dfb-a989-d381228caa63$ae49cf3d8$::uuid, $ac735eac4$$a_n = n^2$ ($a_0 = 0$). Start from $\dfrac{1}{1 - z} = \sum z^n$ and apply $z\dfrac{d}{dz}$ twice:
$$\sum n z^n = \frac{z}{(1 - z)^2}, \qquad \sum n^2 z^n = z\frac{d}{dz}\left(\frac{z}{(1 - z)^2}\right) = \frac{z(1 + z)}{(1 - z)^3}$$

$$A(z) = \frac{z(1 + z)}{(1 - z)^3} = z + 4z^2 + 9z^3 + \dots$$$ac735eac4$, $af2bddd8c$Differentiate the geometric series and multiply by z, twice; check the first few coefficients 1, 4, 9.$af2bddd8c$, null, 1, $af17f63e0$written$af17f63e0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa97df02d$f49d2b04-f72a-423c-8d8f-5a4c79912c4c$aa97df02d$::uuid, $a8e79a72f$In $\mathbb{Z}_n$, a non-zero $a$ is a zero divisor iff $\gcd(a, n) > 1$.

**Zero divisors of $\mathbb{Z}_{20}$:** $2, 4, 5, 6, 8, 10, 12, 14, 15, 16, 18$
(e.g. $2 \cdot 10 = 20 \equiv 0$, $5 \cdot 4 = 20 \equiv 0$, $15 \cdot 4 = 60 \equiv 0$).$a8e79a72f$, $abcec068c$List every non-zero a with gcd(a, 20) > 1; 1, 3, 7, 9, 11, 13, 17, 19 are units.$abcec068c$, null, 1, $aed644ff6$written$aed644ff6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a149b4fc9$9a7772f5-3a54-4638-948a-6522e59e9820$a149b4fc9$::uuid, $a4c7010b6$In $(\mathbb{Z}^+, \mid)$: GLB = gcd and LUB = lcm.

- **GLB** $= \gcd(3, 9, 12) = 3$
- **LUB** $= \text{lcm}(3, 9, 12) = 36$$a4c7010b6$, $aec39090d$In the divisibility poset, meet is gcd and join is lcm.$aec39090d$, null, 1, $a061126c1$written$a061126c1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b59d31c$7a973f71-77b5-43e7-8ce3-c219d5ea5d2d$a1b59d31c$::uuid, $a9712001d$Sum of degrees $= 3 + 3 + 3 + 3 + 2 = 14$ (even), so the handshaking theorem is satisfied.

**Havel–Hakimi:** $(3,3,3,3,2) \to (2,2,2,2) \to (1,1,2) = (2,1,1) \to (0,0)$. It ends in all zeros, so the sequence **is graphical**.

**Construction:** $K_4$ on $a, b, c, d$ minus edge $ab$, plus a vertex $e$ joined to $a$ and $b$.

![A simple graph with degree sequence 3, 3, 3, 3, 2](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730864/focus_fox/pyq_answers/discrete_maths/7a973f71-1.png)
*A simple graph with degree sequence 3, 3, 3, 3, 2*$a9712001d$, $abccbebe1$An even degree sum is necessary but not sufficient; confirm with Havel–Hakimi or draw a graph.$abccbebe1$, null, 1, $a664e98f1$written$a664e98f1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1e7b667f$71baa976-adc9-46ba-be25-28a0d62f2daa$a1e7b667f$::uuid, $a72e3c5bb$The order of $a$ is the least $n \ge 1$ with $a^n = 1$.

| Element | Powers | Order |
|---|---|---|
| 1 | $1^1 = 1$ | 1 |
| −1 | $(-1)^2 = 1$ | 2 |
| i | $i^2 = -1$, $i^3 = -i$, $i^4 = 1$ | 4 |
| −i | $(-i)^2 = -1$, $(-i)^4 = 1$ | 4 |$a72e3c5bb$, $a705be9e1$Order of an element is the smallest positive power giving the identity.$a705be9e1$, null, 1, $ac3da48ae$written$ac3da48ae$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa2d52c7d$b2aea0af-6e6a-4334-9ff8-26fb256c101d$aa2d52c7d$::uuid, $a766aa657$- **Regular graph:** every vertex has the same degree $k$ ($k$-regular). Example: the cycle $C_4$ is 2-regular.
- **Complete graph $K_n$:** a simple graph with an edge between every pair of distinct vertices; it has $\binom{n}{2}$ edges and is $(n-1)$-regular. Example: $K_4$ (6 edges).

![K4 (complete) and C4 (regular but not complete)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730875/focus_fox/pyq_answers/discrete_maths/b2aea0af-1.png)
*K4 (complete) and C4 (regular but not complete)*$a766aa657$, $a31743432$Every complete graph is regular, but not every regular graph is complete (C4).$a31743432$, null, 1, $aad7fabee$written$aad7fabee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a968c6de8$ef55771a-2052-4420-93d4-c2d341765833$a968c6de8$::uuid, $a7ce3199e$Domain: all things. $L(x)$: $x$ is living; $P(x)$: $x$ is a plant; $A(x)$: $x$ is an animal; $H(x)$: $x$ has a heart; $g$ = John's goldfish.

Premises: (1) $\forall x\,(L(x) \rightarrow (P(x) \vee A(x)))$, (2) $L(g) \wedge \neg P(g)$, (3) $\forall x\,(A(x) \rightarrow H(x))$. Conclusion: $H(g)$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $L(g) \rightarrow (P(g) \vee A(g))$ | Universal instantiation, premise 1 |
| 2 | $L(g) \wedge \neg P(g)$ | Premise 2 |
| 3 | $L(g)$ | Simplification, 2 |
| 4 | $P(g) \vee A(g)$ | Modus ponens, 1, 3 |
| 5 | $\neg P(g)$ | Simplification, 2 |
| 6 | $A(g)$ | Disjunctive syllogism, 4, 5 |
| 7 | $A(g) \rightarrow H(g)$ | Universal instantiation, premise 3 |
| 8 | $H(g)$ | Modus ponens, 6, 7 |

**The argument is valid:** John's goldfish has a heart.$a7ce3199e$, $a16ef8207$Translate each sentence with predicates, then instantiate for the goldfish and name every rule used.$a16ef8207$, $a9ab0aa5e$[{"point": "Predicate translation of premises and conclusion", "marks": 1.5}, {"point": "UI and simplification steps", "marks": 1}, {"point": "MP and disjunctive syllogism to A(g)", "marks": 1.5}, {"point": "Final MP and conclusion", "marks": 1}]$a9ab0aa5e$::jsonb, 5, $add8902f7$written$add8902f7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ba776e2$79b5c3cd-2e05-4754-9c06-5feb43f92c0f$a4ba776e2$::uuid, $a086ebff2$Given: $R$ is reflexive on $A$ and has property (*): $(a, b) \in R$ and $(a, c) \in R \Rightarrow (b, c) \in R$.

We must show $R$ is symmetric and transitive (reflexive is given).

**Symmetric.** Let $(a, b) \in R$. By reflexivity, $(a, a) \in R$. Apply (*) to the pairs $(a, b)$ and $(a, a)$ (same first element $a$):
$$(a, b) \in R,\ (a, a) \in R \Rightarrow (b, a) \in R$$
So $R$ is symmetric.

**Transitive.** Let $(a, b) \in R$ and $(b, c) \in R$. By symmetry (just proved), $(b, a) \in R$. Apply (*) to $(b, a)$ and $(b, c)$:
$$(b, a) \in R,\ (b, c) \in R \Rightarrow (a, c) \in R$$
So $R$ is transitive.

Since $R$ is reflexive, symmetric and transitive, **$R$ is an equivalence relation**. $\blacksquare$

> **Note:** The converse also holds: in an equivalence relation, $(a,b), (a,c) \in R$ give $(b,a) \in R$ (symmetry), and then $(b,c) \in R$ (transitivity).$a086ebff2$, $aa91e15d3$Prove symmetry first, choosing c = a in the given property, then use symmetry to prove transitivity.$aa91e15d3$, $a7034301f$[{"point": "Symmetry using (a,a) and the property", "marks": 2}, {"point": "Transitivity using symmetry and the property", "marks": 2}, {"point": "Conclusion", "marks": 1}]$a7034301f$::jsonb, 5, $a2b1d0421$written$a2b1d0421$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7509cb84$b442ee83-66d4-4277-817c-99029dda4e77$a7509cb84$::uuid, $accef15b7$$$a_n = 6a_{n-1} - 9a_{n-2} \;(n \ge 2), \quad a_0 = 1, \; a_1 = 6$$

Let $G(z) = \sum_{n \ge 0} a_n z^n$. Multiply by $z^n$ and sum over $n \ge 2$:
$$G(z) - a_0 - a_1 z = 6z\,(G(z) - a_0) - 9z^2 G(z)$$
$$G(z)(1 - 6z + 9z^2) = a_0 + (a_1 - 6a_0) z = 1 + 0 \cdot z = 1$$
$$G(z) = \frac{1}{(1 - 3z)^2}$$

Using $\dfrac{1}{(1 - az)^2} = \sum_{n \ge 0} (n + 1) a^n z^n$:
$$a_n = (n + 1)\, 3^n$$

**Check:** $a_0 = 1$, $a_1 = 6$, $a_2 = 6 \cdot 6 - 9 \cdot 1 = 27 = 3 \cdot 9$ ✓, $a_3 = 6 \cdot 27 - 9 \cdot 6 = 108 = 4 \cdot 27$ ✓.$accef15b7$, $acece2c08$Set up the generating-function equation carefully; the numerator simplifies to 1 here.$acece2c08$, $a144a1ef8$[{"point": "GF equation", "marks": 2}, {"point": "G(z) = 1/(1−3z)²", "marks": 1}, {"point": "Expansion to a_n = (n+1)3^n", "marks": 1.5}, {"point": "Check", "marks": 0.5}]$a144a1ef8$::jsonb, 5, $af490fafc$written$af490fafc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7972a859$c2c5db13-23bd-4281-b939-a5aa2640d41a$a7972a859$::uuid, $ac9a7c762$$(G, \cdot)$ is a group with identity $e$.

**(i) Left cancellation: $a \cdot b = a \cdot c \Rightarrow b = c$.**
Multiply both sides on the left by $a^{-1}$:
$$a^{-1} \cdot (a \cdot b) = a^{-1} \cdot (a \cdot c)$$
$$(a^{-1} \cdot a) \cdot b = (a^{-1} \cdot a) \cdot c \quad \text{(associativity)}$$
$$e \cdot b = e \cdot c \quad \text{(inverse)}$$
$$b = c \quad \text{(identity)}$$

**(ii) $(a \cdot b)^{-1} = b^{-1} \cdot a^{-1}$.**
$$(a \cdot b) \cdot (b^{-1} \cdot a^{-1}) = a \cdot (b \cdot b^{-1}) \cdot a^{-1} = a \cdot e \cdot a^{-1} = a \cdot a^{-1} = e$$
$$(b^{-1} \cdot a^{-1}) \cdot (a \cdot b) = b^{-1} \cdot (a^{-1} \cdot a) \cdot b = b^{-1} \cdot e \cdot b = b^{-1} \cdot b = e$$
So $b^{-1} \cdot a^{-1}$ is an inverse of $a \cdot b$. Since the inverse in a group is unique, $(a \cdot b)^{-1} = b^{-1} \cdot a^{-1}$. $\blacksquare$$ac9a7c762$, $a3a0e1369$Name the axiom at each step; in (ii) check the product on both sides and quote uniqueness of inverses.$a3a0e1369$, $ae422baef$[{"point": "(i) cancellation with axioms named", "marks": 2.5}, {"point": "(ii) both products equal e", "marks": 2}, {"point": "(ii) uniqueness of inverse", "marks": 0.5}]$ae422baef$::jsonb, 5, $ad6a5a1b6$written$ad6a5a1b6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2c11244f$16b7f843-7bbc-4dec-9f07-62190dd5d136$a2c11244f$::uuid, $a5361ca43$$$a_r - 4a_{r-1} + 4a_{r-2} = 8^r \;(r \ge 2), \quad a_0 = 1, \; a_1 = 2$$

**Step 1: homogeneous solution.** $x^2 - 4x + 4 = 0 \Rightarrow (x - 2)^2 = 0 \Rightarrow x = 2$ (double root).
$$a_r^{(h)} = (C_1 + C_2 r)\, 2^r$$

**Step 2: particular solution.** 8 is not a root, so try $a_r^{(p)} = A \cdot 8^r$:
$$A 8^r - 4A 8^{r-1} + 4A 8^{r-2} = 8^r \Rightarrow A\,8^{r-2}(64 - 32 + 4) = 8^r \Rightarrow 36A = 64 \Rightarrow A = \frac{16}{9}$$

**Step 3: general solution.**
$$a_r = (C_1 + C_2 r)\, 2^r + \frac{16}{9}\, 8^r$$

**Step 4: initial conditions.**
- $r = 0$: $C_1 + \frac{16}{9} = 1 \Rightarrow C_1 = -\frac{7}{9}$.
- $r = 1$: $2(C_1 + C_2) + \frac{128}{9} = 2 \Rightarrow C_1 + C_2 = -\frac{55}{9} \Rightarrow C_2 = -\frac{48}{9} = -\frac{16}{3}$.

$$a_r = \frac{16}{9}\, 8^r - \left(\frac{7}{9} + \frac{16}{3} r\right) 2^r = \frac{2^{3r+4} - (48r + 7)\, 2^r}{9}$$

**Check:** $a_2 = \frac{1024 - 103 \cdot 4}{9} = \frac{612}{9} = 68$, and from the recurrence $a_2 = 4(2) - 4(1) + 64 = 68$ ✓.$a5361ca43$, $a2e31bdf3$Find the particular solution before applying initial conditions to the full (homogeneous + particular) solution.$a2e31bdf3$, $af64f0c18$[{"point": "Homogeneous solution (double root)", "marks": 1.5}, {"point": "Particular solution 16/9·8^r", "marks": 1.5}, {"point": "Constants from initial conditions", "marks": 1.5}, {"point": "Final answer/check", "marks": 0.5}]$af64f0c18$::jsonb, 5, $a258612e1$written$a258612e1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad0434188$d962e8ce-9260-4d17-9505-a53176da283d$ad0434188$::uuid, $a87ff693a$"$p$ is necessary and sufficient for $q$" means $p \leftrightarrow q$.

$$p \leftrightarrow q$$$a87ff693a$, $ae888a598$'Necessary and sufficient' is the biconditional.$ae888a598$, null, 2, $a2dd9b8bd$written$a2dd9b8bd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af7781536$2f5e38e3-ba6f-4510-ab2f-915b3669e14f$af7781536$::uuid, $a6f2cf7c1$"I come to class whenever there is going to be a quiz" means "If there is going to be a quiz, then I come to class" ($p \rightarrow q$, $p$: quiz, $q$: I come to class).

- **Converse ($q \rightarrow p$):** "If I come to class, then there is going to be a quiz."
- **Contrapositive ($\neg q \rightarrow \neg p$):** "If I do not come to class, then there is not going to be a quiz."$a6f2cf7c1$, $a7633fd41$'q whenever p' means p → q; identify the hypothesis correctly before forming the converse.$a7633fd41$, null, 2, $a8b30ec61$written$a8b30ec61$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af27b4e90$ce2a973f-abc2-43fe-b143-0b6a5f1893d0$af27b4e90$::uuid, $ae1e613a0$$\forall x\,(I(x) \rightarrow V(x))$, where $I(x)$: $x$ is Indian, $V(x)$: $x$ eats vegetables.

Negation: $\exists x\,(I(x) \wedge \neg V(x))$.

**"Some Indians do not eat vegetables"** (there is an Indian who does not eat vegetables).$ae1e613a0$, $a5ad047cd$Negating 'all' gives 'some … not', not 'no Indian eats vegetables'.$a5ad047cd$, null, 2, $a4447e02e$written$a4447e02e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1e5ddfb2$5dc1ab76-a91e-40b6-9053-bd6031277f8a$a1e5ddfb2$::uuid, $a5a06ddfb$On a set with $n$ elements, a reflexive relation must contain all $n$ pairs $(a, a)$; each of the remaining $n^2 - n$ pairs may be in or out.

$$2^{n^2 - n} = 2^{25 - 5} = 2^{20} = 1048576$$$a5a06ddfb$, $aea9f261b$Quote the formula 2^(n² − n) before substituting.$aea9f261b$, null, 2, $ada9fc742$written$ada9fc742$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a90bdf0a7$a3c60d6a-b5ac-483e-9223-f0769422de19$a90bdf0a7$::uuid, $a7f7e239b$$A = \{\emptyset, \{\emptyset\}\}$ has 2 elements, so $|P(A)| = 2^2 = 4$.

$$P(A) = \{\emptyset,\ \{\emptyset\},\ \{\{\emptyset\}\},\ \{\emptyset, \{\emptyset\}\}\}$$$a7f7e239b$, $adc2ce48d$Treat ∅ and {∅} as two ordinary elements; their singleton sets are {∅} and {{∅}}.$adc2ce48d$, null, 2, $a5a217253$written$a5a217253$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4b3ed79$77911f1f-8e07-46d8-b41d-12e4dda99237$ae4b3ed79$::uuid, $aae6b55b5$| p | q | r | q∨r | p∧(q∨r) | p∧q | p∧r | (p∧q)∨(p∧r) |
|---|---|---|---|---|---|---|---|
| T | T | T | T | T | T | T | T |
| T | T | F | T | T | T | F | T |
| T | F | T | T | T | F | T | T |
| T | F | F | F | F | F | F | F |
| F | T | T | T | F | F | F | F |
| F | T | F | T | F | F | F | F |
| F | F | T | T | F | F | F | F |
| F | F | F | F | F | F | F | F |

The columns $p \wedge (q \vee r)$ and $(p \wedge q) \vee (p \wedge r)$ are identical, so they are **logically equivalent**. This is the **distributive law** of $\wedge$ over $\vee$.$aae6b55b5$, $aedf672e0$Show all 8 rows and state that the final columns agree.$aedf672e0$, null, 2.5, $a024f4243$written$a024f4243$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($accfc3bb1$57bee88d-f1e2-4ab7-bc27-ed5f22adcca0$accfc3bb1$::uuid, $a7ab5fadf$Let $P(n)$: $1 \cdot 2 + 2 \cdot 3 + \dots + n(n+1) = \dfrac{n(n+1)(n+2)}{3}$.

**Basis ($n = 1$):** LHS $= 1 \cdot 2 = 2$; RHS $= \frac{1 \cdot 2 \cdot 3}{3} = 2$. ✓

**Inductive hypothesis:** assume $\sum_{i=1}^{k} i(i+1) = \dfrac{k(k+1)(k+2)}{3}$.

**Inductive step:**
$$\sum_{i=1}^{k+1} i(i+1) = \frac{k(k+1)(k+2)}{3} + (k+1)(k+2) = (k+1)(k+2)\left(\frac{k}{3} + 1\right) = \frac{(k+1)(k+2)(k+3)}{3}$$

This is $P(k+1)$. By induction, $P(n)$ holds for every positive integer $n$. $\blacksquare$$a7ab5fadf$, $aa44ead26$Factor out (k+1)(k+2) in the inductive step rather than expanding everything.$aa44ead26$, null, 2.5, $aed5c5175$written$aed5c5175$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae7de7eaa$3d99d2fa-ea6d-4eeb-999d-d6246bbbe20f$ae7de7eaa$::uuid, $ab342af25$$R = \{(1,1), (1,3), (2,2), (3,1), (3,3)\}$ on $A = \{1, 2, 3\}$.
$$M_R = \begin{bmatrix} 1 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 1 \end{bmatrix}$$

**Boolean product** $M_{R^2} = M_R \odot M_R$: entry $(i, j) = \bigvee_k (m_{ik} \wedge m_{kj})$.
- Row 1: $(1,1)$ via $k = 1$ ✓; $(1,2)$: no $k$ ✗; $(1,3)$ via $k = 1$ ✓.
- Row 2: only $(2,2)$ ✓.
- Row 3: $(3,1)$ ✓, $(3,2)$ ✗, $(3,3)$ ✓.

$$M_{R^2} = \begin{bmatrix} 1 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 1 \end{bmatrix} = M_R$$

$$M_{R^3} = M_{R^2} \odot M_R = M_R \odot M_R = \begin{bmatrix} 1 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 1 \end{bmatrix}$$

So $R^3 = R$. (This is expected: $R$ is an equivalence relation with classes $\{1, 3\}$ and $\{2\}$, so $R^n = R$ for all $n \ge 1$.)$ab342af25$, $a242a1311$Use Boolean (OR/AND) products, compute M_R² first, then M_R³ = M_R² ⊙ M_R.$a242a1311$, null, 2.5, $a3ef5d0c8$written$a3ef5d0c8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0abd3cde$b2afb124-5ee1-4905-a553-f607133994aa$a0abd3cde$::uuid, $aac86d305$Let $A, B, C$ = positive integers $\le 1500$ divisible by 7, 13, 21.

- $|A| = \lfloor 1500/7 \rfloor = 214$, $|B| = \lfloor 1500/13 \rfloor = 115$, $|C| = \lfloor 1500/21 \rfloor = 71$
- $|A \cap B| = \lfloor 1500/91 \rfloor = 16$
- $|A \cap C| = \lfloor 1500/\text{lcm}(7,21) \rfloor = \lfloor 1500/21 \rfloor = 71$
- $|B \cap C| = \lfloor 1500/273 \rfloor = 5$
- $|A \cap B \cap C| = \lfloor 1500/273 \rfloor = 5$

$$|A \cup B \cup C| = 214 + 115 + 71 - 16 - 71 - 5 + 5 = \mathbf{313}$$

> **Note:** Every multiple of 21 is a multiple of 7 ($C \subseteq A$), so the answer equals $|A \cup B| = 214 + 115 - 16 = 313$.$aac86d305$, $a22f11c1e$Use lcm for intersections: lcm(7, 21) = 21 and lcm(13, 21) = 273.$a22f11c1e$, null, 2.5, $a1e44eaed$written$a1e44eaed$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ade1b0d97$a893b4e2-4519-4ec1-8c16-0cde2c8025cb$ade1b0d97$::uuid, $a5b5e8202$Premises: (1) $(p \wedge t) \rightarrow (r \vee s)$, (2) $q \rightarrow (u \wedge t)$, (3) $u \rightarrow p$, (4) $\neg s$. Conclusion: $q \rightarrow r$.

Use a **conditional proof**: assume $q$ and derive $r$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $q$ | Assumption (conditional proof) |
| 2 | $q \rightarrow (u \wedge t)$ | Premise (2) |
| 3 | $u \wedge t$ | Modus ponens, 1, 2 |
| 4 | $u$ | Simplification, 3 |
| 5 | $u \rightarrow p$ | Premise (3) |
| 6 | $p$ | Modus ponens, 4, 5 |
| 7 | $t$ | Simplification, 3 |
| 8 | $p \wedge t$ | Conjunction, 6, 7 |
| 9 | $(p \wedge t) \rightarrow (r \vee s)$ | Premise (1) |
| 10 | $r \vee s$ | Modus ponens, 8, 9 |
| 11 | $\neg s$ | Premise (4) |
| 12 | $r$ | Disjunctive syllogism, 10, 11 |
| 13 | $q \rightarrow r$ | Conditional proof, 1–12 |

So the argument form is **valid**. $\blacksquare$$a5b5e8202$, $a972a7378$Assume q (the hypothesis of the conclusion), derive r, and name the conditional-proof rule at the end.$a972a7378$, $a1dbd1cdb$[{"point": "Conditional proof set-up", "marks": 1}, {"point": "Deriving u, t, p", "marks": 1.5}, {"point": "Deriving r ∨ s and r", "marks": 1.5}, {"point": "Conclusion q → r", "marks": 1}]$a1dbd1cdb$::jsonb, 5, $aa91d7138$written$aa91d7138$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26b8ee94$7244d431-73e8-4bf0-abcd-1deb98b40793$a26b8ee94$::uuid, $aeee1df15$$A = \{p, q, r, s\}$, $R = \{(p,q), (q,p), (q,r), (r,s), (s,p)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730861/focus_fox/pyq_answers/discrete_maths/7244d431-1.png)
*Digraph of R*

**Reflexive closure** $R \cup \Delta$:
$$\{(p,p), (q,q), (r,r), (s,s), (p,q), (q,p), (q,r), (r,s), (s,p)\}$$

**Symmetric closure** $R \cup R^{-1}$, with $R^{-1} = \{(q,p), (p,q), (r,q), (s,r), (p,s)\}$:
$$\{(p,q), (q,p), (q,r), (r,q), (r,s), (s,r), (s,p), (p,s)\}$$

**Transitive closure (Warshall)**, order $p, q, r, s$; $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$:

```
W0 = M_R      W1 (k=p)      W2 (k=q)      W3 (k=r)      W4 (k=s)
0 1 0 0       0 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
1 0 1 0       1 1 1 0       1 1 1 0       1 1 1 1       1 1 1 1
0 0 0 1       0 0 0 1       0 0 0 1       0 0 0 1       1 1 1 1
1 0 0 0       1 1 0 0       1 1 1 0       1 1 1 1       1 1 1 1
```

- $k = p$: rows $\{q, s\}$ × column $\{q\}$: add $(q,q), (s,q)$.
- $k = q$: rows $\{p, q, s\}$ × columns $\{p, q, r\}$: add $(p,p), (p,r), (s,r)$.
- $k = r$: rows $\{p, q, s\}$ × column $\{s\}$: add $(p,s), (q,s), (s,s)$.
- $k = s$: rows $\{p, q, r, s\}$ × columns $\{p, q, r, s\}$: add $(r,p), (r,q), (r,r)$.

**Transitive closure** $= A \times A$ (all 16 pairs), as $p \to q \to r \to s \to p$ is a cycle through all vertices.$aeee1df15$, $a9652c527$Give the three closures separately; for Warshall show each W_k and the pairs added.$a9652c527$, $ac0201aa5$[{"point": "Reflexive closure", "marks": 1}, {"point": "Symmetric closure", "marks": 1}, {"point": "Warshall steps W1–W4", "marks": 2}, {"point": "Final transitive closure", "marks": 1}]$ac0201aa5$::jsonb, 5, $a2ffdf364$written$a2ffdf364$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a56b00a63$c3daf5d6-e4a4-4f43-995c-48ee99abe707$a56b00a63$::uuid, $a172389c0$$\forall x\,(P(x) \rightarrow H(x))$ ($P$: politician, $H$: honest). Negation: $\exists x\,(P(x) \wedge \neg H(x))$.

**"Some politicians are not honest."**$a172389c0$, $a440449b8$Negating 'all' gives 'some … not'.$a440449b8$, null, 1, $aa4d4cadc$written$aa4d4cadc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae8dc8d56$ea03df1c-37ca-43d2-b2e9-a00ed3f71bb6$ae8dc8d56$::uuid, $ab4c06c6f$Domain: all integers.

**(i) $\forall n\,(n + 1 \le n)$: False.** $n + 1 \le n$ would mean $1 \le 0$; e.g. $n = 0$ fails.

**(ii) $\exists n\,(4n = 7)$: False.** $n = 7/4$ is not an integer.$ab4c06c6f$, $a9590114b$Give a counterexample for the universal and explain why no integer witness exists for the existential.$a9590114b$, null, 1, $a96ca7a22$written$a96ca7a22$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ada60a8a7$86f79bcc-7956-4890-84d2-089fdae32474$ada60a8a7$::uuid, $aa7514867$Related iff in the same block:
$$R = \{(1,1), (1,2), (2,1), (2,2), (3,3), (3,4), (4,3), (4,4), (5,5)\}$$$aa7514867$, $adb1ff73f$Each block B contributes B × B; don't forget (5, 5).$adb1ff73f$, null, 1, $a4dff2725$written$a4dff2725$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a365e3e79$93ecd948-8b78-430a-a945-155f2bfc76c4$a365e3e79$::uuid, $ad78f95aa$$|A_6| = \lfloor 100/6 \rfloor = 16$, $|A_8| = \lfloor 100/8 \rfloor = 12$, $|A_6 \cap A_8| = \lfloor 100/\text{lcm}(6,8) \rfloor = \lfloor 100/24 \rfloor = 4$.

$$|A_6 \cup A_8| = 16 + 12 - 4 = \mathbf{24}$$$ad78f95aa$, $a91c5af15$Use lcm(6, 8) = 24, not 48, for the overlap.$a91c5af15$, null, 1, $a21c30d3c$written$a21c30d3c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2d8e3428$d258de41-1b34-4d8b-bc20-02f11d8e4182$a2d8e3428$::uuid, $a1cbe61af$$$A(z) = \sum_{n \ge 0} (n + 1) z^n = 1 + 2z + 3z^2 + \dots = \frac{1}{(1 - z)^2}$$
(differentiate $\frac{1}{1 - z} = \sum z^n$ term by term).$a1cbe61af$, $a9106ba9e$Recognise the derivative of the geometric series.$a9106ba9e$, null, 1, $ae179a7dc$written$ae179a7dc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a80ec1fb1$af334015-7fd1-4895-802d-b6370cc152b4$a80ec1fb1$::uuid, $ade722718$**Abelian group:** a group $(G, *)$ (closure, associativity, identity, inverses) in which $a * b = b * a$ for all $a, b \in G$.

**Example:** $(\mathbb{Z}, +)$: identity 0, inverse of $a$ is $-a$, and $a + b = b + a$.$ade722718$, $a5b3bfe45$State the four group axioms plus commutativity, and give a standard example.$a5b3bfe45$, null, 1, $a4153dfe9$written$a4153dfe9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af50e7581$cbaee033-996e-48a1-997f-de3abded6a5d$af50e7581$::uuid, $aa8244bf5$In $(\mathbb{Z}_6, +_6)$ the identity is 0; the order of $a$ is the least $n \ge 1$ with $na \equiv 0 \pmod 6$.

- $a = 2$: $2, 4, 0$ → **order 3**.
- $a = 5$: $5, 4, 3, 2, 1, 0$ → **order 6** (5 is a generator).$aa8244bf5$, $a120615f8$Add the element repeatedly (mod 6) until you reach 0; equivalently order = 6/gcd(a, 6).$a120615f8$, null, 1, $a1af16eb9$written$a1af16eb9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a269f8e3e$70ea3813-e629-4196-b695-6030c64ae6a5$a269f8e3e$::uuid, $a8fc6fba2$Non-zero $a \in \mathbb{Z}_{10}$ with $\gcd(a, 10) > 1$:

**Zero divisors: 2, 4, 5, 6, 8** (e.g. $2 \cdot 5 = 10 \equiv 0$, $4 \cdot 5 = 20 \equiv 0$, $6 \cdot 5 = 30 \equiv 0$, $8 \cdot 5 = 40 \equiv 0$).$a8fc6fba2$, $acb101a4e$Give a partner for each zero divisor; 1, 3, 7, 9 are units.$acb101a4e$, null, 1, $afef49389$written$afef49389$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9ecf2263$bfdae9a3-3adf-4af0-8106-aee9e8eebb48$a9ecf2263$::uuid, $a899cdfcb$$\{2, 4, 8\}$ is a chain in $(\mathbb{Z}^+, \mid)$: $2 \mid 4 \mid 8$.

- **GLB** $= \gcd(2, 4, 8) = 2$
- **LUB** $= \text{lcm}(2, 4, 8) = 8$$a899cdfcb$, $ac6941b2b$Meet = gcd and join = lcm in the divisibility poset.$ac6941b2b$, null, 1, $a80894dd6$written$a80894dd6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a55895c4d$66b52c07-bf3e-436a-b90e-49e8ffd0ed72$a55895c4d$::uuid, $a7fa4d64a$Let $e$: you send me an e-mail message; $f$: I will finish writing the program; $s$: I will go to sleep early; $w$: I will wake up feeling refreshed.

Premises: $e \rightarrow f$, $\neg e \rightarrow s$, $s \rightarrow w$. Conclusion: $\neg f \rightarrow w$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $e \rightarrow f$ | Premise |
| 2 | $\neg f \rightarrow \neg e$ | Contrapositive of 1 |
| 3 | $\neg e \rightarrow s$ | Premise |
| 4 | $\neg f \rightarrow s$ | Hypothetical syllogism, 2, 3 |
| 5 | $s \rightarrow w$ | Premise |
| 6 | $\neg f \rightarrow w$ | Hypothetical syllogism, 4, 5 |

So the premises lead to the conclusion: "If I do not finish writing the program, then I will wake up feeling refreshed." $\blacksquare$$a7fa4d64a$, $a21a7e9e9$Take the contrapositive of the first premise, then chain with hypothetical syllogism twice.$a21a7e9e9$, $ada2c34c9$[{"point": "Propositional translation", "marks": 1.5}, {"point": "Contrapositive step", "marks": 1}, {"point": "Hypothetical syllogism steps", "marks": 2}, {"point": "Conclusion", "marks": 0.5}]$ada2c34c9$::jsonb, 5, $a8321cb55$written$a8321cb55$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8d366b13$0dca0350-1416-4590-873e-303727090054$a8d366b13$::uuid, $a528a02d5$Let $P(n)$: $3 \mid n^3 + 2n$.

**Basis ($n = 1$):** $1 + 2 = 3$, divisible by 3. ✓

**Inductive hypothesis:** assume $k^3 + 2k = 3m$ for some integer $m$.

**Inductive step:**
$$(k + 1)^3 + 2(k + 1) = k^3 + 3k^2 + 3k + 1 + 2k + 2$$
$$= (k^3 + 2k) + 3k^2 + 3k + 3$$
$$= 3m + 3(k^2 + k + 1) = 3(m + k^2 + k + 1)$$

So $3 \mid (k+1)^3 + 2(k+1)$, i.e. $P(k+1)$ holds.

By mathematical induction, $n^3 + 2n$ is divisible by 3 for all positive integers $n$. $\blacksquare$$a528a02d5$, $a59e2f18e$Expand and regroup so that k³ + 2k appears, and show the remaining terms carry a factor 3.$a59e2f18e$, $a5a10baf5$[{"point": "Basis", "marks": 1}, {"point": "Inductive hypothesis", "marks": 1}, {"point": "Expansion and regrouping", "marks": 2}, {"point": "Conclusion", "marks": 1}]$a5a10baf5$::jsonb, 5, $a7e6b8ed2$written$a7e6b8ed2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a732b760f$f1274eb5-fda9-4137-8326-7fb963d543ae$a732b760f$::uuid, $ab118830d$$A = \{a_1, a_2, a_3\}$, $R = \{(a_1,a_3), (a_3,a_2), (a_3,a_1)\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730879/focus_fox/pyq_answers/discrete_maths/f1274eb5-1.png)
*Digraph of R*

**Warshall:** $W_k[i][j] = W_{k-1}[i][j] \vee (W_{k-1}[i][k] \wedge W_{k-1}[k][j])$, order $a_1, a_2, a_3$.

```
W0 = M_R      W1 (k=a1)     W2 (k=a2)     W3 (k=a3)
0 0 1         0 0 1         0 0 1         1 1 1
0 0 0         0 0 0         0 0 0         0 0 0
1 1 0         1 1 1         1 1 1         1 1 1
```

- $k = a_1$: column $a_1$ has row $\{a_3\}$; row $a_1$ has column $\{a_3\}$. Add $(a_3, a_3)$.
- $k = a_2$: row $a_2$ is all 0. No change.
- $k = a_3$: column $a_3$ has rows $\{a_1, a_3\}$; row $a_3$ has columns $\{a_1, a_2, a_3\}$. Add $(a_1,a_1), (a_1,a_2)$.

**Transitive closure:**
$$R^* = \{(a_1,a_1), (a_1,a_2), (a_1,a_3), (a_3,a_1), (a_3,a_2), (a_3,a_3)\}$$
($a_2$ has no outgoing edges, so its row stays empty.)$ab118830d$, $ab39a48f9$Show W1, W2, W3 and the pairs added at each step.$ab39a48f9$, $afafa8331$[{"point": "Initial matrix", "marks": 1}, {"point": "W1–W3 correctly computed", "marks": 3}, {"point": "Final closure", "marks": 1}]$afafa8331$::jsonb, 5, $a9af2173c$written$a9af2173c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3ed7ee85$e1c1d613-b9c8-4908-b915-acf452c1dc67$a3ed7ee85$::uuid, $a5c4c9573$$R$ on $\mathbb{Z}^+$: $(a, b) \in R \iff a + b$ is even.

1. **Reflexive:** $a + a = 2a$ is even, so $(a, a) \in R$.
2. **Symmetric:** if $a + b$ is even then $b + a = a + b$ is even, so $(b, a) \in R$.
3. **Transitive:** let $a + b = 2k$ and $b + c = 2l$. Adding,
$$a + 2b + c = 2(k + l) \Rightarrow a + c = 2(k + l - b)$$
which is even, so $(a, c) \in R$.

Hence $R$ is an **equivalence relation**.

**Equivalence classes:** $a + b$ is even iff $a$ and $b$ have the same parity, so
- $[1] = \{1, 3, 5, \dots\}$ (odd positive integers),
- $[2] = \{2, 4, 6, \dots\}$ (even positive integers).$a5c4c9573$, $a1171c690$For transitivity add the two equations and isolate a + c; mentioning the two classes earns extra credit.$a1171c690$, $a453a5116$[{"point": "Reflexive", "marks": 1}, {"point": "Symmetric", "marks": 1}, {"point": "Transitive with algebra", "marks": 2}, {"point": "Equivalence classes", "marks": 1}]$a453a5116$::jsonb, 5, $af8cbe387$written$af8cbe387$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acbd24516$8a99a54a-4bfb-49c2-bab1-fc9a119c22e5$acbd24516$::uuid, $af9bcacf6$$$a_n = a_{n-1} + 2a_{n-2} + 2^n \;(n \ge 2), \quad a_0 = 4, \; a_1 = 12$$

**Step 1: homogeneous solution.** $r^2 - r - 2 = 0 \Rightarrow (r - 2)(r + 1) = 0 \Rightarrow r = 2, -1$.
$$a_n^{(h)} = A\, 2^n + B\, (-1)^n$$

**Step 2: particular solution.** $F(n) = 2^n$ and 2 is a root of multiplicity 1, so try $a_n^{(p)} = C n\, 2^n$:
$$Cn2^n = C(n-1)2^{n-1} + 2C(n-2)2^{n-2} + 2^n$$
Divide by $2^{n-2}$: $4Cn = 2C(n - 1) + 2C(n - 2) + 4 = 4Cn - 6C + 4 \Rightarrow 6C = 4 \Rightarrow C = \frac23$.

**Step 3: general solution.** $a_n = A\,2^n + B\,(-1)^n + \frac23 n\, 2^n$.

**Step 4: initial conditions.**
- $n = 0$: $A + B = 4$.
- $n = 1$: $2A - B + \frac43 = 12 \Rightarrow 2A - B = \frac{32}{3}$.

Adding: $3A = \frac{44}{3} \Rightarrow A = \frac{44}{9}$, $B = 4 - \frac{44}{9} = -\frac89$.

$$a_n = \frac{44}{9}\, 2^n - \frac{8}{9}(-1)^n + \frac{2}{3}\, n\, 2^n$$

**Check:** $a_2 = \frac{176}{9} - \frac89 + \frac{16}{3} = \frac{168}{9} + \frac{48}{9} = 24$, and $a_2 = 12 + 2(4) + 4 = 24$ ✓. Likewise $a_3 = 56$ ✓.$af9bcacf6$, $aaf48e796$Since 2 is a characteristic root, the trial solution must be Cn·2ⁿ; using C·2ⁿ fails.$aaf48e796$, $a5089ee37$[{"point": "Characteristic roots and homogeneous solution", "marks": 1}, {"point": "Trial Cn2^n and C = 2/3", "marks": 2}, {"point": "Constants A, B", "marks": 1.5}, {"point": "Check", "marks": 0.5}]$a5089ee37$::jsonb, 5, $a974d484a$written$a974d484a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac7d5bf6e$63b0dc79-316d-4edd-9969-32cd466800e6$ac7d5bf6e$::uuid, $ae9ec4935$$G = \mathbb{R}$, $a * b = a + b - ab$.

1. **Closure:** $a + b - ab$ is real. ✓
2. **Associativity:**
$$(a * b) * c = (a + b - ab) + c - (a + b - ab)c = a + b + c - ab - bc - ca + abc$$
$$a * (b * c) = a + (b + c - bc) - a(b + c - bc) = a + b + c - ab - bc - ca + abc$$
Equal. ✓
3. **Identity:** $a * e = a \Rightarrow a + e - ae = a \Rightarrow e(1 - a) = 0$ for all $a$, so $e = 0$. Check: $a * 0 = 0 * a = a$. ✓
4. **Inverse:** need $a'$ with $a * a' = 0$: $a + a' - aa' = 0 \Rightarrow a'(1 - a) = -a \Rightarrow a' = \dfrac{a}{a - 1}$.
This is undefined when $a = 1$. Indeed $1 * x = 1 + x - x = 1 \ne 0$ for every $x$, so **1 has no inverse**.

**Conclusion: $(\mathbb{R}, *)$ is not a group.** It is a commutative monoid (semigroup with identity 0).

> **Note:** On $G = \mathbb{R} \setminus \{1\}$ it is an abelian group: closure holds since $1 - a * b = (1 - a)(1 - b) \ne 0$, and $a^{-1} = \frac{a}{a - 1} \ne 1$.$ae9ec4935$, $a274b21f1$Find the identity first, then show the specific element (a = 1) with no inverse.$a274b21f1$, $a3e77495e$[{"point": "Closure", "marks": 0.5}, {"point": "Associativity", "marks": 1.5}, {"point": "Identity 0", "marks": 1}, {"point": "Inverse fails for a = 1, conclusion", "marks": 2}]$a3e77495e$::jsonb, 5, $a89905ef4$written$a89905ef4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4a0198f6$3c337718-5a0e-4c95-8cf0-fff85c7801a9$a4a0198f6$::uuid, $a8ff8cb7e$**Field:** a commutative ring with unity $1 \ne 0$ in which every non-zero element has a multiplicative inverse.

**$(\mathbb{Z}_5, +_5)$ is an abelian group:** closed, associative, identity 0, inverses $0 \leftrightarrow 0$, $1 \leftrightarrow 4$, $2 \leftrightarrow 3$, and commutative.

**$\times_5$:** closed, associative and commutative (inherited from integer multiplication, reduced mod 5); unity 1.

**Distributive law:** $a \times_5 (b +_5 c) = (a \times_5 b) +_5 (a \times_5 c)$, because $a(b + c) = ab + ac$ in $\mathbb{Z}$ and reducing mod 5 respects sums and products.

So $(\mathbb{Z}_5, +_5, \times_5)$ is a commutative ring with unity.

**Multiplication table of non-zero elements:**

| ×₅ | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| **1** | 1 | 2 | 3 | 4 |
| **2** | 2 | 4 | 1 | 3 |
| **3** | 3 | 1 | 4 | 2 |
| **4** | 4 | 3 | 2 | 1 |

Every row contains 1, so every non-zero element has an inverse: $1^{-1} = 1$, $2^{-1} = 3$, $3^{-1} = 2$, $4^{-1} = 4$. (No product of non-zero elements is 0, so there are no zero divisors.)

Hence **$(\mathbb{Z}_5, +_5, \times_5)$ is a field.** (In general $\mathbb{Z}_n$ is a field iff $n$ is prime.)$a8ff8cb7e$, $a85c8d0c0$Check the ring axioms briefly, then show the multiplication table proving every non-zero element has an inverse.$a85c8d0c0$, $a7088c216$[{"point": "Additive abelian group", "marks": 1}, {"point": "Multiplication closed, associative, commutative with unity", "marks": 1}, {"point": "Distributive law", "marks": 1}, {"point": "Multiplicative inverses of 1–4 (table)", "marks": 2}]$a7088c216$::jsonb, 5, $a38220ef5$written$a38220ef5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6b21e76b$e282585b-7801-4c70-b81d-e01ae8f14393$a6b21e76b$::uuid, $a1d0bdf9f$$$\neg p \wedge (p \vee \neg q) \equiv (\neg p \wedge p) \vee (\neg p \wedge \neg q) \equiv F \vee (\neg p \wedge \neg q) \equiv \neg p \wedge \neg q$$
(distributive, negation and identity laws).

**English:** "Swimming at the New Jersey shore is not allowed, and sharks have not been spotted near the shore."$a1d0bdf9f$, $ac50e91ba$Simplify first with the distributive law, then translate the simplified form.$ac50e91ba$, null, 2, $a0388b55c$written$a0388b55c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad385f12b$85bbd8e0-9b64-4f9e-a37d-52da42349a79$ad385f12b$::uuid, $a47aec6f3$Let $D(x)$: $x$ is a driver; $O(x)$: $x$ obeys the speed limit (domain: all people).

$$\exists x\,(D(x) \wedge \neg O(x))$$
(If the domain is drivers: $\exists x\, \neg O(x)$.)$a47aec6f3$, $addaf3baa$Use ∧ inside ∃, not →.$addaf3baa$, null, 2, $a4431d80f$written$a4431d80f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abbc57f85$ec978d50-6083-40e8-9eea-7f2c2a3ec53a$abbc57f85$::uuid, $a2aa1c515$$p$: James is young, $q$: James is strong. Statement: $p \wedge q$.

$\neg(p \wedge q) \equiv \neg p \vee \neg q$ (De Morgan).

**Negation:** "James is not young or James is not strong."$a2aa1c515$, $aab3d063b$De Morgan turns 'and' into 'or' when negating.$aab3d063b$, null, 2, $af010d206$written$af010d206$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a77fca6d2$e73430cd-978f-4b67-8493-70353c342acf$a77fca6d2$::uuid, $afe2e4998$$a \mid b$ means $b = ka$ for some integer $k$. So $a \mid 0$ for every $a$ ($0 = 0 \cdot a$), but $0 \mid b$ only for $b = 0$.

$$R = \{(0,0), (2,0), (2,2), (2,4), (2,6), (3,0), (3,3), (3,6), (4,0), (4,4), (6,0), (6,6)\}$$
(12 ordered pairs.)$afe2e4998$, $a269ccdcb$Remember every number divides 0, and 0 divides only 0.$a269ccdcb$, null, 2, $acef8f319$written$acef8f319$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5b8833c9$c2ea2bae-d389-4822-9137-5d2180ba710f$a5b8833c9$::uuid, $a8022156f$For $\succeq$ on $S = \{1, 2, 3, 4, 6, 12\}$, $a \preceq b$ means $a \ge b$, so the order is the chain $12 \preceq 6 \preceq 4 \preceq 3 \preceq 2 \preceq 1$.

$b$ **covers** $a$ if $a \preceq b$, $a \ne b$, and nothing lies strictly between them. In a chain, each element is covered only by the next one.

**Covering relation:** $\{(12, 6), (6, 4), (4, 3), (3, 2), (2, 1)\}$.$a8022156f$, $a6135df42$Under ≥ the order is reversed and is a chain, so only consecutive elements form covering pairs.$a6135df42$, null, 2, $ade688b0b$written$ade688b0b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab57063b4$c797e42a-3887-42c5-aa54-3b18df97cc37$ab57063b4$::uuid, $a86056d38$"A sufficient condition for $q$ is $p$" means $p \rightarrow q$, with $p$: you bought the computer less than a year ago; $q$: the warranty is good.

- **If $p$, then $q$:** "If you bought the computer less than a year ago, then the warranty is good."
- **Converse ($q \rightarrow p$):** "If the warranty is good, then you bought the computer less than a year ago."
- **Contrapositive ($\neg q \rightarrow \neg p$):** "If the warranty is not good, then you did not buy the computer less than a year ago."$a86056d38$, $aa673d97f$The sufficient condition becomes the 'if' part; the contrapositive negates and swaps.$aa673d97f$, null, 2.5, $ad3e992d2$written$ad3e992d2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3880d167$729cc7c6-8f64-4dbe-b598-6cbb0dd7f6c6$a3880d167$::uuid, $a3ee75d3c$$R$ on $\mathbb{R}$: $(x, y) \in R \iff xy \ge 0$.

- **Reflexive: Yes.** $x \cdot x = x^2 \ge 0$.
- **Symmetric: Yes.** $xy \ge 0 \Rightarrow yx = xy \ge 0$.
- **Antisymmetric: No.** $(1, 2) \in R$ and $(2, 1) \in R$ but $1 \ne 2$.
- **Transitive: No.** $(1, 0) \in R$ ($0 \ge 0$) and $(0, -1) \in R$ ($0 \ge 0$), but $(1, -1) \notin R$ since $1 \cdot (-1) = -1 < 0$.

**Not an equivalence relation**, because it is not transitive (0 is related to everything and links positives with negatives).$a3ee75d3c$, $acdbe047e$The counterexample for transitivity must go through 0.$acdbe047e$, null, 2.5, $aefe468e3$written$aefe468e3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3ee34d4a$4546901e-abae-4749-83ca-87c72812f6f4$a3ee34d4a$::uuid, $a7c5297ae$Poset $(\{2, 4, 5, 10, 12, 20, 25\}, \mid)$.

Covering pairs: $2 \to 4$, $2 \to 10$, $4 \to 12$, $4 \to 20$, $5 \to 10$, $5 \to 25$, $10 \to 20$.

![Hasse diagram of ({2,4,5,10,12,20,25}, |)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730855/focus_fox/pyq_answers/discrete_maths/4546901e-1.png)
*Hasse diagram of ({2,4,5,10,12,20,25}, |)*

**Is it a lattice? No.** A lattice needs a GLB and a LUB for every pair.
- $\{2, 5\}$ has **no lower bound** in the set (no element divides both 2 and 5), so no GLB.
- $\{12, 20\}$ has **no upper bound** (no element is a multiple of both), so no LUB.

So the poset is **not a lattice**.$a7c5297ae$, $aced2755d$One pair without a GLB or LUB is enough to show it is not a lattice; name the pair.$aced2755d$, null, 2.5, $a20656b3e$written$a20656b3e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad487f568$dec77463-07a1-4563-b3ee-fb651ccd2ec6$ad487f568$::uuid, $a9eb14e3a$$A = \{1, 2, 3, 4\}$, $R = \{(1,2), (2,1), (2,3)\}$.

Using $R^* = R \cup R^2 \cup R^3 \cup \dots$:
- $R^2 = R \circ R$: $(1,2),(2,1) \Rightarrow (1,1)$; $(1,2),(2,3) \Rightarrow (1,3)$; $(2,1),(1,2) \Rightarrow (2,2)$. So $R^2 = \{(1,1), (1,3), (2,2)\}$.
- $R^3$ (pairs $(a, c)$ with $(a, b) \in R^2$, $(b, c) \in R$): $(1,1),(1,2) \Rightarrow (1,2)$; $(2,2),(2,1) \Rightarrow (2,1)$; $(2,2),(2,3) \Rightarrow (2,3)$. So $R^3 = R$, and higher powers repeat $R^2, R^3$. No new pairs.

**Warshall check** (rows/columns 1–4):
```
W0 = M_R      W1 (k=1)      W2 (k=2)      W3, W4
0 1 0 0       0 1 0 0       1 1 1 0       same as W2
1 0 1 0       1 1 1 0       1 1 1 0
0 0 0 0       0 0 0 0       0 0 0 0
0 0 0 0       0 0 0 0       0 0 0 0
```

**Transitive closure:**
$$R^* = \{(1,1), (1,2), (1,3), (2,1), (2,2), (2,3)\}$$$a9eb14e3a$, $aa04984e1$Keep computing powers until no new pairs appear (or use Warshall), and include pairs like (1,1) that arise from the 2-cycle.$aa04984e1$, null, 2.5, $a5177fcf7$written$a5177fcf7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a07880e$aeff8098-3964-446e-a72e-2efd1d208e39$a0a07880e$::uuid, $aa2fd5e86$Domain: all people. $U(x)$: $x$ is enrolled in the university; $D(x)$: $x$ has lived in a dormitory; $m$ = Mia.

Premises: $\forall x\,(U(x) \rightarrow D(x))$, $\neg D(m)$. Conclusion: $\neg U(m)$.

| Step | Statement | Reason |
|---|---|---|
| 1 | $\forall x\,(U(x) \rightarrow D(x))$ | Premise |
| 2 | $U(m) \rightarrow D(m)$ | Universal instantiation |
| 3 | $\neg D(m)$ | Premise |
| 4 | $\neg U(m)$ | Modus tollens, 2, 3 |

**The argument is correct (valid)**: it is an instance of **universal modus tollens**.$aa2fd5e86$, $a75b8c3ba$Name universal instantiation and modus tollens; together they are universal modus tollens.$a75b8c3ba$, null, 2.5, $a6f12ccef$written$a6f12ccef$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0e4b7b25$633e76b9-2549-4826-900e-d087b48e52a8$a0e4b7b25$::uuid, $aaf99ff7e$$R = \{(f, g) : f'(x) = g'(x) \text{ for all } x \in \mathbb{R}\}$ on differentiable functions.

1. **Reflexive:** $f'(x) = f'(x)$, so $(f, f) \in R$.
2. **Symmetric:** $f' = g' \Rightarrow g' = f'$, so $(g, f) \in R$.
3. **Transitive:** $f' = g'$ and $g' = h' \Rightarrow f' = h'$, so $(f, h) \in R$.

Hence $R$ is an **equivalence relation**.

**Class of $f(x) = x^2$:** $g \in [f]$ iff $g'(x) = 2x$ for all $x$, i.e. $(g - f)' = 0$, so $g - f$ is a constant (mean value theorem).
$$[x^2] = \{\, g : g(x) = x^2 + C,\ C \in \mathbb{R} \,\}$$$aaf99ff7e$, $a8063059a$Each property follows from equality of derivatives; the class is x² + C, justified by (g − f)′ = 0.$a8063059a$, null, 2.5, $aed685f7a$written$aed685f7a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac031aae8$949c648f-eecd-42fb-8ee4-f75d887326b3$ac031aae8$::uuid, $a00c4305e$> **Note:** This is the textbook problem $3^n < n!$ for $n > 6$ (the superscript seems lost in "3n"). The threshold 6 fits $3^n$: $3^6 = 729 > 6! = 720$ but $3^7 = 2187 < 5040$. Both versions are proved below.

### $3^n < n!$ for $n \ge 7$
Let $P(n)$: $3^n < n!$.

**Basis ($n = 7$):** $3^7 = 2187 < 7! = 5040$. ✓

**Inductive hypothesis:** assume $3^k < k!$ for some $k \ge 7$.

**Inductive step:**
$$3^{k+1} = 3 \cdot 3^k < 3 \cdot k! < (k + 1) \cdot k! = (k + 1)!$$
(using the hypothesis, then $3 < k + 1$ since $k \ge 7$). So $P(k+1)$ holds.

By induction, $3^n < n!$ for every integer $n > 6$. $\blacksquare$

### As printed: $3n < n!$ for $n \ge 7$
**Basis:** $21 < 5040$. **Step:** if $3k < k!$, then $(k + 1)! = (k + 1)\,k! > (k + 1) \cdot 3k \ge 3(k + 1)$, since $k \ge 1$. So $3(k + 1) < (k + 1)!$. $\blacksquare$$a00c4305e$, $a5282a118$Use n = 7 as the basis (not n = 1), and explain why the factor 3 < k + 1 in the inductive step.$a5282a118$, null, 2.5, $a653c4d20$written$a653c4d20$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b59ac33$956141ad-b22b-4329-928a-b8d3fa592c7b$a4b59ac33$::uuid, $a905a2e43$$p$: monkeys can fly (**false**); $q$: Rahul is in Japan (unknown).

$p \rightarrow q$ is false only when $p$ is true and $q$ is false. Since $p$ is false, $p \rightarrow q$ is **true** whatever the truth value of $q$ (it is *vacuously true*).$a905a2e43$, $ab49fd554$Recall that an implication with a false hypothesis is always true.$ab49fd554$, null, 1, $a406818e1$written$a406818e1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3c544d86$fe605dd4-2895-45bf-97e5-c6c339c1792c$a3c544d86$::uuid, $ab503650e$$R = (A_1 \times A_1) \cup (A_2 \times A_2)$:

$$R = \{(1,1), (1,2), (1,3), (1,4), (2,1), (2,2), (2,3), (2,4), (3,1), (3,2), (3,3), (3,4), (4,1), (4,2), (4,3), (4,4), (a,a), (a,b), (b,a), (b,b)\}$$

($4^2 + 2^2 = 20$ pairs.)$ab503650e$, $a0c7afd87$Each block of size k gives k² ordered pairs; total 16 + 4 = 20.$a0c7afd87$, null, 1, $a36ab772c$written$a36ab772c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a75eaf371$90ad3d26-651e-49ab-8f43-119a01d9b877$a75eaf371$::uuid, $abbd7619d$$f(x) = x^3 - x = x(x - 1)(x + 1)$.

- **Not one-one:** $f(-1) = f(0) = f(1) = 0$.
- **Onto:** $f$ is continuous with $f(x) \to +\infty$ as $x \to +\infty$ and $f(x) \to -\infty$ as $x \to -\infty$, so by the intermediate value theorem every real $y$ is a value of $f$.

**$f$ is onto but not one-one** (so not a bijection).$abbd7619d$, $a1d0ac9c5$One repeated value disproves one-one; use the limits and continuity for onto.$a1d0ac9c5$, null, 1, $a01f0c005$written$a01f0c005$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a743982a0$65498a7f-36ea-44ed-a8a0-53732826b2bf$a743982a0$::uuid, $af1955bd3$$|A_4| = 25$, $|A_9| = 11$, $|A_4 \cap A_9| = \lfloor 100/36 \rfloor = 2$.

Exactly one ("either but not both"):
$$|A_4| + |A_9| - 2|A_4 \cap A_9| = 25 + 11 - 4 = \mathbf{32}$$$af1955bd3$, $ad43f0761$'But not both' means subtract the intersection twice.$ad43f0761$, null, 1, $ab99a7b6d$written$ab99a7b6d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaf701ef6$a93ca1c9-3122-4971-a31a-eb0216d92bd4$aaf701ef6$::uuid, $ad4752157$Identity is 1 and $w^3 = 1$.

| Element | Inverse | Check |
|---|---|---|
| 1 | 1 | $1 \cdot 1 = 1$ |
| $w$ | $w^2$ | $w \cdot w^2 = w^3 = 1$ |
| $w^2$ | $w$ | $w^2 \cdot w = 1$ |$ad4752157$, $a0c684b5c$Find the element whose product with each gives the identity 1.$a0c684b5c$, null, 1, $adf4b8da5$written$adf4b8da5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abbfb6b2a$1b65f0e8-aa9a-4204-a153-18f2ede5156d$abbfb6b2a$::uuid, $adce6d095$$(\mathbb{N}, +)$ with $\mathbb{N} = \{1, 2, 3, \dots\}$: addition is closed and associative, so it is a **semigroup**. It is **not a group**: there is no identity (0 ∉ ℕ), and so no inverses.

(Another example: $(\mathbb{Z}, \times)$ is a semigroup, even a monoid, but 2 has no inverse.)$adce6d095$, $a817d363f$Show closure and associativity, then name the group axiom that fails.$a817d363f$, null, 1, $a7ab2e9c6$written$a7ab2e9c6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6089e540$b28388d2-75a8-454c-84b6-6fafc6dc444b$a6089e540$::uuid, $a5f115c77$**Complete graph $K_n$:** a simple graph on $n$ vertices with exactly one edge between every pair of distinct vertices. Each vertex has degree $n - 1$.

Degree 8 $\Rightarrow n = 9$. Edges $= \binom{9}{2} = \frac{9 \times 8}{2} = \mathbf{36}$.$a5f115c77$, $a5be65e11$Use deg = n − 1 and then |E| = n(n−1)/2.$a5be65e11$, null, 1, $a15d0da6f$written$a15d0da6f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00ece569$f786546a-53ca-4e4f-bb45-6b41f42d1291$a00ece569$::uuid, $a63fcdb45$Identity $e$: $a * e = a$ for all $a \ne 0$:
$$\frac{ae}{2} = a \Rightarrow e = 2$$
Check: $2 * a = \frac{2a}{2} = a$. **Identity element $= 2$.**$a63fcdb45$, $a8e65c62b$Solve a * e = a for e and check both sides.$a8e65c62b$, null, 1, $ae0712709$written$ae0712709$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad0beed3e$ac6d9127-48c3-4d29-aafa-2a062c8c9af7$ad0beed3e$::uuid, $a85706a1d$**Contradiction:** a compound proposition that is false for every assignment of truth values.

**Method 1: laws of logic.**
$$(p \rightarrow q) \wedge (p \wedge \neg q)$$
$$\equiv (\neg p \vee q) \wedge (p \wedge \neg q) \quad \text{(implication law)}$$
$$\equiv (\neg p \vee q) \wedge \neg(\neg p \vee q) \quad \text{(De Morgan: } p \wedge \neg q \equiv \neg(\neg p \vee q)\text{)}$$
$$\equiv F \quad \text{(negation law: } x \wedge \neg x \equiv F\text{)}$$

**Method 2: truth table.**

| p | q | p→q | ¬q | p∧¬q | (p→q)∧(p∧¬q) |
|---|---|---|---|---|---|
| T | T | T | F | F | F |
| T | F | F | T | T | F |
| F | T | T | F | F | F |
| F | F | T | T | F | F |

The final column is **F in every row**, so the proposition is a **contradiction**.$a85706a1d$, $af008771a$Notice that p ∧ ¬q is exactly the negation of p → q; say so explicitly.$af008771a$, $a93b744ef$[{"point": "Definition of contradiction", "marks": 1}, {"point": "Logical-law reduction or correct truth table", "marks": 3}, {"point": "Conclusion", "marks": 1}]$a93b744ef$::jsonb, 5, $a9f1b13f3$written$a9f1b13f3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ccff564$4ee2fe99-9eee-49e4-8ed4-ac7e8b57713f$a8ccff564$::uuid, $a64b45a73$$a \equiv b \pmod 7 \iff 7 \mid (a - b)$, i.e. $a - b = 7k$ for some integer $k$.

1. **Reflexive:** $a - a = 0 = 7 \cdot 0$, so $a \equiv a \pmod 7$ for all $a \in \mathbb{Z}$.
2. **Symmetric:** if $a - b = 7k$, then $b - a = 7(-k)$, so $b \equiv a \pmod 7$.
3. **Transitive:** if $a - b = 7k$ and $b - c = 7l$, then
$$a - c = (a - b) + (b - c) = 7(k + l)$$
so $a \equiv c \pmod 7$.

Hence congruence modulo 7 is an **equivalence relation** on $\mathbb{Z}$.

**Equivalence classes:** $[0], [1], \dots, [6]$, where $[r] = \{7q + r : q \in \mathbb{Z}\}$, e.g. $[3] = \{\dots, -11, -4, 3, 10, 17, \dots\}$. They partition $\mathbb{Z}$.$a64b45a73$, $a1a15a8e8$Write 7k and 7l explicitly in each step; listing the 7 classes is a good finishing touch.$a1a15a8e8$, $a63b75aa3$[{"point": "Reflexive", "marks": 1.5}, {"point": "Symmetric", "marks": 1.5}, {"point": "Transitive", "marks": 1.5}, {"point": "Conclusion/classes", "marks": 0.5}]$a63b75aa3$::jsonb, 5, $aabf0f1ac$written$aabf0f1ac$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aff69407d$19acb5d4-56eb-44ec-a852-aa2cb37db1be$aff69407d$::uuid, $a80bb9c68$$p$: Mei walks to class; $q$: Mei takes the bus to class. Statement: $p \vee q$.

$\neg(p \vee q) \equiv \neg p \wedge \neg q$.

**Negation:** "Mei does not walk to class and does not take the bus to class."$a80bb9c68$, $a62392fb9$De Morgan: the negation of 'or' is 'and' of the negations.$a62392fb9$, null, 2, $a7eb2a94e$written$a7eb2a94e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad88c18fe$d884f31f-3fa2-4fca-a82c-526e2b9f5df1$ad88c18fe$::uuid, $aa486aa30$Let $p(x)$: $x^2 \ne 0$; $q(x)$: $x \ne 0$. Premises: $\forall x\,(p(x) \rightarrow q(x))$ and $q(a)$. Conclusion: $p(a)$.

Form: $(p \rightarrow q) \wedge q \Rightarrow p$, the fallacy of **affirming the conclusion**, which is **not a valid** argument form (fails when $p = F$, $q = T$).

**The argument is invalid**, even though its conclusion ($a \ne 0 \Rightarrow a^2 \ne 0$) happens to be true.$aa486aa30$, $abc926986$Validity depends on the form, not on whether the conclusion is true.$abc926986$, null, 2, $a1e66e94c$written$a1e66e94c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad44784e5$28fee60b-3e55-43ce-81fa-520ae8ed9d03$ad44784e5$::uuid, $ab1e57cb3$Output $(p \wedge \neg r) \vee (\neg q \wedge r)$:
1. Invert $r$ and $q$ with two inverters (NOT gates): $\neg r$, $\neg q$.
2. AND gate 1: inputs $p, \neg r$ → $p \wedge \neg r$.
3. AND gate 2: inputs $\neg q, r$ → $\neg q \wedge r$.
4. OR gate: inputs from the two AND gates → output.

![Circuit: two inverters, two AND gates, one OR gate](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730847/focus_fox/pyq_answers/discrete_maths/28fee60b-1.png)
*Circuit: two inverters, two AND gates, one OR gate*$ab1e57cb3$, $a757ee06b$Label every gate and wire with the expression it carries.$a757ee06b$, null, 2, $aa336b2d8$written$aa336b2d8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac3308606$42f83e1e-183f-4f7c-aeb7-4744c5f3072b$ac3308606$::uuid, $ac2e79cc3$$(a, b) \in R$ iff $a \mid b$, on $\{1, 2, 3, 4, 5, 6\}$:

$$R = \{(1,1), (1,2), (1,3), (1,4), (1,5), (1,6), (2,2), (2,4), (2,6), (3,3), (3,6), (4,4), (5,5), (6,6)\}$$
(14 pairs.)$ac2e79cc3$, $a60a0551b$Go through each a and list all its multiples in the set, including a itself.$a60a0551b$, null, 2, $a9f52080f$written$a9f52080f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04a5b6bc$f6767ce0-8779-4b0f-aea9-62413e152c0b$a04a5b6bc$::uuid, $aac8b14fb$Let $m$: the system is in multiuser state; $n$: it is operating normally; $k$: the kernel is functioning; $i$: the system is in interrupt mode.

Specifications:
1. $m \leftrightarrow n$
2. $n \rightarrow k$
3. $\neg k \vee i$
4. $\neg m \rightarrow i$
5. $\neg i$

Spec 5 needs $i = F$, so of the 16 rows only the 8 with $i = F$ can work. They are listed below ($i = F$ in every row).

| m | n | k | 1: m↔n | 2: n→k | 3: ¬k∨i | 4: ¬m→i | 5: ¬i | all true? |
|---|---|---|---|---|---|---|---|---|
| T | T | T | T | T | **F** | T | T | no |
| T | T | F | T | **F** | T | T | T | no |
| T | F | T | **F** | T | F | T | T | no |
| T | F | F | **F** | T | T | T | T | no |
| F | T | T | **F** | T | F | F | T | no |
| F | T | F | **F** | F | T | F | T | no |
| F | F | T | T | T | **F** | **F** | T | no |
| F | F | F | T | T | T | **F** | T | no |

(Rows with $i = T$ make spec 5 false.) **No row makes all five true, so the specifications are inconsistent.**

**Reasoning check:** $\neg i$ and (4) give $m$ (modus tollens); (1) gives $n$; (2) gives $k$; (3) with $k$ gives $i$, contradicting $\neg i$.$aac8b14fb$, $a646e12f1$Use spec 5 to fix i = F and reduce the table; then confirm with a short chain of inference.$a646e12f1$, $ac53346be$[{"point": "Propositional translation", "marks": 1}, {"point": "Truth table (reduced or full)", "marks": 2.5}, {"point": "Conclusion: inconsistent", "marks": 1}, {"point": "Supporting argument", "marks": 0.5}]$ac53346be$::jsonb, 5, $ab76d7827$written$ab76d7827$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af3f1673b$0aae02d4-1f4e-4db7-bc86-f954c11ae07b$af3f1673b$::uuid, $ab8776ec6$Domain: all people. $C(x)$: $x$ is in your class; $P(x)$: $x$ has a cellular phone; $F(x)$: $x$ has seen a foreign movie.

**(i)** $\forall x\,(C(x) \rightarrow P(x))$

**(ii)** $\exists x\,(C(x) \wedge F(x))$$ab8776ec6$, $af325c3a7$Use → with ∀ and ∧ with ∃ when the domain is all people.$af325c3a7$, null, 2.5, $a417218fd$written$a417218fd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad3cd5967$573d21b2-82ac-42fd-a521-5cbc389909c8$ad3cd5967$::uuid, $ac91182a9$"$q$ whenever $p$" means $p \rightarrow q$: "If it is raining, then the home team wins."
($p$: it is raining; $q$: the home team wins.)

- **Contrapositive ($\neg q \rightarrow \neg p$):** "If the home team does not win, then it is not raining."
- **Converse ($q \rightarrow p$):** "If the home team wins, then it is raining."
- **Inverse ($\neg p \rightarrow \neg q$):** "If it is not raining, then the home team does not win."$ac91182a9$, $af70f0183$Identify the hypothesis ('whenever' introduces it) before forming the three variants.$af70f0183$, null, 2.5, $ade7e2dbe$written$ade7e2dbe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aab0ec5c0$ab8ce703-87f4-4806-9f26-6346843d28ad$aab0ec5c0$::uuid, $aff6e0823$Let $P(n)$: $6 \mid n^3 - n$, for $n \ge 0$.

**Basis ($n = 0$):** $0^3 - 0 = 0 = 6 \cdot 0$. ✓

**Inductive hypothesis:** assume $k^3 - k = 6m$ for some integer $m$.

**Inductive step:**
$$(k + 1)^3 - (k + 1) = k^3 + 3k^2 + 3k + 1 - k - 1 = (k^3 - k) + 3k(k + 1)$$
- $k^3 - k = 6m$ by the hypothesis.
- $k(k + 1)$ is a product of two consecutive integers, so it is even: $k(k+1) = 2t$. Hence $3k(k+1) = 6t$.

So $(k+1)^3 - (k+1) = 6(m + t)$, divisible by 6.

By induction, $6 \mid n^3 - n$ for all non-negative integers $n$. $\blacksquare$$aff6e0823$, $a47800c93$The key extra fact is that k(k + 1) is even; state it with a reason.$a47800c93$, null, 2.5, $a248cee42$written$a248cee42$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa2210c08$a12cf0c2-fe89-46f2-9f01-f1dc23138e6e$aa2210c08$::uuid, $a5ca051f5$Let $A, B, C$ = positive integers $\le 1000$ divisible by 3, 4, 6.

- $|A| = 333$, $|B| = 250$, $|C| = 166$
- $|A \cap B| = \lfloor 1000/12 \rfloor = 83$, $|A \cap C| = \lfloor 1000/6 \rfloor = 166$, $|B \cap C| = \lfloor 1000/12 \rfloor = 83$
- $|A \cap B \cap C| = \lfloor 1000/12 \rfloor = 83$

$$|A \cup B \cup C| = 333 + 250 + 166 - 83 - 166 - 83 + 83 = \mathbf{500}$$

> **Note:** Multiples of 6 are already multiples of 3, so this equals $|A \cup B| = 333 + 250 - 83 = 500$.$a5ca051f5$, $acea3dc38$Use lcm for each intersection: lcm(3,4) = 12, lcm(3,6) = 6, lcm(4,6) = 12.$acea3dc38$, null, 2.5, $ac1f16c52$written$ac1f16c52$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad6aa3283$5855e781-695b-404a-940c-33c394acb114$ad6aa3283$::uuid, $ad08b9bf3$$R = \{(a,b), (b,c), (c,c)\}$ on $\{a, b, c\}$.

![Digraph of R](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730860/focus_fox/pyq_answers/discrete_maths/5855e781-1.png)
*Digraph of R*

**Warshall** (order $a, b, c$):
```
W0 = M_R      W1 (k=a)      W2 (k=b)      W3 (k=c)
0 1 0         0 1 0         0 1 1         0 1 1
0 0 1         0 0 1         0 0 1         0 0 1
0 0 1         0 0 1         0 0 1         0 0 1
```
- $k = a$: column $a$ is all 0, no change.
- $k = b$: column $b$ has row $a$; row $b$ has column $c$. Add $(a, c)$.
- $k = c$: column $c$ has rows $a, b, c$; row $c$ has column $c$. Nothing new.

**Transitive closure:** $R^* = \{(a,b), (a,c), (b,c), (c,c)\}$.$ad08b9bf3$, $af31b4f1e$Show W1, W2, W3 and the single new pair (a, c).$af31b4f1e$, null, 2.5, $a86552616$written$a86552616$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a661ea24f$07f41e84-23bf-4007-987c-f8a49d96099f$a661ea24f$::uuid, $a8ddb6527$focus_fox/pyq_answers/discrete_maths/07f41e84-1$a8ddb6527$, $a896a7994$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730840/focus_fox/pyq_answers/discrete_maths/07f41e84-1.png$a896a7994$, $abdb45340$Digraph of R$abdb45340$, 725, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a32a5f650$3ed86e9f-d708-4b0e-9543-a9e6c26696c7$a32a5f650$::uuid, $a4be9b48d$focus_fox/pyq_answers/discrete_maths/3ed86e9f-1$a4be9b48d$, $aa03fb648$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730854/focus_fox/pyq_answers/discrete_maths/3ed86e9f-1.png$aa03fb648$, $a40d306c7$Hasse diagram of (P({a,b,c}), ⊆)$a40d306c7$, 950, 785, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a533e2810$360b1a11-c767-47d4-bea6-58eca0ffa6a7$a533e2810$::uuid, $a3639e20a$focus_fox/pyq_answers/discrete_maths/360b1a11-1$a3639e20a$, $a8d067cf6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730849/focus_fox/pyq_answers/discrete_maths/360b1a11-1.png$a8d067cf6$, $a270faa87$Hasse diagram of (A, ≥): a chain$a270faa87$, 500, 788, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3da3c14a$073f4c78-a292-4c1c-b9ba-6c768fcd8b61$a3da3c14a$::uuid, $ad5513f8a$focus_fox/pyq_answers/discrete_maths/073f4c78-1$ad5513f8a$, $ab2cb0341$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730839/focus_fox/pyq_answers/discrete_maths/073f4c78-1.png$ab2cb0341$, $a6505cb1e$Digraph of R$a6505cb1e$, 725, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a11698b4f$964fc5d3-266a-4d18-89af-6529ee959982$a11698b4f$::uuid, $a6fd1737c$focus_fox/pyq_answers/discrete_maths/964fc5d3-1$a6fd1737c$, $ace3ff6e0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730872/focus_fox/pyq_answers/discrete_maths/964fc5d3-1.png$ace3ff6e0$, $ac2bf26be$Digraph of R$ac2bf26be$, 725, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0982f6e1$86ef9b31-0953-475b-ac1e-3c4bfe4b1217$a0982f6e1$::uuid, $aaa18d055$focus_fox/pyq_answers/discrete_maths/86ef9b31-1$aaa18d055$, $a9e68be96$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730870/focus_fox/pyq_answers/discrete_maths/86ef9b31-1.png$a9e68be96$, $ad647fc38$Hasse diagram of (P({a,b,c}), ⊆)$ad647fc38$, 950, 785, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3cbd3ce9$255cb125-fa2f-414f-9e2b-44c77429b2ed$a3cbd3ce9$::uuid, $a225ef388$focus_fox/pyq_answers/discrete_maths/255cb125-1$a225ef388$, $a631e1314$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730846/focus_fox/pyq_answers/discrete_maths/255cb125-1.png$a631e1314$, $ab6afe626$Graph with MST edges solid (red) and other edges dashed$ab6afe626$, 975, 775, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8fdadd06$1ffa74a5-e616-4452-98f3-3fec1907d029$a8fdadd06$::uuid, $a773ed937$focus_fox/pyq_answers/discrete_maths/1ffa74a5-1$a773ed937$, $a86d6740a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730844/focus_fox/pyq_answers/discrete_maths/1ffa74a5-1.png$a86d6740a$, $a6abd6a29$Weighted graph; shortest a–z path shown solid$a6abd6a29$, 1250, 638, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6aa70199$b19a9a89-0542-4ca1-9593-52b25c3882c7$a6aa70199$::uuid, $ae60a72eb$focus_fox/pyq_answers/discrete_maths/b19a9a89-1$ae60a72eb$, $a0a8af225$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730874/focus_fox/pyq_answers/discrete_maths/b19a9a89-1.png$a0a8af225$, $aa43a29b2$Given graph; shortest a–z path shown solid$aa43a29b2$, 1250, 638, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9c702db3$832972f2-71d5-4af3-a9c8-af48b308a758$a9c702db3$::uuid, $af4a4a69f$focus_fox/pyq_answers/discrete_maths/832972f2-1$af4a4a69f$, $aa96163f5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730867/focus_fox/pyq_answers/discrete_maths/832972f2-1.png$aa96163f5$, $abfe15427$Digraph of R$abfe15427$, 725, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aef928619$8628b7cc-30ee-4a15-8f5d-087c695b32ee$aef928619$::uuid, $a7c3264c2$focus_fox/pyq_answers/discrete_maths/8628b7cc-1$a7c3264c2$, $a32e08599$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730869/focus_fox/pyq_answers/discrete_maths/8628b7cc-1.png$a32e08599$, $aed7468e5$Hasse diagram of ({1,…,8}, |)$aed7468e5$, 925, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a798dd5f9$78776d78-099a-416d-8847-5a51faf6b2ec$a798dd5f9$::uuid, $afffaa9e0$focus_fox/pyq_answers/discrete_maths/78776d78-1$afffaa9e0$, $a9e27ec05$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730863/focus_fox/pyq_answers/discrete_maths/78776d78-1.png$a9e27ec05$, $ac375b9cc$Weighted graph with the MST edges solid (red)$ac375b9cc$, 900, 800, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a231afdbd$c70440f0-f149-410d-bce7-f65570801404$a231afdbd$::uuid, $acadc6f3f$focus_fox/pyq_answers/discrete_maths/c70440f0-1$acadc6f3f$, $a2b7d9ce6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730877/focus_fox/pyq_answers/discrete_maths/c70440f0-1.png$a2b7d9ce6$, $a9085832e$G1 is a 4-cycle; G2 is a path with 3 edges$a9085832e$, 1025, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1cc4386c$185b559a-46ec-47b3-bfe1-58ce55189dc9$a1cc4386c$::uuid, $ab32e3e62$focus_fox/pyq_answers/discrete_maths/185b559a-1$ab32e3e62$, $aee23783e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730842/focus_fox/pyq_answers/discrete_maths/185b559a-1.png$aee23783e$, $ac3bad74b$Venn diagram with counts of each region$ac3bad74b$, 1000, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9235f48c$48ccde6c-5105-41c1-ba8e-40b57d649d65$a9235f48c$::uuid, $a87ef70bc$focus_fox/pyq_answers/discrete_maths/48ccde6c-1$a87ef70bc$, $a42f8ef1e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730857/focus_fox/pyq_answers/discrete_maths/48ccde6c-1.png$a42f8ef1e$, $a8b52dd07$Hasse diagram of the poset$a8b52dd07$, 1025, 863, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad860434e$4baf1d07-4686-4c63-82b6-1c9b17db25c0$ad860434e$::uuid, $ae8896609$focus_fox/pyq_answers/discrete_maths/4baf1d07-1$ae8896609$, $ab26a65a9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730859/focus_fox/pyq_answers/discrete_maths/4baf1d07-1.png$ab26a65a9$, $a51b288d6$Digraph of R$a51b288d6$, 725, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae9f9d418$3cedbed3-bfe9-4d0e-ab37-e059c881b5d7$ae9f9d418$::uuid, $a8114a561$focus_fox/pyq_answers/discrete_maths/3cedbed3-1$a8114a561$, $a8b22a22f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730851/focus_fox/pyq_answers/discrete_maths/3cedbed3-1.png$a8b22a22f$, $a9cd5951f$Venn diagram with counts of each region$a9cd5951f$, 1000, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac9ad1ecb$7d865f28-8b40-4c2a-b222-4e970081e3ee$ac9ad1ecb$::uuid, $a6606f8e8$focus_fox/pyq_answers/discrete_maths/7d865f28-1$a6606f8e8$, $ad64d9ee9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730866/focus_fox/pyq_answers/discrete_maths/7d865f28-1.png$ad64d9ee9$, $a790342b0$Digraph of R$a790342b0$, 1125, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aab5fff45$3e435b1c-0236-43d9-b455-70bb1c7b0a83$aab5fff45$::uuid, $a0066714b$focus_fox/pyq_answers/discrete_maths/3e435b1c-1$a0066714b$, $ae5464d79$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730852/focus_fox/pyq_answers/discrete_maths/3e435b1c-1.png$ae5464d79$, $a90821a2a$Hasse diagram of ({3,5,9,15,24,45}, |)$a90821a2a$, 750, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ada35c4f7$7a973f71-77b5-43e7-8ce3-c219d5ea5d2d$ada35c4f7$::uuid, $a9d7abb9d$focus_fox/pyq_answers/discrete_maths/7a973f71-1$a9d7abb9d$, $ab0e0b5de$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730864/focus_fox/pyq_answers/discrete_maths/7a973f71-1.png$ab0e0b5de$, $a1d49439a$A simple graph with degree sequence 3, 3, 3, 3, 2$a1d49439a$, 900, 775, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2e500775$b2aea0af-6e6a-4334-9ff8-26fb256c101d$a2e500775$::uuid, $a239c209f$focus_fox/pyq_answers/discrete_maths/b2aea0af-1$a239c209f$, $a1057df0a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730875/focus_fox/pyq_answers/discrete_maths/b2aea0af-1.png$a1057df0a$, $aa330e4b6$K4 (complete) and C4 (regular but not complete)$aa330e4b6$, 1075, 563, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1934e353$7244d431-73e8-4bf0-abcd-1deb98b40793$a1934e353$::uuid, $aca36d701$focus_fox/pyq_answers/discrete_maths/7244d431-1$aca36d701$, $ac92f43a1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730861/focus_fox/pyq_answers/discrete_maths/7244d431-1.png$ac92f43a1$, $afc73ae7a$Digraph of R$afc73ae7a$, 725, 538, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad4341d41$f1274eb5-fda9-4137-8326-7fb963d543ae$ad4341d41$::uuid, $a6ee63976$focus_fox/pyq_answers/discrete_maths/f1274eb5-1$a6ee63976$, $aa1ff02c7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730879/focus_fox/pyq_answers/discrete_maths/f1274eb5-1.png$aa1ff02c7$, $a440cd032$Digraph of R$a440cd032$, 775, 563, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6fa27f30$4546901e-abae-4749-83ca-87c72812f6f4$a6fa27f30$::uuid, $ad845129d$focus_fox/pyq_answers/discrete_maths/4546901e-1$ad845129d$, $a82f4cb46$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730855/focus_fox/pyq_answers/discrete_maths/4546901e-1.png$a82f4cb46$, $a7fe36365$Hasse diagram of ({2,4,5,10,12,20,25}, |)$a7fe36365$, 863, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a37c642cd$28fee60b-3e55-43ce-81fa-520ae8ed9d03$a37c642cd$::uuid, $a53a20210$focus_fox/pyq_answers/discrete_maths/28fee60b-1$a53a20210$, $ac9332b15$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730847/focus_fox/pyq_answers/discrete_maths/28fee60b-1.png$ac9332b15$, $a89ccbef0$Circuit: two inverters, two AND gates, one OR gate$a89ccbef0$, 1250, 600, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aef0113cf$5855e781-695b-404a-940c-33c394acb114$aef0113cf$::uuid, $af650db0d$focus_fox/pyq_answers/discrete_maths/5855e781-1$af650db0d$, $a6142b853$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730860/focus_fox/pyq_answers/discrete_maths/5855e781-1.png$a6142b853$, $a7c8b696c$Digraph of R$a7c8b696c$, 975, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
commit;
