-- Seed: Design and Analysis of Algorithms (CS30001) model answers. Generated; re-running it updates in place.
-- Content project hoihnpzdlivaoywrshmk. Apply after 20261208120000_create_question_answers.sql.
begin;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abe822863$ed617f99-3e84-4d0c-9a93-e280d3901146$abe822863$::uuid, $a7d7eebed$**Counting the iterations:**

- Outer loop: `i = 1` to `n-1` runs **n - 1** times.
- Inner loop: `j = n, n/2, n/4, ...` while `j > 1` runs **⌊log<sub>2</sub> n⌋** times (j is halved each time).
- `++p` executes once per inner iteration, so

```
p = (n - 1) * floor(log2 n)
e.g. n = 16 : p = 15 * 4 = 60
```

**Answer:** fun(n) returns approximately **n log<sub>2</sub> n**, i.e. the value is Θ(n log n).$a7d7eebed$, $a30cf5b46$Show the count of each loop separately and multiply; the inner loop is logarithmic because j is halved, not decremented.$a30cf5b46$, null, 2, $a40966c41$written$a40966c41$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a85305da0$bdfbd0e3-a869-47ff-a4f2-7fe02d2c8ca5$a85305da0$::uuid, $a54cf358e$Simplify first: log √n = ½ log n, and n log √n = ½ n log n.

| Function | Simplified | Class |
|---|---|---|
| log √n | ½ log n | logarithmic |
| log n | log n | logarithmic |
| √n | n<sup>1/2</sup> | polynomial (sub-linear) |
| n log √n | ½ n log n | n log n |
| 2<sup>n</sup> | 2<sup>n</sup> | exponential |
| n! | ≈ √(2πn)(n/e)<sup>n</sup> | factorial |

**Increasing order of growth:**

log √n ≤ log n < √n < n log √n < 2<sup>n</sup> < n!

> **Note:** log √n and log n differ only by the constant ½, so they are Θ of each other (same growth class); log √n is listed first because it is smaller for every n > 1.$a54cf358e$, $af10b4504$Rewrite log √n and n log √n using log rules before comparing, and mention that log √n = Θ(log n).$af10b4504$, null, 2, $acf311606$written$acf311606$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aac979444$f206934e-82fb-4865-a60f-dab294552750$aac979444$::uuid, $ae1b3b48a$T(n) = 4T(n/2) + n² log n, so a = 4, b = 2, n<sup>log<sub>b</sub>a</sup> = n<sup>log<sub>2</sub>4</sup> = **n²**, f(n) = n² log n.

- **Case 1** needs f(n) = O(n<sup>2-ε</sup>): false, f is larger than n².
- **Case 2** needs f(n) = Θ(n²): false, f is larger by a factor log n.
- **Case 3** needs f(n) = Ω(n<sup>2+ε</sup>) for some ε > 0: false, because f(n)/n² = log n, which is smaller than every n<sup>ε</sup>.

f(n) is larger than n² but **not polynomially larger**, so it falls in the gap between cases 2 and 3. **The basic master method cannot be applied.**

> **Note:** The extended case 2 (f(n) = Θ(n<sup>log<sub>b</sub>a</sup> log<sup>k</sup> n) gives Θ(n<sup>log<sub>b</sub>a</sup> log<sup>k+1</sup> n)) or a recursion tree gives **T(n) = Θ(n² log² n)**.$ae1b3b48a$, $a1c4a00d5$Examiners want the phrase "f(n) is not polynomially larger than n^(log_b a)"; then give the n² log² n result from the extended rule or recursion tree as a bonus.$a1c4a00d5$, null, 2, $aada5874b$written$aada5874b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab7e47397$80af20eb-c0f8-4730-99b3-2db08c1cc285$ab7e47397$::uuid, $a10489dc4$```
MERGE-SORT-21(A, p, r)
1  if p < r
2     q = p + floor(2(r - p + 1)/3) - 1   // first part has 2/3 of the elements
3     MERGE-SORT-21(A, p, q)
4     MERGE-SORT-21(A, q + 1, r)
5     MERGE(A, p, q, r)                  // usual linear-time merge
```

**Recurrence:** T(n) = T(2n/3) + T(n/3) + Θ(n).

![Recursion tree of the 2:1 merge sort](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748254/focus_fox/pyq_answers/daa/80af20eb-1.png)
*Recursion tree of the 2:1 merge sort*

Every full level costs cn; the deepest path (always taking the 2/3 branch) has log<sub>3/2</sub> n levels, the shallowest log<sub>3</sub> n. So

T(n) ≤ cn · log<sub>3/2</sub> n and T(n) ≥ cn · log<sub>3</sub> n  ⇒  **T(n) = Θ(n log n)**, the same as ordinary merge sort.$a10489dc4$, $a276fc798$Write the recurrence T(2n/3)+T(n/3)+n and justify Θ(n log n) with per-level cost cn and logarithmic depth.$a276fc798$, null, 2, $a1d1d2402$written$a1d1d2402$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1af24413$0a1ae109-7c20-449f-b6a8-c8a4aef8d73e$a1af24413$::uuid, $aaf783d4d$| Algorithm | Recurrence | Solution |
|---|---|---|
| Bubble sort | T(n) = T(n-1) + Θ(n) | Θ(n²) |
| Quick sort | T(n) = T(k) + T(n-k) + Θ(n) | Θ(n log n) average, Θ(n²) worst |
| Merge sort | T(n) = 2T(n/2) + Θ(n) | Θ(n log n) |
| Binary search | T(n) = T(n/2) + Θ(1) | Θ(log n) |

**Reasoning:** one bubble-sort pass costs n and fixes one element; quick sort's partition costs n and splits at an arbitrary k; merge sort always halves and merges in linear time; binary search discards half with one comparison.$aaf783d4d$, $a846539e1$A one-line reason for each match makes the answer safe even if the examiner wants justification.$a846539e1$, null, 2, $aa32ab56b$written$aa32ab56b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0657bc38$6741a95f-0ac9-4ba2-ae57-dbcc5415b97a$a0657bc38$::uuid, $af755b2c4$**Significance:** asymptotic notations describe how the running time (or space) of an algorithm **grows as the input size n → ∞**, ignoring machine-dependent constants and lower-order terms. They let us:
- compare algorithms independently of hardware, compiler and language;
- classify algorithms by growth rate (log n, n, n log n, n², 2<sup>n</sup>);
- state best, worst and average-case bounds precisely.

**Definitions** (f, g non-negative functions of n):

1. **Big-O (upper bound):** f(n) = O(g(n)) if there exist constants c > 0 and n<sub>0</sub> > 0 such that 0 ≤ f(n) ≤ c·g(n) for all n ≥ n<sub>0</sub>.
2. **Big-Omega (lower bound):** f(n) = Ω(g(n)) if there exist c > 0, n<sub>0</sub> such that 0 ≤ c·g(n) ≤ f(n) for all n ≥ n<sub>0</sub>.
3. **Theta (tight bound):** f(n) = Θ(g(n)) if there exist c<sub>1</sub>, c<sub>2</sub> > 0, n<sub>0</sub> such that c<sub>1</sub>g(n) ≤ f(n) ≤ c<sub>2</sub>g(n) for all n ≥ n<sub>0</sub>.
4. **Little-o (strict upper bound):** f(n) = o(g(n)) if for **every** c > 0 there is n<sub>0</sub> with 0 ≤ f(n) < c·g(n) for n ≥ n<sub>0</sub>; equivalently lim f/g = 0.
5. **Little-omega (strict lower bound):** f(n) = ω(g(n)) if for every c > 0, f(n) > c·g(n) for large n; lim f/g = ∞.

![Graphical meaning of O, Ω and Θ](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748244/focus_fox/pyq_answers/daa/6741a95f-1.png)
*Graphical meaning of O, Ω and Θ: beyond n0, f(n) stays below, above or between the bounds*

> **Example:** f(n) = 3n² + 2n + 5. For n ≥ 1, 3n² ≤ f(n) ≤ 10n², so f(n) = Θ(n²) with c<sub>1</sub> = 3, c<sub>2</sub> = 10, n<sub>0</sub> = 1. Also f(n) = O(n³) and f(n) = o(n³), but f(n) ≠ o(n²).$af755b2c4$, $ae3f8a686$Give the formal definitions with constants c and n0 and draw the three graphs; a worked example finding c and n0 earns the last mark.$ae3f8a686$, $a7b6b18b1$[{"point": "Significance of asymptotic notation", "marks": 1}, {"point": "Definitions of O, Ω, Θ with constants", "marks": 2}, {"point": "o and ω definitions", "marks": 1}, {"point": "Graphs / worked example", "marks": 1}]$a7b6b18b1$::jsonb, 5, $a43af8d71$written$a43af8d71$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af1614d51$87f51714-4d3e-4e75-ba8f-63a7c03b5a5d$af1614d51$::uuid, $ae1a4fc8d$T(n) = 4T(n/2) + n², T(1) = 1.

**Master method:** a = 4, b = 2, n<sup>log<sub>2</sub>4</sup> = n². f(n) = n² = Θ(n<sup>log<sub>b</sub>a</sup>), so **Case 2** applies: T(n) = Θ(n² log n).

**Exact solution by substitution (iteration)**, taking n = 2<sup>k</sup>:

```
T(n) = 4T(n/2) + n^2
     = 4[4T(n/4) + (n/2)^2] + n^2     = 16T(n/4) + n^2 + n^2
     = 64T(n/8) + 3n^2
     ...
     = 4^k T(n/2^k) + k n^2
put 2^k = n  (k = log2 n, 4^k = n^2):
T(n) = n^2 T(1) + n^2 log2 n = n^2 log2 n + n^2
```

![Recursion tree for T(n) = 4T(n/2) + n²](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748265/focus_fox/pyq_answers/daa/87f51714-1.png)
*Recursion tree: every level costs n²*

**Check:** T(2) = 4·1 + 4 = 8 = 4·1 + 4 ✓, T(4) = 4·8 + 16 = 48 = 16·2 + 16 ✓, T(8) = 256 = 64·3 + 64 ✓.

**Answer:** T(n) = n² log<sub>2</sub> n + n² = **Θ(n² log n)**.$ae1a4fc8d$, $aa4dcc7e9$Show the iteration down to T(1) and then confirm with Master theorem case 2; checking T(2), T(4) proves the closed form.$aa4dcc7e9$, $a0e83ad08$[{"point": "Expansion / recursion tree", "marks": 2}, {"point": "Closed form n² log n + n²", "marks": 2}, {"point": "Θ(n² log n) with master method check", "marks": 1}]$a0e83ad08$::jsonb, 5, $a9aa42919$written$a9aa42919$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acf8a39ef$6530aa70-0728-45ec-a4a1-32ee7465c7bc$acf8a39ef$::uuid, $ad9824eef$**PARTITION (Lomuto, last element as pivot):**

```
PARTITION(A, p, r)
1  x = A[r]                  // pivot
2  i = p - 1
3  for j = p to r - 1
4      if A[j] <= x
5          i = i + 1
6          exchange A[i] with A[j]
7  exchange A[i + 1] with A[r]
8  return i + 1
```

**Pass 1 on 8, 2, 1, 5, 6, 1, 3, 7, 4, 9, 5** (pivot x = 5, positions 1..11). Only the steps where A[j] ≤ 5 change the array; for j = 1 (8), 5 (6), 8 (7), 10 (9) nothing happens.

![Step-by-step PARTITION with pivot 5](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748242/focus_fox/pyq_answers/daa/6530aa70-1.png)
*Step-by-step PARTITION with pivot 5*

**Result of pass 1:** 2, 1, 5, 1, 3, 4, **5**, 7, 8, 9, 6. The pivot 5 is at position 7; left part {2,1,5,1,3,4} ≤ 5, right part {7,8,9,6} > 5.

**Average-case complexity.** If the pivot is equally likely to end at any position q (1..n), partition costs n - 1 comparisons and

```
T(n) = (n - 1) + (1/n) * sum_{q=1..n} [T(q-1) + T(n-q)]
     = (n - 1) + (2/n) * sum_{k=0..n-1} T(k)
n T(n)       = n(n-1) + 2 sum_{k=0}^{n-1} T(k)
(n-1)T(n-1)  = (n-1)(n-2) + 2 sum_{k=0}^{n-2} T(k)
subtract:  n T(n) = (n+1) T(n-1) + 2(n-1)
divide by n(n+1):  T(n)/(n+1) = T(n-1)/n + 2(n-1)/(n(n+1))
                              ≈ 2 * sum_{k=1}^{n} 1/k = 2 H_n ≈ 2 ln n
T(n) ≈ 2(n+1) ln n ≈ 1.39 n log2 n
```

So the average case of quick sort is **Θ(n log n)**.$ad9824eef$, $ab7b2d5e0$Write the algorithm, then show i and j at each step and the final pivot swap; for the average case, the telescoping step nT(n) = (n+1)T(n-1) + 2(n-1) is what examiners check.$ab7b2d5e0$, $a48ec1c26$[{"point": "PARTITION algorithm", "marks": 1.5}, {"point": "Correct pass-1 trace and result", "marks": 1.5}, {"point": "Average-case derivation Θ(n log n)", "marks": 2}]$a48ec1c26$::jsonb, 5, $a9fd33155$written$a9fd33155$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6dcd7412$9cd5d00f-5a5c-4490-b889-b77d62e4ed1b$a6dcd7412$::uuid, $ab3b1b5a6$**Method: greedy activity selection** (CLRS): sort activities by finish time, pick the first, then repeatedly pick the next activity whose start time ≥ finish time of the last selected one.

> **Note:** As printed, a5 (s = 7, f = 5) and a9 (s = 11, f = 10) have start > finish, which is impossible. They are taken as **a5 = (5, 7)** and **a9 = (10, 11)** (start and finish swapped). The selected set is the same either way.

```
GREEDY-ACTIVITY-SELECTOR(s, f)      // activities sorted by f
1  A = {a1};  k = 1
2  for m = 2 to n
3      if s[m] >= f[k]
4          A = A ∪ {a_m};  k = m
5  return A
```

**Sorted by finish time and trace:**

| Activity | s | f | s ≥ last f? | Selected |
|---|---|---|---|---|
| a1 | 1 | 3 | first | ✓ (last f = 3) |
| a3 | 4 | 4 | 4 ≥ 3 | ✓ (last f = 4) |
| a2 | 2 | 5 | 2 < 4 | ✗ |
| a4 | 3 | 7 | 3 < 4 | ✗ |
| a5 | 5 | 7 | 5 ≥ 4 | ✓ (last f = 7) |
| a6 | 7 | 9 | 7 ≥ 7 | ✓ (last f = 9) |
| a9 | 10 | 11 | 10 ≥ 9 | ✓ (last f = 11) |
| a10 | 12 | 12 | 12 ≥ 11 | ✓ (last f = 12) |
| a7 | 8 | 14 | 8 < 12 | ✗ |
| a8 | 9 | 18 | 9 < 12 | ✗ |

**Optimal schedule:** {a1, a3, a5, a6, a9, a10}, **6 activities**.

**Complexity:** O(n log n) for sorting + O(n) for the scan = O(n log n). The greedy choice (earliest finish) is optimal because it leaves the most time for the remaining activities.$ab3b1b5a6$, $a948fad38$Sort by finish time explicitly, show the compatibility check for every activity, and state the final count; mention why earliest finish is a safe greedy choice.$a948fad38$, $a42fc7854$[{"point": "Greedy method / algorithm", "marks": 1.5}, {"point": "Sorting by finish time and trace", "marks": 2}, {"point": "Correct schedule and complexity", "marks": 1.5}]$a42fc7854$::jsonb, 5, $aae2f4488$written$aae2f4488$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c58c9c6$cf006d66-8316-4b31-ad4b-fb2686c31381$a0c58c9c6$::uuid, $a3f3435d2$This is the classic **fractional (greedy) knapsack** instance (Horowitz-Sahni). Greedy rule: take items in **decreasing order of profit/weight ratio**, taking a fraction of the last item if it does not fit.

**Step 1: ratios v<sub>i</sub>/w<sub>i</sub>**

| Item | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| v | 10 | 5 | 15 | 7 | 6 | 18 | 3 |
| w | 2 | 3 | 5 | 7 | 1 | 4 | 1 |
| v/w | 5 | 1.67 | 3 | 1 | 6 | 4.5 | 3 |

Order: I5 (6), I1 (5), I6 (4.5), I3 (3), I7 (3), I2 (1.67), I4 (1).

**Step 2: fill W = 15**

| Item | Fraction taken | Weight used | Remaining capacity | Profit added |
|---|---|---|---|---|
| I5 | 1 | 1 | 14 | 6 |
| I1 | 1 | 2 | 12 | 10 |
| I6 | 1 | 4 | 8 | 18 |
| I3 | 1 | 5 | 3 | 15 |
| I7 | 1 | 1 | 2 | 3 |
| I2 | 2/3 | 2 | 0 | 5 × 2/3 = 3.33 |
| I4 | 0 | 0 | 0 | 0 |

**Optimal solution:** x = (1, 2/3, 1, 0, 1, 1, 1), total weight = 15, **maximum profit = 55.33**.

> **Note:** If items cannot be broken (0/1 knapsack), the DP optimum is items {1, 2, 3, 5, 6} with weight 15 and profit **54**.

**Complexity:** O(n log n) (sorting by ratio).$a3f3435d2$, $a8ef1bce3$Show the ratio table, the order of selection and the remaining capacity at each step; state the solution vector and profit 55.33.$a8ef1bce3$, $a4e3c24a3$[{"point": "Ratio computation and ordering", "marks": 1.5}, {"point": "Greedy filling with fraction", "marks": 2}, {"point": "Solution vector and maximum profit", "marks": 1.5}]$a4e3c24a3$::jsonb, 5, $aa22f59dc$written$aa22f59dc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2e5472df$f7a0049a-3264-443e-a3cf-b148a5c828ad$a2e5472df$::uuid, $aca3834dc$To get **descending** order in place, use a **min-heap**: repeatedly swap the root (minimum) with the last element of the heap, shrink the heap by one and MIN-HEAPIFY the root. The smallest elements collect at the end.

**Step 1: BUILD-MIN-HEAP** (heapify nodes i = 5, 4, 3, 2, 1)

```
i=5 (18): child 80        -> no change
i=4 (100): children 86,15 -> swap 100,15
           50 12 28 15 18 35 75 86 100 80
i=3 (28): children 35,75  -> no change
i=2 (12): children 15,18  -> no change
i=1 (50): swap with 12, then with 15
           12 15 28 50 18 35 75 86 100 80
```

![Input tree and the min-heap after BUILD-MIN-HEAP](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748366/focus_fox/pyq_answers/daa/f7a0049a-1.png)
*Input tree and the min-heap after BUILD-MIN-HEAP*

**Step 2: extract and heapify** (| separates heap from sorted part)

| Pass | Swap root with last | Array after MIN-HEAPIFY |
|---|---|---|
| 1 | 12 ↔ 80 | 15 18 28 50 80 35 75 86 100 \| 12 |
| 2 | 15 ↔ 100 | 18 50 28 86 80 35 75 100 \| 15 12 |
| 3 | 18 ↔ 100 | 28 50 35 86 80 100 75 \| 18 15 12 |
| 4 | 28 ↔ 75 | 35 50 75 86 80 100 \| 28 18 15 12 |
| 5 | 35 ↔ 100 | 50 80 75 86 100 \| 35 28 18 15 12 |
| 6 | 50 ↔ 100 | 75 80 100 86 \| 50 35 28 18 15 12 |
| 7 | 75 ↔ 86 | 80 86 100 \| 75 50 35 28 18 15 12 |
| 8 | 80 ↔ 100 | 86 100 \| 80 75 50 35 28 18 15 12 |
| 9 | 86 ↔ 100 | 100 \| 86 80 75 50 35 28 18 15 12 |

**Sorted (descending):** 100, 86, 80, 75, 50, 35, 28, 18, 15, 12.

**Complexity:** BUILD-HEAP O(n) + (n - 1) heapifies of O(log n) = **O(n log n)**.$aca3834dc$, $aa1ccdfc6$Say clearly that descending order needs a min-heap (or a max-heap with output reversed), and show the heap array after every pass.$aa1ccdfc6$, $ad34e633e$[{"point": "Correct choice of min-heap / procedure", "marks": 1}, {"point": "BUILD-MIN-HEAP trace", "marks": 1.5}, {"point": "Extraction passes", "marks": 2}, {"point": "Final order and complexity", "marks": 0.5}]$ad34e633e$::jsonb, 5, $a2e0046c8$written$a2e0046c8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a63a631a5$e6ae991b-c889-4731-9877-2225c2287672$a63a631a5$::uuid, $a36b61640$If both subtrees of the root are already max-heaps, only the root may violate the heap property. One call of **MAX-HEAPIFY(A, 1)** fixes it: the root key sinks down one path, swapping with the larger child at each level.

The number of swaps is at most the height of the tree, and a complete binary tree with n nodes has height ⌊log<sub>2</sub> n⌋.

**Upper bound: O(log n).**$a36b61640$, $aee31cf33$Name MAX-HEAPIFY and link the cost to the tree height log n; do not confuse it with BUILD-HEAP (O(n)).$aee31cf33$, null, 2, $a68344f0b$written$a68344f0b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a899c72be$6efd5054-4cb7-4eaa-a399-f7054587da3f$a899c72be$::uuid, $ab56c50a8$The difference |x - y| of two elements is largest when one is the **maximum** and the other the **minimum** of the array. So a single scan suffices.

```
MAX-DIFF(A, n)
1  min = A[1];  max = A[1]
2  for i = 2 to n
3      if A[i] < min   then min = A[i]
4      else if A[i] > max then max = A[i]
5  return (max, min, max - min)
```

**Example:** A = 7, 2, 9, 4, 1, 6 → max = 9, min = 1, maximum difference = 8.

**Time complexity:** one pass with at most 2(n - 1) comparisons → **O(n)**; extra space O(1). (Comparing elements in pairs reduces comparisons to about 3n/2, still O(n).)

> **Note:** If the question requires the larger element to appear **after** the smaller one (A[j] - A[i] with j > i), keep the minimum seen so far and update `best = max(best, A[j] - minSoFar)`; this is also O(n).$ab56c50a8$, $a150c9996$Observe that max - min is the answer and give an O(n) single-pass algorithm; mentioning the ordered variant shows depth.$a150c9996$, $a960eddfd$[{"point": "Correct idea (max - min)", "marks": 1}, {"point": "Algorithm", "marks": 1}, {"point": "Time complexity O(n)", "marks": 1}]$a960eddfd$::jsonb, 3, $a605b071a$written$a605b071a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6a2eee08$71c85d38-7687-4ea5-aa1f-2e7e850fb532$a6a2eee08$::uuid, $ad53da114$**Answer: O(1).**

Take **any three** elements of the list, say A[1], A[2], A[3]. Since all elements are distinct, the **middle value (median) of these three** cannot be the maximum or minimum of the whole list: one of the other two is larger than it and one is smaller.

Finding the median of 3 elements needs at most 3 comparisons, a constant independent of n.$ad53da114$, $acf71e772$Justify with the "median of any three elements" argument; just writing O(1) may lose marks.$acf71e772$, null, 2, $a548b6ba4$written$a548b6ba4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4653639$699a887b-05b2-40e4-b303-c23b58063593$ae4653639$::uuid, $a04535fac$**Recurrence:** each call does constant work and calls itself once on √n:

T(n) = T(√n) + c for n > 2, T(n) = 1 for n ≤ 2.

**Solve:** put n = 2<sup>m</sup>, S(m) = T(2<sup>m</sup>):

```
S(m) = S(m/2) + c   ->   S(m) = Θ(log m)     (like binary search)
T(n) = Θ(log m) = Θ(log log n)
```

**Answer:** T(n) = **Θ(log log n)**. (e.g. n = 2<sup>16</sup> → 2<sup>8</sup> → 2<sup>4</sup> → 2<sup>2</sup> → 2: 4 = log<sub>2</sub> 16 calls.)$a04535fac$, $a8f52d5d0$Use the substitution n = 2^m to turn √n into m/2; that step is what earns the marks.$a8f52d5d0$, null, 2, $a1979ff3b$written$a1979ff3b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4577bc3c$193683cd-67eb-477a-8b28-5da5a1db0f19$a4577bc3c$::uuid, $a87cef94f$**Answer: C** (f(n) = 1, g(n) = log n).

| Pair | f = O(g)? | g = O(f)? |
|---|---|---|
| A: n³ vs n² log n² = 2n² log n | No (n³ grows faster) | Yes |
| B: log n vs 10 log n | Yes | Yes (same order) |
| C: 1 vs log n | **Yes** | **No** (log n is unbounded) |
| D: n² vs 10 n log n | No | Yes |

Only C has f = O(g) while g is not O(f).$a87cef94f$, $a3cd4eaf0$Simplify log n² = 2 log n before comparing and check both directions for each option.$a3cd4eaf0$, null, 2, $a8edc7bc6$written$a8edc7bc6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af75bd9a9$68e3b34a-0651-408a-bb32-39a89f2305d0$af75bd9a9$::uuid, $a5200306a$**Answer: D. Insertion sort.**

Insertion sort shifts an element only past the elements that are out of order with it. Its running time is Θ(n + I), where I is the number of inversions. For a sorted array I = 0, and with at most two misplaced elements I is O(n), so it runs in **O(n)** time.

- Quick sort (first/last pivot) degrades to **Θ(n²)** on sorted input.
- Heap sort and merge sort take **Θ(n log n)** regardless of order.$a5200306a$, $a7eecb3d7$Link insertion sort to the number of inversions and point out quick sort's worst case on sorted input.$a7eecb3d7$, null, 2, $a70dc624b$written$a70dc624b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aff7732c7$9f76419a-4d27-4939-99ce-4b5c1a32c43d$aff7732c7$::uuid, $a4bc745bd$Initial max-heap (level order): 11, 9, 6, 4, 3.

1. **Insert 2:** placed at position 6 as the child of 6. 2 < 6, no swap → 11, 9, 6, 4, 3, 2.
2. **Insert 8:** placed at position 7 as the right child of 6. 8 > 6, swap → 8 moves to position 3. Parent 11 > 8, stop.

![Max-heap after inserting 2 and 8](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748280/focus_fox/pyq_answers/daa/9f76419a-1.png)
*Max-heap after inserting 2 and 8 (shaded: nodes moved)*

**Level-order traversal:** **11, 9, 8, 4, 3, 2, 6**$a4bc745bd$, $aeb9cb321$Insert at the next leaf position and sift up; draw the tree to avoid putting 8 in the wrong subtree.$aeb9cb321$, null, 2, $a58b7bd8c$written$a58b7bd8c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a211fde92$bcd6d87d-3f31-4144-a509-67e80ebbeb79$a211fde92$::uuid, $a443731da$| Divide and Conquer | Greedy |
|---|---|
| Divides the problem into independent sub-problems, solves them recursively and **combines** their solutions. | Builds the solution step by step, always making the **locally best choice** and never revisiting it. |
| Top-down, usually recursive. | Iterative, one choice per step. |
| Always gives a correct result if the combine step is correct. | Gives an optimal result only if the problem has the **greedy-choice property** and optimal substructure. |
| Examples: merge sort, quick sort, binary search, Strassen. | Examples: activity selection, fractional knapsack, Huffman coding, Prim, Kruskal, Dijkstra. |$a443731da$, $ace06cbd5$Contrast "split and combine" with "locally optimal choice" and give one example of each.$ace06cbd5$, null, 2, $a2259cdda$written$a2259cdda$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aab9e33c7$9fdd524f-8d8c-41da-8b93-c1bce3c9a643$aab9e33c7$::uuid, $ae55e26c6$**Purpose of algorithm analysis:**
- To predict the **resources** (running time, memory) an algorithm needs as a function of input size n, without running it.
- To **compare** different algorithms for the same problem and choose the most efficient one.
- To find best, worst and average-case behaviour and to know how the algorithm **scales** for large inputs.
- To identify bottlenecks and to prove limits (lower bounds) on what is achievable.

**Complexity of Σ<sub>k=0</sub><sup>n-1</sup> 2<sup>k</sup>** (geometric series, ratio 2):

```
S = 1 + 2 + 4 + ... + 2^(n-1)
2S = 2 + 4 + ... + 2^(n-1) + 2^n
2S - S = 2^n - 1
S = 2^n - 1
check n = 10:  1 + 2 + ... + 512 = 1023 = 2^10 - 1
```

So Σ 2<sup>k</sup> = 2<sup>n</sup> - 1 = **Θ(2<sup>n</sup>)**: the sum is dominated by its last term (2<sup>n-1</sup> ≤ S < 2<sup>n</sup>).$ae55e26c6$, $a1ce02567$State 2-3 purposes, then derive the closed form 2^n - 1 before giving Θ(2^n).$a1ce02567$, $a5afde9a2$[{"point": "Purpose of analysis", "marks": 2}, {"point": "Derivation of 2^n - 1", "marks": 2}, {"point": "Final complexity Θ(2^n)", "marks": 1}]$a5afde9a2$::jsonb, 5, $abcc21bec$written$abcc21bec$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a24d23bdc$d006a664-696f-4b12-9c5a-f2f4c3c70e4a$a24d23bdc$::uuid, $ae50157e3$T(n) = √n · T(√n) + n.

**Method 1: divide by n.**

```
T(n)/n = T(sqrt n)/sqrt n + 1
let S(n) = T(n)/n:      S(n) = S(sqrt n) + 1
let n = 2^m, R(m) = S(2^m):  R(m) = R(m/2) + 1  ->  R(m) = Θ(log m)
so S(n) = Θ(log log n)  and  T(n) = n * S(n) = Θ(n log log n)
```

**Method 2: recursion tree.**
- Level 0: one node, cost n.
- Level 1: √n nodes of size √n, cost √n · √n = n.
- Level 2: n<sup>1/2</sup>·n<sup>1/4</sup> nodes of size n<sup>1/4</sup>, cost n.
- Every level costs **n**. The size goes n → n<sup>1/2</sup> → n<sup>1/4</sup> → ... → constant after i levels when n<sup>1/2<sup>i</sup></sup> = 2, i.e. i = **log log n** levels.

Total = n · log log n.

**Answer: T(n) = Θ(n log log n).** (A numerical check with n = 2<sup>64</sup> gives T(n)/(n log log n) ≈ 1.08 → 1.)$ae50157e3$, $aec62baff$Dividing by n to get S(n) = S(√n) + 1 is the key trick; show the level count log log n clearly.$aec62baff$, $ac81d2115$[{"point": "Transformation / substitution", "marks": 2}, {"point": "Solving to log log n levels", "marks": 2}, {"point": "Final Θ(n log log n)", "marks": 1}]$ac81d2115$::jsonb, 5, $ac0c9e3fa$written$ac0c9e3fa$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00c267ee$d21cd7d1-25ed-46b5-b580-27a466fbad59$a00c267ee$::uuid, $a304529dc$T(n) = 3T(n/4) + cn² (replace Θ(n²) by cn²).

**Recursion tree:** each node has 3 children, each with a quarter of the size.

![Recursion tree for T(n) = 3T(n/4) + cn²](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748333/focus_fox/pyq_answers/daa/d21cd7d1-1.png)
*Recursion tree for T(n) = 3T(n/4) + cn²*

- Depth i has 3<sup>i</sup> nodes of size n/4<sup>i</sup>, each costing c(n/4<sup>i</sup>)², so level cost = **(3/16)<sup>i</sup> cn²**.
- Sub-problem size hits 1 when n/4<sup>i</sup> = 1, so the height is **log<sub>4</sub> n**.
- Number of leaves = 3<sup>log<sub>4</sub>n</sup> = **n<sup>log<sub>4</sub>3</sup>** ≈ n<sup>0.79</sup>, total leaf cost Θ(n<sup>log<sub>4</sub>3</sup>).

```
T(n) = sum_{i=0}^{log4 n - 1} (3/16)^i cn^2 + Θ(n^(log4 3))
     < cn^2 * sum_{i=0}^{inf} (3/16)^i + Θ(n^(log4 3))
     = cn^2 / (1 - 3/16) + o(n^2)
     = (16/13) cn^2 + o(n^2)
```

So T(n) = O(n²); and since the root alone costs cn², T(n) = Ω(n²).

**Answer: T(n) = Θ(n²).** (Check: master theorem case 3, n<sup>log<sub>4</sub>3</sup> ≈ n<sup>0.79</sup> and f = n²; numerically T(n)/n² → 16/13 ≈ 1.23.)$a304529dc$, $ae1b45466$Draw at least three levels with level costs, find the height log4 n and the leaf count n^(log4 3), then sum the decreasing geometric series.$ae1b45466$, $ab1bcb1b0$[{"point": "Recursion tree with level costs", "marks": 2}, {"point": "Height and leaf count", "marks": 1}, {"point": "Geometric series sum and Θ(n²)", "marks": 2}]$ab1bcb1b0$::jsonb, 5, $ab5e8d53a$written$ab5e8d53a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac5d2b1a7$c81c46b2-b47c-4a55-b440-b3794b6a36db$ac5d2b1a7$::uuid, $ac2e0ffca$**Idea:** two indices. `left` moves right while it sees odd numbers, `right` moves left while it sees even numbers; when `left` stops at an even and `right` at an odd, swap them. Every element is visited once, so the time is O(n) with O(1) extra space (same idea as Hoare partition).

```c
void ARRANGE_ARRAY(int a[], int n)
{
    int left = 0, right = n - 1, t;
    while (left < right) {
        while (left < right && a[left] % 2 != 0)   /* odd: already in place */
            left++;
        while (left < right && a[right] % 2 == 0)  /* even: already in place */
            right--;
        if (left < right) {                        /* even on left, odd on right */
            t = a[left]; a[left] = a[right]; a[right] = t;
            left++; right--;
        }
    }
}
```

**Trace:** a = 12, 7, 4, 9, 3, 8, 5

```
left=0 (12 even), right=6 (5 odd)  -> swap: 5 7 4 9 3 8 12
left=2 (4 even),  right=4 (3 odd)  -> swap: 5 7 3 9 4 8 12
left=3 (9 odd) -> left=4; left == right -> stop
Result: 5 7 3 9 | 4 8 12   (odd numbers followed by even numbers)
```

**Complexity:** each iteration moves `left` forward or `right` backward, so there are at most n steps: **O(n)** time, O(1) space.

> **Note:** C identifiers cannot contain `-`, so the prototype is written as `ARRANGE_ARRAY`. Use `a[i] % 2 != 0` (not `== 1`) so negative odd numbers are handled.$ac2e0ffca$, $acfd63989$Use the two-pointer (partition) idea and argue that each element is examined once; a short trace convinces the examiner the code is correct.$acfd63989$, $aeba63a60$[{"point": "Two-pointer idea", "marks": 1}, {"point": "Correct C function", "marks": 2.5}, {"point": "Trace / O(n) justification", "marks": 1.5}]$aeba63a60$::jsonb, 5, $aac069f6e$written$aac069f6e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4943869a$bb96fc74-fb6d-47f5-9df7-1357ed096249$a4943869a$::uuid, $a9bd512c2$**Merge sort** is a divide-and-conquer sort: split the array into two halves, sort each half recursively, and merge the two sorted halves.

```
MERGE-SORT(A, p, r)
1  if p < r
2      q = floor((p + r) / 2)          // divide
3      MERGE-SORT(A, p, q)             // conquer
4      MERGE-SORT(A, q + 1, r)         // conquer
5      MERGE(A, p, q, r)               // combine

MERGE(A, p, q, r)
1  n1 = q - p + 1;  n2 = r - q
2  copy A[p..q] into L[1..n1], A[q+1..r] into R[1..n2]
3  L[n1+1] = ∞;  R[n2+1] = ∞          // sentinels
4  i = 1;  j = 1
5  for k = p to r
6      if L[i] <= R[j]
7          A[k] = L[i];  i = i + 1
8      else A[k] = R[j];  j = j + 1
```

![Merge sort on 38, 27, 43, 3, 9, 82, 10](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748309/focus_fox/pyq_answers/daa/bb96fc74-1.png)
*Merge sort on 38, 27, 43, 3, 9, 82, 10*

**Cost of each step:**

| Step | Work | Cost |
|---|---|---|
| Divide | compute middle q | Θ(1) |
| Conquer | two sub-problems of size n/2 | 2T(n/2) |
| Combine | MERGE of n elements | Θ(n) |

T(n) = 2T(n/2) + Θ(1) + Θ(n) = 2T(n/2) + Θ(n), T(1) = Θ(1).

By the master theorem (a = 2, b = 2, n<sup>log<sub>2</sub>2</sup> = n = f(n), case 2) or the recursion tree (log n + 1 levels, cn per level): **T(n) = Θ(n log n)** in best, average and worst cases. Extra space Θ(n).$a9bd512c2$, $a851a4f5b$Write both MERGE-SORT and MERGE, label the divide/conquer/combine costs Θ(1), 2T(n/2), Θ(n), then solve the recurrence.$a851a4f5b$, $a98a7583b$[{"point": "MERGE-SORT and MERGE algorithms", "marks": 2.5}, {"point": "Cost of divide, conquer, combine", "marks": 1.5}, {"point": "Solving to Θ(n log n)", "marks": 1}]$a98a7583b$::jsonb, 5, $a401a8aff$written$a401a8aff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a35c7438e$c3dac946-f18e-45b3-8f29-b710796a1a0a$a35c7438e$::uuid, $a79841a1b$**Greedy activity selection:** sort activities by finish time; select the first; then select each activity whose start time ≥ finish time of the last selected activity.

**Sorted by finish time:**

| Activity | a7 | a2 | a12 | a6 | a8 | a11 | a5 | a9 | a1 | a4 | a10 | a3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| s | 16 | 7 | 26 | 49 | 44 | 27 | 27 | 44 | 44 | 83 | 58 | 37 |
| f | 17 | 25 | 57 | 62 | 70 | 79 | 84 | 84 | 86 | 89 | 94 | 96 |

**Trace:**

```
select a7  (16,17)            last f = 17
a2  s=7  < 17  reject
a12 s=26 >= 17 select         last f = 57
a6  s=49 < 57  reject
a8  s=44 < 57  reject
a11 s=27 < 57  reject
a5  s=27 < 57  reject
a9  s=44 < 57  reject
a1  s=44 < 57  reject
a4  s=83 >= 57 select         last f = 89
a10 s=58 < 89  reject
a3  s=37 < 89  reject
```

**Maximum schedule:** {a7, a12, a4} → **3 activities**: [16,17), [26,57), [83,89).

**Complexity:** O(n log n) for sorting, O(n) for selection. Earliest-finish-first is optimal (greedy-choice property: an optimal solution can always be changed to include the earliest-finishing activity).$a79841a1b$, $ad3e75782$Present the activities sorted by finish time in a table before the trace; most errors come from mis-sorting the 12 pairs.$ad3e75782$, $a402e166c$[{"point": "Greedy algorithm / rule", "marks": 1.5}, {"point": "Sorting by finish time", "marks": 1.5}, {"point": "Trace and final set of 3 activities", "marks": 2}]$a402e166c$::jsonb, 5, $af42145a6$written$af42145a6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abc47382f$5477817c-ec8e-458a-bfa0-f8511c999ab6$abc47382f$::uuid, $aad675106$**MAX-HEAPIFY** assumes the subtrees rooted at LEFT(i) and RIGHT(i) are max-heaps and lets A[i] "float down" until the subtree rooted at i is a max-heap.

```
MAX-HEAPIFY(A, i)
1  l = LEFT(i)          // 2i
2  r = RIGHT(i)         // 2i + 1
3  if l <= A.heap-size and A[l] > A[i]
4      largest = l
5  else largest = i
6  if r <= A.heap-size and A[r] > A[largest]
7      largest = r
8  if largest != i
9      exchange A[i] with A[largest]
10     MAX-HEAPIFY(A, largest)
```

**MAX-HEAPIFY(A, 3)** on A = 27, 17, 3, 16, 13, 10, 1, 5, 7, 12, 4, 8, 9, 0 (heap-size 14):

| Call | A[i] | Left child | Right child | largest | Action |
|---|---|---|---|---|---|
| i = 3 | 3 | A[6] = 10 | A[7] = 1 | 6 | swap A[3] ↔ A[6] |
| i = 6 | 3 | A[12] = 8 | A[13] = 9 | 13 | swap A[6] ↔ A[13] |
| i = 13 | 3 | none (26 > 14) | none | 13 | stop |

![MAX-HEAPIFY(A, 3) before and after](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748227/focus_fox/pyq_answers/daa/5477817c-1.png)
*MAX-HEAPIFY(A, 3): 3 sinks from node 3 to node 13 (shaded nodes changed)*

**Result:** A = 27, 17, **10**, 16, 13, **9**, 1, 5, 7, 12, 4, 8, **3**, 0.

**Time:** O(h) = O(log n), since the key moves down at most one level per call.$aad675106$, $a5737205f$Write the algorithm with the largest-of-three comparison and show each recursive call (i = 3, 6, 13) with the array after each swap.$a5737205f$, $ad60a711a$[{"point": "MAX-HEAPIFY algorithm", "marks": 2}, {"point": "Step-by-step illustration", "marks": 2}, {"point": "Final array / complexity", "marks": 1}]$ad60a711a$::jsonb, 5, $ada8e187e$written$ada8e187e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26f6010e$53091676-c68e-46de-a139-4a8a497c4363$a26f6010e$::uuid, $ab6f402fe$**Insertion sort** builds the sorted prefix A[1..j-1] one element at a time, inserting A[j] into its correct position by shifting larger elements right.

```
INSERTION-SORT(A, n)                         cost   times
1  for j = 2 to n                            c1     n
2      key = A[j]                            c2     n - 1
3      i = j - 1                             c3     n - 1
4      while i > 0 and A[i] > key            c4     Σ t_j   (j = 2..n)
5          A[i + 1] = A[i]                   c5     Σ (t_j - 1)
6          i = i - 1                         c6     Σ (t_j - 1)
7      A[i + 1] = key                        c7     n - 1
```

t<sub>j</sub> = number of times the while-test runs for that j.

T(n) = c<sub>1</sub>n + (c<sub>2</sub> + c<sub>3</sub> + c<sub>7</sub>)(n - 1) + c<sub>4</sub>Σt<sub>j</sub> + (c<sub>5</sub> + c<sub>6</sub>)Σ(t<sub>j</sub> - 1)

**Best case (array already sorted):** the while-test fails at once, t<sub>j</sub> = 1:

```
T(n) = c1 n + (c2 + c3 + c4 + c7)(n - 1) = a n + b   ->  Θ(n)
```

**Worst case (reverse sorted):** key is compared with all j - 1 earlier elements, t<sub>j</sub> = j:

```
Σ_{j=2}^{n} j = n(n+1)/2 - 1 ,   Σ_{j=2}^{n} (j - 1) = n(n-1)/2
T(n) = (c4 + c5 + c6)/2 · n^2 + (...) n - (...) = a n^2 + b n + c  ->  Θ(n^2)
```

> **Example:** 5, 2, 4, 6, 1, 3 → 2 5 4 6 1 3 → 2 4 5 6 1 3 → 2 4 5 6 1 3 → 1 2 4 5 6 3 → 1 2 3 4 5 6.

Insertion sort is **in place** (O(1) extra space), **stable** and **adaptive**; average case is also Θ(n²).$ab6f402fe$, $a3b1270b2$Use the cost/times table (step count) for each line, then substitute t_j = 1 and t_j = j; the arithmetic series in the worst case must be shown.$a3b1270b2$, $a650644cf$[{"point": "Insertion sort algorithm", "marks": 1.5}, {"point": "Step-count table", "marks": 1}, {"point": "Best case Θ(n)", "marks": 1}, {"point": "Worst case Θ(n²) derivation", "marks": 1.5}]$a650644cf$::jsonb, 5, $a43e1033f$written$a43e1033f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa8f81649$847c4a16-ff9a-4a7a-b3d1-a8ed027ec17a$aa8f81649$::uuid, $ac77430b3$Using the **greedy fractional knapsack** method (items may be broken).

```
GREEDY-KNAPSACK(p, w, M, n)
1  sort items so that p[i]/w[i] >= p[i+1]/w[i+1]
2  for i = 1 to n: x[i] = 0
3  U = M                                   // remaining capacity
4  for i = 1 to n
5      if w[i] > U then break
6      x[i] = 1;  U = U - w[i]
7  if i <= n then x[i] = U / w[i]           // fraction of next item
8  return x,  profit = Σ p[i] x[i]
```

**Ratios:**

| Item | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| p | 10 | 15 | 8 | 7 | 3 | 15 | 8 | 27 |
| w | 5 | 4 | 3 | 7 | 2 | 3 | 2 | 6 |
| p/w | 2 | 3.75 | 2.67 | 1 | 1.5 | 5 | 4 | 4.5 |

Order: I6 (5), I8 (4.5), I7 (4), I2 (3.75), I3 (2.67), I1 (2), I5 (1.5), I4 (1).

| Item | x | Weight | Capacity left | Profit |
|---|---|---|---|---|
| I6 | 1 | 3 | 14 | 15 |
| I8 | 1 | 6 | 8 | 27 |
| I7 | 1 | 2 | 6 | 8 |
| I2 | 1 | 4 | 2 | 15 |
| I3 | 2/3 | 2 | 0 | 5.33 |

**Optimal solution:** x = (0, 1, 2/3, 0, 0, 1, 1, 1), weight 17, **maximum profit = 70.33**.

> **Note:** For the 0/1 version (no fractions) the DP optimum is items {2, 5, 6, 7, 8}: weight 4 + 2 + 3 + 2 + 6 = 17, profit **68**.

**Time:** O(n log n) for sorting + O(n) for filling.$ac77430b3$, $a03b01aad$Show the ratio table, the order, and the capacity remaining after each item; write the final x-vector and profit.$a03b01aad$, $a53dbae7c$[{"point": "Algorithm", "marks": 1.5}, {"point": "Ratio computation and ordering", "marks": 1.5}, {"point": "Filling and final profit 70.33", "marks": 2}]$a53dbae7c$::jsonb, 5, $a14dddf81$written$a14dddf81$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae55a861d$682e3bf3-8f65-4b91-8029-6ec0a73706c9$ae55a861d$::uuid, $a2629f372$```
PARTITION(A, p, r)
1  x = A[r]                       // pivot = last element
2  i = p - 1
3  for j = p to r - 1
4      if A[j] <= x
5          i = i + 1
6          exchange A[i] with A[j]
7  exchange A[i + 1] with A[r]
8  return i + 1
```

**Trace** on A = 2, 5, 7, 5, 9, 3, 8, 6 (p = 1, r = 8, pivot x = 6, i = 0 initially):

| j | A[j] | A[j] ≤ 6? | i | Array after step |
|---|---|---|---|---|
| 1 | 2 | yes | 1 | 2 5 7 5 9 3 8 6 (swap A[1] with itself) |
| 2 | 5 | yes | 2 | 2 5 7 5 9 3 8 6 |
| 3 | 7 | no | 2 | 2 5 7 5 9 3 8 6 |
| 4 | 5 | yes | 3 | 2 5 **5 7** 9 3 8 6 (swap A[3], A[4]) |
| 5 | 9 | no | 3 | 2 5 5 7 9 3 8 6 |
| 6 | 3 | yes | 4 | 2 5 5 **3** 9 **7** 8 6 (swap A[4], A[6]) |
| 7 | 8 | no | 4 | 2 5 5 3 9 7 8 6 |
| end | | | | swap A[5] ↔ A[8]: 2 5 5 3 **6** 7 8 9 |

![PARTITION trace with pivot 6](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748246/focus_fox/pyq_answers/daa/682e3bf3-1.png)
*PARTITION trace with pivot 6*

**Pass 1 result:** 2, 5, 5, 3, **6**, 7, 8, 9; PARTITION returns q = 5. Elements left of 6 are ≤ 6, elements right are > 6.

**Time complexity of PARTITION:** the for loop runs r - p = n - 1 times, each iteration doing one comparison and at most one exchange (constant work); lines 1, 2, 7, 8 are constant. So

T(n) = c<sub>1</sub>(n - 1) + c<sub>2</sub> = **Θ(n)** for a sub-array of n elements.$a2629f372$, $a98a1c439$Keep a table of j, A[j], i and the array; finish with the pivot swap and the returned index q, then argue Θ(n) from the single loop.$a98a1c439$, $ac3214e11$[{"point": "PARTITION procedure", "marks": 1.5}, {"point": "Step-by-step trace and pass-1 result", "marks": 2.5}, {"point": "Θ(n) complexity", "marks": 1}]$ac3214e11$::jsonb, 5, $a7e98d086$written$a7e98d086$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a05fc3790$098ab809-45b3-4284-b307-cc6b622768f3$a05fc3790$::uuid, $af2c23ca6$**HEAP-EXTRACT-MIN** removes and returns the smallest key (the root) of a min-heap.

```
HEAP-EXTRACT-MIN(A)
1  if A.heap-size < 1
2      error "heap underflow"
3  min = A[1]
4  A[1] = A[A.heap-size]          // move last element to root
5  A.heap-size = A.heap-size - 1
6  MIN-HEAPIFY(A, 1)
7  return min

MIN-HEAPIFY(A, i)
1  l = 2i;  r = 2i + 1;  smallest = i
2  if l <= A.heap-size and A[l] < A[smallest]  smallest = l
3  if r <= A.heap-size and A[r] < A[smallest]  smallest = r
4  if smallest != i
5      exchange A[i] with A[smallest]
6      MIN-HEAPIFY(A, smallest)
```

**Example:** A = 10, 20, 15, 22, 30, 18, 17, 40, 28

1. min = A[1] = **10**.
2. Move last element 28 to the root, heap-size = 8: 28, 20, 15, 22, 30, 18, 17, 40.
3. MIN-HEAPIFY(1): children 20, 15 → smallest 15, swap: 15, 20, 28, 22, 30, 18, 17, 40.
4. MIN-HEAPIFY(3): children 18, 17 → smallest 17, swap: 15, 20, 17, 22, 30, 18, 28, 40.
5. MIN-HEAPIFY(7): no children, stop.

![Min-heap before and after HEAP-EXTRACT-MIN](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748183/focus_fox/pyq_answers/daa/098ab809-1.png)
*Min-heap before and after HEAP-EXTRACT-MIN*

**Returned value:** 10. **New heap:** 15, 20, 17, 22, 30, 18, 28, 40.

**Time:** O(log n) (one MIN-HEAPIFY along a root-to-leaf path).$af2c23ca6$, $a3ee66b2f$Show that the last element replaces the root, then each sift-down swap; give the returned minimum and the final level order.$a3ee66b2f$, $a9cf6f76a$[{"point": "Pseudocode with MIN-HEAPIFY", "marks": 2}, {"point": "Step-by-step example", "marks": 2}, {"point": "Final heap and O(log n)", "marks": 1}]$a9cf6f76a$::jsonb, 5, $a34e1bda3$written$a34e1bda3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a964035d6$23f6c582-44a7-4b03-b651-b0ce221e2ba6$a964035d6$::uuid, $aedf51809$**Claim:** an n-element heap has at most ⌈n / 2<sup>h+1</sup>⌉ nodes of height h (height of a node = number of edges on the longest downward path to a leaf).

**Proof by induction on h.**

**Base case h = 0 (leaves).** In a heap stored in A[1..n], the leaves are exactly the nodes ⌊n/2⌋ + 1, ..., n (node i has a child iff 2i ≤ n). So

number of leaves = n - ⌊n/2⌋ = ⌈n/2⌉ = ⌈n / 2<sup>0+1</sup>⌉. ✓

**Inductive step.** Assume the bound holds for height h - 1 in every heap. Remove all leaves from the n-node heap T to get a tree T′ with n′ = n - ⌈n/2⌉ = ⌊n/2⌋ nodes; T′ is still a heap-shaped (nearly complete) tree.

- A node has height h in T **iff** it has height h - 1 in T′ (each downward path loses exactly its last edge to a leaf).
- Let N<sub>h</sub> be the number of nodes of height h in T. By the hypothesis applied to T′:

```
N_h = N'_{h-1} <= ceil( n' / 2^h )
             =  ceil( floor(n/2) / 2^h )
            <=  ceil( (n/2) / 2^h )
             =  ceil( n / 2^(h+1) )
```

This completes the induction. ∎

> **Example:** n = 10: leaves are nodes 6..10 → 5 ≤ ⌈10/2⌉ = 5; height 1: nodes 3, 4, 5 → 3 ≤ ⌈10/4⌉ = 3; height 2: node 2 → 1 ≤ ⌈10/8⌉ = 2; height 3: node 1 → 1 ≤ ⌈10/16⌉ = 1 ✓

**Use:** this bound gives the O(n) running time of BUILD-MAX-HEAP: Σ<sub>h</sub> ⌈n/2<sup>h+1</sup>⌉ O(h) = O(n Σ h/2<sup>h</sup>) = O(2n) = O(n).$aedf51809$, $a391de07a$Prove the leaf count ⌈n/2⌉ first, then remove leaves and apply induction; mentioning the BUILD-HEAP O(n) consequence adds value.$a391de07a$, $a6f8224eb$[{"point": "Base case: ⌈n/2⌉ leaves", "marks": 2}, {"point": "Inductive step via removing leaves", "marks": 2.5}, {"point": "Conclusion / example", "marks": 0.5}]$a6f8224eb$::jsonb, 5, $a7e1dca05$written$a7e1dca05$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aac20c576$88f7773b-92b1-47dc-a383-6115bd0455fc$aac20c576$::uuid, $ad3085af1$**Θ(n).**

Scan the array once, keeping the three largest values seen so far (first ≥ second ≥ third). Each new element is compared with at most 3 stored values and they are shifted down as needed:

```
for each x in A:
    if x > first:  third = second; second = first; first = x
    else if x > second: third = second; second = x
    else if x > third:  third = x
```

At most 3n comparisons → O(n); and every element must be examined at least once → Ω(n). (Alternatively the linear-time SELECT algorithm finds the (n-2)-th smallest in O(n).)$ad3085af1$, $afaac6de7$Give a one-pass method and say Θ(n), not O(n log n) via sorting.$afaac6de7$, null, 2, $a09571ccb$written$a09571ccb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af722f86c$09d2689e-b5ed-41a9-9061-a98554daa056$af722f86c$::uuid, $a5de0d9e3$**Θ(mn).**

C[i][j] = A[i][j] + B[i][j] for every i = 1..m and j = 1..n:

```
for i = 1 to m
    for j = 1 to n
        C[i][j] = A[i][j] + B[i][j]     // 1 addition
```

The inner statement runs m × n times and each run takes constant time, so the total is Θ(mn) (Θ(n²) for square n × n matrices). It is optimal since all mn entries must be read.$a5de0d9e3$, $a3e468fa6$Count the executions of the inner statement: m·n.$a3e468fa6$, null, 2, $ad9ce8eef$written$ad9ce8eef$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a36e6b348$e100c07c-6eef-4ab0-bf6e-05041ef012a6$a36e6b348$::uuid, $a931bc9c4$Using **Stirling's approximation**, log(n!) = Θ(n log n). Directly:

- Upper: n! ≤ n<sup>n</sup> ⇒ log(n!) ≤ n log n.
- Lower: n! ≥ (n/2)<sup>n/2</sup> (the largest n/2 factors are each ≥ n/2) ⇒ log(n!) ≥ (n/2) log(n/2) = Ω(n log n).

So log(n!) = Θ(n log n), and

**n log(n!) = Θ(n · n log n) = Θ(n² log n).**$a931bc9c4$, $af4290a14$Prove log(n!) = Θ(n log n) with simple upper and lower bounds before multiplying by n.$af4290a14$, null, 2, $a94b927c3$written$a94b927c3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7f4eca53$60e573d3-d1c5-4b2c-9665-3b847cce59f9$a7f4eca53$::uuid, $a8e58be33$**Answer: (b) median.**

f(x) = Σ|A[i] - x| decreases as x moves toward the side that has more points: moving x right by a small amount δ changes f by δ·(#points left of x - #points right of x). So f is minimised when the numbers of points on each side are balanced, i.e. at the **median**.

> **Example:** A = 1, 2, 3, 10. Median x = 2: 1 + 0 + 1 + 8 = 10. Mean 4 is not in A; trying x = 3: 2 + 1 + 0 + 7 = 10 (also optimal, the other median), x = 10: 9 + 8 + 7 + 0 = 24.

(The **mean** minimises the sum of **squared** deviations instead.)$a8e58be33$, $a433e08f5$Contrast: median minimises sum of absolute deviations, mean minimises sum of squared deviations.$a433e08f5$, null, 2, $a357da057$written$a357da057$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a814267a0$38dcd529-b185-430b-b782-03d16f2bfe27$a814267a0$::uuid, $a88883f55$A **binary max-heap** is a **complete binary tree** (all levels full except possibly the last, which is filled from left to right) in which every node's key is **≥ the keys of its children** (A[PARENT(i)] ≥ A[i]). So the maximum is at the root. It is stored in an array: children of i are 2i and 2i + 1.

![A binary max-heap](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748215/focus_fox/pyq_answers/daa/38dcd529-1.png)
*A binary max-heap*

**Efficient operation:** finding the maximum, **MAXIMUM** in O(1) (also EXTRACT-MAX and INSERT in O(log n)), which makes it ideal for a priority queue.$a88883f55$, $a265697d0$Mention both properties (shape: complete tree; order: parent ≥ child) and give one operation with its cost.$a265697d0$, null, 2, $aa709b58a$written$aa709b58a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acb29352c$54d52ee6-68cb-44a6-90d7-d8b19be465b9$acb29352c$::uuid, $adc980662$Cost of merging files of sizes m and n = MIN(m, n). Try the three merge orders:

| First merge | Cost | Second merge | Cost | Total |
|---|---|---|---|---|
| 10 + 20 → 30 | 10 | 30 + 30 | 30 | 40 |
| 10 + 30 → 40 | 10 | 40 + 20 | 20 | 30 |
| 20 + 30 → 50 | 20 | 50 + 10 | 10 | 30 |

**Minimum number of comparisons = 30** (merge 10 with 30 first, or 20 with 30 first).

> **Note:** With the usual worst-case cost (m + n - 1), the optimal merge pattern merges the two smallest first: (10 + 20) costs 29, then (30 + 30) costs 59, total 88.$adc980662$, $a88bdf121$Enumerate all merge orders with the given MIN(m, n) cost; do not blindly apply the "two smallest first" rule, which is optimal only for the m + n cost.$a88bdf121$, null, 2, $ad6500458$written$ad6500458$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a15b3a055$2b370cba-a419-42b4-aa22-1b0658083e68$a15b3a055$::uuid, $acc6190e0$| Case | Heap sort |
|---|---|
| Worst case | **Θ(n log n)** |
| Average case | **Θ(n log n)** |

BUILD-MAX-HEAP costs O(n); then n - 1 EXTRACT/MAX-HEAPIFY steps each cost O(log n), so the total is O(n log n) in every case. Heap sort is in place (O(1) extra space) but not stable.$acc6190e0$, $a83c81142$Write both bounds and the reason (O(n) build + (n-1) heapify calls of O(log n)).$a83c81142$, null, 2, $a90d7a1a7$written$a90d7a1a7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0190a5bc$e7e3c98e-3192-4602-9a5d-298c4ebc44c8$a0190a5bc$::uuid, $a1837d0ee$A tree with n nodes has exactly **n - 1 edges**.

| Representation | Space |
|---|---|
| Adjacency list | n head pointers + 2(n - 1) list nodes (each edge stored twice) = **Θ(n)** |
| Adjacency matrix | n × n entries regardless of edges = **Θ(n²)** |

So for a tree (a sparse graph) the adjacency list is far more space-efficient.$a1837d0ee$, $a9db2d2fd$Use |E| = n - 1 for a tree; adjacency list is Θ(V + E) = Θ(n), matrix Θ(V²).$a9db2d2fd$, null, 2, $a7f3ba72a$written$a7f3ba72a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1643a11e$13451476-b67f-4b71-b839-89c7227fa7aa$a1643a11e$::uuid, $afa16e86d$| Problem | Best-known worst case |
|---|---|
| P1 maximum in unordered list | Θ(n) |
| P2 minimum in unordered list | Θ(n) |
| P3 search in ordered list | **Θ(log n)** (binary search) |
| P4 search in unordered list | Θ(n) |
| P5 closest pair (minimum difference) | **Θ(n log n)** (sort, then compare neighbours) |
| P6 split into two equal halves by value | Θ(n) (linear-time median SELECT + partition) |

**Easiest: P3. Hardest: P5.**$afa16e86d$, $a6adf1d7d$P6 looks hard but is just median finding, which is linear; P5 needs sorting (Ω(n log n) by element distinctness).$a6adf1d7d$, null, 2, $a328d18f9$written$a328d18f9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aec262796$10c9ef42-82f7-4052-8e1b-5c126b4f1ccf$aec262796$::uuid, $a44bb3681$**NP-complete: P3 (Circuit Satisfiability), P4 (0/1 knapsack) and P5 (Travelling Salesman)** (their decision versions).

| Problem | Status |
|---|---|
| P1 Matrix-chain multiplication | in P: O(n³) DP |
| P2 Minimum spanning tree | in P: Kruskal/Prim O(E log V) |
| P3 Circuit-SAT | NP-complete (the first problem proved NP-complete, Cook-Levin) |
| P4 0/1 knapsack | NP-complete (pseudo-polynomial DP O(nW) only) |
| P5 TSP | NP-complete |
| P6 Median finding | in P: O(n) SELECT |$a44bb3681$, $ab961a27e$Mention that NP-completeness applies to the decision versions and note why knapsack's O(nW) DP is not polynomial.$ab961a27e$, null, 2, $a0f0044e2$written$a0f0044e2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a805f818d$dda95015-2413-47dd-818c-4ae336e1dfb9$a805f818d$::uuid, $a9aeb6956$T(n) = Θ(1) for n < 40; T(n) = 4T(⌊n/5⌋) + n otherwise.

**Master theorem:** a = 4, b = 5, f(n) = n.

- n<sup>log<sub>b</sub>a</sup> = n<sup>log<sub>5</sub>4</sup> ≈ n<sup>0.861</sup>.
- f(n) = n = Ω(n<sup>0.861 + ε</sup>) with ε ≈ 0.139 > 0 → candidate **Case 3**.
- **Regularity condition:** a f(n/b) = 4(n/5) = 0.8 n ≤ c·n with c = 0.8 < 1 ✓.

Hence **T(n) = Θ(n)**, so a tight bound *is* possible. (The floor and the base n < 40 do not change the asymptotic result.)

**Check by recursion tree:** level i costs 4<sup>i</sup>·n/5<sup>i</sup> = (0.8)<sup>i</sup> n:

```
T(n) <= n (1 + 0.8 + 0.8^2 + ...) + Θ(n^0.861) = 5n + o(n)
T(n) >= n                                  (root alone)
=> Θ(n);  numerically T(10^8)/10^8 ≈ 4.5, approaching 5
```$a9aeb6956$, $adb3d74b7$Compare n with n^(log5 4) ≈ n^0.86, apply case 3 and explicitly verify the regularity condition 4(n/5) ≤ 0.8n.$adb3d74b7$, $ac10f1d8b$[{"point": "Identify a, b, f and n^(log_b a)", "marks": 1.5}, {"point": "Case 3 with regularity condition", "marks": 2}, {"point": "Tight bound Θ(n) / justification", "marks": 1.5}]$ac10f1d8b$::jsonb, 5, $aeee56f20$written$aeee56f20$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a20c099e7$6d516a11-7ddf-4a90-ae93-a851a9a5603d$a20c099e7$::uuid, $aeac7ef10$**Master method.** For T(n) = a T(n/b) + f(n), with constants a ≥ 1, b > 1 and f(n) asymptotically positive, compare f(n) with **n<sup>log<sub>b</sub>a</sup>** (the cost of the leaves):

1. **Case 1:** if f(n) = O(n<sup>log<sub>b</sub>a - ε</sup>) for some ε > 0, then T(n) = Θ(n<sup>log<sub>b</sub>a</sup>). (Leaves dominate.)
2. **Case 2:** if f(n) = Θ(n<sup>log<sub>b</sub>a</sup>), then T(n) = Θ(n<sup>log<sub>b</sub>a</sup> log n). (Every level costs the same.)
3. **Case 3:** if f(n) = Ω(n<sup>log<sub>b</sub>a + ε</sup>) for some ε > 0 **and** a f(n/b) ≤ c f(n) for some c < 1 and large n (regularity), then T(n) = Θ(f(n)). (Root dominates.)

**Explanation:** the recursion tree has a<sup>i</sup> nodes at depth i and log<sub>b</sub>n levels; there are a<sup>log<sub>b</sub>n</sup> = n<sup>log<sub>b</sub>a</sup> leaves. The theorem says which part of the tree carries most of the cost. It does not apply when f differs from n<sup>log<sub>b</sub>a</sup> by less than a polynomial factor (e.g. f = n<sup>log<sub>b</sub>a</sup>/log n).

**Apply to T(n) = 4T(n/2) + n³:**

```
a = 4, b = 2, f(n) = n^3
n^(log_b a) = n^(log_2 4) = n^2
f(n) = n^3 = Ω(n^(2 + ε)) with ε = 1          -> Case 3
regularity: a f(n/b) = 4 (n/2)^3 = n^3 / 2 <= c n^3 with c = 1/2 < 1  ✓
```

**T(n) = Θ(n³).**$aeac7ef10$, $a43638c6b$State all three cases with the ε and the regularity condition, then show the comparison n³ vs n² and check regularity explicitly.$a43638c6b$, $a953cebf3$[{"point": "Statement of the three cases", "marks": 2.5}, {"point": "Explanation / intuition", "marks": 0.5}, {"point": "Application: case 3 + regularity → Θ(n³)", "marks": 2}]$a953cebf3$::jsonb, 5, $a227da15d$written$a227da15d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abee4a3bd$02f9dec8-f28d-4b41-98b4-b84f93715a6a$abee4a3bd$::uuid, $a959099e0$**Linear search** compares the key with A[1], A[2], ... until it is found or the list ends.

```
LINEAR-SEARCH(A, n, key)
1  for i = 1 to n
2      if A[i] == key
3          return i
4  return NIL
```

**Assumptions:** the key is present with probability p, and if present it is equally likely to be at any of the n positions (probability p/n each). If the key is at position i, the search makes **i** comparisons; if absent it makes **n**.

```
C_avg = Σ_{i=1}^{n} i · (p/n)  +  n (1 - p)
      = (p/n) · n(n+1)/2  +  n(1 - p)
      = p (n+1)/2  +  n (1 - p)
```

- **Successful search (p = 1):** C<sub>avg</sub> = (n + 1)/2.
- **Key equally likely present or absent (p = 1/2):** C<sub>avg</sub> = (n + 1)/4 + n/2 = (3n + 1)/4.
- **Unsuccessful (p = 0):** n.

In every case the average is a linear function of n, so the **average-case time complexity is Θ(n)** (about half the list is scanned for a successful search).

> **Example:** n = 9, successful search: on average (9 + 1)/2 = 5 comparisons.$a959099e0$, $a420182f3$State the probability assumption, write the expectation Σ i·(1/n) and simplify to (n+1)/2; conclude Θ(n).$a420182f3$, $a9902f500$[{"point": "Algorithm and assumptions", "marks": 1.5}, {"point": "Expected-value derivation", "marks": 2.5}, {"point": "Θ(n) conclusion", "marks": 1}]$a9902f500$::jsonb, 5, $af96fb45e$written$af96fb45e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4d6ea7ae$9f6bce8c-5a24-4aa3-8ef4-43af8639412f$a4d6ea7ae$::uuid, $a897e4591$```
INSERTION-SORT(A, n)                         cost   times (steps)
1  for j = 2 to n                            c1     n
2      key = A[j]                            c2     n - 1
3      i = j - 1                             c3     n - 1
4      while i > 0 and A[i] > key            c4     Σ_{j=2}^{n} t_j
5          A[i + 1] = A[i]                   c5     Σ_{j=2}^{n} (t_j - 1)
6          i = i - 1                         c6     Σ_{j=2}^{n} (t_j - 1)
7      A[i + 1] = key                        c7     n - 1
```

t<sub>j</sub> = number of times the while condition is tested for that j. Total steps:

T(n) = c<sub>1</sub>n + (c<sub>2</sub> + c<sub>3</sub> + c<sub>7</sub>)(n - 1) + c<sub>4</sub>Σt<sub>j</sub> + (c<sub>5</sub> + c<sub>6</sub>)Σ(t<sub>j</sub> - 1)

**Best case** (sorted input, t<sub>j</sub> = 1):

```
T(n) = (c1 + c2 + c3 + c4 + c7) n - (c2 + c3 + c4 + c7) = an + b  =  Θ(n)
```

**Worst case** (reverse-sorted, t<sub>j</sub> = j):

```
Σ_{j=2}^{n} j       = n(n+1)/2 - 1
Σ_{j=2}^{n} (j - 1) = n(n-1)/2
T(n) = (c4/2 + c5/2 + c6/2) n^2
       + (c1 + c2 + c3 + c4/2 - c5/2 - c6/2 + c7) n
       - (c2 + c3 + c4 + c7)            = an^2 + bn + c  =  Θ(n^2)
```

**Average case:** on average A[j] is compared with half of the sorted prefix, t<sub>j</sub> ≈ j/2, giving about n²/4 shifts → **Θ(n²)**.

> **Example (5 elements):** 4 3 2 10 12 → 3 4 2 10 12 → 2 3 4 10 12 → 2 3 4 10 12 → 2 3 4 10 12.$a897e4591$, $a52892ee0$The step-count method needs the cost and "times" columns for every line; derive the quadratic using Σ j = n(n+1)/2 - 1.$a52892ee0$, $a942ae789$[{"point": "Algorithm", "marks": 1}, {"point": "Step-count table", "marks": 1.5}, {"point": "Best case Θ(n)", "marks": 1}, {"point": "Worst/average case Θ(n²)", "marks": 1.5}]$a942ae789$::jsonb, 5, $ac0f2b950$written$ac0f2b950$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3e4daba9$732c93cc-457f-4a15-b909-d78daa83a8f5$a3e4daba9$::uuid, $a1e516f0d$This is **weighted interval scheduling** with weight v<sub>j</sub> = b<sub>j</sub> - a<sub>j</sub> (the length). Greedy (earliest finish) does not work, because it maximises the *count*, not the total length. Use **dynamic programming** (Kleinberg-Tardos).

**Setup:** sort intervals by right end so that b<sub>1</sub> ≤ b<sub>2</sub> ≤ ... ≤ b<sub>n</sub>. Let **p(j)** = largest index i < j with b<sub>i</sub> ≤ a<sub>j</sub> (the last interval compatible with I<sub>j</sub>), or 0 if none.

**Recurrence:** OPT(j) = maximum total length using I<sub>1</sub>..I<sub>j</sub>:

```
OPT(0) = 0
OPT(j) = max( v_j + OPT(p(j)) ,   // take I_j
              OPT(j - 1) )        // skip I_j
```

**Algorithm:**

```
MAX-LENGTH-SCHEDULE(R)
1  sort intervals by b_j                               // O(n log n)
2  for j = 1 to n: p[j] = binary search for largest i with b_i <= a_j   // O(log n) each
3  M[0] = 0
4  for j = 1 to n
5      M[j] = max( (b_j - a_j) + M[p[j]], M[j-1] )
6  // trace back
7  S = {} ; j = n
8  while j > 0
9      if (b_j - a_j) + M[p[j]] >= M[j-1]
10         S = S ∪ {I_j};  j = p[j]
11     else j = j - 1
12 return S, M[n]
```

**Example:** four intervals, already sorted by right end: I<sub>1</sub> = [1, 4], I<sub>2</sub> = [5, 7], I<sub>3</sub> = [8, 9], I<sub>4</sub> = [3, 10].

| j | interval | length | p(j) | M[j] |
|---|---|---|---|---|
| 1 | [1,4] | 3 | 0 | 3 |
| 2 | [5,7] | 2 | 1 | 5 |
| 3 | [8,9] | 1 | 2 | 6 |
| 4 | [3,10] | 7 | 0 | max(7, 6) = 7 |

Optimal: {[3, 10]} with total length 7, although greedy-by-finish would pick 3 intervals of total length 6.

**Time complexity:** sorting O(n log n) + computing all p(j) by binary search O(n log n) + filling M O(n) + traceback O(n) = **O(n log n)**; space O(n).

> **Note:** Intervals that only touch at an end point (b<sub>i</sub> = a<sub>j</sub>) are treated as non-overlapping.$a1e516f0d$, $a6ee6ad08$Point out that greedy fails here, define p(j), write the recurrence OPT(j) = max(v_j + OPT(p(j)), OPT(j-1)) and justify O(n log n).$a6ee6ad08$, $a1ca4bb95$[{"point": "Recognising weighted interval scheduling / why greedy fails", "marks": 1}, {"point": "Recurrence with p(j)", "marks": 1.5}, {"point": "Algorithm with traceback", "marks": 1.5}, {"point": "Time complexity O(n log n)", "marks": 1}]$a1ca4bb95$::jsonb, 5, $abdb67638$written$abdb67638$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5c35f52c$7e2233b2-3c60-4989-80b9-ac8448a9b2eb$a5c35f52c$::uuid, $a01a7446a$**Idea:** B must hold the n smallest, D the n largest and C the middle n elements. We only need the **n-th** and **2n-th smallest** elements as splitters, which the worst-case linear **SELECT** (median-of-medians) algorithm finds in O(n). No sorting is needed.

```
PARTITION-3(A[1..3n])
1  x = SELECT(A, 1, 3n, n)          // n-th smallest     O(n)
2  y = SELECT(A, 1, 3n, 2n)         // 2n-th smallest    O(n)
3  B = C = D = empty
4  for each a in A                  // O(n)
5      if a <= x       add a to B
6      else if a <= y  add a to C
7      else            add a to D
8  return B, C, D
```

(Equivalently: SELECT returns the array partitioned around x, so A[1..n] = B; then call SELECT on A[n+1..3n] for its n-th smallest to split C and D.)

**SELECT (median of medians)** in brief: divide into groups of 5, find each group's median, recursively find the median of these medians, partition around it, recurse into one side. Its recurrence is

T(n) ≤ T(⌈n/5⌉) + T(7n/10 + 6) + O(n) = **O(n)**.

**Correctness:** elements are distinct, so exactly n elements are ≤ x, exactly n lie in (x, y], and exactly n are > y. Every element of B < every element of C < every element of D.

**Time complexity:**

T(3n) = O(3n) + O(3n) + O(3n) = **O(n)** (linear), which is optimal since every element must be examined. Sorting and splitting would cost O(n log n).

> **Example:** A = 9, 2, 7, 4, 12, 1, 8, 5, 11 (3n = 9, n = 3): 3rd smallest = 4, 6th smallest = 8 → B = {2, 4, 1}, C = {7, 8, 5}, D = {9, 12, 11}.$a01a7446a$, $abb4c03ba$Use linear-time selection for the n-th and 2n-th order statistics; a sorting-based O(n log n) answer usually gets only partial credit.$abb4c03ba$, $aa1e362fe$[{"point": "Idea using order statistics", "marks": 1.5}, {"point": "Algorithm", "marks": 1.5}, {"point": "SELECT recurrence / correctness", "marks": 1}, {"point": "O(n) complexity", "marks": 1}]$aa1e362fe$::jsonb, 5, $a21851177$written$a21851177$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9eff6022$871deb36-300e-45a1-bef4-1706a6967085$a9eff6022$::uuid, $ab3246d1c$**Matrix-chain order algorithm (bottom-up DP):**

```
MATRIX-CHAIN-ORDER(p)            // p[0..n], A_i is p[i-1] x p[i]
1  n = p.length - 1
2  for i = 1 to n:  m[i, i] = 0
3  for l = 2 to n                         // chain length
4      for i = 1 to n - l + 1
5          j = i + l - 1
6          m[i, j] = ∞
7          for k = i to j - 1
8              q = m[i, k] + m[k+1, j] + p[i-1]·p[k]·p[j]
9              if q < m[i, j]
10                 m[i, j] = q;  s[i, j] = k
11 return m, s

PRINT-OPTIMAL-PARENS(s, i, j)
1  if i == j  print "A"i
2  else print "("
3       PRINT-OPTIMAL-PARENS(s, i, s[i, j])
4       PRINT-OPTIMAL-PARENS(s, s[i, j] + 1, j)
5       print ")"
```

Time O(n³), space O(n²).

p = ⟨5, 10, 8, 7, 6, 5⟩: A<sub>1</sub> 5×10, A<sub>2</sub> 10×8, A<sub>3</sub> 8×7, A<sub>4</sub> 7×6, A<sub>5</sub> 6×5.

Recurrence: m[i, i] = 0; m[i, j] = min<sub>i≤k≤j-1</sub> { m[i, k] + m[k+1, j] + p<sub>i-1</sub>p<sub>k</sub>p<sub>j</sub> }.

```
Chain length 2:
m[1,2] = 5·10·8 = 400     m[2,3] = 10·8·7 = 560
m[3,4] = 8·7·6  = 336     m[4,5] = 7·6·5  = 210
Chain length 3:
m[1,3] = min(k=1: 0+560+5·10·7=910,  k=2: 400+0+5·8·7=680)   = 680 (k=2)
m[2,4] = min(k=2: 0+336+10·8·6=816,  k=3: 560+0+10·7·6=980)  = 816 (k=2)
m[3,5] = min(k=3: 0+210+8·7·5=490,   k=4: 336+0+8·6·5=576)   = 490 (k=3)
Chain length 4:
m[1,4] = min(k=1: 0+816+300=1116, k=2: 400+336+240=976, k=3: 680+0+210=890)  = 890 (k=3)
m[2,5] = min(k=2: 0+490+400=890,  k=3: 560+210+350=1120, k=4: 816+0+300=1116) = 890 (k=2)
Chain length 5:
m[1,5] = min(k=1: 0+890+250=1140, k=2: 400+490+200=1090,
             k=3: 680+210+175=1065, k=4: 890+0+150=1040)                   = 1040 (k=4)
```

| m[i,j] | j=1 | j=2 | j=3 | j=4 | j=5 |
|---|---|---|---|---|---|
| i=1 | 0 | 400 | 680 | 890 | 1040 |
| i=2 | - | 0 | 560 | 816 | 890 |
| i=3 | - | - | 0 | 336 | 490 |
| i=4 | - | - | - | 0 | 210 |
| i=5 | - | - | - | - | 0 |

| s[i,j] | j=2 | j=3 | j=4 | j=5 |
|---|---|---|---|---|
| i=1 | 1 | 2 | 3 | 4 |
| i=2 | - | 2 | 2 | 2 |
| i=3 | - | - | 3 | 3 |
| i=4 | - | - | - | 4 |

**Reading the split table:** s[1,5] = 4 → (A<sub>1</sub>..A<sub>4</sub>)A<sub>5</sub>; s[1,4] = 3 → (A<sub>1</sub>..A<sub>3</sub>)A<sub>4</sub>; s[1,3] = 2 → (A<sub>1</sub>A<sub>2</sub>)A<sub>3</sub>.

**Optimal parenthesization: ((((A<sub>1</sub>A<sub>2</sub>)A<sub>3</sub>)A<sub>4</sub>)A<sub>5</sub>)** with **1040** scalar multiplications.

![Parenthesization tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748261/focus_fox/pyq_answers/daa/871deb36-1.png)
*Parenthesization tree built from the s table*$ab3246d1c$, $a23d5a46a$Show every m[i,j] computation with the k values tried, then both tables and how the parenthesization is read from s.$a23d5a46a$, $aee345b82$[{"point": "MATRIX-CHAIN-ORDER algorithm", "marks": 1.5}, {"point": "m and s table computation", "marks": 2.5}, {"point": "Optimal parenthesization and cost 1040", "marks": 1}]$aee345b82$::jsonb, 5, $a68998da8$written$a68998da8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae6316173$38e57aa1-8cf0-46fc-baf7-8ab7108dc46c$ae6316173$::uuid, $a306fd0a0$**Dynamic programming (matrix-chain multiplication).** m[i, j] = minimum scalar multiplications to compute A<sub>i</sub>...A<sub>j</sub>; s[i, j] = the best split k.

p = ⟨5, 10, 8, 7, 6, 5⟩: A<sub>1</sub> 5×10, A<sub>2</sub> 10×8, A<sub>3</sub> 8×7, A<sub>4</sub> 7×6, A<sub>5</sub> 6×5.

Recurrence: m[i, i] = 0; m[i, j] = min<sub>i≤k≤j-1</sub> { m[i, k] + m[k+1, j] + p<sub>i-1</sub>p<sub>k</sub>p<sub>j</sub> }.

```
Chain length 2:
m[1,2] = 5·10·8 = 400     m[2,3] = 10·8·7 = 560
m[3,4] = 8·7·6  = 336     m[4,5] = 7·6·5  = 210
Chain length 3:
m[1,3] = min(k=1: 0+560+5·10·7=910,  k=2: 400+0+5·8·7=680)   = 680 (k=2)
m[2,4] = min(k=2: 0+336+10·8·6=816,  k=3: 560+0+10·7·6=980)  = 816 (k=2)
m[3,5] = min(k=3: 0+210+8·7·5=490,   k=4: 336+0+8·6·5=576)   = 490 (k=3)
Chain length 4:
m[1,4] = min(k=1: 0+816+300=1116, k=2: 400+336+240=976, k=3: 680+0+210=890)  = 890 (k=3)
m[2,5] = min(k=2: 0+490+400=890,  k=3: 560+210+350=1120, k=4: 816+0+300=1116) = 890 (k=2)
Chain length 5:
m[1,5] = min(k=1: 0+890+250=1140, k=2: 400+490+200=1090,
             k=3: 680+210+175=1065, k=4: 890+0+150=1040)                   = 1040 (k=4)
```

| m[i,j] | j=1 | j=2 | j=3 | j=4 | j=5 |
|---|---|---|---|---|---|
| i=1 | 0 | 400 | 680 | 890 | 1040 |
| i=2 | - | 0 | 560 | 816 | 890 |
| i=3 | - | - | 0 | 336 | 490 |
| i=4 | - | - | - | 0 | 210 |
| i=5 | - | - | - | - | 0 |

| s[i,j] | j=2 | j=3 | j=4 | j=5 |
|---|---|---|---|---|
| i=1 | 1 | 2 | 3 | 4 |
| i=2 | - | 2 | 2 | 2 |
| i=3 | - | - | 3 | 3 |
| i=4 | - | - | - | 4 |

**Reading the split table:** s[1,5] = 4 → (A<sub>1</sub>..A<sub>4</sub>)A<sub>5</sub>; s[1,4] = 3 → (A<sub>1</sub>..A<sub>3</sub>)A<sub>4</sub>; s[1,3] = 2 → (A<sub>1</sub>A<sub>2</sub>)A<sub>3</sub>.

**Optimal parenthesization: ((((A<sub>1</sub>A<sub>2</sub>)A<sub>3</sub>)A<sub>4</sub>)A<sub>5</sub>)** with **1040** scalar multiplications.

![Parenthesization tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748217/focus_fox/pyq_answers/daa/38e57aa1-1.png)
*Parenthesization tree built from the s table*

> **Check:** (A<sub>1</sub>A<sub>2</sub>) = 400, ×A<sub>3</sub> (5×8·8×7) = 280, ×A<sub>4</sub> (5×7·7×6) = 210, ×A<sub>5</sub> (5×6·6×5) = 150; total 400 + 280 + 210 + 150 = 1040 ✓.$a306fd0a0$, $ae14f6305$Fill the m table diagonal by diagonal showing the k choices; the final answer needs both the parenthesization and the cost.$ae14f6305$, $a627500f9$[{"point": "Recurrence", "marks": 1}, {"point": "m table with computations", "marks": 2.5}, {"point": "s table and optimal parenthesization", "marks": 1.5}]$a627500f9$::jsonb, 5, $af26a6be0$written$af26a6be0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7821f59f$85f96869-1881-4e26-9c74-f10598ee776a$a7821f59f$::uuid, $a668165b6$**LCS recurrence** (c[i, j] = LCS length of X<sub>1..i</sub> and Y<sub>1..j</sub>):

```
c[i, j] = 0                              if i = 0 or j = 0
        = c[i-1, j-1] + 1                if x_i = y_j          (↖)
        = max(c[i-1, j], c[i, j-1])      otherwise             (↑ if c[i-1,j] >= c[i,j-1], else ←)
```

X = a b a b a a b a a (m = 9, rows), Y = a a b a b a a b (n = 8, columns).

| | | a | a | b | a | b | a | a | b |
|---|---|---|---|---|---|---|---|---|---|
| | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| a | 0 | ↖1 | ↖1 | ←1 | ↖1 | ←1 | ↖1 | ↖1 | ←1 |
| b | 0 | ↑1 | ↑1 | ↖2 | ←2 | ↖2 | ←2 | ←2 | ↖2 |
| a | 0 | ↖1 | ↖2 | ↑2 | ↖3 | ←3 | ↖3 | ↖3 | ←3 |
| b | 0 | ↑1 | ↑2 | ↖3 | ↑3 | ↖4 | ←4 | ←4 | ↖4 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑4 | ↖5 | ↖5 | ←5 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑4 | ↖5 | ↖6 | ←6 |
| b | 0 | ↑1 | ↑2 | ↖3 | ↑4 | ↖5 | ↑5 | ↑6 | ↖7 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑5 | ↖6 | ↖6 | ↑7 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑5 | ↖6 | ↖7 | ↑7 |

**Traceback** from c[9, 8] = 7: follow the arrows (↑ twice to row 7, then ↖ steps), collecting characters at every ↖.

**LCS length = 7**, LCS = **a b a b a a b**.

> **Check:** X = **ababaab**aa (first 7 characters), Y = a**ababaab** (last 7 characters) ✓.

**Complexity:** Θ(mn) = Θ(72) table entries, Θ(m + n) for traceback.$a668165b6$, $a679c60fe$Write the recurrence, fill the whole table with arrows and show the traceback path; state both the length and one LCS string.$a679c60fe$, $a09c3d152$[{"point": "Recurrence", "marks": 1}, {"point": "Correct c/b table", "marks": 2.5}, {"point": "Traceback and LCS = ababaab (length 7)", "marks": 1.5}]$a09c3d152$::jsonb, 5, $a44b196ee$written$a44b196ee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad6638f68$c2a8c134-57f2-4e65-8571-2adbea44385e$ad6638f68$::uuid, $abd1ac6c5$**Graph (from the figure):** a → b, a → c, a → d, b → a, b → d, c → b, c → d, p → d, q → d, q → p.

**Adjacency list** (neighbours in alphabetical order):

| Vertex | Adjacency list |
|---|---|
| a | b → c → d |
| b | a → d |
| c | b → d |
| d | / (none) |
| p | d |
| q | d → p |

**Initialization (DFS(G)):**

```
for each vertex u in G.V
    u.color = WHITE;  u.π = NIL
time = 0
for each vertex u in G.V (order a, b, c, d, p, q)
    if u.color == WHITE  DFS-VISIT(G, u)

DFS-VISIT(G, u)
    time = time + 1;  u.d = time;  u.color = GRAY
    for each v in G.Adj[u]
        if v.color == WHITE:  v.π = u;  DFS-VISIT(G, v)
    u.color = BLACK;  time = time + 1;  u.f = time
```

**Execution** (colour changes, discovery time d, finish time f, edge type):

| Step | Action | time | Edge classified |
|---|---|---|---|
| 1 | visit a: a GRAY, a.d = 1 | 1 | |
| 2 | a → b: b WHITE, b.π = a, b.d = 2 | 2 | a→b tree |
| 3 | b → a: a is GRAY | | b→a **back** |
| 4 | b → d: d WHITE, d.π = b, d.d = 3 | 3 | b→d tree |
| 5 | d has no neighbours: d BLACK, d.f = 4 | 4 | |
| 6 | b done: b BLACK, b.f = 5 | 5 | |
| 7 | a → c: c WHITE, c.π = a, c.d = 6 | 6 | a→c tree |
| 8 | c → b: b BLACK, b.d = 2 < c.d | | c→b **cross** |
| 9 | c → d: d BLACK, d.d = 3 < c.d | | c→d **cross** |
| 10 | c BLACK, c.f = 7 | 7 | |
| 11 | a → d: d BLACK, d.d = 3 > a.d = 1 | | a→d **forward** |
| 12 | a BLACK, a.f = 8 | 8 | |
| 13 | DFS(G) picks next WHITE vertex p: p.d = 9; p → d BLACK | 9 | p→d **cross** |
| 14 | p BLACK, p.f = 10 | 10 | |
| 15 | next WHITE vertex q: q.d = 11; q → d, q → p both BLACK | 11 | q→d, q→p **cross** |
| 16 | q BLACK, q.f = 12 | 12 | |

![DFS forest with discovery/finish times and edge types](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748312/focus_fox/pyq_answers/daa/c2a8c134-1.png)
*DFS forest with discovery/finish times and edge types*

**Final result:**

| Vertex | a | b | c | d | p | q |
|---|---|---|---|---|---|---|
| d / f | 1/8 | 2/5 | 6/7 | 3/4 | 9/10 | 11/12 |
| π | NIL | a | a | b | NIL | NIL |

- **DFS forest (3 trees):** T1: a → b → d and a → c; T2: {p}; T3: {q}.
- **Tree edges:** a→b, b→d, a→c.
- **Back edge:** b→a (so the graph has a cycle a → b → a).
- **Forward edge:** a→d.
- **Cross edges:** c→b, c→d, p→d, q→d, q→p.

**Time:** Θ(V + E).$abd1ac6c5$, $a8f5e273b$Show the colour (WHITE/GRAY/BLACK), d and f updates in order and classify each edge using the colour of v when (u, v) is explored; restart DFS from p and q to get the forest.$a8f5e273b$, $a64672da3$[{"point": "Adjacency list", "marks": 1}, {"point": "Initialization and DFS procedure", "marks": 1}, {"point": "Trace with d/f and colours", "marks": 1.5}, {"point": "DFS forest and edge classification", "marks": 1.5}]$a64672da3$::jsonb, 5, $a23244ce5$written$a23244ce5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9cfb29e7$addfc17d-270b-4154-b70f-d65e037b28d6$a9cfb29e7$::uuid, $a8fa4103c$**Edges (from the figure):** a-b 2, a-c 3, a-d 1, b-c 1, b-d 2, c-d 3, c-p 3, c-q 1, d-p 3, d-q 2, p-q 1.

**Adjacency list** (neighbour, weight):

| Vertex | List |
|---|---|
| a | (b,2) → (c,3) → (d,1) |
| b | (a,2) → (c,1) → (d,2) |
| c | (a,3) → (b,1) → (d,3) → (p,3) → (q,1) |
| d | (a,1) → (b,2) → (c,3) → (p,3) → (q,2) |
| p | (c,3) → (d,3) → (q,1) |
| q | (c,1) → (d,2) → (p,1) |

**Kruskal's algorithm** (disjoint-set forest):

```
MST-KRUSKAL(G, w)
1  A = ∅
2  for each vertex v: MAKE-SET(v)
3  sort edges into non-decreasing order of weight
4  for each edge (u, v) in that order
5      if FIND-SET(u) != FIND-SET(v)
6          A = A ∪ {(u, v)};  UNION(u, v)
7  return A
```

**Trace** (initially sets {a} {b} {c} {d} {p} {q}; ties broken alphabetically):

| Edge | w | FIND-SET equal? | Action | Sets after |
|---|---|---|---|---|
| a-d | 1 | no | accept | {a,d} {b} {c} {p} {q} |
| b-c | 1 | no | accept | {a,d} {b,c} {p} {q} |
| c-q | 1 | no | accept | {a,d} {b,c,q} {p} |
| p-q | 1 | no | accept | {a,d} {b,c,p,q} |
| a-b | 2 | no | accept | {a,b,c,d,p,q} |
| b-d, d-q | 2 | yes | reject (cycle) | |
| a-c, c-d, c-p, d-p | 3 | yes | reject (cycle) | |

After |V| - 1 = 5 edges the tree is complete.

![MST found by Kruskal](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748294/focus_fox/pyq_answers/daa/addfc17d-1.png)
*MST found by Kruskal (thick edges)*

**MST:** {a-d, b-c, c-q, p-q, a-b}, **cost = 1 + 1 + 1 + 1 + 2 = 6**.

**Is it unique? No.** When a-b (2) is chosen, the two components are {a, d} and {b, c, p, q}; the other weight-2 edges **b-d** and **d-q** join exactly the same two components. So {a-d, b-c, c-q, p-q} plus any one of a-b, b-d, d-q is an MST: **three different MSTs, each of cost 6**.

> **Note:** Kruskal does not need a source vertex; "start at a" matters only for Prim's algorithm, which gives the same cost 6.

**Time:** O(E log E) = O(E log V).$a8fa4103c$, $a41432ecd$Show the sorted edge list, the disjoint sets after each step and which edges are rejected as cycles; for uniqueness look for equal-weight edges crossing the same cut.$a41432ecd$, $a6aa1b3b8$[{"point": "Adjacency list", "marks": 1}, {"point": "Kruskal algorithm with disjoint sets", "marks": 1}, {"point": "Step-by-step trace", "marks": 1.5}, {"point": "MST and cost 6", "marks": 1}, {"point": "Uniqueness discussion", "marks": 0.5}]$a6aa1b3b8$::jsonb, 5, $aebcad069$written$aebcad069$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a87ddfc67$82f8ab0a-5d30-4bf2-a9d0-b76caae51758$a87ddfc67$::uuid, $ab7e08284$- **Class P:** the set of decision problems that can be **solved** by a deterministic algorithm in **polynomial time** O(n<sup>k</sup>) for some constant k. Examples: sorting, shortest path, MST, matrix-chain multiplication.
- **Class NP:** the set of decision problems whose "yes" answers can be **verified** in polynomial time, given a certificate (equivalently, solvable in polynomial time by a non-deterministic machine). Examples: SAT, Hamiltonian cycle, vertex cover, subset sum.

**Relation:** P ⊆ NP, because a problem that can be solved in polynomial time can also be verified in polynomial time (just solve it and ignore the certificate). Whether **P = NP** is an open question.

**Problem in NP but (believed) not in P:** **Hamiltonian cycle** (or SAT, TSP decision version). Given a cycle as a certificate, we can check in O(n) time that it visits every vertex exactly once and uses edges of the graph; but no polynomial-time algorithm to *find* one is known.

> **Note:** Strictly, no problem is *proved* to be in NP but not in P, because that would settle P ≠ NP. NP-complete problems such as Hamiltonian cycle are in NP and not known to be in P.$ab7e08284$, $ac422030e$Define P by "solved" and NP by "verified" in polynomial time, state P ⊆ NP and give an NP-complete example with the remark that P vs NP is open.$ac422030e$, $a76de895c$[{"point": "Definition of P", "marks": 1.5}, {"point": "Definition of NP (verification)", "marks": 1.5}, {"point": "Relation P ⊆ NP", "marks": 1}, {"point": "Example with justification", "marks": 1}]$a76de895c$::jsonb, 5, $a46eb45b5$written$a46eb45b5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaafbd842$ec00dbb5-4bd4-48eb-b09a-6dcc08700642$aaafbd842$::uuid, $a30bd913a$An **algorithm** is a finite sequence of well-defined steps that solves a problem. A good algorithm has:

1. **Input:** zero or more well-defined inputs.
2. **Output:** at least one output, related correctly to the input.
3. **Definiteness:** every step is precise and unambiguous.
4. **Finiteness:** it terminates after a finite number of steps.
5. **Effectiveness:** every step is basic enough to be carried out exactly (with pencil and paper).

In addition, a *good* algorithm is **correct**, **efficient** in time and space, and **simple/clear** to understand and implement.$a30bd913a$, $afd5ea39e$List the five Knuth properties (input, output, definiteness, finiteness, effectiveness) with a phrase each.$afd5ea39e$, null, 2, $acf4e574e$written$acf4e574e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e4528a1$152d98d7-9b2a-4405-a1c2-b3641f0fea47$a4e4528a1$::uuid, $a8eccfe95$T(n) = 16T(n/4) + n²: a = 16, b = 4, f(n) = n².

```
n^(log_b a) = n^(log_4 16) = n^2
f(n) = n^2 = Θ(n^(log_b a))   ->  Case 2
```

**T(n) = Θ(n² log n).**$a8eccfe95$, $a4b99fc9d$Compute log_4 16 = 2 explicitly and name case 2.$a4b99fc9d$, null, 2, $a7aa2ab4c$written$a7aa2ab4c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a19774c26$7b86bb4f-dc3b-4ab2-a358-108ae7afc0da$a19774c26$::uuid, $a7c43363a$The outer loop takes i = n, n/2, n/4, ..., 1 (log n + 1 values). For each i, the inner loop runs **i** times.

```
count = n + n/2 + n/4 + ... + 1
      < n (1 + 1/2 + 1/4 + ...) = 2n
e.g. n = 16: 16 + 8 + 4 + 2 + 1 = 31 = 2n - 1
```

**Time complexity: Θ(n)** (not n log n, because the inner loop depends on i).$a7c43363a$, $a47e0ce19$Sum the inner-loop counts as a geometric series; multiplying log n by n is the common mistake.$a47e0ce19$, null, 2, $ab3b06796$written$ab3b06796$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aecc00c20$915871ea-4d7b-4e98-8dc9-51626046bc50$aecc00c20$::uuid, $ab274ebc5$**Increasing order:**

n<sup>0.5</sup> < n log n < n³ < 2<sup>n</sup> < n!

- n<sup>0.5</sup> = √n is sub-linear.
- n log n grows faster than n but slower than any n<sup>1+ε</sup>, so it is below n³.
- Every polynomial n<sup>k</sup> is o(2<sup>n</sup>).
- n! > 2<sup>n</sup> for n ≥ 4, and 2<sup>n</sup>/n! → 0.$ab274ebc5$, $a9686c124$Group functions into classes (polynomial, exponential, factorial) and justify the less obvious comparisons.$a9686c124$, null, 2, $afdc40167$written$afdc40167$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5ed871a5$37ff6318-da22-4c91-8c68-b5a5a31a6af7$a5ed871a5$::uuid, $a9612948c$| Complexity | Matches | Reason |
|---|---|---|
| (A) O(log n) | (r) Binary search | halves the search space each step |
| (B) O(n) | (q) Merging two arrays | each element is copied once |
| (C) O(1) | (p) Best-case linear search | key found at the first position |
| (D) O(n²) | (s) Worst-case insertion sort | reverse-sorted input, n(n-1)/2 shifts |

**Answer:** A-r, B-q, C-p, D-s.$a9612948c$, $a64cba038$Give the matching pairs with a short reason each.$a64cba038$, null, 2, $ade770a2f$written$ade770a2f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9d3cc549$aa0828b2-db70-4bac-9591-f6f65939f9be$a9d3cc549$::uuid, $a3793e6a3$**Asymptotic notations** describe the growth rate of a function f(n) (running time or space) for large n, ignoring constant factors and lower-order terms.

1. **O (big-O, upper bound):** f(n) = O(g(n)) if ∃ c > 0, n<sub>0</sub> such that 0 ≤ f(n) ≤ c·g(n) ∀ n ≥ n<sub>0</sub>. Used for the **worst case**.
2. **Ω (big-Omega, lower bound):** f(n) = Ω(g(n)) if ∃ c > 0, n<sub>0</sub> such that 0 ≤ c·g(n) ≤ f(n) ∀ n ≥ n<sub>0</sub>. Used for the **best case** / lower bounds.
3. **Θ (Theta, tight bound):** f(n) = Θ(g(n)) if ∃ c<sub>1</sub>, c<sub>2</sub> > 0, n<sub>0</sub> such that c<sub>1</sub>g(n) ≤ f(n) ≤ c<sub>2</sub>g(n) ∀ n ≥ n<sub>0</sub>. f(n) = Θ(g) iff f = O(g) and f = Ω(g).
4. **o (little-o):** f(n) < c·g(n) for **every** c > 0 beyond some n<sub>0</sub> (lim f/g = 0), a non-tight upper bound.
5. **ω (little-omega):** f(n) > c·g(n) for every c > 0 beyond some n<sub>0</sub> (lim f/g = ∞), a non-tight lower bound.

![O, Ω and Θ](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748288/focus_fox/pyq_answers/daa/aa0828b2-1.png)
*Graphical meaning of O, Ω and Θ*

**Significance in analysing algorithms:**
- Give a **machine-independent** measure of efficiency: constants depending on hardware or compiler are ignored.
- Allow **comparison** of algorithms for large inputs (e.g. merge sort Θ(n log n) beats insertion sort Θ(n²) for large n).
- Express **best, worst and average** cases compactly (insertion sort: Ω(n), O(n²)).
- Simplify analysis: only the dominant term matters (3n² + 5n + 7 = Θ(n²)).

> **Example:** f(n) = 2n + 3 ≤ 5n for n ≥ 1, so f(n) = O(n) with c = 5, n<sub>0</sub> = 1; also 2n ≤ f(n), so f(n) = Θ(n).$a3793e6a3$, $a2a58ba72$Write each definition with the constants c and n0, add the three sketches and finish with two or three uses in algorithm analysis.$a2a58ba72$, $ae64a543d$[{"point": "Definitions of O, Ω, Θ", "marks": 2.5}, {"point": "o and ω", "marks": 0.5}, {"point": "Graphs / example", "marks": 1}, {"point": "Significance", "marks": 1}]$ae64a543d$::jsonb, 5, $a52e80564$written$a52e80564$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a58bbbf01$c5fbeb6a-ebc8-499d-b266-aaa41973b245$a58bbbf01$::uuid, $a7e5b579f$```
INSERTION-SORT(A, n)                         cost   times
1  for j = 2 to n                            c1     n
2      key = A[j]                            c2     n - 1
3      i = j - 1                             c3     n - 1
4      while i > 0 and A[i] > key            c4     Σ t_j
5          A[i + 1] = A[i]                   c5     Σ (t_j - 1)
6          i = i - 1                         c6     Σ (t_j - 1)
7      A[i + 1] = key                        c7     n - 1
```

T(n) = c<sub>1</sub>n + (c<sub>2</sub> + c<sub>3</sub> + c<sub>7</sub>)(n - 1) + c<sub>4</sub>Σt<sub>j</sub> + (c<sub>5</sub> + c<sub>6</sub>)Σ(t<sub>j</sub> - 1), sums over j = 2..n.

- **Best case** (already sorted): t<sub>j</sub> = 1 → T(n) = an + b = **Θ(n)**.
- **Worst case** (reverse sorted): t<sub>j</sub> = j → Σj = n(n+1)/2 - 1, Σ(j - 1) = n(n-1)/2 → T(n) = an² + bn + c = **Θ(n²)**.

**Example:** A = 12, 6, 2, 5, 11, 4, 8, 1

![Insertion sort passes](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748317/focus_fox/pyq_answers/daa/c5fbeb6a-1.png)
*Insertion sort passes (shaded part is sorted)*

| j | key | Shifted right | Array after pass |
|---|---|---|---|
| 2 | 6 | 12 | 6 12 2 5 11 4 8 1 |
| 3 | 2 | 12, 6 | 2 6 12 5 11 4 8 1 |
| 4 | 5 | 12, 6 | 2 5 6 12 11 4 8 1 |
| 5 | 11 | 12 | 2 5 6 11 12 4 8 1 |
| 6 | 4 | 12, 11, 6, 5 | 2 4 5 6 11 12 8 1 |
| 7 | 8 | 12, 11 | 2 4 5 6 8 11 12 1 |
| 8 | 1 | all 7 | 1 2 4 5 6 8 11 12 |

Total shifts = 1 + 2 + 2 + 1 + 4 + 2 + 7 = 19 (= number of inversions). **Sorted:** 1, 2, 4, 5, 6, 8, 11, 12.$a7e5b579f$, $a1f13520a$Give the cost/times analysis for best and worst case, then trace each pass showing the key and the shifts.$a1f13520a$, $aa6bec3c2$[{"point": "Algorithm", "marks": 1}, {"point": "Best and worst case derivation", "marks": 2}, {"point": "Trace on the given data", "marks": 2}]$aa6bec3c2$::jsonb, 5, $a42006752$written$a42006752$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a574a06a8$c3b65875-5b93-4380-9c1a-9dc9cef51afb$a574a06a8$::uuid, $a5222d5a6$T(n) = T(√n) + 1, T(n) = c for n ≤ 2.

**Change of variable:** let n = 2<sup>m</sup> (m = log<sub>2</sub> n), so √n = 2<sup>m/2</sup>.

```
T(2^m) = T(2^(m/2)) + 1
let S(m) = T(2^m):
S(m) = S(m/2) + 1
```

S(m) = S(m/2) + 1 is the binary-search recurrence: master theorem with a = 1, b = 2, f = 1 = Θ(m<sup>0</sup>) = Θ(m<sup>log<sub>2</sub>1</sup>), case 2 → **S(m) = Θ(log m)**.

Back-substituting m = log n:

**T(n) = Θ(log log n).**

**Check by iteration:** n → n<sup>1/2</sup> → n<sup>1/4</sup> → ... → n<sup>1/2<sup>k</sup></sup> ≤ 2 when 2<sup>k</sup> ≥ log<sub>2</sub> n, i.e. k = log<sub>2</sub> log<sub>2</sub> n steps, each adding 1. For n = 2<sup>16</sup> = 65536: 65536 → 256 → 16 → 4 → 2, which is 4 = log<sub>2</sub>16 steps ✓.$a5222d5a6$, $a4535e45b$The substitution n = 2^m is the key step; then solve S(m) = S(m/2) + 1 and convert back.$a4535e45b$, $a07bfde9c$[{"point": "Change of variables", "marks": 2}, {"point": "Solving S(m) = Θ(log m)", "marks": 2}, {"point": "Final answer Θ(log log n)", "marks": 1}]$a07bfde9c$::jsonb, 5, $a508490bc$written$a508490bc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa605476b$1ab347ea-59ce-4687-bba0-c29a46f24ea7$aa605476b$::uuid, $a3b73a638$**Divide and conquer** solves a problem in three steps:
1. **Divide** the problem into smaller sub-problems of the same type.
2. **Conquer** the sub-problems recursively (solve directly if small enough).
3. **Combine** the sub-solutions into a solution of the original problem.

Recurrence form: T(n) = aT(n/b) + D(n) + C(n). Examples: merge sort, quick sort, binary search, Strassen's matrix multiplication.

**Binary search** (A[low..high] sorted in ascending order):

```
BINARY-SEARCH(A, low, high, key)
1  if low > high
2      return -1                          // not found
3  mid = floor((low + high) / 2)          // DIVIDE
4  if A[mid] == key
5      return mid
6  else if key < A[mid]
7      return BINARY-SEARCH(A, low, mid - 1, key)    // CONQUER left half
8  else
9      return BINARY-SEARCH(A, mid + 1, high, key)   // CONQUER right half
```

**How D&C applies:**
- **Divide:** compute mid, splitting the array into A[low..mid-1] and A[mid+1..high].
- **Conquer:** compare key with A[mid]; recursively search **only one** half (the other half cannot contain the key because the array is sorted).
- **Combine:** nothing to do; the answer of the sub-problem is the answer.

![Binary search as divide and conquer](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748191/focus_fox/pyq_answers/daa/1ab347ea-1.png)
*Binary search as divide and conquer*

**Example:** A = 3, 8, 15, 21, 30, 42, 57, key = 42: mid = 4 (21) → 42 > 21 → search A[5..7]; mid = 6 (42) → found at index 6.

**Complexity:** T(n) = T(n/2) + Θ(1) → master case 2 → **Θ(log n)** worst/average, Θ(1) best.$a3b73a638$, $a6ce49cb3$Define D&C with its three steps, then label each step in binary search; note that the combine step is trivial.$a6ce49cb3$, $ab011f551$[{"point": "Divide-and-conquer approach", "marks": 1.5}, {"point": "Binary search algorithm", "marks": 2}, {"point": "Mapping to D&C + complexity", "marks": 1.5}]$ab011f551$::jsonb, 5, $a05d59ac2$written$a05d59ac2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8dc3849$4d020862-4457-4ad0-b6d1-50e97af6a239$ad8dc3849$::uuid, $a3f2fca0d$X[1..m] is ascending; Y[1..n] is descending, so **reading Y from its last element to its first gives ascending order**. Merge X (left to right) with Y (right to left) as in the MERGE step of merge sort.

```
MERGE-ASC-DESC(X, m, Y, n, Z)
1  i = 1            // index into X (moves forward)
2  j = n            // index into Y (moves backward)
3  k = 1            // index into Z
4  while i <= m and j >= 1
5      if X[i] <= Y[j]
6          Z[k] = X[i];  i = i + 1
7      else
8          Z[k] = Y[j];  j = j - 1
9      k = k + 1
10 while i <= m                     // copy rest of X
11     Z[k] = X[i];  i = i + 1;  k = k + 1
12 while j >= 1                     // copy rest of Y (backwards)
13     Z[k] = Y[j];  j = j - 1;  k = k + 1
14 return Z
```

**Example:** X = 2, 5, 9, 14 (m = 4); Y = 20, 11, 6, 3 (n = 4).

| Step | X[i] | Y[j] | Output |
|---|---|---|---|
| 1 | 2 | 3 | 2 |
| 2 | 5 | 3 | 3 |
| 3 | 5 | 6 | 5 |
| 4 | 9 | 6 | 6 |
| 5 | 9 | 11 | 9 |
| 6 | 14 | 11 | 11 |
| 7 | 14 | 20 | 14 |
| 8 | (X done) | 20 | 20 |

Z = 2, 3, 5, 6, 9, 11, 14, 20.

**Complexity:** every element is copied exactly once and each comparison outputs one element: **Θ(m + n)** time, Θ(m + n) space for Z. No reversal of Y is needed.$a3f2fca0d$, $aea14be88$The key observation is to traverse Y from the end; then it is the standard merge with Θ(m+n) time.$aea14be88$, $a281a38c8$[{"point": "Key idea (traverse Y backwards)", "marks": 1}, {"point": "Correct algorithm with leftover copying", "marks": 2.5}, {"point": "Example / complexity", "marks": 1.5}]$a281a38c8$::jsonb, 5, $a10afddb5$written$a10afddb5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a7079fc$96506a1f-66f5-48a4-8f2a-a25cafa3d0cc$a0a7079fc$::uuid, $a783e4e65$Σ<sub>k=1</sub><sup>n</sup> log k = log(1·2·...·n) = **log(n!)**.

- Upper bound: each term ≤ log n → sum ≤ n log n.
- Lower bound: the last n/2 terms are each ≥ log(n/2) → sum ≥ (n/2) log(n/2) = Ω(n log n).

**Σ log k = Θ(n log n)** (Stirling: log n! = n log n - n log e + O(log n)).$a783e4e65$, $a099a3aba$Show both bounds, especially the lower bound using the upper half of the terms.$a099a3aba$, null, 2, $a8377b832$written$a8377b832$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8b426d3e$33c96a3c-dfd6-4dfd-aef4-d78474f83931$a8b426d3e$::uuid, $a2fe74321$**Answer: (B) 2<sup>4</sup> - 1 = 15.**

Each partitioning call fixes its pivot in its final position, and that pivot takes no part in later levels. In the best (balanced) case the number of partition calls is 1 at level 1, 2 at level 2, 4 at level 3 and 8 at level 4. So before level 5 at most

1 + 2 + 4 + 8 = 2<sup>4</sup> - 1 = **15**

pivots are already fixed and do not participate in the 5th level of partitioning.$a2fe74321$, $a66ba1343$Count the pivots fixed in the first four levels: a geometric sum 2^0 + ... + 2^3.$a66ba1343$, null, 2, $a62849a87$written$a62849a87$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a59ad2d68$b14befc1-c9a9-484d-a3bd-83fcf967d3c5$a59ad2d68$::uuid, $adb051755$**Answer: (C) n².**

Finding the insertion position of the j-th element by linear search takes O(j) comparisons, and shifting the larger elements also takes O(j) moves. In the worst case (reverse-sorted input) both are about j for every j:

Σ<sub>j=2</sub><sup>n</sup> O(j) = O(n²).

(Even with binary search for the position the shifts still cost Θ(n²) in the worst case.)$adb051755$, $a93dfa1de$Mention that the shifting cost alone keeps it quadratic.$a93dfa1de$, null, 2, $ad17d2b63$written$ad17d2b63$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a7ef695$6aad3357-64ca-41d7-b33b-d32b52514904$a0a7ef695$::uuid, $a7f3f44ef$**Answer: (a) t(n) is O(1).**

The array is sorted, so the two smallest elements are s[1] and s[2]. If any pair has sum < 1000, then the smallest possible sum s[1] + s[2] is < 1000, and conversely. So one addition and one comparison decide the question:

```
return (s[1] + s[2] < 1000)
```$a7f3f44ef$, $a17423b4e$Observe that only the two smallest elements need checking.$a17423b4e$, null, 2, $a3ba49021$written$a3ba49021$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af66141d4$79511621-7255-43f0-bd45-c3288af9c8ff$af66141d4$::uuid, $a98c42a3d$**Optimal substructure of LCS (CLRS Theorem 15.1):** for X = ⟨x<sub>1</sub>..x<sub>m</sub>⟩, Y = ⟨y<sub>1</sub>..y<sub>n</sub>⟩ and an LCS Z = ⟨z<sub>1</sub>..z<sub>k</sub>⟩:

1. If x<sub>m</sub> = y<sub>n</sub>, then z<sub>k</sub> = x<sub>m</sub> = y<sub>n</sub> and Z<sub>k-1</sub> is an LCS of X<sub>m-1</sub> and Y<sub>n-1</sub>.
2. If x<sub>m</sub> ≠ y<sub>n</sub>, then **z<sub>k</sub> ≠ x<sub>m</sub> implies** Z is an LCS of X<sub>m-1</sub> and Y.
3. If x<sub>m</sub> ≠ y<sub>n</sub>, then **z<sub>k</sub> ≠ y<sub>n</sub> implies** Z is an LCS of X and Y<sub>n-1</sub>.

**Answer: A is true** (it is statement 1; strictly it is Z<sub>k-1</sub>, Z without its last element, that is the LCS of X<sub>m-1</sub> and Y<sub>n-1</sub>).

- **B** pairs correctly but wrongly asserts z<sub>k</sub> ≠ x<sub>m</sub> always holds; it is only a condition.
- **C** and **D** pair the wrong sequence: if z<sub>k</sub> ≠ y<sub>n</sub> we drop y<sub>n</sub>, not x<sub>m</sub>, and vice versa.$a98c42a3d$, $af9e86a83$Quote the three parts of the LCS optimal-substructure theorem and check each option against them.$af9e86a83$, null, 2, $a12b200d0$written$a12b200d0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a903ba417$59a9c0bc-8c6c-45c5-b04a-2702a166480f$a903ba417$::uuid, $abb8574de$**Similarities:** both break a problem into smaller sub-problems, solve them, and build the final solution from the sub-solutions; both are usually described by recurrences.

| Divide and Conquer | Dynamic Programming |
|---|---|
| Sub-problems are **independent** (disjoint). | Sub-problems **overlap** (the same sub-problem recurs). |
| Recomputes a sub-problem each time it appears. | Solves each sub-problem **once** and stores it (table/memo). |
| Usually top-down recursion. | Usually bottom-up table (or memoised top-down). |
| Used for sorting, searching: merge sort, quick sort, binary search. | Used for optimisation: matrix-chain, LCS, 0/1 knapsack, Floyd-Warshall. |$abb8574de$, $a860bf861$The key distinction is independent vs overlapping sub-problems; give one example of each.$a860bf861$, null, 2, $aa36f9ffe$written$aa36f9ffe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab9250838$633d8408-0ad2-46d6-96a9-e04bd336857e$ab9250838$::uuid, $a444e16fc$| Complexity | Algorithm |
|---|---|
| O(log n) | (c) Binary search |
| O(n) | (a) Finding max and min in an array |
| O(n log n) | (b) Heap sort |
| O(n²) | (d) Insertion sort (worst/average case) |

**Answer:** O(log n)-c, O(n)-a, O(n log n)-b, O(n²)-d.$a444e16fc$, $adcb625cd$Give the matches with a short reason where possible.$adcb625cd$, null, 2, $ae930570e$written$ae930570e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f33cd06$f63a0a5f-e4e9-40fd-89bc-0080784f15a9$a1f33cd06$::uuid, $a06ae2bd7$**Answer: (v)** Space complexity for both directed and undirected graphs is **O(V + E)**.

An adjacency list keeps an array of |V| list heads plus one list node per edge in a directed graph (|E| nodes) or two per edge in an undirected graph (2|E| nodes). Both are Θ(V + E). O(V²) is the space of an adjacency **matrix**.$a06ae2bd7$, $a39e4338c$Remember: list = Θ(V + E), matrix = Θ(V²), for both directed and undirected graphs.$a39e4338c$, null, 2, $a6131ffb0$written$a6131ffb0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a31b75178$d03605a5-019f-44c4-aa80-f8f571bb0bc4$a31b75178$::uuid, $a7b0cdbb5$**Answer: C. Hamiltonian Cycle.**

| Problem | Class |
|---|---|
| 2-CNF satisfiability | in P (implication graph + SCCs, linear time) |
| Euler tour | in P (check degrees and connectivity, O(V + E)) |
| Hamiltonian cycle | **NP-complete** (reduction from vertex cover / 3-SAT) |
| Shortest path | in P (Dijkstra, Bellman-Ford) |$a7b0cdbb5$, $a2007cea1$Contrast Euler tour (every edge once, easy) with Hamiltonian cycle (every vertex once, NP-complete).$a2007cea1$, null, 2, $a4f2085db$written$a4f2085db$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a19e04369$6ccd08a0-3561-4bfd-9862-2dfe79dd5271$a19e04369$::uuid, $a9f093636$> **Note:** As printed, the sum runs to i = n, which puts T(n) on both sides (T(n) = T(n) + ... + 1 has no solution). The intended recurrence is taken as **T(n) = Σ<sub>i=1</sub><sup>n-1</sup> T(i) + 1** for n ≥ 2, with T(1) = 1.

**Subtract consecutive equations:**

```
T(n)     = T(1) + T(2) + ... + T(n-2) + T(n-1) + 1
T(n-1)   = T(1) + T(2) + ... + T(n-2)          + 1      (n >= 3)
---------------------------------------------------
T(n) - T(n-1) = T(n-1)
T(n) = 2 T(n-1)            for n >= 3
```

**Unroll:**

```
T(2) = T(1) + 1 = 2
T(n) = 2 T(n-1) = 2^2 T(n-2) = ... = 2^(n-2) T(2) = 2^(n-2) · 2 = 2^(n-1)
```

**Check:** T(1) = 1, T(2) = 2, T(3) = 1 + 2 + 1 = 4, T(4) = 1 + 2 + 4 + 1 = 8, T(5) = 16 ✓.

**Answer: T(n) = 2<sup>n-1</sup> = Θ(2<sup>n</sup>).**$a9f093636$, $a6bcb478c$Subtracting T(n-1) from T(n) to remove the sum is the trick; verify the closed form for small n.$a6bcb478c$, $a1f16b3c3$[{"point": "Correct interpretation / setting up", "marks": 1}, {"point": "Subtraction to get T(n) = 2T(n-1)", "marks": 2}, {"point": "Closed form and Θ(2^n)", "marks": 2}]$a1f16b3c3$::jsonb, 5, $a1fb5caff$written$a1fb5caff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a283938cd$28a20903-5036-4e7f-81f4-eb7d51c39230$a283938cd$::uuid, $af8a4561e$**Definitions** (all for decision problems):

- **P:** problems **solvable** in polynomial time O(n<sup>k</sup>) by a deterministic algorithm. *Example:* sorting, shortest path (Dijkstra), MST, LCS.
- **NP:** problems whose "yes" instances have a certificate that can be **verified** in polynomial time (equivalently, solvable in polynomial time by a non-deterministic algorithm). *Example:* SAT, subset sum, Hamiltonian cycle, and every problem in P.
- **NP-complete (NPC):** a problem L is NP-complete if
  1. L ∈ NP, and
  2. every problem in NP reduces to L in polynomial time (L is **NP-hard**).

  *Example:* Circuit-SAT, 3-SAT, vertex cover, clique, Hamiltonian cycle, TSP (decision), 0/1 knapsack (decision).

![Relationship of P, NP and NP-complete](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748202/focus_fox/pyq_answers/daa/28a20903-1.png)
*Relationship of P, NP and NP-complete (assuming P ≠ NP)*

**Differences:**

| | P | NP | NP-complete |
|---|---|---|---|
| Meaning | solved fast | verified fast | hardest problems in NP |
| Known algorithm | polynomial | polynomial verifier; best solvers often exponential | no polynomial algorithm known |
| Relation | P ⊆ NP | contains P and NPC | NPC ⊆ NP |
| Consequence | | | if any NPC problem is in P, then P = NP |
| Example | MST | subset sum | 3-SAT |

**Key facts:** P ⊆ NP; whether P = NP is open; NP-completeness is proved by showing L ∈ NP and reducing a known NPC problem to L (e.g. 3-SAT ≤<sub>p</sub> CLIQUE).$af8a4561e$, $a0eecfe9a$Use "solved vs verified in polynomial time", give the two conditions for NP-completeness, draw the Venn diagram and give an example of each.$a0eecfe9a$, $aec2a3513$[{"point": "Definition of P with example", "marks": 1}, {"point": "Definition of NP with example", "marks": 1}, {"point": "Definition of NP-complete with example", "marks": 1.5}, {"point": "Differences / diagram", "marks": 1.5}]$aec2a3513$::jsonb, 5, $a7aa30ab3$written$a7aa30ab3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61322dbb$dc8b474a-c1de-4d3f-93d1-ced7476b47fc$a61322dbb$::uuid, $a2470cd5b$All jobs have equal profit, so maximum profit = **maximum number of mutually compatible jobs**. This is the **activity-selection problem**, solved optimally by the greedy rule "pick the job that finishes earliest".

```
SCHEDULE(s, f, n)
1  sort jobs by finish time f
2  S = {job 1};  last = f[1]
3  for i = 2 to n
4      if s[i] >= last
5          S = S ∪ {job i};  last = f[i]
6  return S
```

**Jobs sorted by finish time and trace:**

| Job | s | f | s ≥ last finish? | Chosen | last |
|---|---|---|---|---|---|
| J1 | 1 | 3 | first | ✓ | 3 |
| J3 | 3 | 4 | 3 ≥ 3 | ✓ | 4 |
| J2 | 2 | 5 | 2 < 4 | ✗ | 4 |
| J4 | 4 | 7 | 4 ≥ 4 | ✓ | 7 |
| J6 | 8 | 9 | 8 ≥ 7 | ✓ | 9 |
| J5 | 7 | 10 | 7 < 9 | ✗ | 9 |
| J7 | 9 | 11 | 9 ≥ 9 | ✓ | 11 |
| J9 | 11 | 12 | 11 ≥ 11 | ✓ | 12 |
| J8 | 9 | 13 | 9 < 12 | ✗ | 12 |
| J10 | 12 | 14 | 12 ≥ 12 | ✓ | 14 |

**Schedule:** J1 [1,3) → J3 [3,4) → J4 [4,7) → J6 [8,9) → J7 [9,11) → J9 [11,12) → J10 [12,14): **7 jobs**, the maximum possible, giving maximum profit = 7 × (profit per job).

**Complexity:** O(n log n) to sort + O(n) scan = **O(n log n)**.

**Why greedy is optimal:** if an optimal schedule does not start with the earliest-finishing job, we can swap its first job for that one without creating a conflict, so some optimal schedule contains the greedy choice; the rest is the same problem on the remaining jobs (optimal substructure).$a2470cd5b$, $ac778bcb3$Recognise that equal profits turn this into activity selection; sort by finish time, show the compatibility checks and give the final count.$ac778bcb3$, $a729d0ca1$[{"point": "Reduction to activity selection", "marks": 1}, {"point": "Greedy algorithm", "marks": 1.5}, {"point": "Correct trace and schedule of 7 jobs", "marks": 2}, {"point": "Complexity", "marks": 0.5}]$a729d0ca1$::jsonb, 5, $a1b96752f$written$a1b96752f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1a9e927b$04b472e0-b440-41e8-aa50-fd5ea4601089$a1a9e927b$::uuid, $a946d753d$```
MAX-HEAPIFY(A, i)
1  l = 2i;  r = 2i + 1
2  if l <= A.heap-size and A[l] > A[i]   largest = l
3  else largest = i
4  if r <= A.heap-size and A[r] > A[largest]   largest = r
5  if largest != i
6      exchange A[i] with A[largest]
7      MAX-HEAPIFY(A, largest)
```

A = 27, 17, 3, 16, 13, 10, 1, 5, 7, 12, 4, 8, 9, 0 (n = 14). Internal nodes are 1..⌊14/2⌋ = 7.

**(i) Check each internal node** (A[i] ≥ A[2i] and A[i] ≥ A[2i+1]):

| i | A[i] | A[2i] | A[2i+1] | Max-heap property? |
|---|---|---|---|---|
| 1 | 27 | 17 | 3 | ✓ |
| 2 | 17 | 16 | 13 | ✓ |
| 3 | 3 | 10 | 1 | **✗ (3 < 10)** |
| 4 | 16 | 5 | 7 | ✓ |
| 5 | 13 | 12 | 4 | ✓ |
| 6 | 10 | 8 | 9 | ✓ |
| 7 | 1 | 0 | - | ✓ |

The property fails only at **node 3**.

**(ii) Fix with MAX-HEAPIFY(A, 3)** (its subtrees rooted at 6 and 7 are already max-heaps):

1. i = 3: children 10 (node 6), 1 (node 7) → largest = 6, swap → A[3] = 10, A[6] = 3.
2. i = 6: children 8 (node 12), 9 (node 13) → largest = 13, swap → A[6] = 9, A[13] = 3.
3. i = 13: leaf, stop.

![Heap before and after fixing node 3](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748181/focus_fox/pyq_answers/daa/04b472e0-1.png)
*Heap before and after fixing node 3 (shaded nodes changed)*

**Max-heap:** A = 27, 17, 10, 16, 13, 9, 1, 5, 7, 12, 4, 8, 3, 0. Cost O(log n).$a946d753d$, $a4446f532$Check every internal node in a table to show which one violates, then trace MAX-HEAPIFY from that node to the leaf.$a4446f532$, $a5f046778$[{"point": "MAX-HEAPIFY algorithm", "marks": 1.5}, {"point": "Checking each internal node", "marks": 1.5}, {"point": "Fixing node 3 with trace and final array", "marks": 2}]$a5f046778$::jsonb, 5, $ab25f82f0$written$ab25f82f0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a03c375e6$debf01c0-781b-43d1-bdba-22918ea99c2e$a03c375e6$::uuid, $aff87adda$**(i) Straightforward approach**

```
STRAIGHT-MAXMIN(A, n)
1  max = min = A[1]
2  for i = 2 to n
3      if A[i] > max  max = A[i]
4      if A[i] < min  min = A[i]
5  return (max, min)
```

Each of the n - 1 iterations makes 2 comparisons: **C(n) = 2(n - 1)** in best, average and worst case. (Using `else if` for the min test gives n - 1 in the best case, still 2(n - 1) in the worst case.)

**(ii) Divide-and-conquer approach**

```
DC-MAXMIN(A, i, j)
1  if i == j  return (A[i], A[i])                     // one element: 0 comparisons
2  if j == i + 1                                      // two elements: 1 comparison
3      if A[i] < A[j]  return (A[j], A[i])
4      else            return (A[i], A[j])
5  mid = floor((i + j) / 2)
6  (max1, min1) = DC-MAXMIN(A, i, mid)
7  (max2, min2) = DC-MAXMIN(A, mid + 1, j)
8  return (max(max1, max2), min(min1, min2))          // 2 comparisons
```

![Recursion tree of DC-MAXMIN for n = 8](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748344/focus_fox/pyq_answers/daa/debf01c0-1.png)
*Recursion tree of DC-MAXMIN for n = 8*

**Number of comparisons:** C(n) = 2C(n/2) + 2 for n > 2, C(2) = 1, C(1) = 0. For n = 2<sup>k</sup>:

```
C(n) = 2C(n/2) + 2 = 4C(n/4) + 4 + 2 = ...
     = 2^(k-1) C(2) + (2^(k-1) + ... + 4 + 2)
     = n/2 + (n - 2)
     = 3n/2 - 2
e.g. n = 8: straightforward 14 comparisons, D&C 10 comparisons
```

**Comparison:**

| | Straightforward | Divide and conquer |
|---|---|---|
| Comparisons | 2n - 2 | 3n/2 - 2 (optimal) |
| Order | Θ(n) | Θ(n) |
| Extra space | O(1) | O(log n) recursion stack |
| Overhead | none | function-call overhead |

Both are Θ(n), but D&C saves about 25 % of the element comparisons; in practice the recursion overhead may cancel the saving (an iterative "compare in pairs" method also achieves 3n/2 - 2).$aff87adda$, $a4c61932e$Write both algorithms, derive 2(n-1) and 3n/2 - 2 comparisons (solve the recurrence), and compare them in a table.$a4c61932e$, $afc170453$[{"point": "Straightforward algorithm and 2(n-1)", "marks": 1.5}, {"point": "D&C algorithm", "marks": 1.5}, {"point": "Recurrence solution 3n/2 - 2", "marks": 1.5}, {"point": "Comparison", "marks": 0.5}]$afc170453$::jsonb, 5, $a252a973d$written$a252a973d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6626b608$1a16a979-4218-40cc-97e4-532106a00cb7$a6626b608$::uuid, $a3d7d4374$**LCS problem:** a **subsequence** of X is obtained by deleting zero or more symbols without changing the order of the rest. Given X = ⟨x<sub>1</sub>..x<sub>m</sub>⟩ and Y = ⟨y<sub>1</sub>..y<sub>n</sub>⟩, find a **longest sequence Z that is a subsequence of both**. Brute force checks all 2<sup>m</sup> subsequences of X; dynamic programming solves it in Θ(mn) using

```
c[i, j] = 0                              if i = 0 or j = 0
        = c[i-1, j-1] + 1                if x_i = y_j          (↖)
        = max(c[i-1, j], c[i, j-1])      if x_i != y_j         (↑ or ←)
```

**Given:** X = a b b a b a b a (m = 8, rows), Y = b a b a a b a a b (n = 9, columns).

| | | b | a | b | a | a | b | a | a | b |
|---|---|---|---|---|---|---|---|---|---|---|
| | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| a | 0 | ↑0 | ↖1 | ←1 | ↖1 | ↖1 | ←1 | ↖1 | ↖1 | ←1 |
| b | 0 | ↖1 | ↑1 | ↖2 | ←2 | ←2 | ↖2 | ←2 | ←2 | ↖2 |
| b | 0 | ↖1 | ↑1 | ↖2 | ↑2 | ↑2 | ↖3 | ←3 | ←3 | ↖3 |
| a | 0 | ↑1 | ↖2 | ↑2 | ↖3 | ↖3 | ↑3 | ↖4 | ↖4 | ←4 |
| b | 0 | ↖1 | ↑2 | ↖3 | ↑3 | ↑3 | ↖4 | ↑4 | ↑4 | ↖5 |
| a | 0 | ↑1 | ↖2 | ↑3 | ↖4 | ↖4 | ↑4 | ↖5 | ↖5 | ↑5 |
| b | 0 | ↖1 | ↑2 | ↖3 | ↑4 | ↑4 | ↖5 | ↑5 | ↑5 | ↖6 |
| a | 0 | ↑1 | ↖2 | ↑3 | ↖4 | ↖5 | ↑5 | ↖6 | ↖6 | ↑6 |

**Traceback** from c[8, 9] = 6: move ↑/← without output, and output the character at each ↖. Reading the ↖ characters in reverse order gives

**LCS = a b b a a b**, length **6**.

> **Check:** X = a b b a b a b a contains a, b, b, a, a, b at positions 1, 2, 3, 4, 6, 7; Y = b a b a a b a a b contains them at positions 2, 3, 6, 7, 8, 9 ✓.

(Other LCSs of length 6 exist, e.g. b a b a b a; any one is acceptable.)$a3d7d4374$, $a646df70f$Define subsequence and LCS, write the recurrence, fill the full table with arrows and trace back one LCS; state its length.$a646df70f$, $a91a7b0c2$[{"point": "Problem statement and recurrence", "marks": 1.5}, {"point": "Correct DP table", "marks": 2}, {"point": "Traceback and LCS of length 6", "marks": 1.5}]$a91a7b0c2$::jsonb, 5, $a2adad201$written$a2adad201$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af444ca35$8fcfe7a7-3f82-485b-bdf8-cc906adf6fd3$af444ca35$::uuid, $a5f42e63a$**Directed edges (from the figure):** s→t, s→z, t→u, u→v, u→x, v→w, w→u, x→w, y→t, y→u, y→x, z→t, z→y.

**Adjacency lists** (alphabetical): s: t, z | t: u | u: v, x | v: w | w: u | x: w | y: t, u, x | z: t, y.

**DFS from s** (colour WHITE → GRAY on discovery, BLACK on finish; d/f = discovery/finish time):

| Time | Event | Edge type |
|---|---|---|
| 1 | discover s | |
| 2 | discover t (from s) | s→t tree |
| 3 | discover u (from t) | t→u tree |
| 4 | discover v (from u) | u→v tree |
| 5 | discover w (from v) | v→w tree |
| - | w→u: u is GRAY | w→u **back** |
| 6 | finish w | |
| 7 | finish v | |
| 8 | discover x (from u) | u→x tree |
| - | x→w: w BLACK, d[x] > d[w] | x→w cross |
| 9 | finish x | |
| 10 | finish u | |
| 11 | finish t | |
| 12 | discover z (from s) | s→z tree |
| - | z→t: t BLACK | z→t cross |
| 13 | discover y (from z) | z→y tree |
| - | y→t, y→u, y→x: all BLACK | cross |
| 14 | finish y | |
| 15 | finish z | |
| 16 | finish s | |

![DFS tree from s with d/f times](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748272/focus_fox/pyq_answers/daa/8fcfe7a7-1.png)
*DFS tree from s with discovery/finish times*

**DFS sequence (discovery order):** **s, t, u, v, w, x, z, y**.

**DFS tree** (a single tree, since every vertex is reachable from s): s → t → u → v → w; u → x; s → z → y.

- Back edge: w→u (so the graph has the cycle u → v → w → u).
- Cross edges: x→w, z→t, y→t, y→u, y→x. No forward edges.

> **Note:** Neighbours are explored in alphabetical order; a different order gives a different but equally valid DFS tree.$a5f42e63a$, $a99ef7629$Fix an adjacency order, record d/f times, list the discovery sequence and draw the tree; classifying the non-tree edges earns extra credit.$a99ef7629$, $aab6c5227$[{"point": "Adjacency list / order", "marks": 1}, {"point": "DFS trace with times", "marks": 2}, {"point": "DFS tree and sequence", "marks": 2}]$aab6c5227$::jsonb, 5, $a9a9f5748$written$a9a9f5748$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5199312e$e516262f-c778-4c13-9a1f-e5b64ef1d43f$a5199312e$::uuid, $a174d15ba$All edge weights are non-negative, so **Dijkstra's algorithm** is suitable.

**Edges (from the figure):** a→b 10, a→d 3, b→c 1, b→d 2, d→b 5, d→c 6, d→e 2, c→e 4, e→c 5, e→b 2.

```
DIJKSTRA(G, w, s)
1  for each v: d[v] = ∞, π[v] = NIL;   d[s] = 0
2  S = ∅;  Q = all vertices (min-priority queue on d)
3  while Q ≠ ∅
4      u = EXTRACT-MIN(Q);  S = S ∪ {u}
5      for each edge (u, v)
6          if d[v] > d[u] + w(u, v)            // RELAX
7              d[v] = d[u] + w(u, v);  π[v] = u
```

**Trace** (d values after relaxing the edges of the extracted vertex):

| Extracted u | a | b | c | d | e |
|---|---|---|---|---|---|
| (init) | 0 | ∞ | ∞ | ∞ | ∞ |
| a | **0** | 10 | ∞ | 3 | ∞ |
| d | | 8 (3+5) | 9 (3+6) | **3** | 5 (3+2) |
| e | | 7 (5+2) | 9 | | **5** |
| b | | **7** | 8 (7+1) | | |
| c | | | **8** | | |

π: d ← a, e ← d, b ← e, c ← b.

![Shortest-path tree from a](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748357/focus_fox/pyq_answers/daa/e516262f-1.png)
*Shortest-path tree from a*

**Results:**
- **a to c:** a → d → e → b → c, cost 3 + 2 + 2 + 1 = **8**.
- **a to e:** a → d → e, cost 3 + 2 = **5**.

**Time:** O((V + E) log V) with a binary heap.$a174d15ba$, $ac5ed3b4f$Justify the choice of Dijkstra (non-negative weights), show the d-table after each extraction and recover the paths from π.$ac5ed3b4f$, $aecf69ae4$[{"point": "Choice of algorithm and procedure", "marks": 1}, {"point": "Step-by-step relaxation table", "marks": 2.5}, {"point": "Paths and costs a→c = 8, a→e = 5", "marks": 1.5}]$aecf69ae4$::jsonb, 5, $af860c986$written$af860c986$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa23ac6b6$11d59cb4-57bc-455a-84a3-f92a33a3fcc4$aa23ac6b6$::uuid, $a54aa005c$**Randomized quick sort** chooses the pivot uniformly at random, so no particular input (e.g. sorted data) is consistently bad.

```
RANDOMIZED-QUICKSORT(A, p, r)
1  if p < r
2      q = RANDOMIZED-PARTITION(A, p, r)
3      RANDOMIZED-QUICKSORT(A, p, q - 1)
4      RANDOMIZED-QUICKSORT(A, q + 1, r)

RANDOMIZED-PARTITION(A, p, r)
1  i = RANDOM(p, r)
2  exchange A[r] with A[i]          // random element becomes pivot
3  return PARTITION(A, p, r)

PARTITION(A, p, r)
1  x = A[r];  i = p - 1
2  for j = p to r - 1
3      if A[j] <= x
4          i = i + 1;  exchange A[i] with A[j]
5  exchange A[i + 1] with A[r]
6  return i + 1
```

**Average (expected) time.** The pivot is equally likely to be the k-th smallest for k = 1..n (probability 1/n), and partitioning costs n - 1 comparisons:

```
T(n) = (n - 1) + (1/n) Σ_{k=1}^{n} [T(k-1) + T(n-k)]
     = (n - 1) + (2/n) Σ_{k=0}^{n-1} T(k)

n T(n)         = n(n-1)     + 2 Σ_{k=0}^{n-1} T(k)
(n-1) T(n-1)   = (n-1)(n-2) + 2 Σ_{k=0}^{n-2} T(k)
subtract:   n T(n) - (n-1) T(n-1) = 2(n-1) + 2 T(n-1)
            n T(n) = (n+1) T(n-1) + 2(n-1)
divide by n(n+1):
    T(n)/(n+1) = T(n-1)/n + 2(n-1)/(n(n+1))  <=  T(n-1)/n + 2/(n+1)
telescoping:
    T(n)/(n+1) <= 2 Σ_{k=3}^{n+1} 1/k  <=  2 ln n
    T(n) <= 2(n+1) ln n ≈ 1.39 n log2 n
```

**Expected running time = Θ(n log n)** for *every* input. The worst case Θ(n²) still exists (if every random pivot is the minimum or maximum) but has negligible probability.

(Alternative CLRS argument: elements z<sub>i</sub> and z<sub>j</sub> are compared iff one of them is the first pivot chosen from z<sub>i</sub>..z<sub>j</sub>, probability 2/(j - i + 1); summing gives E[X] = Σ 2/(j - i + 1) = O(n log n).)$a54aa005c$, $a5e5e520f$Show the random pivot swap in RANDOMIZED-PARTITION, set up the expected recurrence with probability 1/n for each split and solve it to about 1.39 n log n.$a5e5e520f$, $ad85dc277$[{"point": "Randomized quick sort and partition", "marks": 2}, {"point": "Expected recurrence set-up", "marks": 1.5}, {"point": "Solution Θ(n log n)", "marks": 1.5}]$ad85dc277$::jsonb, 5, $ae1860f42$written$ae1860f42$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afdfb0431$8384117b-29a2-4e79-8909-4b96797123f1$afdfb0431$::uuid, $a1355caa6$**Idea:** compare the key with the element at one-third of the range, so one part has n/3 elements and the other 2n/3.

```
BINARY-SEARCH-1-2(A, low, high, key)
1  if low > high  return -1
2  mid = low + floor((high - low) / 3)        // one-third point
3  if A[mid] == key  return mid
4  else if key < A[mid]
5      return BINARY-SEARCH-1-2(A, low, mid - 1, key)      // about n/3 elements
6  else
7      return BINARY-SEARCH-1-2(A, mid + 1, high, key)     // about 2n/3 elements
```

**Analysis (worst case):** the key always lies in the larger part:

```
T(n) = T(2n/3) + c
T(n) = c log_{3/2} n = c · log2 n / log2(3/2) ≈ 1.71 c log2 n  =  Θ(log n)
Best case: the smaller part each time -> log_3 n ≈ 0.63 log2 n steps.
```

**Comparison with standard binary search:**

| | Standard (1:1 split) | 1:2 split |
|---|---|---|
| Recurrence (worst) | T(n) = T(n/2) + c | T(n) = T(2n/3) + c |
| Worst-case probes | log<sub>2</sub> n | log<sub>3/2</sub> n ≈ 1.71 log<sub>2</sub> n |
| Average probes | ≈ log<sub>2</sub> n | ≈ 1.09 log<sub>2</sub> n (one probe yields less information) |
| Order | Θ(log n) | Θ(log n) |

> **Example:** n = 1024: standard binary search needs at most about 10 probes; the 1:2 version up to about 17.

Both are Θ(log n), but the 1:2 split does **more comparisons**; the halving split is optimal because it guarantees the largest reduction of the worst-case search space at every step.$a1355caa6$, $af5222162$Write the recurrence T(n) = T(2n/3) + 1 and convert log_{3/2} n to about 1.71 log2 n to show it is slower by a constant factor but still Θ(log n).$af5222162$, $a2bf23b41$[{"point": "Algorithm with one-third split", "marks": 2}, {"point": "Recurrence and Θ(log n)", "marks": 1.5}, {"point": "Comparison with standard binary search", "marks": 1.5}]$a2bf23b41$::jsonb, 5, $a6e6d799e$written$a6e6d799e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ba7896c$8955ed62-9a6b-4d30-a892-0f6077e45b4e$a6ba7896c$::uuid, $ae23539f9$**Idea:** fix the first element A[i]; then find two elements in A[i+1..n] with sum -A[i]. Because the array is sorted, the pair can be found with **two pointers** in linear time.

```
THREE-SUM-ZERO(A, n)          // A sorted ascending, distinct
1  for i = 1 to n - 2
2      if A[i] > 0  break              // all later sums are positive
3      l = i + 1;  r = n
4      while l < r
5          s = A[i] + A[l] + A[r]
6          if s == 0
7              output (A[i], A[l], A[r])
8              l = l + 1;  r = r - 1
9          else if s < 0   l = l + 1   // need a larger sum
10         else            r = r - 1   // need a smaller sum
```

**Why it works:** for fixed i, if s < 0 then A[l] cannot pair with any element ≤ A[r], so l can be discarded; if s > 0, A[r] cannot pair with any element ≥ A[l], so r can be discarded. No valid pair is skipped.

**Example:** A = -7, -3, -1, 0, 2, 4, 5

```
i=-7: l=-3, r=5: -5 <0 -> l++ ; (-1,5): -3 -> l++ ; (0,5): -2 -> l++ ;
      (2,5): 0  -> output (-7, 2, 5)
i=-3: (-1,5): 1 >0 -> r-- ; (-1,4): 0 -> output (-3, -1, 4); (0,2): -1 -> l++ ; stop
i=-1: (0,5): 4 -> r-- ; (0,4): 3 -> r-- ; (0,2): 1 -> r-- ; stop
i=0 : (2,5): 7 ... no triple
Triples: (-7, 2, 5), (-3, -1, 4)
```

**Time complexity:** the outer loop runs O(n) times; the inner two-pointer scan moves l or r each step, so at most n - i steps → Σ O(n) = **O(n²)**, with O(1) extra space. (Checking all triples would be O(n³); fixing two elements and binary-searching the third would be O(n² log n).)$ae23539f9$, $a61f18078$Use the sorted order: fix one element and scan with two pointers; explain why moving l or r is safe and derive O(n²).$a61f18078$, $adcc8e1ba$[{"point": "Algorithm (fix one + two pointers)", "marks": 2.5}, {"point": "Correctness reasoning / example", "marks": 1.5}, {"point": "Time complexity O(n²)", "marks": 1}]$adcc8e1ba$::jsonb, 5, $a3cb811a8$written$a3cb811a8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a70618d1c$78b029bc-ef61-40df-a9f9-e9402d7ea710$a70618d1c$::uuid, $aaaac3e26$The efficient strategy is **Huffman coding**: a variable-length **prefix code** that gives shorter codewords to more frequent characters; it is optimal (minimum total bits) among prefix codes.

```
HUFFMAN(C)
1  Q = min-priority queue of characters keyed by frequency
2  for i = 1 to |C| - 1
3      z = new node
4      z.left  = x = EXTRACT-MIN(Q)
5      z.right = y = EXTRACT-MIN(Q)
6      z.freq = x.freq + y.freq
7      INSERT(Q, z)
8  return EXTRACT-MIN(Q)          // root
```

**Merging steps** (frequencies a:15, b:25, c:5, d:35, e:20):

| Step | Two smallest | New node | Queue after |
|---|---|---|---|
| 1 | c:5, a:15 | 20 | e:20, (ca):20, b:25, d:35 |
| 2 | e:20, (ca):20 | 40 | b:25, d:35, 40 |
| 3 | b:25, d:35 | 60 | 40, 60 |
| 4 | 40, 60 | 100 | root |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748247/focus_fox/pyq_answers/daa/78b029bc-1.png)
*Huffman tree (0 = left, 1 = right)*

**Codes and bits:**

| Char | Freq | Code | Bits |
|---|---|---|---|
| a | 15 | 011 | 15 × 3 = 45 |
| b | 25 | 10 | 25 × 2 = 50 |
| c | 5 | 010 | 5 × 3 = 15 |
| d | 35 | 11 | 35 × 2 = 70 |
| e | 20 | 00 | 20 × 2 = 40 |
| | | **Total** | **220 bits** |

**Total cost of transfer = 220 bits × 4 units = 880 units.**

> **Comparison:** a fixed-length code needs ⌈log<sub>2</sub>5⌉ = 3 bits/char → 300 bits → 1200 units. Huffman saves 80 bits (about 27 %).

> **Note:** Ties (e:20 and the new node 20) may be broken either way; the codewords can change but the total of 220 bits stays the same.$aaaac3e26$, $a4a405fe5$Show the queue after every merge, draw the tree with 0/1 labels, tabulate code lengths and multiply total bits (220) by 4.$a4a405fe5$, $a4d3c2acd$[{"point": "Huffman strategy / algorithm", "marks": 1}, {"point": "Tree construction steps", "marks": 1.5}, {"point": "Codes and total bits 220", "marks": 1.5}, {"point": "Total cost 880 units", "marks": 1}]$a4d3c2acd$::jsonb, 5, $ad7d5ed13$written$ad7d5ed13$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aba1356f6$58f03925-bf65-4ed6-bfc7-9b4a25aeed1e$aba1356f6$::uuid, $a4b3305a4$**Ω-notation (asymptotic lower bound):** for a function g(n),

Ω(g(n)) = { f(n) : there exist positive constants c and n<sub>0</sub> such that 0 ≤ c·g(n) ≤ f(n) for all n ≥ n<sub>0</sub> }.

So f(n) = Ω(g(n)) means f grows **at least as fast** as g, up to a constant factor, for large n. It is used for best-case running times and lower bounds of problems.

> **Example:** f(n) = 3n² + 2n ≥ 3n² for n ≥ 1, so f(n) = Ω(n²) with c = 3, n<sub>0</sub> = 1. Comparison sorting is Ω(n log n).$a4b3305a4$, $a671c5ca1$Give the formal definition with c and n0, and one example finding them.$a671c5ca1$, null, 2, $ab763e4dd$written$ab763e4dd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09ad1cd6$95d43ac6-683b-4cf9-829d-f5a8b190da3e$a09ad1cd6$::uuid, $a701780a2$i takes the values 1, 2, 4, ..., 1024 = 2<sup>0</sup>..2<sup>10</sup>, so the loop body runs **11 times** (and s = 2<sup>11</sup> - 1 = 2047).

The number of iterations is fixed and does not depend on any input size, so the time complexity is **O(1)** (constant).

> **Note:** If the bound 1024 were a variable n, the loop would run ⌊log<sub>2</sub> n⌋ + 1 times, i.e. Θ(log n).$a701780a2$, $a2920a42d$Notice that the bound is a constant; mention the Θ(log n) version for a variable bound.$a2920a42d$, null, 2, $af514c99a$written$af514c99a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0ae30f64$dd97edfc-3858-448f-88d0-971a8b54dc3e$a0ae30f64$::uuid, $af8496914$The loops execute k = k + 1/n about n + n/2 + n/4 + ... ≈ 2n times (Θ(n) time). But `1/n` is **integer division** in C:

- for n > 1, 1/n = 0, so k stays 0;
- for n = 1, 1/1 = 1 and the loop body runs once, so k = 1.

**Returned value: 0** (for every n > 1).

> **Note:** If real division were intended (k a float), k = (2n - 1)/n ≈ 2 for n a power of 2.$af8496914$, $a19a375a9$Spot integer division 1/n = 0; the trap is to compute the loop count instead of the value.$a19a375a9$, null, 2, $a8ab28a1f$written$a8ab28a1f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab0c20fea$31ad4db2-22f9-4cad-bad3-73d0a7505482$ab0c20fea$::uuid, $ae5dd091c$**Answer: (D) It does not depend on the data set.**

Merge sort always splits the array into two halves and merges them, whatever the order of the data. Its recurrence T(n) = 2T(n/2) + Θ(n) is the same for every input, so the best, average and worst cases are all **Θ(n log n)**. (Only the exact number of comparisons in MERGE varies slightly, between n/2 and n - 1 per merge.)$ae5dd091c$, $ad408342d$State that merge sort is Θ(n log n) in all cases because the split is independent of the data.$ad408342d$, null, 2, $abfc97702$written$abfc97702$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2ed8e5b6$dfa2f549-b629-4558-bc54-fd64aae0ddcc$a2ed8e5b6$::uuid, $adbf2f516$Heap: 1, 3, 2, 4, 5, 6, 8, 9, 8, 7 (min-heap).

**Insert 2:** place at position 11 (child of 5) → 2 < 5 swap → position 5, parent 3 → 2 < 3 swap → position 2, parent 1 → stop.
Heap: 1, 2, 2, 4, 3, 6, 8, 9, 8, 7, 5.

**Insert 0:** place at position 12 (child of 6) → swap with 6 → position 6, parent 2 → swap → position 3, parent 1 → swap → root.
Heap: **0, 2, 1, 4, 3, 2, 8, 9, 8, 7, 5, 6**.

![Min-heap after inserting 2 and then 0](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748347/focus_fox/pyq_answers/daa/dfa2f549-1.png)
*Min-heap after inserting 2 and then 0 (shaded: nodes on the sift-up path)*$adbf2f516$, $a6f6bbe28$Insert at the next free leaf and sift up comparing with the parent; draw the final tree.$a6f6bbe28$, null, 2, $acaf423b1$written$acaf423b1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa537f338$0d0e18c5-fa28-44d6-85b3-f8e6bf3ba514$aa537f338$::uuid, $a531f6fbb$The given array A = 1, 2, 3, ..., 100 is **already sorted**. The best choice is an **adaptive** algorithm that runs in linear time on sorted input: **insertion sort** (or bubble sort with an early-exit flag).

```
INSERTION-SORT(A, n)
1  for j = 2 to n
2      key = A[j]
3      i = j - 1
4      while i > 0 and A[i] > key      // fails immediately for sorted input
5          A[i + 1] = A[i]
6          i = i - 1
7      A[i + 1] = key
```

**Execution on A = 1..100:** for every j, the test A[j-1] > A[j] is false at the first check, so the inner loop never executes:

```
comparisons = n - 1 = 99,   shifts = 0
T(n) = c1 n + (c2 + c3 + c4 + c7)(n - 1) = an + b
```

**Execution time: Θ(n)** (best case of insertion sort), i.e. 99 comparisons for n = 100.

**Why not others?**

| Algorithm | Time on sorted input |
|---|---|
| Insertion sort | **Θ(n)** |
| Bubble sort with swap flag | Θ(n) (one pass, no swaps) |
| Merge sort, heap sort | Θ(n log n) |
| Quick sort (last pivot) | Θ(n²) (worst case) |

Any sorting algorithm must at least read all n elements, so Ω(n) is a lower bound; insertion sort meets it.$a531f6fbb$, $a4716195d$Recognise the input is already sorted and choose an adaptive algorithm; count the n - 1 = 99 comparisons and conclude Θ(n).$a4716195d$, $a175d3a36$[{"point": "Choice of algorithm with reason", "marks": 1.5}, {"point": "Algorithm", "marks": 1.5}, {"point": "Execution count and Θ(n)", "marks": 2}]$a175d3a36$::jsonb, 5, $aa2078f09$written$aa2078f09$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2aa89435$0347c4ad-45ee-4b21-a257-4aeca4429bb5$a2aa89435$::uuid, $a43547272$T(n) = 2T(√n) + 1, T(1) = 1 (constant for small n).

**Change of variable:** n = 2<sup>m</sup> (m = log<sub>2</sub> n), S(m) = T(2<sup>m</sup>):

```
T(2^m) = 2 T(2^(m/2)) + 1
S(m)   = 2 S(m/2) + 1
```

**Master theorem for S:** a = 2, b = 2, f(m) = 1. m<sup>log<sub>2</sub>2</sup> = m; f(m) = 1 = O(m<sup>1-ε</sup>) → **Case 1** → S(m) = Θ(m).

**Back-substitute:** T(n) = S(log n) = **Θ(log n)**.

**Check by recursion tree:** level i has 2<sup>i</sup> nodes, each costing 1, and the argument is n<sup>1/2<sup>i</sup></sup>; it reaches the constant 2 after log log n levels. Total = 1 + 2 + 4 + ... + 2<sup>log log n</sup> ≈ 2 · 2<sup>log log n</sup> = 2 log n = Θ(log n).

(Numerically with T(n) = 1 for n ≤ 2: n = 2<sup>16</sup> → 31, n = 2<sup>64</sup> → 127, i.e. 2 log<sub>2</sub> n - 1 ✓.)$a43547272$, $a41e16ba9$Substitute n = 2^m to obtain S(m) = 2S(m/2) + 1, solve it as Θ(m) and convert back to Θ(log n).$a41e16ba9$, $af1c08412$[{"point": "Change of variables", "marks": 2}, {"point": "Solving S(m) = Θ(m)", "marks": 2}, {"point": "Final answer Θ(log n)", "marks": 1}]$af1c08412$::jsonb, 5, $a93a2d73b$written$a93a2d73b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8e3145d$738b6ea9-4e10-47c5-83cd-c658be5c5f3d$ad8e3145d$::uuid, $a73784ba2$T(n) = 4T(n/2) + n log<sub>2</sub> n, T(1) = 1.

**Master theorem:** a = 4, b = 2, n<sup>log<sub>2</sub>4</sup> = n². f(n) = n log n = O(n<sup>2-ε</sup>) (e.g. ε = 0.5, since n log n / n<sup>1.5</sup> → 0) → **Case 1** → **T(n) = Θ(n²)**.

**Exact solution by iteration** (n = 2<sup>k</sup>): divide the recurrence by n²:

```
T(n)/n^2 = T(n/2)/(n/2)^2 + (log n)/n
let S(k) = T(2^k)/4^k:   S(k) = S(k-1) + k/2^k,   S(0) = T(1) = 1
S(k) = 1 + Σ_{i=1}^{k} i/2^i = 1 + 2 - (k+2)/2^k = 3 - (k+2)/2^k
T(n) = n^2 S(k) = 3n^2 - n(log2 n + 2) = 3n^2 - n log2 n - 2n
```

**Check:** T(2) = 4·1 + 2·1 = 6 = 12 - 2 - 4 ✓; T(4) = 4·6 + 4·2 = 32 = 48 - 8 - 8 ✓; T(16) = 672 = 768 - 64 - 32 ✓.

**Answer:** T(n) = 3n² - n log<sub>2</sub>n - 2n = **Θ(n²)**.$a73784ba2$, $a76e90bb3$Apply case 1 (n log n is polynomially smaller than n²); an exact closed form checked on T(2), T(4) gives full marks.$a76e90bb3$, $ac074f1b6$[{"point": "Identify a, b, f and compare with n²", "marks": 1.5}, {"point": "Case 1 / iteration", "marks": 2}, {"point": "Final Θ(n²) with check", "marks": 1.5}]$ac074f1b6$::jsonb, 5, $af8b63974$written$af8b63974$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a51569f6e$32749f2b-174f-4cf5-a424-798d7246f010$a51569f6e$::uuid, $aa4780909$**Idea:** sort the **smaller** array (girls, n elements) and binary-search it for each boy's age.

```
COMMON-AGES(B[1..m], G[1..n])          // m > n
1  MERGE-SORT(G, 1, n)                 // O(n log n)
2  C = empty list
3  for i = 1 to m                      // m searches
4      if BINARY-SEARCH(G, 1, n, B[i]) != -1     // O(log n)
5          append B[i] to C
6  return C   (remove duplicates if a boy-age repeats, e.g. by marking found ages)
```

**Time complexity:**

```
sorting girls        : O(n log n)
m binary searches    : O(m log n)
total                : O(n log n + m log n) = O((m + n) log n) = O(m log n)   since n < m
```

**Why sort the smaller array?** Sorting the boys instead and searching girls in it would cost O(m log m + n log m) = O(m log m), which is larger than O(m log n) when n << m.

> **Example:** boys B = 18, 21, 19, 25, 22, 20 (m = 6), girls G = 22, 17, 19 (n = 3). Sorted G = 17, 19, 22. Searching 18 ✗, 21 ✗, 19 ✓, 25 ✗, 22 ✓, 20 ✗ → common ages {19, 22}.

Space: O(1) extra besides the output (in-place heap sort could be used for G).$aa4780909$, $a39a1f3b0$Sort only the smaller array and binary-search it m times; show the O(n log n + m log n) sum and why it is O(m log n).$a39a1f3b0$, $a24bb4e58$[{"point": "Idea: sort smaller array + binary search", "marks": 2}, {"point": "Algorithm", "marks": 1.5}, {"point": "Complexity derivation", "marks": 1.5}]$a24bb4e58$::jsonb, 5, $aca06ec7d$written$aca06ec7d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d16930e$b5a911e3-6da4-4440-9e56-643d6e2c9d19$a5d16930e$::uuid, $a1d502365$If the new key is **larger**, the node may violate the property with its parent → sift **up** (like HEAP-INCREASE-KEY). If it is **smaller**, it may violate the property with its children → sift **down** (MAX-HEAPIFY).

```
MAX-HEAP-CHANGE-KEY(A, n, i, key)
1  old = A[i]
2  A[i] = key
3  if key > old                                    // increased: move up
4      while i > 1 and A[PARENT(i)] < A[i]
5          exchange A[i] with A[PARENT(i)]
6          i = PARENT(i)                           // PARENT(i) = floor(i/2)
7  else if key < old                               // decreased: move down
8      MAX-HEAPIFY(A, n, i)

MAX-HEAPIFY(A, n, i)
1  l = 2i;  r = 2i + 1;  largest = i
2  if l <= n and A[l] > A[largest]  largest = l
3  if r <= n and A[r] > A[largest]  largest = r
4  if largest != i
5      exchange A[i] with A[largest];  MAX-HEAPIFY(A, n, largest)
```

**Illustration: MAX-HEAP-CHANGE-KEY(A, 12, 2, 2)** on A = 15, 13, 9, 5, 12, 8, 7, 4, 0, 6, 2, 1.

1. A[2] = 13 is changed to 2: 15, **2**, 9, 5, 12, 8, 7, 4, 0, 6, 2, 1. Since 2 < 13, call MAX-HEAPIFY(A, 12, 2).
2. i = 2: children A[4] = 5, A[5] = 12 → largest = 5; swap → 15, **12**, 9, 5, **2**, 8, 7, 4, 0, 6, 2, 1.
3. i = 5: children A[10] = 6, A[11] = 2 → largest = 10; swap → 15, 12, 9, 5, **6**, 8, 7, 4, 0, **2**, 2, 1.
4. i = 10: no children (20 > 12) → stop.

![Heap before and after MAX-HEAP-CHANGE-KEY(A, 12, 2, 2)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748301/focus_fox/pyq_answers/daa/b5a911e3-1.png)
*Heap before and after MAX-HEAP-CHANGE-KEY(A, 12, 2, 2)*

**Result:** A = 15, 12, 9, 5, 6, 8, 7, 4, 0, 2, 2, 1. **Time:** O(log n) either way.$a1d502365$, $afdcf1fea$Handle both cases (increase → sift up, decrease → sift down) in the algorithm, then trace the decrease case with each swap.$afdcf1fea$, $a0b1a3da7$[{"point": "Algorithm handling increase and decrease", "marks": 2.5}, {"point": "Step-by-step illustration", "marks": 2}, {"point": "Final heap / complexity", "marks": 0.5}]$a0b1a3da7$::jsonb, 5, $aee9c1341$written$aee9c1341$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af53aec9e$75557d52-9add-48ea-be7c-6b27a49e18fb$af53aec9e$::uuid, $a9e5bbd17$**n! grows faster than 2<sup>n</sup>:** 2<sup>n</sup> = O(n!) but n! ≠ O(2<sup>n</sup>) (in fact 2<sup>n</sup> = o(n!)).

```
n!/2^n = (1/2)(2/2)(3/2)(4/2)...(n/2)  >= (1/2)(n/2)  -> ∞
n = 10: 2^10 = 1024,  10! = 3,628,800
```

Every factor of n! beyond 2 is larger than 2, so n! > 2<sup>n</sup> for all n ≥ 4.$a9e5bbd17$, $a412e95ac$Write n!/2^n as a product of factors k/2 and show it tends to infinity.$a412e95ac$, null, 2, $a2ff7416e$written$a2ff7416e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a17733df3$387923b0-c31d-466d-92cb-f2ceb76d968a$a17733df3$::uuid, $a583ab0e8$```
LARGEST(A, n)
1  max = A[1]
2  for i = 2 to n
3      if A[i] > max
4          max = A[i]
5  return max
```

The loop makes exactly **n - 1 comparisons**, so the time complexity is **Θ(n)** with O(1) extra space. (n - 1 comparisons is optimal: every element except the maximum must lose at least one comparison.)$a583ab0e8$, $abe523e08$Give the loop and state n - 1 comparisons, Θ(n).$abe523e08$, null, 2, $a49f2d404$written$a49f2d404$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a98e1af43$4502ea77-b673-4a92-9145-644799872d0e$a98e1af43$::uuid, $ab6125e89$For a successful search, if the key is equally likely to be at any of the n positions, finding it at position i costs i comparisons:

```
C_avg = (1 + 2 + ... + n)/n = (n + 1)/2
```

An unsuccessful search costs n comparisons. Either way the **average case complexity is Θ(n)**.$ab6125e89$, $a2c89bd76$Show the (n + 1)/2 calculation and conclude Θ(n).$a2c89bd76$, null, 2, $a55f1336f$written$a55f1336f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad19417a8$b6c40713-3ccc-41ba-b7c2-8a3ef00c6d19$ad19417a8$::uuid, $afeb76ecb$**Fractional knapsack problem:** given n items, item i with profit p<sub>i</sub> and weight w<sub>i</sub>, and a knapsack of capacity M, choose fractions x<sub>i</sub> (0 ≤ x<sub>i</sub> ≤ 1) to

maximise Σ p<sub>i</sub>x<sub>i</sub> subject to Σ w<sub>i</sub>x<sub>i</sub> ≤ M.

Items may be **broken**, so it is solved optimally by the **greedy** method: take items in decreasing order of p<sub>i</sub>/w<sub>i</sub>, and a fraction of the first item that does not fit. Time O(n log n).$afeb76ecb$, $a37cb0525$Write the objective and constraint with 0 ≤ x_i ≤ 1 and mention the greedy ratio rule.$a37cb0525$, null, 2, $a292fa173$written$a292fa173$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a25db69ce$abb0f286-1111-4ee4-a36e-b9f47f131a26$a25db69ce$::uuid, $a042fb0a3$**Guess:** T(n) = O(n log n), i.e. T(n) ≤ c·n log n for some constant c > 0 and all n ≥ n<sub>0</sub> (log base 2).

**Inductive hypothesis:** assume the bound holds for all m < n, in particular m = ⌊n/2⌋: T(⌊n/2⌋) ≤ c⌊n/2⌋ log⌊n/2⌋.

**Inductive step:**

```
T(n) = 2T(floor(n/2)) + n
     <= 2 c (n/2) log(n/2) + n
      = c n log n - c n log 2 + n
      = c n log n - c n + n
     <= c n log n          provided c >= 1
```

**Boundary conditions:** with T(1) = 1, the bound fails at n = 1 (c·1·log 1 = 0 < 1). Since we need it only for n ≥ n<sub>0</sub>, take n<sub>0</sub> = 2 and check the base cases n = 2 and n = 3 (which depend on T(1)):

```
T(2) = 2T(1) + 2 = 4  <= c·2 log 2 = 2c    -> c >= 2
T(3) = 2T(1) + 3 = 5  <= c·3 log 3 ≈ 4.75c -> c >= 2 works
```

With **c = 2** and n<sub>0</sub> = 2 both the base cases and the inductive step (c ≥ 1) hold.

**Conclusion:** T(n) = **O(n log n)**. (The same method with T(n) ≥ c n log n gives Ω(n log n), so T(n) = Θ(n log n).)$a042fb0a3$, $ace76fcea$Write the guess, the inductive hypothesis, the algebra ending in cn log n - cn + n ≤ cn log n, and handle the base case with n0 = 2.$ace76fcea$, $af6bd6dd4$[{"point": "Guess and hypothesis", "marks": 1}, {"point": "Inductive step algebra", "marks": 2.5}, {"point": "Boundary conditions and conclusion", "marks": 1.5}]$af6bd6dd4$::jsonb, 5, $a67034f9b$written$a67034f9b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afc14751b$c07f33fb-8213-42de-92d1-18092a6117c3$afc14751b$::uuid, $ac0cdf812$### (a) Master theorem for decreasing (subtract-and-conquer) functions

For T(n) = a T(n - b) + f(n), with a > 0, b > 0 and f(n) = O(n<sup>k</sup>), k ≥ 0:

| Condition | Solution |
|---|---|
| a < 1 | T(n) = O(n<sup>k</sup>) |
| a = 1 | T(n) = O(n<sup>k+1</sup>) |
| a > 1 | T(n) = O(n<sup>k</sup> a<sup>n/b</sup>) |

*Reason:* unrolling gives a<sup>i</sup> sub-problems at depth i and n/b levels. With a = 1 we add n/b terms of size ≤ n<sup>k</sup>; with a > 1 the number of leaves a<sup>n/b</sup> dominates.

**Examples:**
- T(n) = T(n - 1) + 1 → a = 1, k = 0 → O(n).
- T(n) = T(n - 1) + n → a = 1, k = 1 → O(n²).
- T(n) = 2T(n - 1) + 1 → a = 2 → O(2<sup>n</sup>) (Tower of Hanoi).

### (b) Master theorem for dividing functions

For T(n) = a T(n/b) + f(n), a ≥ 1, b > 1, with f(n) = Θ(n<sup>k</sup> log<sup>p</sup> n). Compare log<sub>b</sub>a with k:

| Case | Condition | Solution |
|---|---|---|
| 1 | log<sub>b</sub>a > k | Θ(n<sup>log<sub>b</sub>a</sup>) |
| 2 | log<sub>b</sub>a = k, p > -1 | Θ(n<sup>k</sup> log<sup>p+1</sup> n) |
| 2 | log<sub>b</sub>a = k, p = -1 | Θ(n<sup>k</sup> log log n) |
| 2 | log<sub>b</sub>a = k, p < -1 | Θ(n<sup>k</sup>) |
| 3 | log<sub>b</sub>a < k, p ≥ 0 | Θ(n<sup>k</sup> log<sup>p</sup> n) |
| 3 | log<sub>b</sub>a < k, p < 0 | Θ(n<sup>k</sup>) |

(This is the extended form of the CLRS theorem, which compares f(n) with n<sup>log<sub>b</sub>a</sup>: leaves dominate → Θ(n<sup>log<sub>b</sub>a</sup>); balanced → extra log factor; root dominates → Θ(f(n)), subject to the regularity condition a f(n/b) ≤ c f(n), c < 1.)

**Examples:**
- T(n) = 2T(n/2) + n → log<sub>2</sub>2 = 1 = k, p = 0 → Θ(n log n).
- T(n) = 8T(n/2) + n² → 3 > 2 → Θ(n³).
- T(n) = T(n/2) + n → 0 < 1 → Θ(n).
- T(n) = 2T(n/2) + n/log n → k = 1, p = -1 → Θ(n log log n).$ac0cdf812$, $a5d830885$Give both forms with all cases in tables and one worked example per case; the decreasing-function case a = 1 (adds one power of n) is the most-asked.$a5d830885$, $aff1b6234$[{"point": "Decreasing-function theorem with cases", "marks": 2}, {"point": "Dividing-function theorem with cases", "marks": 2}, {"point": "Examples", "marks": 1}]$aff1b6234$::jsonb, 5, $a3160cc33$written$a3160cc33$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a812ffeec$c7d71322-2d69-42f7-9d81-91625851a252$a812ffeec$::uuid, $ac1f3d98c$**Heap:** a **complete binary tree** stored in an array A[1..n] that satisfies the **heap-order property**. For node i: PARENT(i) = ⌊i/2⌋, LEFT(i) = 2i, RIGHT(i) = 2i + 1.

**Properties:**
- **Shape property:** all levels are completely filled except possibly the last, which is filled from left to right; height = ⌊log<sub>2</sub> n⌋.
- **Order property:** in a **max-heap** A[PARENT(i)] ≥ A[i] (largest key at the root); in a **min-heap** A[PARENT(i)] ≤ A[i].
- Leaves are at positions ⌊n/2⌋ + 1 .. n; at most ⌈n/2<sup>h+1</sup>⌉ nodes have height h.
- MAX-HEAPIFY O(log n), BUILD-MAX-HEAP O(n), INSERT / EXTRACT-MAX O(log n).

**Heap sort of 20, 35, 18, 8, 14, 41, 3, 39 (ascending, max-heap)**

**Step 1: BUILD-MAX-HEAP** (MAX-HEAPIFY at i = 4, 3, 2, 1):

```
i=4 (8):  child 39 > 8  -> swap   20 35 18 39 14 41 3 8
i=3 (18): child 41      -> swap   20 35 41 39 14 18 3 8
i=2 (35): child 39      -> swap   20 39 41 35 14 18 3 8
i=1 (20): child 41 -> swap, then 20 vs 18, 3: ok
                                  41 39 20 35 14 18 3 8
```

![Input tree and max-heap](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748318/focus_fox/pyq_answers/daa/c7d71322-1.png)
*Input tree and the max-heap after BUILD-MAX-HEAP*

**Step 2: repeatedly swap A[1] with the last heap element, shrink the heap, MAX-HEAPIFY(1):**

| Pass | Swap | Array after MAX-HEAPIFY (\| = sorted part) |
|---|---|---|
| 1 | 41 ↔ 8 | 39 35 20 8 14 18 3 \| 41 |
| 2 | 39 ↔ 3 | 35 14 20 8 3 18 \| 39 41 |
| 3 | 35 ↔ 18 | 20 14 18 8 3 \| 35 39 41 |
| 4 | 20 ↔ 3 | 18 14 3 8 \| 20 35 39 41 |
| 5 | 18 ↔ 8 | 14 8 3 \| 18 20 35 39 41 |
| 6 | 14 ↔ 3 | 8 3 \| 14 18 20 35 39 41 |
| 7 | 8 ↔ 3 | 3 \| 8 14 18 20 35 39 41 |

**Sorted:** 3, 8, 14, 18, 20, 35, 39, 41. **Time:** O(n log n).$ac1f3d98c$, $a8d03169b$Define both shape and order properties, then show the BUILD-MAX-HEAP steps and the array after each extraction.$a8d03169b$, $ac60fae20$[{"point": "Definition of heap", "marks": 1}, {"point": "Properties", "marks": 1}, {"point": "BUILD-MAX-HEAP", "marks": 1.5}, {"point": "Sorting passes and result", "marks": 1.5}]$ac60fae20$::jsonb, 5, $afc797bd5$written$afc797bd5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7bb6aa2a$2eb011b4-8220-4a6b-90b2-d49002b6ec9f$a7bb6aa2a$::uuid, $a5428a7c3$**Greedy method:** sort by value/weight ratio and fill the knapsack in that order, taking a fraction of the last item if needed.

| Item | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| w | 5 | 10 | 20 | 30 | 45 |
| v | 30 | 20 | 80 | 90 | 150 |
| v/w | 6 | 2 | 4 | 3 | 3.33 |

Order of decreasing ratio: I1 (6), I3 (4), I5 (3.33), I4 (3), I2 (2).

| Item | Fraction | Weight added | Capacity left | Value added |
|---|---|---|---|---|
| I1 | 1 | 5 | 65 | 30 |
| I3 | 1 | 20 | 45 | 80 |
| I5 | 1 | 45 | 0 | 150 |
| I4 | 0 | 0 | 0 | 0 |
| I2 | 0 | 0 | 0 | 0 |

The knapsack is exactly full after I5, so no fraction is needed.

**Solution:** x = (1, 0, 1, 0, 1), weight = 70, **maximum profit = 260**.

**Time:** O(n log n) for sorting by ratio.$a5428a7c3$, $aec9d7060$Tabulate ratios, then fill in ratio order tracking remaining capacity; state the x-vector and profit.$aec9d7060$, $a1c874b0c$[{"point": "Ratio computation and order", "marks": 2}, {"point": "Filling the knapsack", "marks": 2}, {"point": "Maximum profit 260", "marks": 1}]$a1c874b0c$::jsonb, 5, $ae22df5f2$written$ae22df5f2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab7e21108$63521298-95a0-4be4-ab72-c2f4a10e18a6$ab7e21108$::uuid, $a9ff68705$**Job sequencing with deadlines (greedy):** consider jobs in **decreasing order of profit**; place each job in the **latest free time slot on or before its deadline**; if no such slot exists, reject it.

```
JOB-SEQUENCING(J[1..n])              // each job has deadline d and profit p
1  sort jobs so that p[1] >= p[2] >= ... >= p[n]
2  dmax = max deadline
3  slot[1..dmax] = FREE
4  profit = 0
5  for i = 1 to n
6      for t = min(dmax, d[i]) downto 1
7          if slot[t] == FREE
8              slot[t] = i;  profit = profit + p[i]
9              break
10 return slot, profit
```

**Example:**

| Job | J1 | J2 | J3 | J4 | J5 |
|---|---|---|---|---|---|
| Deadline | 2 | 1 | 2 | 1 | 3 |
| Profit | 100 | 19 | 27 | 25 | 15 |

Sorted by profit: J1 (100), J3 (27), J4 (25), J2 (19), J5 (15).

```
J1 (d=2): slot 2 free  -> slot 2 = J1
J3 (d=2): slot 2 taken, slot 1 free -> slot 1 = J3
J4 (d=1): slot 1 taken -> reject
J2 (d=1): reject
J5 (d=3): slot 3 free  -> slot 3 = J5
Schedule: J3, J1, J5     profit = 27 + 100 + 15 = 142
```

**Time complexity:**
- Sorting: O(n log n).
- For each of the n jobs, the slot search scans at most min(n, dmax) slots: O(n · dmax) = **O(n²)** in the worst case.
- Total **O(n²)**. Using a disjoint-set (union-find) structure to find the latest free slot reduces it to about **O(n log n)**.

**Why greedy works:** placing each job as late as possible keeps earlier slots free for jobs with smaller deadlines, and an exchange argument shows that a higher-profit job can always replace a lower-profit one in an optimal schedule.$a9ff68705$, $ad08433ed$Sort by profit, put each job in the latest free slot before its deadline, and give the O(n²) analysis (O(n log n) with union-find).$ad08433ed$, $abb53d91b$[{"point": "Greedy strategy", "marks": 1}, {"point": "Algorithm", "marks": 2}, {"point": "Example / correctness", "marks": 1}, {"point": "Time complexity", "marks": 1}]$abb53d91b$::jsonb, 5, $aa0840787$written$aa0840787$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8f92079b$2a4aefc6-e4bc-468c-b87a-57c8859aff45$a8f92079b$::uuid, $a3c6c9591$**Partition with the first element as pivot** (Horowitz-Sahni style): i moves right to find an element > pivot, j moves left to find an element ≤ pivot; swap them while i < j; finally swap the pivot with A[j].

```
PARTITION(A, low, high)
1  x = A[low];  i = low;  j = high + 1
2  repeat
3      repeat i = i + 1 until i > high or A[i] > x
4      repeat j = j - 1 until A[j] <= x
5      if i < j  exchange A[i], A[j]
6  until i >= j
7  exchange A[low], A[j]
8  return j
```

**Trace on 29, 23, 17, 57, 34, 89, 65, 27:**

| Call (sub-array) | Pivot | Steps | Result |
|---|---|---|---|
| [29 23 17 57 34 89 65 27] | 29 | i stops at 57, j at 27 → swap; i stops at 34, j at 27 (i > j) → swap 29 with 27 | **27 23 17 29** 34 89 65 57 (29 fixed at position 4) |
| [27 23 17] | 27 | i runs off the end, j at 17 → swap 27 with 17 | 17 23 **27** |
| [17 23] | 17 | j stops at 17 itself | **17** 23 |
| [34 89 65 57] | 34 | j moves back to 34 itself | **34** 89 65 57 |
| [89 65 57] | 89 | i runs off, j at 57 → swap 89 with 57 | 57 65 **89** |
| [57 65] | 57 | j stops at 57 | **57** 65 |

**Sorted:** 17, 23, 27, 29, 34, 57, 65, 89.

**Quick sort vs merge sort:**

| Quick sort | Merge sort |
|---|---|
| Work is done in **dividing** (partition); combine is trivial. | Divide is trivial (split at middle); work is done in **combining** (merge). |
| Split depends on the pivot, may be unbalanced. | Always splits into equal halves. |
| Average Θ(n log n), worst Θ(n²) (sorted input with first/last pivot). | Θ(n log n) in all cases. |
| In place, O(log n) stack space. | Needs Θ(n) extra array. |
| Not stable. | Stable. |
| Usually faster in practice (cache-friendly, small constants). | Preferred for linked lists and external sorting. |$a3c6c9591$, $aeb3aa78d$Show every partition call with the pivot and the final pivot position, then contrast the two sorts on division vs combining, worst case, space and stability.$aeb3aa78d$, $a8a0c112e$[{"point": "Partition procedure", "marks": 1}, {"point": "Correct sorting trace", "marks": 2.5}, {"point": "Difference between quick and merge sort", "marks": 1.5}]$a8a0c112e$::jsonb, 5, $a8ca7d0cb$written$a8ca7d0cb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac89edde3$027768e5-e3fd-4e67-aa52-9536a5802c44$ac89edde3$::uuid, $a6ec82740$**Answer: 2.**

In heap sort, after each EXTRACT-MAX the maximum is moved to the end and **MAX-HEAPIFY is called on the root**. The array 16 14 15 10 12 **27 28** has its two largest elements, 27 and 28, already in their final sorted positions at the end, while 16 14 15 10 12 is still a valid max-heap. So exactly **two** extractions have been done, i.e. MAX-HEAPIFY has been performed on the root **2 times**.$a6ec82740$, $af23fabd6$Count how many largest elements are already fixed at the end of the array.$af23fabd6$, null, 2, $a3e28f97e$written$a3e28f97e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa5fd3851$5c8d2878-f874-4e45-ae82-46ebfe29e0b0$aa5fd3851$::uuid, $a7acd9e9e$**Answer: (b)** Time complexity O(n²) and recurrence T(n) = T(n - 1) + O(n).

In the worst case (e.g. already-sorted input with the last element as pivot) each partition produces sub-arrays of sizes n - 1 and 0, so T(n) = T(n - 1) + T(0) + Θ(n) = Θ(n²).$a7acd9e9e$, $ad9ce59fe$Worst case is the most unbalanced split n-1 : 0.$ad9ce59fe$, null, 2, $ada37eacf$written$ada37eacf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5effbb4c$34fe35e7-160b-4c11-813a-45f77bc41f82$a5effbb4c$::uuid, $a26d799f1$a = 7, b = 2, f(n) = 3n² + 2 = Θ(n²). n<sup>log<sub>2</sub>7</sup> ≈ n<sup>2.807</sup>.

f(n) = O(n<sup>2.807 - ε</sup>) (ε ≈ 0.8) → **Case 1** of the master theorem:

**T(n) = Θ(n<sup>log<sub>2</sub>7</sup>) ≈ Θ(n<sup>2.81</sup>)** (the Strassen recurrence).$a26d799f1$, $a8fb8f2d3$Compare n² with n^(log2 7) ≈ n^2.81 and name case 1.$a8fb8f2d3$, null, 2, $a8b7251ae$written$a8b7251ae$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a33d39b98$0af2e24d-4aa1-45ae-88d8-ec853b9b282b$a33d39b98$::uuid, $aa3dff407$Compare the logarithms (base 2):

| Function | log f(n) |
|---|---|
| f1 = n<sup>√n</sup> | √n log n |
| f2 = 2<sup>n</sup> | n |
| f3 = (1.000001)<sup>n</sup> | ≈ 1.44 × 10<sup>-6</sup> n |
| f4 = n<sup>10</sup>·2<sup>n/2</sup> | n/2 + 10 log n |

Linear terms beat √n log n for large n, and among them the coefficients are 1 > 1/2 > 1.44 × 10<sup>-6</sup>.

**Decreasing order: f2 > f4 > f3 > f1** (i.e. 2<sup>n</sup>, n<sup>10</sup>2<sup>n/2</sup>, (1.000001)<sup>n</sup>, n<sup>√n</sup>).$aa3dff407$, $aabab721f$Take logarithms; any exponential c^n with c > 1 eventually beats n^√n = 2^(√n log n).$aabab721f$, null, 2, $a8ae3a4bc$written$a8ae3a4bc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a28d2d6c0$5a61497a-5a67-4bd5-96db-04ff0b0a1667$a28d2d6c0$::uuid, $a21a74493$**Answer: (D) P = NP = NPC.**

Finding the largest clique solves the CLIQUE decision problem, which is **NP-complete**. If an NP-complete problem is solvable in polynomial time, then every problem in NP reduces to it in polynomial time, so **P = NP**. Then every problem in P (= NP) is also NP-hard under polynomial reductions, so (apart from the trivial languages ∅ and Σ*) **NPC = NP = P**. Diagram (D), a single circle labelled P = NP = NPC, represents this.

(A) shows the current belief P ≠ NP; (B) and (C) are impossible since P ⊆ NP and NPC ⊆ NP.$a21a74493$, $a88607ab2$Link clique to NP-completeness: one NPC problem in P collapses P, NP and NPC.$a88607ab2$, null, 2, $aa0b5dd7e$written$aa0b5dd7e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9fa367d$6cde87ad-ad42-4bd6-b754-156a45d8b11d$ae9fa367d$::uuid, $a93060670$**Answer: (c) 7750.**

p = ⟨20, 15, 30, 5, 40⟩.

```
m[1,2] = 20·15·30 = 9000    m[2,3] = 15·30·5 = 2250    m[3,4] = 30·5·40 = 6000
m[1,3] = min(0+2250+20·15·5 = 3750,  9000+0+20·30·5 = 12000) = 3750
m[2,4] = min(0+6000+15·30·40 = 24000, 2250+0+15·5·40 = 5250) = 5250
m[1,4] = min(k=1: 0+5250+20·15·40 = 17250,
             k=2: 9000+6000+20·30·40 = 39000,
             k=3: 3750+0+20·5·40 = 7750)  = 7750
```

Optimal order: ((A<sub>1</sub>(A<sub>2</sub>A<sub>3</sub>))A<sub>4</sub>).$a93060670$, $a4412c3d2$Fill the small m table; the split after A3 (5-column matrix) is the key.$a4412c3d2$, null, 2, $a08f35f99$written$a08f35f99$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a77c51c26$96d3488d-8e6a-4631-9c3d-b193b13a1d61$a77c51c26$::uuid, $a799abcc4$**Answer: (d) All of the above.**

The LCS length of X = QPQRR and Y = PQPRQRP is **4** (DP table c[5, 7] = 4), and each option is a common subsequence of length 4:

| Option | In QPQRR | In PQPRQRP |
|---|---|---|
| QPRR | Q P · R R | · Q P R · R · |
| PQRR | · P Q R R | P Q · R · R · |
| QPQR | Q P Q R · | · Q P · Q R · |

So all three are LCSs (an LCS need not be unique).$a799abcc4$, $a6080c12b$Compute the LCS length (4) first, then verify each option is a common subsequence.$a6080c12b$, null, 2, $ad0d3d1d5$written$ad0d3d1d5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e59ad3d$be2cfc6f-2ca3-4ab8-b637-b8ec023085a0$a4e59ad3d$::uuid, $a65aac8cf$Given A ≤<sub>p</sub> B and B is NP-complete:

- (a) **False:** a fast algorithm for A says nothing about B (the reduction goes from A to B, not from B to A).
- (b), (c) **False in general:** A could be an easy problem (even in P); reducing *to* a hard problem does not make A hard.
- Since B ∈ NP and A ≤<sub>p</sub> B, **A ∈ NP** (solve A by reducing to B and using B's verifier).

**Answer: (d)** is the intended choice: A is guaranteed to be **in NP**; it is NP-complete only if some NP-complete problem also reduces to A, which is not given.

> **Note:** Strictly, "not NP-complete" cannot be concluded either; the only certain fact is A ∈ NP.$a65aac8cf$, $ae048e769$Remember the direction: hardness transfers from the problem you reduce *from*; membership in NP transfers back along A ≤p B.$ae048e769$, null, 2, $ae8773f49$written$ae8773f49$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4115a347$e99c097c-4546-4ddf-a2dd-ef34d1fe68c2$a4115a347$::uuid, $a50500ac3$**Answer: (a) 0, 10, 110, 1110, 11110, 11111.**

Huffman merges the two smallest: E (1/32) + F (1/32) = 1/16; with D (1/16) → 1/8; with C → 1/4; with B → 1/2; with A → 1. So code lengths are A:1, B:2, C:3, D:4, E:5, F:5, which matches (a), and (a) is prefix-free.

Average length = 1/2·1 + 1/4·2 + 1/8·3 + 1/16·4 + 2·(1/32)·5 = **1.9375 bits**, equal to the entropy (dyadic probabilities). Options (b), (c), (d) give A a 2- or 3-bit code and are longer.$a50500ac3$, $a7e9ca6dc$Huffman code lengths here are -log2(p): 1, 2, 3, 4, 5, 5.$a7e9ca6dc$, null, 2, $a1b6c394a$written$a1b6c394a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a74c8ef77$1e5e8531-ceef-499c-b0e7-feb42c5d1f4a$a74c8ef77$::uuid, $aa701b794$**Answer: (a) Floyd-Warshall algorithm.**

Floyd-Warshall fills a table d<sup>(k)</sup>[i, j] = min(d<sup>(k-1)</sup>[i, j], d<sup>(k-1)</sup>[i, k] + d<sup>(k-1)</sup>[k, j]) for k = 1..n, reusing overlapping sub-problems: dynamic programming, Θ(n³). Dijkstra, fractional knapsack and Prim are **greedy** algorithms.$aa701b794$, $a030de635$Name the DP recurrence of Floyd-Warshall and classify the other three as greedy.$a030de635$, null, 2, $aafc4f559$written$aafc4f559$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad9a0defd$c869abba-354d-479e-b3dc-25f17f2080f0$ad9a0defd$::uuid, $ad90b86c2$p = ⟨5, 10, 3, 12, 5, 50, 6⟩: A<sub>1</sub> 5×10, A<sub>2</sub> 10×3, A<sub>3</sub> 3×12, A<sub>4</sub> 12×5, A<sub>5</sub> 5×50, A<sub>6</sub> 50×6.

**Recurrence:** m[i, i] = 0, m[i, j] = min over i ≤ k < j of { m[i, k] + m[k+1, j] + p<sub>i-1</sub>p<sub>k</sub>p<sub>j</sub> }.

```
l = 2: m12 = 150, m23 = 360, m34 = 180, m45 = 3000, m56 = 1500
l = 3: m13 = min(0+360+5·10·12=960,  150+0+5·3·12=330)            = 330  (k=2)
       m24 = min(0+180+10·3·5=330,  360+0+10·12·5=960)            = 330  (k=2)
       m35 = min(0+3000+3·12·50=4800, 180+0+3·5·50=930)           = 930  (k=4)
       m46 = min(0+1500+12·5·6=1860, 3000+0+12·50·6=6600)         = 1860 (k=4)
l = 4: m14 = min(k1: 0+330+250=580, k2: 150+180+75=405, k3: 330+0+300=630)        = 405  (k=2)
       m25 = min(k2: 0+930+1500=2430, k3: 360+3000+6000=9360, k4: 330+0+2500=2830) = 2430 (k=2)
       m36 = min(k3: 0+1860+216=2076, k4: 180+1500+90=1770, k5: 930+0+900=1830)    = 1770 (k=4)
l = 5: m15 = min(k1: 0+2430+2500=4930, k2: 150+930+750=1830,
                 k3: 330+3000+3000=6330, k4: 405+0+1250=1655)                       = 1655 (k=4)
       m26 = min(k2: 0+1770+180=1950, k3: 360+1860+720=2940,
                 k4: 330+1500+300=2130, k5: 2430+0+3000=5430)                       = 1950 (k=2)
l = 6: m16 = min(k1: 0+1950+300=2250, k2: 150+1770+90=2010, k3: 330+1860+360=2550,
                 k4: 405+1500+150=2055, k5: 1655+0+1500=3155)                       = 2010 (k=2)
```

| m[i,j] | j=1 | j=2 | j=3 | j=4 | j=5 | j=6 |
|---|---|---|---|---|---|---|
| i=1 | 0 | 150 | 330 | 405 | 1655 | 2010 |
| i=2 | - | 0 | 360 | 330 | 2430 | 1950 |
| i=3 | - | - | 0 | 180 | 930 | 1770 |
| i=4 | - | - | - | 0 | 3000 | 1860 |
| i=5 | - | - | - | - | 0 | 1500 |
| i=6 | - | - | - | - | - | 0 |

| s[i,j] | j=2 | j=3 | j=4 | j=5 | j=6 |
|---|---|---|---|---|---|
| i=1 | 1 | 2 | 2 | 4 | 2 |
| i=2 | - | 2 | 2 | 2 | 2 |
| i=3 | - | - | 3 | 4 | 4 |
| i=4 | - | - | - | 4 | 4 |
| i=5 | - | - | - | - | 5 |

**Optimal:** s[1,6] = 2 → (A<sub>1</sub>A<sub>2</sub>)(A<sub>3</sub>..A<sub>6</sub>); s[3,6] = 4 → (A<sub>3</sub>A<sub>4</sub>)(A<sub>5</sub>A<sub>6</sub>).

**((A<sub>1</sub>A<sub>2</sub>)((A<sub>3</sub>A<sub>4</sub>)(A<sub>5</sub>A<sub>6</sub>)))** with **2010** scalar multiplications.

![Optimal parenthesization](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748325/focus_fox/pyq_answers/daa/c869abba-1.png)
*Optimal parenthesization*

**Recursive procedure:**

```
RECURSIVE-MATRIX-CHAIN(p, i, j)
1  if i == j  return 0
2  m[i, j] = ∞
3  for k = i to j - 1
4      q = RECURSIVE-MATRIX-CHAIN(p, i, k)
           + RECURSIVE-MATRIX-CHAIN(p, k + 1, j) + p[i-1]·p[k]·p[j]
5      if q < m[i, j]  m[i, j] = q
6  return m[i, j]
```

**Time complexity:** the plain recursion satisfies T(n) ≥ 1 + Σ<sub>k=1</sub><sup>n-1</sup>(T(k) + T(n-k) + 1) ≥ 2<sup>n-1</sup>, i.e. **Ω(2<sup>n</sup>)** (exponential), because sub-problems repeat. With memoization (MEMOIZED-MATRIX-CHAIN) or the bottom-up table there are Θ(n²) sub-problems, each taking O(n): **Θ(n³)** time, Θ(n²) space.$ad90b86c2$, $a0ffe1ecc$Show the m computations diagonal by diagonal with the minimising k, read the parenthesization from s, and contrast exponential plain recursion with Θ(n³) DP.$a0ffe1ecc$, $a6b12a916$[{"point": "Recurrence and m table", "marks": 2}, {"point": "Optimal parenthesization and cost 2010", "marks": 1}, {"point": "Recursive procedure", "marks": 1}, {"point": "Time complexity analysis", "marks": 1}]$a6b12a916$::jsonb, 5, $ace3a0e73$written$ace3a0e73$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a73ffcfd0$d69a2f6e-a2aa-46b9-9452-d8a52acd78cf$a73ffcfd0$::uuid, $a0e376ec5$**Huffman algorithm:** repeatedly merge the two lowest-frequency nodes (min-priority queue).

| Step | Merge | New node | Queue |
|---|---|---|---|
| 1 | A:14 + E:15 | 29 | B:19, F:20, 29, C:40 |
| 2 | B:19 + F:20 | 39 | 29, 39, C:40 |
| 3 | 29 + 39 | 68 | C:40, 68 |
| 4 | C:40 + 68 | 108 | root |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748335/focus_fox/pyq_answers/daa/d69a2f6e-1.png)
*Huffman decode tree (left = 0, right = 1)*

| Symbol | Freq | Huffman code | Bits | Fixed code | Bits |
|---|---|---|---|---|---|
| A | 14 | 100 | 42 | 000 | 42 |
| B | 19 | 110 | 57 | 001 | 57 |
| C | 40 | 0 | 40 | 010 | 120 |
| E | 15 | 101 | 45 | 011 | 45 |
| F | 20 | 111 | 60 | 100 | 60 |
| **Total** | 108 | | **244** | | **324** |

![Fixed-length decode tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748338/focus_fox/pyq_answers/daa/d69a2f6e-2.png)
*Fixed-length decode tree: 5 symbols need ⌈log2 5⌉ = 3 bits each*

**Which compresses more?** The **variable-length Huffman code** needs 244 bits against 324 bits for the fixed-length code, a saving of 80 bits (about **24.7 %**). Huffman wins because the most frequent symbol C gets a 1-bit code; its average length is 244/108 ≈ 2.26 bits/symbol versus 3. Huffman codes are **prefix codes**, so decoding is unambiguous by walking the tree from the root.$a0e376ec5$, $a17f41dfe$Draw both decode trees, list codes and bit totals in one table, and conclude with the bit saving (244 vs 324).$a17f41dfe$, $ac473680c$[{"point": "Huffman tree construction", "marks": 1.5}, {"point": "Huffman codes", "marks": 1}, {"point": "Fixed-length tree and codes", "marks": 1}, {"point": "Comparison of total bits", "marks": 1.5}]$ac473680c$::jsonb, 5, $a46aeb240$written$a46aeb240$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab97a9a29$96a5d7c7-5f32-41e3-8291-30f1685bd0e3$ab97a9a29$::uuid, $ab4c89a15$Using the **greedy fractional knapsack** method (order by v<sub>i</sub>/w<sub>i</sub>).

| Item | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| v | 5 | 15 | 10 | 7 | 6 | 20 | 3 |
| w | 2 | 3 | 5 | 6 | 1 | 4 | 1 |
| v/w | 2.5 | 5 | 2 | 1.17 | 6 | 5 | 3 |

Order: I5 (6), I2 (5), I6 (5), I7 (3), I1 (2.5), I3 (2), I4 (1.17).

| Item | Fraction | Weight | Capacity left | Value |
|---|---|---|---|---|
| I5 | 1 | 1 | 14 | 6 |
| I2 | 1 | 3 | 11 | 15 |
| I6 | 1 | 4 | 7 | 20 |
| I7 | 1 | 1 | 6 | 3 |
| I1 | 1 | 2 | 4 | 5 |
| I3 | 4/5 | 4 | 0 | 8 |
| I4 | 0 | 0 | 0 | 0 |

**Optimal (fractional) solution:** x = (1, 1, 4/5, 0, 1, 1, 1), weight 15, **maximum value = 57**.

> **Note:** If items cannot be split (0/1 knapsack), dynamic programming gives items {1, 2, 3, 5, 6}: weight 2 + 3 + 5 + 1 + 4 = 15, value 5 + 15 + 10 + 6 + 20 = **56**.

**Time:** O(n log n).$ab4c89a15$, $a562badae$Show the ratio table and the filling order with remaining capacity; give the solution vector and value 57 (mention 56 for 0/1).$a562badae$, $ad1472d56$[{"point": "Ratios and ordering", "marks": 1.5}, {"point": "Greedy filling with fraction", "marks": 2}, {"point": "Optimal vector and value", "marks": 1.5}]$ad1472d56$::jsonb, 5, $ac64bab9a$written$ac64bab9a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a92676cf2$b76889f8-4808-4fc9-a1c3-81a71fbb239a$a92676cf2$::uuid, $a18fe40b4$**Edges (from the figure):** A→C, B→D, C→B, C→E, D→A, D→F, E→A, E→F, F→A.

> **Note:** No start vertex is given; DFS starts at **A** and visits neighbours in alphabetical order.

Adjacency lists: A: C | B: D | C: B, E | D: A, F | E: A, F | F: A.

**DFS trace** (push = discover, pop = dead end):

| Time | Event | Stack (bottom → top) |
|---|---|---|
| 1 | push A | A |
| 2 | push C (A→C tree) | A C |
| 3 | push B (C→B tree) | A C B |
| 4 | push D (B→D tree); D→A: A on stack → back edge | A C B D |
| 5 | push F (D→F tree); F→A back edge | A C B D F |
| 6 | pop F | A C B D |
| 7 | pop D | A C B |
| 8 | pop B | A C |
| 9 | push E (C→E tree); E→A back edge; E→F: F already finished, d[F] < d[E] → cross edge | A C E |
| 10 | pop E | A C |
| 11 | pop C | A |
| 12 | pop A | empty |

### (a) DFS tree and edge types

![DFS tree with edge classification](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748304/focus_fox/pyq_answers/daa/b76889f8-1.png)
*DFS tree with discovery/finish times*

- **Tree edges:** A→C, C→B, B→D, D→F, C→E.
- **Back edges:** D→A, F→A, E→A.
- **Forward edges:** none.
- **Cross edges:** E→F.

### (b) Order in which vertices were reached (pushed)

**A, C, B, D, F, E**

### (c) Order in which vertices became dead ends (popped)

**F, D, B, E, C, A**$a18fe40b4$, $a9f662f9d$Keep a stack trace with push/pop times; classify edges by the state of the target (on stack = back, finished and discovered later = forward, finished earlier = cross).$a9f662f9d$, $af1545253$[{"point": "DFS tree with edge classification", "marks": 2.5}, {"point": "Push (discovery) order", "marks": 1.25}, {"point": "Pop (dead-end) order", "marks": 1.25}]$af1545253$::jsonb, 5, $a251f1648$written$a251f1648$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac49d5088$aad5418c-90ed-4f8e-ae2f-1bb8a666aa7e$ac49d5088$::uuid, $a3892d659$**Edges (from the figure):** 1→3 = 11, 2→1 = 6, 2→3 = 2, 3→1 = 3, 3→2 = 4.

![Input graph](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748291/focus_fox/pyq_answers/daa/aad5418c-1.png)
*Input graph*

**Floyd-Warshall:** d<sup>(k)</sup>[i, j] = min(d<sup>(k-1)</sup>[i, j], d<sup>(k-1)</sup>[i, k] + d<sup>(k-1)</sup>[k, j]), for k = 1, 2, 3.

```
FLOYD-WARSHALL(W)
1  D = W
2  for k = 1 to n
3      for i = 1 to n
4          for j = 1 to n
5              D[i][j] = min(D[i][j], D[i][k] + D[k][j])
6  return D
```

**D<sup>(0)</sup> = W:**

| | 1 | 2 | 3 |
|---|---|---|---|
| 1 | 0 | ∞ | 11 |
| 2 | 6 | 0 | 2 |
| 3 | 3 | 4 | 0 |

**k = 1** (via vertex 1): d[2][3] = min(2, 6 + 11) = 2; d[3][2] = min(4, 3 + ∞) = 4. No change: D<sup>(1)</sup> = D<sup>(0)</sup>.

**k = 2** (via vertex 2): d[1][x] uses d[1][2] = ∞ → no change; d[3][1] = min(3, 4 + 6) = 3; d[3][3] stays 0. D<sup>(2)</sup> = D<sup>(1)</sup>.

**k = 3** (via vertex 3):
- d[1][2] = min(∞, d[1][3] + d[3][2]) = 11 + 4 = **15**
- d[2][1] = min(6, d[2][3] + d[3][1]) = 2 + 3 = **5**
- d[1][1], d[2][2] unchanged.

**D<sup>(3)</sup> (final):**

| | 1 | 2 | 3 |
|---|---|---|---|
| 1 | 0 | 15 | 11 |
| 2 | 5 | 0 | 2 |
| 3 | 3 | 4 | 0 |

**Shortest paths:** 1→2: 1→3→2 (15); 2→1: 2→3→1 (5); 1→3: 11; 2→3: 2; 3→1: 3; 3→2: 4.

**Time:** Θ(n³), space Θ(n²).

> **Note:** If the edge 1→2 had weight 4 (as in the common textbook version of this graph), the answer would differ; the matrices above follow the figure as printed.$a3892d659$, $a7d4ece69$Write D(0) from the figure and show every intermediate matrix D(1), D(2), D(3), highlighting the entries that change.$a7d4ece69$, $adb9006ca$[{"point": "Initial matrix from graph", "marks": 1}, {"point": "Algorithm / recurrence", "marks": 1}, {"point": "Intermediate matrices", "marks": 2}, {"point": "Final distances", "marks": 1}]$adb9006ca$::jsonb, 5, $a4b5159ca$written$a4b5159ca$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeebb9565$2ef8c290-2394-45ac-af16-387758db0ae4$aeebb9565$::uuid, $a560752f8$All weights are non-negative, so **Dijkstra's algorithm** is used.

**Edges (from the figure):** a→b 3, a→d 2, b→a 1, b→c 3, b→d 2, b→e 5, c→a 2, c→d 2, c→e 1, d→c 3, d→e 8.

```
DIJKSTRA(G, w, s)
1  for each v: d[v] = ∞, π[v] = NIL;  d[s] = 0;  S = ∅;  Q = V
2  while Q ≠ ∅
3      u = EXTRACT-MIN(Q);  S = S ∪ {u}
4      for each (u, v) ∈ E
5          if d[v] > d[u] + w(u, v)
6              d[v] = d[u] + w(u, v);  π[v] = u
```

**Steps** (bold = vertex extracted and finalised):

| Step | Extract | d[a] | d[b] | d[c] | d[d] | d[e] | Relaxations |
|---|---|---|---|---|---|---|---|
| 0 | - | 0 | ∞ | ∞ | ∞ | ∞ | initialise |
| 1 | a | **0** | 3 | ∞ | 2 | ∞ | a→b, a→d |
| 2 | d | | 3 | 5 | **2** | 10 | d→c = 2+3, d→e = 2+8 |
| 3 | b | | **3** | 5 | | 8 | b→e = 3+5 (b→c 6, b→d 5 no) |
| 4 | c | | | **5** | | 6 | c→e = 5+1 |
| 5 | e | | | | | **6** | - |

![Shortest-path tree from a](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748206/focus_fox/pyq_answers/daa/2ef8c290-1.png)
*Shortest-path tree from a*

**Result:**

| Vertex | Distance | Path |
|---|---|---|
| b | 3 | a → b |
| c | 5 | a → d → c |
| d | 2 | a → d |
| e | 6 | a → d → c → e |

**Time:** O((V + E) log V) with a binary heap.$a560752f8$, $a643df35d$Justify Dijkstra (no negative edges), show the d-values after every extraction and list each final path from the π pointers.$a643df35d$, $ad7620cfe$[{"point": "Choice of algorithm", "marks": 0.5}, {"point": "Step-by-step table", "marks": 2.5}, {"point": "Final distances and paths", "marks": 2}]$ad7620cfe$::jsonb, 5, $a00aed345$written$a00aed345$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a780df7cc$1b5c5cbc-03a1-434b-b493-805c77f03c9f$a780df7cc$::uuid, $a58016242$**Undirected edges (from the figure):** A-B, A-S, S-C, S-G, C-D, C-E, C-F, F-G, E-H, G-H.

> **Note:** No source is given; BFS starts at **S** (the natural source vertex), with neighbours taken in alphabetical order.

```
BFS(G, s)
1  for each u: color = WHITE, d = ∞, π = NIL
2  s.color = GRAY; s.d = 0; Q = {s}
3  while Q ≠ ∅
4      u = DEQUEUE(Q)
5      for each v in Adj[u]
6          if v.color == WHITE
7              v.color = GRAY; v.d = u.d + 1; v.π = u; ENQUEUE(Q, v)
8      u.color = BLACK
```

**Trace:**

| Dequeued | Newly discovered (d, π) | Queue after |
|---|---|---|
| S | A (1, S), C (1, S), G (1, S) | A C G |
| A | B (2, A) | C G B |
| C | D (2, C), E (2, C), F (2, C) | G B D E F |
| G | H (2, G) (F already GRAY) | B D E F H |
| B, D, E, F, H | nothing new | empty |

![BFS tree from S](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748193/focus_fox/pyq_answers/daa/1b5c5cbc-1.png)
*BFS tree from S*

**BFS order:** S, A, C, G, B, D, E, F, H.

**BFS tree edges:** S-A, S-C, S-G, A-B, C-D, C-E, C-F, G-H. Non-tree edges: F-G and E-H (they join vertices at the same level 2 or adjacent levels).

| Level | Vertices |
|---|---|
| 0 | S |
| 1 | A, C, G |
| 2 | B, D, E, F, H |

**Time:** Θ(V + E).$a58016242$, $ad18636a8$State the source and neighbour order, show the queue after each dequeue, and draw the tree by levels with distances.$ad18636a8$, $acb82791b$[{"point": "BFS procedure", "marks": 1}, {"point": "Queue trace", "marks": 2}, {"point": "BFS tree and order", "marks": 2}]$acb82791b$::jsonb, 5, $a118e6a1d$written$a118e6a1d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a81a1a16e$e4dca830-4273-49d5-b710-31a1922cceeb$a81a1a16e$::uuid, $a00a7dd20$**Edges (from the figure):** A-F 10, A-B 8, A-H 5, F-C 3, F-B 4, F-D 6, C-B 4, C-D 3, B-H 4, B-E 6, H-G 3, G-D 2, G-E 3, D-E 1.

**Sorted edges:** D-E 1; D-G 2; C-D 3, C-F 3, E-G 3, G-H 3; B-C 4, B-F 4, B-H 4; A-H 5; B-E 6, D-F 6; A-B 8; A-F 10.

**Kruskal's main loop** (initially each vertex is its own set: {A} {B} {C} {D} {E} {F} {G} {H}):

| Edge (cost) | FIND-SET(u), FIND-SET(v) | Action | Sets after the step |
|---|---|---|---|
| D-E (1) | {D}, {E} | add | {A} {B} {C} {D,E} {F} {G} {H} |
| D-G (2) | {D,E}, {G} | add | {A} {B} {C} {D,E,G} {F} {H} |
| C-D (3) | {C}, {D,E,G} | add | {A} {B} {C,D,E,G} {F} {H} |
| C-F (3) | {C,D,E,G}, {F} | add | {A} {B} {C,D,E,F,G} {H} |
| E-G (3) | same set | reject (cycle) | unchanged |
| G-H (3) | {C,D,E,F,G}, {H} | add | {A} {B} {C,D,E,F,G,H} |
| B-C (4) | {B}, {C,...,H} | add | {A} {B,C,D,E,F,G,H} |
| B-F (4) | same set | reject | unchanged |
| B-H (4) | same set | reject | unchanged |
| A-H (5) | {A}, {B,...,H} | add | {A,B,C,D,E,F,G,H} |

7 edges = |V| - 1 are chosen, so the loop can stop (the remaining edges B-E, D-F, A-B, A-F would all be rejected).

![MST by Kruskal](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748352/focus_fox/pyq_answers/daa/e4dca830-1.png)
*MST by Kruskal*

**MST edges:** D-E (1), D-G (2), C-D (3), C-F (3), G-H (3), B-C (4), A-H (5).

**Total cost = 1 + 2 + 3 + 3 + 3 + 4 + 5 = 21.**

> **Note:** Ties among equal-cost edges may be processed in any order; the total cost 21 is the same (the MST itself may differ, e.g. B-F or B-H instead of B-C).$a00a7dd20$, $a7da0761d$For every edge in sorted order show the two FIND-SET results, the decision and the merged sets; finish with the edge list and total cost.$a7da0761d$, $a97cc07cb$[{"point": "Sorted edge list", "marks": 1}, {"point": "Disjoint sets at each step", "marks": 2}, {"point": "Accept/reject decisions", "marks": 1}, {"point": "MST edges and cost 21", "marks": 1}]$a97cc07cb$::jsonb, 5, $a098d5126$written$a098d5126$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a152f5805$cd2deba4-6c20-4d78-a34d-8c96e0922344$a152f5805$::uuid, $a0569eca5$**Edges (from the figure):** A-F 10, A-B 8, A-H 4, F-C 3, F-B 7, F-D 18, F-E 2, C-B 4, C-D 3, B-H 9, B-E 10, H-G 3, G-D 2, G-E 7, D-E 25.

**Prim's algorithm** (start at A): repeatedly add the minimum-weight edge joining the tree to a vertex outside it (key[v] = lightest such edge).

```
MST-PRIM(G, w, r)
1  for each u: key[u] = ∞, π[u] = NIL
2  key[r] = 0;  Q = V
3  while Q ≠ ∅
4      u = EXTRACT-MIN(Q)
5      for each v adjacent to u
6          if v ∈ Q and w(u, v) < key[v]
7              π[v] = u;  key[v] = w(u, v)
```

**Trace** (key values of vertices still outside the tree; chosen vertex in bold):

| Step | Added | Edge | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | **A** | - | 0 | 8 | ∞ | ∞ | ∞ | 10 | ∞ | 4 |
| 2 | **H** | A-H 4 | | 8 | ∞ | ∞ | ∞ | 10 | 3 | |
| 3 | **G** | H-G 3 | | 8 | ∞ | 2 | 7 | 10 | | |
| 4 | **D** | G-D 2 | | 8 | 3 | | 7 | 10 | | |
| 5 | **C** | D-C 3 | | 4 | | | 7 | 3 | | |
| 6 | **F** | C-F 3 | | 4 | | | 2 | | | |
| 7 | **E** | F-E 2 | | 4 | | | | | | |
| 8 | **B** | C-B 4 | | | | | | | | |

![MST by Prim](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748331/focus_fox/pyq_answers/daa/cd2deba4-1.png)
*MST by Prim from A*

**MST edges:** A-H (4), H-G (3), G-D (2), D-C (3), C-F (3), F-E (2), C-B (4).

**Total cost = 4 + 3 + 2 + 3 + 3 + 2 + 4 = 21.** (Kruskal on the same graph gives the same cost.)

> **Note:** The start vertex is not given; A is used. Prim from any vertex yields the same MST cost.$a0569eca5$, $a7c500ed8$Keep a key/π table after each extraction so the examiner sees why each edge was chosen; list the 7 edges and total 21.$a7c500ed8$, $a47e1c0bf$[{"point": "Prim algorithm", "marks": 1}, {"point": "Step-by-step key table", "marks": 2.5}, {"point": "MST edges and cost 21", "marks": 1.5}]$a47e1c0bf$::jsonb, 5, $a1075a5e5$written$a1075a5e5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a997181b3$6a27c7e6-491e-4f46-a475-becb869121fa$a997181b3$::uuid, $a5078dd0d$T(n) = 3T(n/3) + 6, T(1) = 0, n = 3<sup>m</sup>.

**Iteration (back substitution):**

```
T(n) = 3T(n/3) + 6
     = 3[3T(n/9) + 6] + 6         = 9T(n/9) + 6(1 + 3)
     = 27T(n/27) + 6(1 + 3 + 9)
     ...
     = 3^m T(n/3^m) + 6(1 + 3 + ... + 3^(m-1))
     = 3^m T(1) + 6 (3^m - 1)/2
     = 0 + 3(3^m - 1)
     = 3(n - 1)
```

**Check:** T(3) = 3·0 + 6 = 6 = 3(3 - 1) ✓; T(9) = 3·6 + 6 = 24 = 3(9 - 1) ✓.

**T(n) = 3n - 3 = Θ(n).** (Master theorem: a = 3, b = 3, n<sup>log<sub>3</sub>3</sup> = n, f = 6 = O(n<sup>1-ε</sup>), case 1 → Θ(n) ✓.)$a5078dd0d$, $a57f19fae$Unroll to the general term, sum the geometric series 1 + 3 + ... + 3^(m-1) = (3^m - 1)/2 and substitute 3^m = n.$a57f19fae$, $a4301d47f$[{"point": "Back substitution to general form", "marks": 2}, {"point": "Geometric series and closed form 3(n-1)", "marks": 1.5}, {"point": "Θ(n)", "marks": 0.5}]$a4301d47f$::jsonb, 4, $a1869dfa3$written$a1869dfa3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa894b3b3$90d07e35-7bbb-424e-bed7-4068095103ab$aa894b3b3$::uuid, $a056e0840$T(n) = 2T(n/4) + n<sup>0.51</sup>: a = 2, b = 4, f(n) = n<sup>0.51</sup>.

```
n^(log_b a) = n^(log_4 2) = n^0.5
f(n) = n^0.51 = Ω(n^(0.5 + ε))  with ε = 0.01 > 0      -> Case 3 candidate
```

**Regularity condition:** a·f(n/b) = 2(n/4)<sup>0.51</sup> = (2/4<sup>0.51</sup>) n<sup>0.51</sup> ≈ 0.986 n<sup>0.51</sup> ≤ c·f(n) with c = 0.986 < 1 ✓.

**Case 3 applies: T(n) = Θ(n<sup>0.51</sup>).**$a056e0840$, $a9aad8ebe$Even a tiny ε = 0.01 is a polynomial gap; remember to verify the regularity condition for case 3.$a9aad8ebe$, $a0631320b$[{"point": "Compute n^(log_b a) = n^0.5", "marks": 1}, {"point": "Identify case 3 with ε", "marks": 1.5}, {"point": "Regularity check and answer", "marks": 1.5}]$a0631320b$::jsonb, 4, $a3f014028$written$a3f014028$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3346bb29$deb8f0df-afb1-4474-9af1-8331b0e2924d$a3346bb29$::uuid, $a86fdf3a7$T(n) = T(n/3) + T(2n/3) + cn.

![Recursion tree for T(n) = T(n/3) + T(2n/3) + cn](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748343/focus_fox/pyq_answers/daa/deb8f0df-1.png)
*Recursion tree for T(n) = T(n/3) + T(2n/3) + cn*

**Level costs:** level 0: cn; level 1: c(n/3) + c(2n/3) = cn; level 2: c(n/9 + 2n/9 + 2n/9 + 4n/9) = cn. Every **complete** level costs exactly cn; lower levels where some branches have already reached size 1 cost **at most** cn.

**Height:**
- Leftmost path n → n/3 → n/9 → ... reaches 1 after **log<sub>3</sub> n** levels (all levels up to here are complete).
- Rightmost path n → (2/3)n → (2/3)²n → ... reaches 1 after **log<sub>3/2</sub> n** levels (the longest path).

**Upper bound:** at most log<sub>3/2</sub> n + 1 levels, each ≤ cn:

T(n) ≤ cn (log<sub>3/2</sub> n + 1) = O(n log n).

**Lower bound:** the first log<sub>3</sub> n levels are complete, each costing exactly cn:

T(n) ≥ cn log<sub>3</sub> n = Ω(n log n).

**Answer: T(n) = Θ(n log n).**

> **Note:** The tree is not complete (it is "lopsided"), so we bound it between the shortest and longest root-to-leaf paths; both give n log n up to constant factors (log<sub>3/2</sub> n ≈ 1.71 log<sub>2</sub> n, log<sub>3</sub> n ≈ 0.63 log<sub>2</sub> n).$a86fdf3a7$, $a5d3d2ecf$Draw three levels with cost cn each, give both the shortest (log3 n) and longest (log_{3/2} n) path heights, and derive matching upper and lower bounds.$a5d3d2ecf$, $a8d07b6b0$[{"point": "Recursion tree with level costs", "marks": 2}, {"point": "Height of shortest and longest paths", "marks": 1.5}, {"point": "Bounds and Θ(n log n)", "marks": 1.5}]$a8d07b6b0$::jsonb, 5, $ac5e13992$written$ac5e13992$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ca4144d$b4f8e9b0-d531-4f75-a160-7aed1a247840$a8ca4144d$::uuid, $add71b275$**True.**

log(n!) = log 1 + log 2 + ... + log n ≤ log n + log n + ... + log n (n terms) = n log n.

So log(n!) ≤ 1·n log n for all n ≥ 1, i.e. log(n!) = O(n log n) with c = 1, n<sub>0</sub> = 1.

(In fact log(n!) ≥ (n/2) log(n/2), so log(n!) = Θ(n log n); this is why comparison sorting needs Ω(n log n) comparisons.)$add71b275$, $af9ead7e0$Bound each of the n terms by log n and state c and n0.$af9ead7e0$, null, 2, $abc28440f$written$abc28440f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9bea51a0$c953d1dc-db0e-437a-8a72-6cda7e46356c$a9bea51a0$::uuid, $a6c432788$- Outer loop: i = n down to 1 → **n** iterations.
- Inner loop: j = 1, 2, 4, ..., ≤ n → **⌊log<sub>2</sub> n⌋ + 1** iterations.
- Each inner iteration adds 2/n to k.

```
k = n · (floor(log2 n) + 1) · (2/n) = 2 (floor(log2 n) + 1)  ≈  2 log2 n
```

**Most approximate returned value: 2 log<sub>2</sub> n, i.e. Θ(log n).** (The running time is Θ(n log n).)

> **Note:** In C, `2/n` with int n is integer division, which is 0 for n > 2, so the function as literally compiled returns 0 for every n > 2. The question expects the mathematical value 2 log n.$a6c432788$, $ab4a56f76$Multiply the iteration counts (n · log n) by the increment 2/n; mention the integer-division catch.$ab4a56f76$, null, 2, $a82238bc5$written$a82238bc5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a075e01db$85779b53-2c2e-44c4-9e4c-740ddc7d0185$a075e01db$::uuid, $aef585207$In a min-heap every parent is ≤ its children, so a node with a child cannot be the maximum (its child is at least as large). Hence the **largest element is always in a leaf**, i.e. at one of the positions **⌊n/2⌋ + 1, ..., n** of the array; finding it requires scanning about n/2 leaves (O(n)).

![Min-heap 1, 3, 2, 7, 5, 4, 9](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748256/focus_fox/pyq_answers/daa/85779b53-1.png)
*Min-heap 1, 3, 2, 7, 5, 4, 9: leaves (shaded) are positions 4..7*

> **Example:** heap 1, 3, 2, 7, 5, 4, 9 (n = 7). Leaves are positions 4..7 = {7, 5, 4, 9}; the maximum 9 is at leaf position 7.$aef585207$, $a92a7318c$Argue why an internal node cannot be the maximum and give the leaf index range ⌊n/2⌋+1..n.$a92a7318c$, null, 2, $a5a4db730$written$a5a4db730$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a693ae216$4c258d06-91de-4515-a255-ab73db0289cb$a693ae216$::uuid, $a522b0e02$Items (value, weight): I1 (30, 10), I2 (40, 20), I3 (20, 5); capacity W = 10.

**Divisible (fractional, greedy by value/weight):** ratios I1 = 3, I2 = 2, I3 = 4.

```
take I3 fully      : weight 5,  value 20   (capacity left 5)
take 5/10 of I1    : weight 5,  value 15   (capacity left 0)
maximum value = 35
```

**Non-divisible (0/1):** I2 (20) does not fit; I1 + I3 weighs 15 > 10. Feasible choices: {I1} = 30, {I3} = 20. **Maximum value = 30.**$a522b0e02$, $a884cc771$Greedy by ratio is optimal only for the fractional version; for 0/1 check the feasible subsets.$a884cc771$, null, 2, $a111f4336$written$a111f4336$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5effe3c8$d786e94e-83af-4b95-b0b6-7fa3fc71fd65$a5effe3c8$::uuid, $a6a977b3f$Activities sorted by finish time: a1 (3, 4), a2 (2, 4), a3 (5, 7), a4 (4, 8), a5 (6, 9).

**Greedy (earliest finish first):** first pick a1 or a2 (both finish at 4; they overlap, so only one can be taken). Next compatible activity with the earliest finish is **a3** (5 ≥ 4, finishes at 7). Nothing starts at or after 7 except none (a5 starts at 6). So the greedy schedules are {a1, a3} and {a2, a3}.

**Answer: a4 and a5 never appear** in the greedy schedules (a5 overlaps every other choice after a1/a2 and finishes last).

> **Note:** a4 and a5 are each compatible with a1 or a2, so {a1, a4} or {a2, a5} are also schedules of the same size 2; they are simply never chosen by the earliest-finish rule. If the question means "never in any maximum schedule", every activity appears in some size-2 schedule.$a6a977b3f$, $a4a644cfb$Sort by finish time and apply the greedy rule; mention tie handling between a1 and a2.$a4a644cfb$, null, 2, $aca13b9ed$written$aca13b9ed$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adb6bb36c$89fad835-8123-47f0-9acf-fbe5f4a71d98$adb6bb36c$::uuid, $ad80a3d5f$B[1..m] is in **descending** order, so reading B from the **end** gives ascending order. G[1..n] is ascending. Walk both arrays upward in a **merge-like** scan and output equal values.

```
COMMON-CGPA(B, m, G, n)
1  i = m            // B read backwards = ascending
2  j = 1            // G read forwards  = ascending
3  A = empty list
4  while i >= 1 and j <= n
5      if B[i] == G[j]
6          if A is empty or last(A) != B[i]      // avoid repeating a value
7              append B[i] to A
8          i = i - 1;  j = j + 1
9      else if B[i] < G[j]
10         i = i - 1                             // advance the smaller value
11     else
12         j = j + 1
13 return A          // already in ascending order
```

**Example:** B = 9.1, 8.5, 8.5, 7.9, 7.2 (m = 5), G = 6.8, 7.2, 8.0, 8.5, 9.1 (n = 5).

| B[i] | G[j] | Action | A |
|---|---|---|---|
| 7.2 | 6.8 | B > G → j++ | |
| 7.2 | 7.2 | equal → add | 7.2 |
| 7.9 | 8.0 | B < G → i-- | 7.2 |
| 8.5 | 8.0 | B > G → j++ | 7.2 |
| 8.5 | 8.5 | equal → add | 7.2, 8.5 |
| 8.5 | 9.1 | B < G → i-- | 7.2, 8.5 |
| 9.1 | 9.1 | equal → add | 7.2, 8.5, 9.1 |

**A = {7.2, 8.5, 9.1}** in ascending order.

**Complexity:** every iteration decreases i or increases j (or both), so there are at most m + n iterations: **O(m + n)** time, O(1) extra space apart from A. No sorting or reversing is needed.$ad80a3d5f$, $a78ccb489$Traverse the descending array from its end so both scans are ascending, then do a merge-style comparison; argue each step advances a pointer.$a78ccb489$, $abdbffb4a$[{"point": "Key idea (reverse traversal + merge scan)", "marks": 1.5}, {"point": "Correct algorithm (with duplicate handling)", "marks": 2}, {"point": "Example / O(m+n) argument", "marks": 1.5}]$abdbffb4a$::jsonb, 5, $a6bee7e75$written$a6bee7e75$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab000c159$c5f72ffc-d001-4e6d-aecc-63e548661ac6$ab000c159$::uuid, $a6a096c2e$**Idea:** the maximum of A[1..n] is the larger of A[n] and the maximum of A[1..n-1]; the maximum of a single element is itself.

```
FIND-ARRAY-MAX(A, n)
1  if n == 1
2      return A[1]                                  // base case
3  else
4      return max(A[n], FIND-ARRAY-MAX(A, n - 1))   // recursive case
```

**Example:** A = 4, 9, 2, 7

```
FIND(A,4) = max(7, FIND(A,3))
FIND(A,3) = max(2, FIND(A,2))
FIND(A,2) = max(9, FIND(A,1)) = max(9, 4) = 9
=> FIND(A,3) = max(2, 9) = 9 ;  FIND(A,4) = max(7, 9) = 9
```

Recursion depth n, so it uses O(n) stack space.$a6a096c2e$, $a9e6bff0f$Give a clear base case (n = 1) and one recursive call using max(); a tiny trace shows it works.$a9e6bff0f$, $aeb1b9c11$[{"point": "Base case", "marks": 1}, {"point": "Recursive case using max", "marks": 1}, {"point": "Example / correctness", "marks": 0.5}]$aeb1b9c11$::jsonb, 2.5, $a850d985c$written$a850d985c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acbf03490$d61a5285-cc1c-4f01-91d6-8506b5bef467$acbf03490$::uuid, $aff782816$Let C(n) be the number of element comparisons (each call to max(x, y) makes exactly one).

- n = 1: the base case returns directly: **C(1) = 0**.
- n > 1: one recursive call on n - 1 elements plus one max: **C(n) = C(n - 1) + 1**.

**Solve by back substitution:**

```
C(n) = C(n-1) + 1
     = C(n-2) + 2
     = ...
     = C(1) + (n - 1)
     = n - 1
```

**Exact comparison complexity: n - 1 comparisons**, i.e. Θ(n). This is optimal: every element other than the maximum must lose at least one comparison.$aff782816$, $ac6b327b2$Write C(1) = 0 and C(n) = C(n-1) + 1 and solve exactly to n - 1.$ac6b327b2$, $addde9230$[{"point": "Recurrence with base case", "marks": 1}, {"point": "Solving to n - 1", "marks": 1}, {"point": "Conclusion Θ(n)", "marks": 0.5}]$addde9230$::jsonb, 2.5, $a2eb4edd0$written$a2eb4edd0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a670467ef$580b13b2-0ef9-46f9-9701-f6a87ba5bca1$a670467ef$::uuid, $a46dbb880$**Idea:** raise the key at i to +∞ with HEAP-INCREASE-KEY, so it rises to the root; then remove the root as in EXTRACT-MAX (move the last element to the root, shrink the heap, MAX-HEAPIFY).

```
MAX-HEAP-DELETE(A, n, i)
1  HEAP-INCREASE-KEY(A, n, i, +∞)     // element moves up to A[1]
2  A[1] = A[n]                        // last element replaces the root
3  n = n - 1
4  MAX-HEAPIFY(A, n, 1)
5  return n
```

Both steps take O(log n), so deletion is **O(log n)**.

**(a) MAX-HEAP-DELETE(A, 11, 9)** on A = 20, 15, 14, 10, 13, 8, 5, 7, 9, 12, 11 (A[9] = 9):

```
increase A[9] to ∞: swap with A[4]=10, then A[2]=15, then A[1]=20
   A = ∞, 20, 14, 15, 13, 8, 5, 7, 10, 12, 11
A[1] = A[11] = 11, n = 10:  11, 20, 14, 15, 13, 8, 5, 7, 10, 12
MAX-HEAPIFY(1): 11 ↔ 20 → 20, 11, 14, 15, ...
MAX-HEAPIFY(2): 11 ↔ 15 → 20, 15, 14, 11, 13, ...
MAX-HEAPIFY(4): children 7, 10 < 11 → stop
Result: 20, 15, 14, 11, 13, 8, 5, 7, 10, 12
```

![Deleting index 9](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748234/focus_fox/pyq_answers/daa/580b13b2-1.png)
*Deleting index 9 (value 9)*

**(b) MAX-HEAP-DELETE(A, 11, 1)** on the original A (deleting the root 20):

```
increase A[1] to ∞ : already the root, no movement
A[1] = A[11] = 11, n = 10:  11, 15, 14, 10, 13, 8, 5, 7, 9, 12
MAX-HEAPIFY(1): children 15, 14 → 11 ↔ 15
MAX-HEAPIFY(2): children 10, 13 → 11 ↔ 13
MAX-HEAPIFY(5): child 12 → 11 ↔ 12
Result: 15, 13, 14, 10, 12, 8, 5, 7, 9, 11
```

![Deleting index 1](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748237/focus_fox/pyq_answers/daa/580b13b2-2.png)
*Deleting index 1 (the root 20)*$a46dbb880$, $a2c2f21c9$Use HEAP-INCREASE-KEY to +∞ then the EXTRACT-MAX steps; show each swap for both deletions and the final arrays.$a2c2f21c9$, $ad5887692$[{"point": "MAX-HEAP-DELETE algorithm", "marks": 2}, {"point": "Delete index 9 trace", "marks": 1.5}, {"point": "Delete index 1 trace", "marks": 1.5}]$ad5887692$::jsonb, 5, $a4a1f980b$written$a4a1f980b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a65f8d0$5477c00d-4c22-4810-9490-ec5865f00a42$a9a65f8d0$::uuid, $a74b347f3$The efficient strategy is **Huffman coding** (optimal variable-length prefix code): frequent characters get short codes.

The given occurrences a:10, b:25, c:15, d:30, e:20 add up to 100, so they are the counts **per 100 characters**; a file of 1000 characters has 10 times these counts (a:100, b:250, c:150, d:300, e:200).

**Construction** (merge the two smallest each time):

| Step | Merge | New node |
|---|---|---|
| 1 | a:10 + c:15 | 25 |
| 2 | e:20 + b:25 | 45 |
| 3 | (ac):25 + d:30 | 55 |
| 4 | 45 + 55 | 100 |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748231/focus_fox/pyq_answers/daa/5477c00d-1.png)
*Huffman tree*

| Char | Code | Length | Count in 1000 chars | Bits |
|---|---|---|---|---|
| a | 100 | 3 | 100 | 300 |
| b | 01 | 2 | 250 | 500 |
| c | 101 | 3 | 150 | 450 |
| d | 11 | 2 | 300 | 600 |
| e | 00 | 2 | 200 | 400 |
| | | | **Total** | **2250 bits** |

Average code length = 2.25 bits/character.

**Total cost = 2250 bits × 4 units/bit = 9000 units.**

> **Comparison:** a fixed 3-bit code would need 3000 bits = 12000 units; Huffman saves 25 %.

> **Note:** Ties (b:25 and the node 25) can be broken differently, giving other codes but the same 2250 bits.$a74b347f3$, $afbcea991$Scale the frequencies to 1000 characters, build the tree, tabulate code lengths and multiply total bits (2250) by 4.$afbcea991$, $af279d1d4$[{"point": "Huffman strategy", "marks": 1}, {"point": "Tree construction", "marks": 1.5}, {"point": "Codes and total bits 2250", "marks": 1.5}, {"point": "Cost 9000 units", "marks": 1}]$af279d1d4$::jsonb, 5, $a40f5101a$written$a40f5101a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9e0e8fb1$c9287d07-f400-403b-97d9-992b3c846d34$a9e0e8fb1$::uuid, $a1075c473$Each call does a constant amount of work plus **one** recursive call on n - 1:

T(n) = T(n - 1) + c for n > 1, T(1) = c<sub>1</sub>  ⇒  T(n) = c(n - 1) + c<sub>1</sub> = **Θ(n)**.

The returned value doubles at each level: fun(1) = 1, fun(n) = 2·fun(n - 1) = 2<sup>n-1</sup>, so **fun(5) = 16**.$a1075c473$, $aa6763f84$Note that x is reused (fun is called once per level), so the time is linear, not exponential.$aa6763f84$, null, 1, $a8f35f09d$written$a8f35f09d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b4aee68$534c1fa7-c7a8-4c32-914a-70071114feaa$a1b4aee68$::uuid, $a95ae659a$Σ<sub>i=1</sub><sup>n</sup> Σ<sub>j=1</sub><sup>i</sup> 1 = Σ<sub>i=1</sub><sup>n</sup> i = n(n + 1)/2.

**Worst-case time complexity: Θ(n²).**$a95ae659a$, $a99e88389$Evaluate the inner sum to i, then use n(n+1)/2.$a99e88389$, null, 1, $ace7421a7$written$ace7421a7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa0392181$9bcaacc7-d4a5-4582-bd47-f39baf316126$aa0392181$::uuid, $acfc980ef$**Yes.** n! = 1·2·3···n ≤ n·n·n···n = n<sup>n</sup> for all n ≥ 1, so n! = O(n<sup>n</sup>) with c = 1, n<sub>0</sub> = 1. (The bound is not tight: n!/n<sup>n</sup> → 0, so n! = o(n<sup>n</sup>).)$acfc980ef$, $a5d735087$Compare the products factor by factor.$a5d735087$, null, 1, $a95340fc0$written$a95340fc0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a644e4267$edd7a140-8dd1-4517-bce8-2201a0e2f7bd$a644e4267$::uuid, $a17e28fee$**(ii) Linked list.**

Binary search needs **random access** to the middle element in O(1). A linked list only allows sequential access, so reaching the middle costs O(n) and the search loses its O(log n) advantage. Arrays and pointer arrays allow direct indexing; a BST already supports a binary-search-like descent.$a17e28fee$, $a6ecbb1b0$Link the answer to the need for O(1) access to the middle element.$a6ecbb1b0$, null, 1, $ad740745e$written$ad740745e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adbdf391e$b0a17825-f444-4816-8958-771f394f4411$adbdf391e$::uuid, $ab091795b$- **(i) True.** Let e = (u, v) have the lowest weight. For any MST T not containing e, adding e creates a cycle; removing another edge of that cycle (weight ≥ w(e)) gives a spanning tree of cost ≤ cost(T), which is also an MST and contains e.
- **(ii) False.** Reducing X **to** an NP-hard problem only shows X is no harder than it. To prove X NP-hard, a known NP-hard problem must be reduced **to X**.$ab091795b$, $a45f5939f$For (ii), remember the direction: known-hard ≤p X proves X hard.$a45f5939f$, null, 1, $a195ca3c6$written$a195ca3c6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab03bba74$56f33eb1-43ad-40c1-bc30-1aae5110a232$ab03bba74$::uuid, $a3668cd3a$**(ii) N/2 and N/2.**

Equal halves give T(n) = 2T(n/2) + Θ(n) with the minimum recursion depth log<sub>2</sub> N. Unequal splits such as N/3 : 2N/3 or N/4 : 3N/4 are still Θ(n log n) but deeper (log<sub>3/2</sub> N, log<sub>4/3</sub> N levels), and 1 : N-1 degrades to Θ(N²).$a3668cd3a$, $a5a3e1763$Balanced splits minimise the depth of the recursion tree.$a5a3e1763$, null, 1, $a01171e21$written$a01171e21$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab07ae827$dd6418d9-6b91-43d0-9e26-e70aecdc10db$ab07ae827$::uuid, $a51985dc5$**Undirected graph:**
- **DFS:** a cycle exists iff DFS finds an edge to an already-visited vertex that is **not the parent** of the current vertex (a back edge).
- **BFS:** a cycle exists iff, while scanning neighbours, BFS meets an already-visited vertex that is not the parent.

**Directed graph:**
- **DFS:** cycle iff there is a **back edge** (an edge to a GRAY vertex, i.e. one still on the recursion stack).
- **BFS (Kahn's topological sort):** repeatedly remove in-degree-0 vertices; if some vertices are never removed, the graph has a cycle.

All checks run in O(V + E).$a51985dc5$, $aa388c2a5$Distinguish undirected (non-parent visited neighbour) and directed (gray vertex / Kahn) cases.$aa388c2a5$, null, 1, $a21ab6edf$written$a21ab6edf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d20702d$fabd8361-2076-4477-8f4c-05a6b5b12894$a5d20702d$::uuid, $ae09db5eb$Greedy: always take the largest token that does not exceed the remaining amount.

```
48 - 25 = 23   (1 token)
23 - 10 = 13   (2)
13 - 10 = 3    (3)
3 - 1 - 1 - 1  (4, 5, 6)
```

**Minimum number of tokens = 6** (25 + 10 + 10 + 1 + 1 + 1). For the denominations 25, 10, 5, 1 the greedy choice is optimal, so 6 is the true minimum.$ae09db5eb$, $aba8e1c43$Show the greedy subtraction steps and the final count.$aba8e1c43$, null, 1, $af97027d5$written$af97027d5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ee3e672$de64e60f-1d9c-41c6-95da-ee0730066ab2$a6ee3e672$::uuid, $a6278db99$- **Min-heap of size k:** insert the first k elements; for each remaining element larger than the heap's root, replace the root and heapify. The root is the k-th largest. Time **O(n log k)**, space O(k); good for streams.
- **Quickselect (randomised partition):** partition around a pivot and recurse only into the side containing position n - k + 1. Expected **O(n)**; the median-of-medians pivot makes it O(n) worst case.

Sorting first (O(n log n)) is simpler but slower.$a6278db99$, $a8c00a28f$Mention both the heap method (O(n log k)) and quickselect (O(n) expected).$a8c00a28f$, null, 1, $a69beda8d$written$a69beda8d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa6c472dc$27b3885b-4954-45a9-a1b8-953113c17a76$aa6c472dc$::uuid, $a74cf0362$Run BUILD-MAX-HEAP on A = 89, 19, 50, 17, 12, 7, 11, 6, 9, 100 (heapify i = 5 down to 1):

```
i=5 (12): child 100 -> swap (1)    89 19 50 17 100 7 11 6 9 12
i=4 (17): children 6, 9  -> ok
i=3 (50): children 7, 11 -> ok
i=2 (19): children 17, 100 -> swap (2); 19 at pos 5, child 12 -> ok
i=1 (89): children 100, 50 -> swap (3); 89 at pos 2, children 17, 19 -> ok
Result: 100 89 50 17 19 7 11 6 9 12
```

**Minimum number of swaps = 3.**

![Resulting max-heap](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748198/focus_fox/pyq_answers/daa/27b3885b-1.png)
*Resulting max-heap (shaded: elements moved)*$a74cf0362$, $a728168f1$Trace BUILD-MAX-HEAP bottom-up and count every exchange.$a728168f1$, null, 1, $ae1d2083b$written$ae1d2083b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad9e2ebad$123bd9ea-bfc8-490d-a769-bc91c962dccd$ad9e2ebad$::uuid, $a0fbeae5f$| | Insertion sort | Quick sort |
|---|---|---|
| Strategy | incremental | divide and conquer |
| Best case | Θ(n) (sorted input) | Θ(n log n) |
| Average case | Θ(n²) | Θ(n log n) |
| Worst case | Θ(n²) | Θ(n²) (bad pivots) |
| Stable | yes | no |
| Best use | small or nearly sorted arrays | large random arrays |$a0fbeae5f$, $a0ddf859e$Compare at least the three cases and stability.$a0ddf859e$, null, 1, $a52245972$written$a52245972$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1a71aa97$da23880f-ec7f-4072-9757-0badd388adfb$a1a71aa97$::uuid, $a60615a24$**Principle of optimality (Bellman):** an optimal solution to a problem contains optimal solutions to its sub-problems; i.e. whatever the first decision, the remaining decisions must form an optimal policy for the state that results from it.

It is used by **dynamic programming** (e.g. shortest paths, matrix-chain multiplication, 0/1 knapsack).$a60615a24$, $a0f80a922$State the principle and name dynamic programming.$a0f80a922$, null, 1, $a23b0d54a$written$a23b0d54a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7d114084$f041815e-f5c7-41f1-8349-8edb45c7c76d$a7d114084$::uuid, $a4dcb94f9$**(iii) O(log n).**

Use a modified binary search: if A[mid] ≥ x, record A[mid] as a candidate and search the left half; otherwise search the right half. Each step halves the range, so it takes O(log n) comparisons. For {10, 20, 30, 40, 50, 60} and x = 42: mid 30 < 42 → right; mid 50 ≥ 42 → candidate 50, go left; 40 < 42 → stop: ceiling = **50**.

O(log log n) is not possible for general comparison-based search; Ω(log n) comparisons are needed.$a4dcb94f9$, $ad5f53db5$Describe the modified binary search and why it is logarithmic.$ad5f53db5$, null, 1, $a11250838$written$a11250838$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26c7d0e0$7ac971a6-6cee-4578-b3ed-c188b90b431c$a26c7d0e0$::uuid, $a77963610$A spanning tree on V = 100 vertices has exactly **V - 1 = 99 edges**. If every edge weight increases by 5, the cost increases by

99 × 5 = **495 units**.

(Because every spanning tree has 99 edges, all trees increase by the same amount, so a minimum spanning tree stays minimum.)$a77963610$, $af47fa039$Use |E| = V - 1 for any spanning tree.$af47fa039$, null, 1, $a954180c0$written$a954180c0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a18965cd1$4308d7f9-e288-40ef-b44f-900827f91614$a18965cd1$::uuid, $a96f8d28e$**Best data structure: a min-heap of size 10.**

Insert the first 10 numbers; then for each remaining number x, if x > heap minimum (root), replace the root with x and MIN-HEAPIFY. At the end the heap holds the 10 largest numbers.

**Worst-case time:** O(n log k) with k = 10, i.e. O(n log 10) = **O(n)** for n numbers, with only O(k) memory, so the file can be streamed. (Sorting would cost O(n log n) and need all data in memory.)$a96f8d28e$, $a05fa77bd$Choose a min-heap of size k (not a max-heap of all n) and give O(n log k).$a05fa77bd$, null, 1, $ab0c98dd1$written$ab0c98dd1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a611bea7a$75f76901-f7a8-4a35-a6a3-fbceb12fae3a$a611bea7a$::uuid, $a23560842$**(iv) O(p + q).**

MERGE outputs one element per comparison, and stops comparing when one array is exhausted, so it makes at most p + q - 1 comparisons (at least min(p, q)).$a23560842$, $af336d144$At most p + q - 1 comparisons.$af336d144$, null, 1, $a7e658483$written$a7e658483$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af839b1c3$8cfe201a-695c-45b3-8ff7-a2821f901c55$af839b1c3$::uuid, $a7e3a5059$**Optimal storage on tapes:** n programs of lengths l<sub>1</sub>, ..., l<sub>n</sub> are to be stored on a tape; retrieving a program requires reading all programs stored before it. Find the order (permutation) of programs that **minimises the mean retrieval time (MRT)**:

MRT = (1/n) Σ<sub>j=1</sub><sup>n</sup> Σ<sub>k=1</sub><sup>j</sup> l<sub>i<sub>k</sub></sub>

The greedy solution stores programs in **non-decreasing order of length** (O(n log n)).$a7e3a5059$, $aed87d4bf$Define the objective (mean retrieval time) and mention the greedy order by increasing length.$aed87d4bf$, null, 1, $afc9353a2$written$afc9353a2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e790340$3e97be42-be20-4918-93e0-cbccfb1403b2$a4e790340$::uuid, $a096f87e4$**Θ(log n) comparisons.**

If x occurs more than n/2 times in a sorted array, it must occupy the middle position A[⌈n/2⌉]. So take x = A[⌈n/2⌉], use **binary search to find the first occurrence** i of x (about log<sub>2</sub> n comparisons), and check whether A[i + ⌊n/2⌋] = x (one more comparison). Total about **⌈log<sub>2</sub> n⌉ + 1** comparisons, i.e. O(log n).$a096f87e4$, $afbef5a87$The majority element must be at the middle; one binary search for its first occurrence suffices.$afbef5a87$, null, 1, $a78257160$written$a78257160$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afa12eb7b$2244b375-61d5-45da-a93c-f123ce1c13e3$afa12eb7b$::uuid, $a9e8c2484$| Algorithm | Technique |
|---|---|
| (P) Prim's MST | (B) Greedy method |
| (Q) Floyd-Warshall | (C) Dynamic programming |
| (R) Merge sort | (D) Divide and conquer |
| (S) Sum of subsets | (A) Backtracking |

**Answer:** P-B, Q-C, R-D, S-A.$a9e8c2484$, $a29d3de5c$Give the matches as pairs.$a29d3de5c$, null, 1, $a801fd695$written$a801fd695$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1630deb1$93ea8af2-0f04-40b5-a309-8d340ac69488$a1630deb1$::uuid, $a0d5c784c$![P, NP, NP-complete and NP-hard](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748275/focus_fox/pyq_answers/daa/93ea8af2-1.png)
*P, NP, NP-complete and NP-hard (assuming P ≠ NP)*

- **P ⊆ NP** (polynomially solvable problems are polynomially verifiable).
- **NP-hard:** every NP problem reduces to it; it may lie outside NP (e.g. halting problem).
- **NP-complete = NP ∩ NP-hard.**
- If P = NP, then P = NP = NP-complete (apart from trivial languages).$a0d5c784c$, $afd2f37bb$Show NP-hard extending outside NP and NP-complete as the overlap of NP and NP-hard.$afd2f37bb$, null, 1, $a9febf784$written$a9febf784$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab5095ad1$b2438b23-e3fa-4056-8e99-23aa94e0aa56$ab5095ad1$::uuid, $a9cf88603$**Idea:** after sorting, equal elements become adjacent, so one linear scan detects duplicates.

```
ALL-UNIQUE(A, n)
1  MERGE-SORT(A, 1, n)                 // Θ(n log n)
2  for i = 1 to n - 1                  // Θ(n)
3      if A[i] == A[i + 1]
4          return FALSE                // duplicate found
5  return TRUE
```

**Example:** A = 7, 3, 9, 3, 5 → sorted 3, 3, 5, 7, 9 → A[1] = A[2] = 3 → not unique.

**Time complexity:**

```
T(n) = T_sort(n) + T_scan(n) = Θ(n log n) + Θ(n) = Θ(n log n)
```

Merge sort is Θ(n log n) in every case (heap sort also works in place). The naive approach of comparing all pairs costs n(n-1)/2 = Θ(n²). In the comparison model, element uniqueness has an Ω(n log n) lower bound, so this algorithm is optimal.$a9cf88603$, $aefb3261a$Sort with a guaranteed Θ(n log n) sort (merge/heap, not quick sort) and scan adjacent pairs; add up the two costs.$aefb3261a$, $ac3b01c5d$[{"point": "Sort + adjacent scan idea", "marks": 1}, {"point": "Algorithm", "marks": 1.5}, {"point": "Complexity analysis Θ(n log n)", "marks": 1.5}]$ac3b01c5d$::jsonb, 4, $a9e37fc78$written$a9e37fc78$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a216a6e8b$bc69edcd-0403-44e7-a153-794d11150828$a216a6e8b$::uuid, $ab5750671$This is the **fractional knapsack problem**: items can be sold in any amount (kg), so we should sell first the items with the **highest profit per kg**.

For item i: total weight w<sub>i</sub> kg, total expenditure c<sub>i</sub>, total selling price s<sub>i</sub>. Profit per kg r<sub>i</sub> = (s<sub>i</sub> - c<sub>i</sub>)/w<sub>i</sub>.

```
MAX-PROFIT-SALE(w[1..N], c[1..N], s[1..N], M)
1  for i = 1 to N:  r[i] = (s[i] - c[i]) / w[i]
2  sort items in decreasing order of r[i]
3  remaining = M;  profit = 0
4  for each item i in that order
5      if remaining == 0 or r[i] <= 0  break     // never sell at a loss
6      q = min(w[i], remaining)                  // kg of item i to sell
7      profit = profit + q * r[i]
8      remaining = remaining - q
9      record (i, q)
10 return profit and the list of (item, kg)
```

**Example:** M = 10 kg.

| Item | w (kg) | Expenditure | Selling price | Profit/kg |
|---|---|---|---|---|
| Rice | 6 | 120 | 180 | 10 |
| Potato | 8 | 80 | 200 | 15 |
| Onion | 5 | 50 | 90 | 8 |

Sell 8 kg potato (profit 120), then 2 kg rice (profit 20): total **140**.

**Time complexity:** O(N) for ratios + O(N log N) for sorting + O(N) selection = **O(N log N)**. The greedy choice is optimal because any kg sold from a lower-ratio item could be replaced by a kg of a higher-ratio item without reducing profit.$ab5750671$, $ac9f363b9$Recognise fractional knapsack with profit per kg = (selling - expenditure)/weight; sort by it and fill M kg greedily.$ac9f363b9$, $a7eef079d$[{"point": "Modelling as fractional knapsack", "marks": 1}, {"point": "Algorithm", "marks": 2}, {"point": "Complexity / justification", "marks": 1}]$a7eef079d$::jsonb, 4, $a4ced3e86$written$a4ced3e86$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2b158855$b025a79b-d94c-4c92-a217-32d460f6eab1$a2b158855$::uuid, $aa3fc01ac$T(n) = 4T(n/2) + Θ(n), T(1) = 1.

**Master theorem:** a = 4, b = 2, n<sup>log<sub>2</sub>4</sup> = n². f(n) = Θ(n) = O(n<sup>2-ε</sup>) with ε = 1 → **Case 1** → **T(n) = Θ(n²)**.

**Check by iteration** (f(n) = n, n = 2<sup>k</sup>):

```
T(n) = 4T(n/2) + n
     = 16T(n/4) + 2n + n
     = 64T(n/8) + 4n + 2n + n
     = 4^k T(1) + n(1 + 2 + ... + 2^(k-1))
     = n^2 + n(n - 1) = 2n^2 - n
check: T(2) = 4 + 2 = 6 = 8 - 2 ✓,  T(4) = 24 + 4 = 28 = 32 - 4 ✓
```

**T(n) = 2n² - n = Θ(n²).**$aa3fc01ac$, $a5052a813$Name case 1 of the master theorem and confirm with an exact iteration (2n² - n).$a5052a813$, $a9c552460$[{"point": "Master theorem parameters", "marks": 1}, {"point": "Case 1 / iteration", "marks": 2}, {"point": "Θ(n²) answer", "marks": 1}]$a9c552460$::jsonb, 4, $ae1790047$written$ae1790047$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a49953548$140db367-3976-4088-a48f-e305a3b1003e$a49953548$::uuid, $a030b7e4c$T(n) = √2 T(n/2) + log n: a = √2, b = 2, f(n) = log n.

```
n^(log_b a) = n^(log_2 sqrt 2) = n^(1/2) = sqrt n
f(n) = log n = O(n^(1/2 - ε))  (e.g. ε = 1/4, since log n / n^(1/4) -> 0)
```

**Case 1** → **T(n) = Θ(√n).**$a030b7e4c$, $a73ee230e$log2 √2 = 1/2; log n is polynomially smaller than √n.$a73ee230e$, null, 2, $a541eccb6$written$a541eccb6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0ecd33d3$e177f405-2d4f-4b9a-bb6e-e9dfaa5c3f8d$a0ecd33d3$::uuid, $acae740f2$T(n) = T(n/4) + T(3n/4) + n, T(1) = 1.

![Recursion tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748350/focus_fox/pyq_answers/daa/e177f405-1.png)
*Recursion tree for T(n) = T(n/4) + T(3n/4) + n*

- **Level cost:** level 0: n; level 1: n/4 + 3n/4 = n; level 2: n/16 + 3n/16 + 3n/16 + 9n/16 = n. Each full level costs n, deeper partial levels ≤ n.
- **Shortest path** (always n/4): n/4<sup>i</sup> = 1 → **log<sub>4</sub> n** levels, all complete.
- **Longest path** (always 3n/4): (3/4)<sup>i</sup>n = 1 → **log<sub>4/3</sub> n** levels.

```
T(n) >= n log_4 n        = Ω(n log n)
T(n) <= n (log_{4/3} n + 1) = O(n log n)      (log_{4/3} n ≈ 2.41 log2 n)
```

**T(n) = Θ(n log n).**

(Substitution check: assume T(m) ≤ c m log m; then T(n) ≤ c(n/4)log(n/4) + c(3n/4)log(3n/4) + n = cn log n - cn[(1/4)log 4 + (3/4)log(4/3)] + n = cn log n - 0.811cn + n ≤ cn log n for c ≥ 1.24.)$acae740f2$, $ade8f9763$Show that every level sums to n and bound the depth between log4 n and log_{4/3} n.$ade8f9763$, $aab5aed17$[{"point": "Recursion tree with level costs", "marks": 1.5}, {"point": "Depth bounds", "marks": 1.5}, {"point": "Θ(n log n) conclusion", "marks": 1}]$aab5aed17$::jsonb, 4, $a79a190ad$written$a79a190ad$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9ec32ed4$8c318b92-fce8-4556-9a2e-d25fbd98160a$a9ec32ed4$::uuid, $af55729b6$**Edges (from the figure):** A→C, A→E, B→D, C→B, C→E, D→A, D→F, E→F, F→A.

> **Note:** The start vertex is not given; DFS starts at **A** and takes neighbours in alphabetical order.

Adjacency: A: C, E | B: D | C: B, E | D: A, F | E: F | F: A.

| Time | Action | Stack (bottom → top) | Edge type |
|---|---|---|---|
| 1 | push A | A | |
| 2 | push C | A C | A→C tree |
| 3 | push B | A C B | C→B tree |
| 4 | push D | A C B D | B→D tree |
| | D→A: A on stack | | back |
| 5 | push F | A C B D F | D→F tree |
| | F→A: A on stack | | back |
| 6 | pop F | A C B D | |
| 7 | pop D | A C B | |
| 8 | pop B | A C | |
| 9 | push E | A C E | C→E tree |
| | E→F: F finished, d[F] = 5 < d[E] = 9 | | cross |
| 10 | pop E | A C | |
| 11 | pop C | A | |
| | A→E: E finished, d[A] = 1 < d[E] = 9 | | forward |
| 12 | pop A | empty | |

### (a) DFS tree and edges

![DFS tree with edge classification](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748268/focus_fox/pyq_answers/daa/8c318b92-1.png)
*DFS tree with discovery/finish times*

- **Tree edges:** A→C, C→B, B→D, D→F, C→E.
- **Back edges:** D→A, F→A.
- **Forward edge:** A→E.
- **Cross edge:** E→F.

### (b) Order of first reach (push order)

**A, C, B, D, F, E**

### (c) Order of becoming dead ends (pop order)

**F, D, B, E, C, A**$af55729b6$, $a0797037d$Keep the stack and the discovery/finish times; classify each non-tree edge by the times of its endpoints.$a0797037d$, $a9872437c$[{"point": "DFS tree and edge classification", "marks": 2.5}, {"point": "Push order", "marks": 1.25}, {"point": "Pop order", "marks": 1.25}]$a9872437c$::jsonb, 5, $a6264afbe$written$a6264afbe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b4546ef$f2994ff8-5603-4412-be51-bf360269180c$a4b4546ef$::uuid, $af1d29008$### i. Maximum number of student events (activity selection)

Greedy: sort events by **end time**; select an event if it starts no earlier than the end of the last selected event.

```
SCHEDULE-EVENTS(E[1..n])            // E[i] = (name, s, f)
1  sort E by finish time f
2  S = [E[1]];  last = E[1].f
3  for i = 2 to n
4      if E[i].s >= last
5          append E[i] to S;  last = E[i].f
6  return S                          // maximum set, in time order
```

### ii. Largest free period for the Ramp show

The selected events S = e<sub>1</sub>, e<sub>2</sub>, ..., e<sub>k</sub> are already in time order and do not overlap. The free gap between consecutive events is e<sub>j+1</sub>.s - e<sub>j</sub>.f.

```
LARGEST-GAP(S, k)
1  best = 0;  start = end = NIL
2  for j = 1 to k - 1
3      gap = S[j+1].s - S[j].f
4      if gap > best
5          best = gap;  start = S[j].f;  end = S[j+1].s
6  if best > 0  return (start, end)     // Ramp show slot
7  else         return "no free period available"
```

**Example:** events (s, f): A (9, 10), B (9.5, 11), C (10, 12), D (12.5, 13), E (15, 17).

- Sorted by finish: A 10, B 11, C 12, D 13, E 17.
- Selected: A (9-10), C (10-12), D (12.5-13), E (15-17) → **4 events** (B overlaps A).
- Gaps: A→C 0, C→D 0.5 h, D→E **2 h** → Ramp show from **13:00 to 15:00**.

**Time complexity:** O(n log n) for sorting + O(n) for selection + O(k) for the gap scan = **O(n log n)**.$af1d29008$, $ac6a4b770$Part (i) is activity selection by earliest finish; part (ii) scans gaps between consecutive selected events and returns the largest.$ac6a4b770$, $a6f8b1bab$[{"point": "Greedy selection algorithm", "marks": 1.5}, {"point": "Largest-gap algorithm", "marks": 1.5}, {"point": "Example / complexity", "marks": 1}]$a6f8b1bab$::jsonb, 4, $a02d6f3a1$written$a02d6f3a1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab355c39a$7995b068-5aa0-4f2a-857f-907b0c979c79$ab355c39a$::uuid, $ac407da87$```
TWO-SUM(S[1..n], x)
1  MERGE-SORT(S, 1, n)                     // Θ(n log n)
2  i = 1;  j = n
3  while i < j                             // Θ(n)
4      if S[i] + S[j] == x   return TRUE (S[i], S[j])
5      else if S[i] + S[j] < x   i = i + 1     // need a bigger sum
6      else                       j = j - 1     // need a smaller sum
7  return FALSE
```

**Correctness:** if S[i] + S[j] < x, S[i] plus any element ≤ S[j] is also too small, so S[i] can be discarded; symmetrically for S[j] when the sum is too large. So no valid pair is skipped.

**Example:** S = 8, 1, 6, 3, 10, x = 13 → sorted 1, 3, 6, 8, 10: 1 + 10 = 11 < 13 → i++; 3 + 10 = 13 ✓ → pair (3, 10).

**Time:** Θ(n log n) + Θ(n) = **Θ(n log n)**. (Alternative: after sorting, binary-search x - S[i] for each i: n × O(log n) = Θ(n log n).)$ac407da87$, $a850fd2d6$Sort first, then use the two-pointer scan (or binary search for x - S[i]); justify why moving a pointer is safe.$a850fd2d6$, $a2deedd6e$[{"point": "Sorting step", "marks": 1}, {"point": "Two-pointer / binary-search step", "marks": 1.5}, {"point": "Correctness and Θ(n log n)", "marks": 1.5}]$a2deedd6e$::jsonb, 4, $a930f5e7c$written$a930f5e7c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acc513feb$51e7f557-b703-41f1-85f4-39e22b6e3d23$acc513feb$::uuid, $aecc7950a$**Asymptotic notations** (c, c<sub>1</sub>, c<sub>2</sub>, n<sub>0</sub> positive constants):

| Notation | Mathematical definition | Meaning |
|---|---|---|
| f(n) = O(g(n)) | ∃ c, n<sub>0</sub>: 0 ≤ f(n) ≤ c·g(n) ∀ n ≥ n<sub>0</sub> | upper bound |
| f(n) = Ω(g(n)) | ∃ c, n<sub>0</sub>: 0 ≤ c·g(n) ≤ f(n) ∀ n ≥ n<sub>0</sub> | lower bound |
| f(n) = Θ(g(n)) | ∃ c<sub>1</sub>, c<sub>2</sub>, n<sub>0</sub>: c<sub>1</sub>g(n) ≤ f(n) ≤ c<sub>2</sub>g(n) ∀ n ≥ n<sub>0</sub> | tight bound |
| f(n) = o(g(n)) | ∀ c > 0 ∃ n<sub>0</sub>: 0 ≤ f(n) < c·g(n) ∀ n ≥ n<sub>0</sub> (lim f/g = 0) | strict upper |
| f(n) = ω(g(n)) | ∀ c > 0 ∃ n<sub>0</sub>: 0 ≤ c·g(n) < f(n) ∀ n ≥ n<sub>0</sub> (lim f/g = ∞) | strict lower |

**Increasing order of 10, √n, n, log n, 100/n:**

- 100/n → 0 as n grows: decreasing, O(1/n).
- 10 is constant: Θ(1).
- log n grows, but slower than any power of n.
- √n = n<sup>0.5</sup> < n.

**100/n < 10 < log n < √n < n**$aecc7950a$, $a8bb13531$Write all five definitions with quantifiers, then order the functions noting that 100/n actually decreases.$a8bb13531$, $a75c060db$[{"point": "Definitions of O, Ω, Θ", "marks": 2}, {"point": "o and ω", "marks": 0.5}, {"point": "Correct ordering with reasons", "marks": 1.5}]$a75c060db$::jsonb, 4, $a1d57c47c$written$a1d57c47c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4cf9329$0a38f74e-c56b-4b05-997e-d04024e5a73a$ab4cf9329$::uuid, $ae0881d15$**Recurrence:** c[i, j] = 0 if i = 0 or j = 0; c[i-1, j-1] + 1 if x<sub>i</sub> = y<sub>j</sub> (↖); otherwise max(c[i-1, j], c[i, j-1]) (↑ when c[i-1, j] ≥ c[i, j-1], else ←).

X = a b a b a a b a a (rows), Y = a a b a b a b b (columns):

| | | a | a | b | a | b | a | b | b |
|---|---|---|---|---|---|---|---|---|---|
| | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| a | 0 | ↖1 | ↖1 | ←1 | ↖1 | ←1 | ↖1 | ←1 | ←1 |
| b | 0 | ↑1 | ↑1 | ↖2 | ←2 | ↖2 | ←2 | ↖2 | ↖2 |
| a | 0 | ↖1 | ↖2 | ↑2 | ↖3 | ←3 | ↖3 | ←3 | ←3 |
| b | 0 | ↑1 | ↑2 | ↖3 | ↑3 | ↖4 | ←4 | ↖4 | ↖4 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑4 | ↖5 | ←5 | ←5 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑4 | ↖5 | ↑5 | ↑5 |
| b | 0 | ↑1 | ↑2 | ↖3 | ↑4 | ↖5 | ↑5 | ↖6 | ↖6 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑5 | ↖6 | ↑6 | ↑6 |
| a | 0 | ↖1 | ↖2 | ↑3 | ↖4 | ↑5 | ↖6 | ↑6 | ↑6 |

**Traceback** from c[9, 8] = 6, following the arrows and collecting the character at each ↖, gives

**LCS = a b a b a b**, length **6**.

> **Check:** X = **a b a b a** a **b** a a (positions 1-5 and 7), Y = a **a b a b a b** b (positions 2-7) ✓. Other LCSs of length 6 also exist (e.g. aababa, aabaab).

**Complexity:** Θ(mn) = Θ(9 × 8) table cells.$ae0881d15$, $a719f20a8$Fill all 72 cells with arrows, show the traceback path and state the length 6 and one LCS.$a719f20a8$, $ab862f510$[{"point": "Recurrence", "marks": 0.5}, {"point": "Correct DP table", "marks": 2}, {"point": "Traceback and LCS", "marks": 1.5}]$ab862f510$::jsonb, 4, $a56f1fd81$written$a56f1fd81$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a18b85698$a13f11a9-7f07-43fb-9e9c-c77f489d1f3b$a18b85698$::uuid, $ad37c69c1$The **upper diagonals** of an N × N matrix are the main diagonal (d = 0) and the diagonals above it (d = 1, ..., N - 1). Diagonal d contains the elements A[i][i + d] for i = 0, ..., N - 1 - d.

```c
#include <stdio.h>
#define N 4

void upperDiagonalSums(int A[N][N], int sum[N])
{
    for (int d = 0; d < N; d++) {          /* diagonal number  */
        sum[d] = 0;
        for (int i = 0; i + d < N; i++)    /* walk down diagonal d */
            sum[d] += A[i][i + d];
    }
}

int main(void)
{
    int A[N][N] = { {1, 2, 3, 4},
                    {5, 6, 7, 8},
                    {9, 10, 11, 12},
                    {13, 14, 15, 16} };
    int sum[N];
    upperDiagonalSums(A, sum);
    for (int d = 0; d < N; d++)
        printf("diagonal %d sum = %d\n", d, sum[d]);
    return 0;
}
```

**Output:** d = 0: 1 + 6 + 11 + 16 = 34; d = 1: 2 + 7 + 12 = 21; d = 2: 3 + 8 = 11; d = 3: 4.

**Execution time:** diagonal d has N - d elements, so the total number of additions is

N + (N - 1) + ... + 1 = N(N + 1)/2 = **Θ(N²)**,

which is optimal because every element on or above the main diagonal must be read. Extra space: the output array of size N.$ad37c69c1$, $af16e83fc$Index diagonal d as A[i][i+d]; count N - d elements per diagonal to get N(N+1)/2 = Θ(N²).$af16e83fc$, $aae79f425$[{"point": "Correct indexing of diagonals", "marks": 1.5}, {"point": "Program", "marks": 1.5}, {"point": "Execution time Θ(N²)", "marks": 1}]$aae79f425$::jsonb, 4, $a0fa9f076$written$a0fa9f076$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab89d536c$59146991-2d53-4aac-81af-9cd52a0e098a$ab89d536c$::uuid, $ad1f7076d$**Greedy by value/weight ratio:**

| Item | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| v | 5 | 15 | 10 | 7 | 6 | 20 | 3 |
| w | 2 | 3 | 4 | 6 | 1 | 4 | 1 |
| v/w | 2.5 | 5 | 2.5 | 1.17 | 6 | 5 | 3 |

Order: I5 (6), I2 (5), I6 (5), I7 (3), I1 (2.5), I3 (2.5), I4 (1.17).

| Item | Fraction | Weight | Capacity left | Value |
|---|---|---|---|---|
| I5 | 1 | 1 | 14 | 6 |
| I2 | 1 | 3 | 11 | 15 |
| I6 | 1 | 4 | 7 | 20 |
| I7 | 1 | 1 | 6 | 3 |
| I1 | 1 | 2 | 4 | 5 |
| I3 | 1 | 4 | 0 | 10 |
| I4 | 0 | 0 | 0 | 0 |

**Optimal solution:** x = (1, 1, 1, 0, 1, 1, 1), weight exactly 15, **maximum value = 59** (no fraction needed this time).

**Time:** O(n log n).$ad1f7076d$, $a2b034949$Compute ratios, sort, fill until capacity is used; state the x-vector and the value 59.$a2b034949$, $a7053ad29$[{"point": "Ratios and order", "marks": 1.5}, {"point": "Filling table", "marks": 1.5}, {"point": "Final solution and value", "marks": 1}]$a7053ad29$::jsonb, 4, $aea13dbe3$written$aea13dbe3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a38f68a6b$b2ba5b0a-d6f1-492d-989e-5b2a0bb7326b$a38f68a6b$::uuid, $af7281f1a$**Huffman construction** (frequencies A 24, B 8, C 10, D 12, E 6; total 60):

| Step | Merge two smallest | New node |
|---|---|---|
| 1 | E:6 + B:8 | 14 |
| 2 | C:10 + D:12 | 22 |
| 3 | 14 + 22 | 36 |
| 4 | A:24 + 36 | 60 |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748300/focus_fox/pyq_answers/daa/b2ba5b0a-1.png)
*Huffman tree (left = 0, right = 1)*

| Char | Freq | Code | Bits |
|---|---|---|---|
| A | 24 | 0 | 24 |
| B | 8 | 101 | 24 |
| C | 10 | 110 | 30 |
| D | 12 | 111 | 36 |
| E | 6 | 100 | 18 |
| | 60 | | **132** |

Average length = 132/60 = **2.2 bits per character** (fixed-length code needs 3).

**File of 60,000 characters** (the frequencies scaled by 1000): 60,000 × 2.2 = **132,000 bits** with Huffman, versus 180,000 bits with a 3-bit fixed code (26.7 % saving).

> **Note:** "60,000 bits" is read as a file of 60,000 characters. If it means a file that takes 60,000 bits in the 3-bit fixed code (20,000 characters), Huffman needs 20,000 × 2.2 = 44,000 bits.$af7281f1a$, $ac2f3cc50$Build the tree from the two smallest frequencies, list codes and bits, then scale by the file size.$ac2f3cc50$, $a4941ac4b$[{"point": "Tree construction", "marks": 1.5}, {"point": "Codes", "marks": 1}, {"point": "Total bits for the file", "marks": 1.5}]$a4941ac4b$::jsonb, 4, $a0527b6d3$written$a0527b6d3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4127909f$78eb870e-0298-4655-97b5-13c10ea48504$a4127909f$::uuid, $a46bc375e$**Idea:** replace A[i] with the last element A[n], shrink the heap, and restore the heap property at i. The new key may be **larger** than its parent (move up) or **smaller** than a child (move down), never both.

```
HEAP-DELETE(A, i)
1  if i > A.heap-size  error "invalid index"
2  key = A[A.heap-size]                  // last element
3  A.heap-size = A.heap-size - 1
4  if i <= A.heap-size                   // i was not the last position
5      if key > A[i]
6          HEAP-INCREASE-KEY(A, i, key)   // sift up
7      else
8          A[i] = key
9          MAX-HEAPIFY(A, i)              // sift down

HEAP-INCREASE-KEY(A, i, key)
1  A[i] = key
2  while i > 1 and A[PARENT(i)] < A[i]
3      exchange A[i] with A[PARENT(i)];  i = PARENT(i)
```

**Running time:** either the sift-up (HEAP-INCREASE-KEY) or the sift-down (MAX-HEAPIFY) runs, each along one path of height ⌊log n⌋: **O(log n)**.

**Example:** A = 20, 15, 14, 10, 13, 8, 5, 7, 9, 12, 11; HEAP-DELETE(A, 9) (value 9): key = 11 moves to position 9; its parent A[4] = 10 < 11 → swap; parent A[2] = 15 > 11 → stop. Result: 20, 15, 14, 11, 13, 8, 5, 7, 10, 12.

> **Note:** The figure attached to this question in the source (a weighted graph with vertices P, Q, R, S, T, U) belongs to the shortest-path question, not to HEAP-DELETE; it is not needed here.$a46bc375e$, $aca873e05$Handle both directions (up if the moved key is larger than the parent, otherwise MAX-HEAPIFY down) and justify O(log n) by the tree height.$aca873e05$, $a1e185890$[{"point": "Replace with last element idea", "marks": 1}, {"point": "Algorithm handling both directions", "marks": 2}, {"point": "O(log n) justification", "marks": 1}]$a1e185890$::jsonb, 4, $ad2837ba0$written$ad2837ba0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac2138ba7$9eb0b520-99e0-4cba-beb9-552d0991becc$ac2138ba7$::uuid, $a61732e82$All weights are non-negative → **Dijkstra's algorithm** from P. Data structures: distance array d[], predecessor array π[], set S of finished vertices and a min-priority queue Q keyed by d.

**Trace:**

| Step | Extracted (added to S) | d[P] | d[Q] | d[R] | d[S] | d[T] | d[U] |
|---|---|---|---|---|---|---|---|
| 0 | - | 0 | ∞ | ∞ | ∞ | ∞ | ∞ |
| 1 | P | **0** | 1 | ∞ | 6 | 7 | ∞ |
| 2 | Q | | **1** | 2 | 5 | 7 | ∞ |
| 3 | R | | | **2** | 4 | 7 | 3 |
| 4 | U | | | | 4 | 7 | **3** |
| 5 | S | | | | **4** | 7 | |
| 6 | T | | | | | **7** | |

**Data structures when U is added to the shortest-path set (step 4):**

```
S (finished)     = {P, Q, R, U}
Q (priority q.)  = {S: 4, T: 7}
d[]              = P:0  Q:1  R:2  S:4  T:7  U:3
π[]              = P:NIL  Q:P  R:Q  S:R  T:P  U:R
```

![Shortest-path tree from P](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748278/focus_fox/pyq_answers/daa/9eb0b520-1.png)
*Shortest-path tree from P*

**Shortest paths from P:**

| Vertex | Distance | Path |
|---|---|---|
| Q | 1 | P → Q |
| R | 2 | P → Q → R |
| S | 4 | P → Q → R → S |
| T | 7 | P → T |
| U | 3 | P → Q → R → U |$a61732e82$, $a5289e1a8$Show d and π after each extraction and explicitly write S, Q, d and π at the moment U is extracted, as asked.$a5289e1a8$, $a05e8fa5f$[{"point": "Choice of Dijkstra and initialisation", "marks": 0.5}, {"point": "Step-by-step table", "marks": 1.5}, {"point": "Data structures when U is added", "marks": 1}, {"point": "Final paths", "marks": 1}]$a05e8fa5f$::jsonb, 4, $aac8a4724$written$aac8a4724$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0ff515b5$0197e9b6-d3ee-4c8f-899e-9f6f9ae8d07c$a0ff515b5$::uuid, $afd4743a8$A **disjoint-set forest** represents each set as a rooted tree; each node points to its parent and the root is the set's representative. Two heuristics make it fast.

**1. Union by rank.** Each root keeps a **rank** (an upper bound on the tree height). UNION makes the root of **smaller rank** point to the root of larger rank; if the ranks are equal, either becomes the root and its rank increases by 1. This keeps trees shallow (height ≤ log n).

```
MAKE-SET(x):   x.p = x;  x.rank = 0
UNION(x, y):   LINK(FIND-SET(x), FIND-SET(y))
LINK(x, y)
1  if x.rank > y.rank
2      y.p = x
3  else x.p = y
4      if x.rank == y.rank
5          y.rank = y.rank + 1
```

**2. Path compression.** During FIND-SET(x), make **every node on the path** from x to the root point directly to the root, so later finds are almost O(1).

```
FIND-SET(x)
1  if x != x.p
2      x.p = FIND-SET(x.p)      // recursive: compress the path
3  return x.p
```

**Example:**
- MAKE-SET(a), MAKE-SET(b), MAKE-SET(c), MAKE-SET(d): all rank 0.
- UNION(d, b) → LINK(d, b): equal ranks → d.p = b, rank(b) = 1.
- UNION(c, a) → LINK(c, a): equal ranks → c.p = a, rank(a) = 1.
- UNION(b, a) → LINK(b, a): equal ranks 1 → b.p = a, rank(a) = 2. Tree: a → {b → {d}, c}.
- FIND-SET(d): path d → b → a; compression sets d.p = a.

![Path compression](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748176/focus_fox/pyq_answers/daa/0197e9b6-1.png)
*Tree before FIND-SET(d)*

![Path compression result](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748179/focus_fox/pyq_answers/daa/0197e9b6-2.png)
*After FIND-SET(d): d now points directly to the root a*

**Complexity:** with both heuristics, m operations on n elements take **O(m α(n))** time, where α is the inverse Ackermann function (α(n) ≤ 4 for all practical n), i.e. practically linear. Used in Kruskal's MST algorithm.$afd4743a8$, $a6f5efbe2$Give LINK with rank comparison and the recursive FIND-SET with compression, a small example, and the O(m α(n)) bound.$a6f5efbe2$, $a985f3fc0$[{"point": "Union by rank", "marks": 1.5}, {"point": "Path compression", "marks": 1.5}, {"point": "Example and complexity", "marks": 1}]$a985f3fc0$::jsonb, 4, $abdf5644a$written$abdf5644a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a660be143$943e8ecd-d288-4ad8-816b-62ba430ef9e3$a660be143$::uuid, $a55e5dfeb$**Assumption:** the CGPAs are stored in a **max-heap** A[1..N] (each node also stores the student's roll number).

- **H (highest CGPA)** is at the root A[1]: **0 comparisons**.
- **L (lowest CGPA)** must be a **leaf** (any internal node has a smaller child), and the leaves are exactly A[⌊N/2⌋ + 1 .. N], i.e. ⌈N/2⌉ elements. Find the minimum among them.

```
FIND-H-L(A, N)
1  H = A[1]                               // root of max-heap
2  L = A[floor(N/2) + 1]
3  for i = floor(N/2) + 2 to N            // scan the leaves only
4      if A[i].cgpa < L.cgpa
5          L = A[i]
6  return (H.roll, L.roll)
```

**Exact number of comparisons:** the leaf scan compares ⌈N/2⌉ - 1 times, the root needs none:

**C(N) = ⌈N/2⌉ - 1** (for example N = 10 → 4 comparisons; N = 11 → 5).

This is optimal for a heap: any of the ⌈N/2⌉ leaves could be the minimum, and finding the minimum of k unordered values needs k - 1 comparisons. (Scanning the whole array would need N - 1 comparisons; treating it as an unordered array to find both max and min would need about 3N/2 - 2.)

> **Note:** If the heap is a min-heap, swap the roles: L is the root (0 comparisons) and H is the maximum among the leaves (⌈N/2⌉ - 1 comparisons).$a55e5dfeb$, $a72446fe4$Use the heap structure: max at the root (free) and min among the ⌈N/2⌉ leaves; state the exact count ⌈N/2⌉ - 1.$a72446fe4$, $a79e2e675$[{"point": "Locating H at the root", "marks": 1}, {"point": "Locating L among leaves", "marks": 1.5}, {"point": "Algorithm and exact count ⌈N/2⌉ - 1", "marks": 1.5}]$a79e2e675$::jsonb, 4, $a20cf0e93$written$a20cf0e93$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac8f5a7e2$3c231177-0c9c-4767-9dfc-666919a45a19$ac8f5a7e2$::uuid, $a4aed2e82$**Huffman steps** (merge the two smallest each time):

| Step | Queue (ascending) | Merge | New node |
|---|---|---|---|
| 1 | A 0.1, B 0.1, D 0.3, C 0.4 | A + B | 0.2 |
| 2 | (AB) 0.2, D 0.3, C 0.4 | (AB) + D | 0.5 |
| 3 | C 0.4, (ABD) 0.5 | C + (ABD) | 0.9 (root) |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748219/focus_fox/pyq_answers/daa/3c231177-1.png)
*Huffman tree (left = 0, right = 1)*

**Codes:** C = 0, A = 100, B = 101, D = 11.

> **Note:** The given frequencies add up to 0.9, not 1; Huffman's algorithm only needs relative weights, so this does not change the code.

**Encoding 10 A, 5 B, 15 C, 2 D (32 symbols):**

| Symbol | Count | Huffman bits | Fixed 2-bit bits |
|---|---|---|---|
| A | 10 | 10 × 3 = 30 | 20 |
| B | 5 | 5 × 3 = 15 | 10 |
| C | 15 | 15 × 1 = 15 | 30 |
| D | 2 | 2 × 2 = 4 | 4 |
| **Total** | 32 | **64 bits** | **64 bits** |

**Comparison:** for this particular string both codes need **64 bits**, so neither is better here. The string's letter counts (A and B are common, D is rare) do not follow the probabilities the code was built for. For data that follows the given distribution, Huffman is better: its average length is (0.1·3 + 0.1·3 + 0.4·1 + 0.3·2)/0.9 = 1.6/0.9 ≈ **1.78 bits/symbol** against 2 bits for the fixed code.$a4aed2e82$, $a9f908f8c$Show each merge step, then compute bits for the given string with both codes; note that the totals tie (64 = 64) and explain why.$a9f908f8c$, $a4a43299c$[{"point": "Huffman construction steps", "marks": 1.5}, {"point": "Codes", "marks": 0.5}, {"point": "Bits for the string", "marks": 1}, {"point": "Comparison with fixed code", "marks": 1}]$a4a43299c$::jsonb, 4, $a240e957f$written$a240e957f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7ab0767e$af11e009-f326-4eb4-a652-5fc8437154ac$a7ab0767e$::uuid, $a64f74f8c$> **Note:** The figure of the directed graph (vertices A..G) is missing from the question. The method is shown on an **assumed** graph with edges A→B, A→C, B→D, B→E, C→F, C→G, E→F; apply the same steps to the actual figure.

**BFS from A** (queue, visit level by level, neighbours in alphabetical order):

| Dequeue | Enqueue | Queue |
|---|---|---|
| A | B, C | B C |
| B | D, E | C D E |
| C | F, G | D E F G |
| D, E, F, G | - (F already seen) | empty |

BFS order: **A, B, C, D, E, F, G**; F is reached at level 2 (path A → C → F).

**DFS from A** (stack / recursion, go as deep as possible):

A → B → D (dead end) → back to B → E → F (dead end) → back ... → C → G.

DFS order: **A, B, D, E, F, C, G**.

**Which reaches F sooner (best case)?**
- **BFS** visits vertices in order of their distance (number of edges) from A, so it reaches F after visiting all vertices closer than F; it always finds F by a **shortest path** (fewest edges).
- **DFS** may reach F sooner **in the best case** if F lies on the first branch DFS explores (e.g. if C were the first neighbour of A, DFS would visit A, C, F at the third step), but in a bad case it explores a whole deep branch first.

So in the best case **DFS** can reach a deep vertex like F after only depth(F) + 1 visits, whereas BFS must first visit every vertex at smaller depth; BFS guarantees the shortest path, DFS does not. Both take O(V + E) overall.$a64f74f8c$, $a8dd83971$Show the queue for BFS and the stack/recursion for DFS, list both orders, and argue using levels (BFS) versus following one branch deep (DFS).$a8dd83971$, $acbabb43c$[{"point": "BFS traversal", "marks": 1.5}, {"point": "DFS traversal", "marks": 1.5}, {"point": "Comparison for reaching F", "marks": 1}]$acbabb43c$::jsonb, 4, $a0480dc93$written$a0480dc93$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09389245$c5e67c06-42ef-4ce7-ab25-9875e0c9b17c$a09389245$::uuid, $a86c97a70$p = ⟨2, 3, 4, 5, 6⟩. m[i, j] = min over i ≤ k < j of { m[i, k] + m[k+1, j] + p<sub>i-1</sub>p<sub>k</sub>p<sub>j</sub> }.

```
m[1,2] = 2·3·4 = 24      m[2,3] = 3·4·5 = 60      m[3,4] = 4·5·6 = 120
m[1,3] = min(k=1: 0 + 60 + 2·3·5 = 90,   k=2: 24 + 0 + 2·4·5 = 64)        = 64  (k=2)
m[2,4] = min(k=2: 0 + 120 + 3·4·6 = 192, k=3: 60 + 0 + 3·5·6 = 150)       = 150 (k=3)
m[1,4] = min(k=1: 0 + 150 + 2·3·6 = 186,
             k=2: 24 + 120 + 2·4·6 = 192,
             k=3: 64 + 0 + 2·5·6 = 124)                                   = 124 (k=3)
```

| m[i,j] | j=1 | j=2 | j=3 | j=4 |
|---|---|---|---|---|
| i=1 | 0 | 24 | 64 | 124 |
| i=2 | - | 0 | 60 | 150 |
| i=3 | - | - | 0 | 120 |
| i=4 | - | - | - | 0 |

| s[i,j] | j=2 | j=3 | j=4 |
|---|---|---|---|
| i=1 | 1 | 2 | 3 |
| i=2 | - | 2 | 3 |
| i=3 | - | - | 3 |

s[1,4] = 3 → (A<sub>1</sub>A<sub>2</sub>A<sub>3</sub>)A<sub>4</sub>; s[1,3] = 2 → (A<sub>1</sub>A<sub>2</sub>)A<sub>3</sub>.

**Optimal order: (((A<sub>1</sub>A<sub>2</sub>)A<sub>3</sub>)A<sub>4</sub>)** with **124** scalar multiplications (24 + 2·4·5 = 40 + 2·5·6 = 60 → 24 + 40 + 60 = 124 ✓).$a86c97a70$, $a7ceb60b6$Compute each m[i,j] showing all k, then read the parenthesization from the s table.$a7ceb60b6$, $a23f0fc30$[{"point": "Recurrence and m table", "marks": 2}, {"point": "s table", "marks": 1}, {"point": "Optimal parenthesization and cost", "marks": 1}]$a23f0fc30$::jsonb, 4, $af3b257e4$written$af3b257e4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7391708e$a067a0b8-bb92-4f57-be6f-8f3fcb7897d8$a7391708e$::uuid, $aa7d86ad4$**Approach:** compute the LCS table by dynamic programming, trace back one LCS, and count the 'T' characters on the way (each ↖ step adds a character of the LCS).

```
COUNT-T-IN-LCS(X[1..n], Y[1..n])
1  for i = 0 to n:  c[i][0] = 0
2  for j = 0 to n:  c[0][j] = 0
3  for i = 1 to n
4      for j = 1 to n
5          if X[i] == Y[j]
6              c[i][j] = c[i-1][j-1] + 1
7          else
8              c[i][j] = max(c[i-1][j], c[i][j-1])
9  // trace back one LCS and count 'T'
10 i = n;  j = n;  countT = 0
11 while i > 0 and j > 0
12     if X[i] == Y[j]
13         if X[i] == 'T'  countT = countT + 1
14         i = i - 1;  j = j - 1
15     else if c[i-1][j] >= c[i][j-1]
16         i = i - 1
17     else  j = j - 1
18 return countT
```

**Example:** X = A T C T G A T, Y = T G C A T A T (n = 7).

```
c[7][7] = 5; traceback collects (in reverse) T, A, T, C, T
LCS = T C T A T     (X: positions 2,3,4,6,7;  Y: positions 1,3,5,6,7)
countT = 3
```

**Time:** Θ(n²) for the table + O(n) traceback = **Θ(n²)**; space Θ(n²).

> **Note:** Different LCSs can contain different numbers of T's. If the question wants the **maximum** possible number of T's among all LCSs, keep a second table t[i][j] = maximum T-count among LCSs of X<sub>1..i</sub>, Y<sub>1..j</sub>: when x<sub>i</sub> = y<sub>j</sub>, t[i][j] = t[i-1][j-1] + [x<sub>i</sub> = 'T']; otherwise take t from whichever neighbour(s) have the larger c value (the max of both on a tie). Same Θ(n²) time.$aa7d86ad4$, $a5962663e$Build the c table, trace back while counting T; mention that the count may depend on which LCS is chosen.$a5962663e$, $a25095ed8$[{"point": "LCS DP table", "marks": 1.5}, {"point": "Traceback with T count", "marks": 1.5}, {"point": "Complexity / tie discussion", "marks": 1}]$a25095ed8$::jsonb, 4, $a05e2d4f7$written$a05e2d4f7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5ad7719d$fab24ef5-00a4-499b-9978-08d722d5e696$a5ad7719d$::uuid, $a4652704b$### Handling NP-complete problems

No polynomial algorithm is known, so in practice we:
1. **Approximation algorithms:** polynomial time with a guaranteed ratio (e.g. 2-approximation for vertex cover, MST-based 2-approx for metric TSP).
2. **Heuristics / meta-heuristics:** greedy, local search, genetic algorithms, simulated annealing: fast, usually good, no guarantee.
3. **Exact exponential algorithms with pruning:** backtracking and branch-and-bound (e.g. 0/1 knapsack, TSP) solve moderate sizes.
4. **Pseudo-polynomial DP:** e.g. 0/1 knapsack in O(nW) when numbers are small.
5. **Special cases / restricted inputs:** 2-SAT, trees, bipartite or planar graphs often become polynomial.
6. **Randomised and parameterised algorithms:** fixed-parameter tractable methods (e.g. vertex cover in O(2<sup>k</sup>n)).

### Insertion sort on A = [5, 3, 1, 8, 4, 2]

| Pass (key) | Shifted | Array after pass |
|---|---|---|
| j=2 (3) | 5 | 3 5 \| 1 8 4 2 |
| j=3 (1) | 5, 3 | 1 3 5 \| 8 4 2 |
| j=4 (8) | none | 1 3 5 8 \| 4 2 |
| j=5 (4) | 8, 5 | 1 3 4 5 8 \| 2 |
| j=6 (2) | 8, 5, 4, 3 | 1 2 3 4 5 8 |

**Sorted:** 1, 2, 3, 4, 5, 8 (9 shifts in total = number of inversions).$a4652704b$, $aa9a8b819$List several strategies with an example each, then show the array after every insertion-sort pass.$aa9a8b819$, $ad48a6a73$[{"point": "Ways of handling NP-complete problems", "marks": 2}, {"point": "Insertion sort trace", "marks": 2}]$ad48a6a73$::jsonb, 4, $a0ba220c2$written$a0ba220c2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0f590954$c29d3343-381d-498f-b3b4-2a7cf4005b6a$a0f590954$::uuid, $ac02d002f$```
RECURSIVE-INSERTION-SORT(A, n)
1  if n <= 1
2      return                              // one element is sorted
3  RECURSIVE-INSERTION-SORT(A, n - 1)      // sort A[1..n-1]
4  key = A[n]                              // insert A[n]
5  i = n - 1
6  while i > 0 and A[i] > key
7      A[i + 1] = A[i]
8      i = i - 1
9  A[i + 1] = key
```

**Recurrence:** sorting n - 1 elements recursively, then inserting A[n] takes up to n - 1 comparisons/shifts (Θ(n) worst case, Θ(1) best case):

```
T(n) = Θ(1)                 if n = 1
T(n) = T(n - 1) + Θ(n)      if n > 1    (worst case)
```

**Solution (iteration):**

```
T(n) = T(n-1) + cn = T(n-2) + c(n-1) + cn = ...
     = T(1) + c(2 + 3 + ... + n) = c(n(n+1)/2 - 1) + Θ(1) = Θ(n^2)
```

Worst case **Θ(n²)**; best case (sorted input) T(n) = T(n - 1) + Θ(1) = **Θ(n)**, the same as the iterative version. Recursion depth is n, so it uses Θ(n) stack space.$ac02d002f$, $a9728ace5$Write the recursion first, then the insertion loop; give T(n) = T(n-1) + Θ(n) and solve it.$a9728ace5$, $adb0e997e$[{"point": "Recursive procedure", "marks": 2}, {"point": "Recurrence", "marks": 1}, {"point": "Solution Θ(n²)", "marks": 1}]$adb0e997e$::jsonb, 4, $a1033c2e8$written$a1033c2e8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7605d778$149354b9-a565-4232-945c-e32199ab3804$a7605d778$::uuid, $a7ce71410$Given: S is NP-complete, **Q ≤<sub>p</sub> S** and **S ≤<sub>p</sub> R**.

**About R: R is NP-hard.**
- S is NP-complete, so every problem L ∈ NP satisfies L ≤<sub>p</sub> S.
- Polynomial reductions compose (transitivity): L ≤<sub>p</sub> S ≤<sub>p</sub> R ⇒ L ≤<sub>p</sub> R.
- So every NP problem reduces to R: R is **NP-hard**. Since R is not known to be in NP, we cannot call it NP-complete (it would be NP-complete only if R ∈ NP).

**About Q: Q is no harder than S, i.e. Q ∈ NP** (it could be in P or NP-complete).
- Q ≤<sub>p</sub> S means a polynomial algorithm for S would give one for Q.
- Because S ∈ NP, Q is decidable by "reduce to S, then use S's polynomial verifier", so Q is in fact in NP. We cannot say Q is NP-hard or NP-complete: reducing Q *to* a hard problem gives only an upper bound on Q's difficulty.

| Problem | What follows |
|---|---|
| Q | in NP (could be P or NPC); **not necessarily** NP-hard |
| R | **NP-hard**; NP-complete only if R ∈ NP |

> **Note:** The statement "Q not known to be in NP" conflicts slightly with Q ≤<sub>p</sub> S, which by itself places Q in NP; the standard (GATE) answer is simply "R is NP-hard".$a7ce71410$, $ab344d9fa$Use transitivity of reductions for R (NP-hard) and remember that reducing Q to a hard problem says nothing about Q being hard.$ab344d9fa$, $aa305d784$[{"point": "R is NP-hard with justification", "marks": 2}, {"point": "Q class with justification", "marks": 2}]$aa305d784$::jsonb, 4, $ae3e41a1c$written$ae3e41a1c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f4a54ae$7bc52ae2-38e7-40e4-8098-e2b30f41689c$a5f4a54ae$::uuid, $a2f837e5c$**NP-complete problem:** a decision problem L is NP-complete if
1. **L ∈ NP** (a proposed solution can be verified in polynomial time), and
2. **L is NP-hard:** every problem in NP is polynomial-time reducible to L (L' ≤<sub>p</sub> L for all L' ∈ NP).

**Examples:** SAT and 3-SAT, CLIQUE, VERTEX-COVER, HAMILTONIAN-CYCLE, TSP (decision), SUBSET-SUM, 0/1 KNAPSACK (decision), GRAPH 3-COLOURING.

![P, NP and NP-complete](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748251/focus_fox/pyq_answers/daa/7bc52ae2-1.png)
*P, NP and NP-complete (assuming P ≠ NP)*

**How could P = NP be proved or disproved?**
- **To prove P = NP:** give a polynomial-time algorithm for **any one** NP-complete problem (e.g. 3-SAT). Since all NP problems reduce to it, all of NP would be in P.
- **To disprove (P ≠ NP):** prove a super-polynomial **lower bound** for some NP problem, i.e. show that no polynomial algorithm can exist for, say, SAT. No such proof is known; P vs NP is an open problem.

**If some NP-complete problem L has a polynomial-time solution:** for every problem L' ∈ NP there is a polynomial reduction f with x ∈ L' ⟺ f(x) ∈ L. Solving L' = compute f(x) (polynomial) + run the polynomial algorithm for L on f(x) (polynomial in |f(x)|, which is polynomial in |x|). So every NP problem is in P, i.e. **P = NP**, and then every NP-complete problem is solvable in polynomial time.$a2f837e5c$, $a822b034e$Give both conditions of NP-completeness, explain that one polynomial algorithm for an NPC problem implies P = NP via the reductions, and note that P vs NP is open.$a822b034e$, $a849a5c45$[{"point": "Definition with two conditions", "marks": 1}, {"point": "Examples", "marks": 0.5}, {"point": "Proving / disproving P = NP", "marks": 1}, {"point": "Implication of a polynomial NPC algorithm", "marks": 1.5}]$a849a5c45$::jsonb, 4, $a0579230a$written$a0579230a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a034d0080$235a4252-b42c-440a-ac6e-7d22fe30309f$a034d0080$::uuid, $a8d0b0d0d$- **P (polynomial time):** decision problems solvable by a deterministic algorithm in O(n<sup>k</sup>) time.
  *Examples:* sorting (O(n log n)), searching, shortest path (Dijkstra), MST (Kruskal/Prim), LCS (O(mn)), matrix-chain (O(n³)).
- **NP (non-deterministic polynomial time):** decision problems whose "yes" answers can be **verified** in polynomial time given a certificate.
  *Examples:* all of P, plus SUBSET-SUM (certificate: the subset, check its sum), HAMILTONIAN-CYCLE (certificate: the cycle), 3-COLOURING.
- **NPC (NP-complete):** problems in NP to which **every** NP problem reduces in polynomial time; the hardest problems in NP.
  *Examples:* SAT (Cook-Levin), 3-SAT, CLIQUE, VERTEX-COVER, TSP (decision), 0/1 KNAPSACK (decision).

![P, NP and NPC](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748195/focus_fox/pyq_answers/daa/235a4252-1.png)
*Relationship of P, NP and NPC (assuming P ≠ NP)*

| | P | NP | NPC |
|---|---|---|---|
| Solve in poly time | yes | not known | not known |
| Verify in poly time | yes | yes | yes |
| Example | MST | subset sum | 3-SAT |

**Relationships:** P ⊆ NP, NPC ⊆ NP; if any NPC problem is in P then P = NP. Whether P = NP is unknown.$a8d0b0d0d$, $acfc1157d$Use "solvable vs verifiable in polynomial time", give at least one example per class with a one-line reason, and draw the Venn diagram.$acfc1157d$, $a7d30b633$[{"point": "P with example", "marks": 1}, {"point": "NP with example", "marks": 1}, {"point": "NPC with example", "marks": 1}, {"point": "Relationship / diagram", "marks": 1}]$a7d30b633$::jsonb, 4, $a0fddffc7$written$a0fddffc7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac1ae5356$ab6b97cc-d8e0-4a1a-8f7e-5328b06dc8b0$ac1ae5356$::uuid, $a3334a290$**Idea:** sort the array, then scan with two pointers from both ends; equal elements are grouped so that every pair is reported.

```
ALL-PAIRS-SUM(A[1..n], z)
1  MERGE-SORT(A, 1, n)                       // O(n log n)
2  i = 1;  j = n
3  while i < j
4      s = A[i] + A[j]
5      if s < z       i = i + 1
6      else if s > z  j = j - 1
7      else                                  // s == z
8          if A[i] == A[j]                   // all of A[i..j] are equal
9              report each of the C(j-i+1, 2) pairs among A[i..j];  break
10         a = 1; while A[i+a] == A[i]: a = a + 1     // count copies of A[i]
11         b = 1; while A[j-b] == A[j]: b = b + 1     // count copies of A[j]
12         report the a·b pairs (A[i], A[j])
13         i = i + a;  j = j - b
14 return
```

**Example:** A = 1, 5, 7, -1, 5, z = 6 → sorted -1, 1, 5, 5, 7.

```
i=-1, j=7 : 6 = z -> pair (-1, 7); i -> 1, j -> 5(second)
i=1,  j=5 : 6 = z -> 1 appears once, 5 appears twice -> pairs (1,5), (1,5)
i -> 5, j -> 5(first): i >= j stop
Pairs: (-1, 7), (1, 5), (1, 5)
```

**Complexity:** sorting O(n log<sub>2</sub> n); the scan moves i forward or j backward at every step, so it is O(n) plus the number of pairs reported. Total **O(n log<sub>2</sub> n)** (plus output size).

(Alternative: for each A[i], binary-search z - A[i] in A[i+1..n]: n × O(log n) = O(n log n).)$a3334a290$, $a065afa04$Sort, then two-pointer scan; explain why each pointer move is safe and give O(n log n) overall.$a065afa04$, $abb8625cd$[{"point": "Sorting step", "marks": 1}, {"point": "Two-pointer algorithm with duplicates", "marks": 2}, {"point": "Complexity", "marks": 1}]$abb8625cd$::jsonb, 4, $aa371f007$written$aa371f007$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a24cb41ac$9090561b-c9bc-41f1-8916-097542e899df$a24cb41ac$::uuid, $a02941c06$For a fixed i, j takes 1, i, i², ... while j < n, so the inner loop runs ⌈log<sub>i</sub> n⌉ times.

```
total = Σ_{i=2}^{n-1} ceil(log_i n) = Σ_{i=2}^{n-1} ceil(ln n / ln i)
```

- For i ≥ √n the inner loop runs only **2** times (j = 1, i), and there are about n such i: about 2n.
- For i < √n there are only √n values of i, each ≤ log<sub>2</sub> n iterations: O(√n log n).

Total = 2n + O(√n log n) = **Θ(n)**. (Counted: n = 10<sup>4</sup> → 20139 iterations ≈ 2n.)$a02941c06$, $a9835f76e$Split the outer range at √n: most i give only 2 inner iterations, so the sum is linear, not n log n.$a9835f76e$, null, 1, $a5da634fa$written$a5da634fa$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9724ffc$ad9a5091-429c-4784-97a2-c9a7b0349714$aa9724ffc$::uuid, $acd34b6f6$n = 5, s = 0. The outer loop runs for i = 2, 3, 4.

| i | j values (j < 5) | s added | s |
|---|---|---|---|
| 2 | 1, 2, 4 | 7 | 7 |
| 3 | 1, 3 | 4 | 11 |
| 4 | 1, 4 | 5 | 16 |

**fun(5) returns 16.**$acd34b6f6$, $a8971d636$Trace j for each i carefully, stopping when j reaches n.$a8971d636$, null, 1, $aeec57a10$written$aeec57a10$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4d554b1c$2faed42e-118f-4bee-9f07-753f56de1240$a4d554b1c$::uuid, $a72ebff58$Worst case ≈ n² operations (taking the constant as 1):

```
operations = 100^2 = 10^4
time       = 10^4 / 10^6 s = 10^-2 s = 0.01 s = 10 ms
```

**About 10 milliseconds** (for c·n² operations it is c × 10 ms).$a72ebff58$, $a32581ae1$Compute n², divide by the speed, and give the unit.$a32581ae1$, null, 2, $a07f3a360$written$a07f3a360$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae953fb4a$a783aa70-83c4-4e57-81a7-88d0b8843fa6$ae953fb4a$::uuid, $ab1277221$**Divide and conquer:** solve a problem by
1. **Divide:** splitting it into smaller sub-problems of the same kind;
2. **Conquer:** solving the sub-problems recursively (directly when small);
3. **Combine:** merging the sub-solutions into the solution of the original problem.

Running time follows T(n) = aT(n/b) + D(n) + C(n).

**Problems:** merge sort, quick sort, binary search, finding max and min, Strassen's matrix multiplication, closest pair of points, Karatsuba multiplication.$ab1277221$, $ad9b94f7f$Name the three steps and list three or more problems.$ad9b94f7f$, null, 2, $a832017e5$written$a832017e5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6794d40f$0cb70f7c-eeef-4d40-b2a1-bc2e94cdfe77$a6794d40f$::uuid, $afb6ed707$We need c > 0 and n<sub>0</sub> such that 3n³ + 2n² ≤ c·n³ for all n ≥ n<sub>0</sub>.

For n ≥ 1, n² ≤ n³, so

3n³ + 2n² ≤ 3n³ + 2n³ = 5n³.

Choose **c = 5, n<sub>0</sub> = 1**: 0 ≤ f(n) ≤ 5n³ for all n ≥ 1. Hence **f(n) = O(n³)**. ∎$afb6ed707$, $a6cc8f23d$Bound each lower-order term by n³ and state c and n0 explicitly.$a6cc8f23d$, null, 2, $a6affe5f9$written$a6affe5f9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a855a1398$08dc9f6e-6fda-48c9-be7a-3ae121f1e60a$a855a1398$::uuid, $a2b2fe5a9$a = 16, b = 4, f(n) = n. n<sup>log<sub>4</sub>16</sup> = n².

f(n) = n = O(n<sup>2-ε</sup>) with ε = 1 → **Case 1**.

**T(n) = Θ(n²).**$a2b2fe5a9$, $a3ae8361b$Compute log_4 16 = 2 and compare with f(n) = n.$a3ae8361b$, null, 1, $a23d07f9a$written$a23d07f9a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac370ac03$de7d3fa9-487f-4473-b72f-51a77ee0f665$ac370ac03$::uuid, $a4ee3973d$**Θ(n)** (more precisely ⌈n/2⌉ - 1 comparisons).

In a max-heap every internal node is larger than its children, so the smallest element must be a **leaf**. The leaves are A[⌊n/2⌋ + 1 .. n], about n/2 elements in no particular order, so we scan them: ⌈n/2⌉ - 1 comparisons = Θ(n).$a4ee3973d$, $a4003fb70$Restrict the search to the leaves but note it is still linear.$a4003fb70$, null, 1, $a75c2d182$written$a75c2d182$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae7ebd761$d6b54389-0171-4ce8-b674-ff5a57c1f545$ae7ebd761$::uuid, $a60a653d1$A heap is a **complete binary tree** of height h: levels 0..h-1 are full and level h has between 1 and 2<sup>h</sup> nodes. So

```
minimum nodes: (1 + 2 + ... + 2^(h-1)) + 1 = 2^h
maximum nodes:  1 + 2 + ... + 2^h        = 2^(h+1) - 1  <  2^(h+1)
=> 2^h <= n < 2^(h+1)
=> h <= log2 n < h + 1
=> h = floor(log2 n)
```

∎ (e.g. n = 10: 2<sup>3</sup> ≤ 10 < 2<sup>4</sup> → height 3.)$a60a653d1$, $aab6debd6$Bound n between 2^h and 2^(h+1) - 1 and take logarithms.$aab6debd6$, null, 2, $a6715afcd$written$a6715afcd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3373bee2$da7c4a26-9d80-4765-bd57-d48c783c4c3f$a3373bee2$::uuid, $a94bc63e7$Each call makes **two** recursive calls on n - 1 plus constant work:

T(n) = 2T(n - 1) + c, T(1) = c.

```
T(n) = 2T(n-1) + c = 4T(n-2) + 2c + c = ... = 2^(n-1) T(1) + c(2^(n-1) - 1)
     = c(2^n - 1)
```

**T(n) = Θ(2<sup>n</sup>).** (The function returns 2<sup>n-1</sup>; storing recursive(n-1) once would make it Θ(n).)

![Recursion tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748341/focus_fox/pyq_answers/daa/da7c4a26-1.png)
*Recursion tree: the number of calls doubles at every level*$a94bc63e7$, $a6dc83d00$Write T(n) = 2T(n-1) + c and solve to 2^n - 1 calls.$a6dc83d00$, null, 2, $a2e77a7db$written$a2e77a7db$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a98499ded$13018484-e09b-41c0-883a-59693acff8a6$a98499ded$::uuid, $ab10a9bb4$**Inserting 10, 3, 5, 4, 3, 2, 9, 8 one by one** (add at the next leaf, sift up while smaller than the parent):

```
10            -> 10
3  (< 10 swap) -> 3 10
5             -> 3 10 5
4  (< 10 swap) -> 3 4 5 10
3  (< 4 swap)  -> 3 3 5 10 4
2  (< 5, < 3)  -> 2 3 3 10 4 5
9             -> 2 3 3 10 4 5 9
8  (< 10 swap) -> 2 3 3 8 4 5 9 10
```

**Min-heap: 2, 3, 3, 8, 4, 5, 9, 10.**

![Min-heaps](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748187/focus_fox/pyq_answers/daa/13018484-1.png)
*Min-heap built by insertion (left) and by BUILD-MIN-HEAP (right)*

(BUILD-MIN-HEAP on the whole array gives 2, 3, 5, 4, 3, 10, 9, 8, which is also a valid min-heap.)$ab10a9bb4$, $adeb674f3$Show each insertion with its sift-up and draw the final tree; state which construction method you used.$adeb674f3$, null, 2, $aa1e95e3a$written$aa1e95e3a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9de5c996$857653d4-814b-458a-8b09-432bac95f9e3$a9de5c996$::uuid, $a3afd97ae$T(n) = 2T(√n) + log n, T(1) = 1.

**Change of variable:** n = 2<sup>m</sup> (m = log<sub>2</sub> n), S(m) = T(2<sup>m</sup>):

```
T(2^m) = 2 T(2^(m/2)) + m
S(m)   = 2 S(m/2) + m
```

**Master theorem for S:** a = 2, b = 2, f(m) = m = Θ(m<sup>log<sub>2</sub>2</sup>) → **Case 2** → S(m) = Θ(m log m).

**Back-substitute** m = log n:

**T(n) = Θ(log n · log log n).**

**Recursion-tree check:** level i has 2<sup>i</sup> nodes of argument n<sup>1/2<sup>i</sup></sup>, each costing log n / 2<sup>i</sup>, so each level costs log n; there are log log n levels → log n · log log n ✓. (Numerically T(n)/(log n · log log n) = 1.25, 1.17, 1.125 for log n = 16, 64, 256, tending to 1.)$a3afd97ae$, $a97d9ed7d$Substitute n = 2^m to get S(m) = 2S(m/2) + m, apply case 2, and convert back.$a97d9ed7d$, $ae177e8f2$[{"point": "Change of variables", "marks": 2}, {"point": "Solving S(m) = Θ(m log m)", "marks": 2}, {"point": "Final answer", "marks": 1}]$ae177e8f2$::jsonb, 5, $acd5f4d13$written$acd5f4d13$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af1e857b6$86157b37-32ca-4dc3-b32d-77e3110b6293$af1e857b6$::uuid, $a25814bc2$### (i) T(n) = 3T(n - 2) + n

This is a **decreasing (subtract-and-conquer)** recurrence T(n) = aT(n - b) + f(n) with a = 3, b = 2, f(n) = n = O(n<sup>k</sup>), k = 1.

Master theorem for decreasing functions: if a > 1, T(n) = O(n<sup>k</sup> a<sup>n/b</sup>).

```
T(n) = O(n · 3^(n/2))
```

(Unrolling: T(n) = n + 3(n - 2) + 9(n - 4) + ... ; the 3<sup>n/2</sup> leaves dominate, so in fact T(n) = Θ(3<sup>n/2</sup>) = Θ((√3)<sup>n</sup>), which is within the O(n·3<sup>n/2</sup>) bound.)

### (ii) T(n) = 4T(n/2) + n²

Dividing recurrence: a = 4, b = 2, n<sup>log<sub>2</sub>4</sup> = n², f(n) = n² = Θ(n<sup>log<sub>b</sub>a</sup>) → **Case 2**:

```
T(n) = Θ(n^2 log n)
```$a25814bc2$, $a6822fbc9$Use the subtract-and-conquer version for (i) (a > 1 gives a^(n/b)) and the standard case 2 for (ii).$a6822fbc9$, $aee405ea2$[{"point": "(i) identify decreasing form and apply a > 1 case", "marks": 2.5}, {"point": "(ii) case 2 → Θ(n² log n)", "marks": 2.5}]$aee405ea2$::jsonb, 5, $a896fd616$written$a896fd616$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0459331c$80a96fc4-199f-473b-a45e-02d6d35373fb$a0459331c$::uuid, $a10daf818$T(n) = T(n/10) + T(9n/10) + n.

![Recursion tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748253/focus_fox/pyq_answers/daa/80a96fc4-1.png)
*Recursion tree for T(n) = T(n/10) + T(9n/10) + n*

- Every complete level costs exactly n (n/10 + 9n/10 = n, and so on); incomplete lower levels cost < n.
- **Shortest root-to-leaf path** (always n/10): **log<sub>10</sub> n** levels.
- **Longest path** (always 9n/10): **log<sub>10/9</sub> n** levels.

```
T(n) >= n · log_10 n              = Ω(n log n)
T(n) <= n · (log_{10/9} n + 1)    = O(n log n)
```

**T(n) = Θ(n log n).**

> **Note:** This is quick sort's recurrence for a constant 1 : 9 split, showing that any constant-proportion split still gives Θ(n log n) (with a larger constant: log<sub>10/9</sub> n ≈ 6.6 log<sub>2</sub> n).$a10daf818$, $a73b1d677$Show level costs equal n, compute shortest and longest depths, and bound T(n) from both sides.$a73b1d677$, $a3262d825$[{"point": "Recursion tree with level costs", "marks": 2}, {"point": "Depth bounds", "marks": 1.5}, {"point": "Θ(n log n)", "marks": 1.5}]$a3262d825$::jsonb, 5, $aceccfdbb$written$aceccfdbb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab543a9f3$ac5da1e0-1671-4779-993c-9a0245a734b7$ab543a9f3$::uuid, $a1f3a9435$**Recursive linear search:** compare the key with the first element of the current range; if not found, search the rest.

```
REC-LINEAR-SEARCH(A, i, n, key)       // search A[i..n]
1  if i > n
2      return -1                       // not found
3  if A[i] == key
4      return i                        // found
5  return REC-LINEAR-SEARCH(A, i + 1, n, key)
```

Initial call: REC-LINEAR-SEARCH(A, 1, n, key).

**Recurrence** (worst case: key absent or at the end), with m = number of remaining elements:

```
T(0) = c0
T(m) = T(m - 1) + c      for m >= 1     (one comparison + one call)
```

**Iterative (back-substitution) method:**

```
T(m) = T(m-1) + c
     = T(m-2) + 2c
     = T(m-3) + 3c
     ...
     = T(m-k) + kc
put k = m:
T(m) = T(0) + mc = c0 + cm
```

So the worst case is **T(n) = cn + c<sub>0</sub> = Θ(n)**; the best case (key at A[1]) is Θ(1). Recursion depth is up to n, so the stack uses Θ(n) space (the iterative version needs O(1)).$a1f3a9435$, $af2a22e5b$Write the base cases (empty range, found), the recurrence T(n) = T(n-1) + c and unroll it k times before setting k = n.$af2a22e5b$, $a5ba781f2$[{"point": "Recursive algorithm", "marks": 2}, {"point": "Recurrence", "marks": 1}, {"point": "Iterative solution Θ(n)", "marks": 2}]$a5ba781f2$::jsonb, 5, $a0246dfe5$written$a0246dfe5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6de72be1$1102a569-3741-4f75-bd69-084e77345fdf$a6de72be1$::uuid, $a0108cf06$**Greedy job sequencing:** sort jobs by decreasing profit; put each job in the latest free slot ≤ its deadline; reject it if no such slot exists.

| Job | J1 | J2 | J3 | J4 | J5 | J6 | J7 |
|---|---|---|---|---|---|---|---|
| Profit | 3 | 5 | 20 | 18 | 1 | 6 | 30 |
| Deadline | 1 | 3 | 4 | 3 | 2 | 1 | 2 |

Sorted by profit: J7 (30), J3 (20), J4 (18), J6 (6), J2 (5), J1 (3), J5 (1). Maximum deadline = 4 → slots 1..4.

| Job | Deadline | Slot tried | Result | Slots [1, 2, 3, 4] |
|---|---|---|---|---|
| J7 | 2 | 2 | assigned | [-, J7, -, -] |
| J3 | 4 | 4 | assigned | [-, J7, -, J3] |
| J4 | 3 | 3 | assigned | [-, J7, J4, J3] |
| J6 | 1 | 1 | assigned | [J6, J7, J4, J3] |
| J2 | 3 | 3, 2, 1 full | rejected | |
| J1 | 1 | 1 full | rejected | |
| J5 | 2 | 2, 1 full | rejected | |

**Optimal schedule:** J6 → J7 → J4 → J3 (time slots 1, 2, 3, 4).

**Maximum profit = 6 + 30 + 18 + 20 = 74.**

**Complexity:** O(n log n) sorting + O(n · d<sub>max</sub>) slot search = O(n²) worst case.$a0108cf06$, $a839393e5$Sort by profit, show the slot array after each job, and list rejected jobs; the final order is by slot, not by profit.$a839393e5$, $aef437a85$[{"point": "Greedy method", "marks": 1}, {"point": "Step-by-step slot assignment", "marks": 2.5}, {"point": "Schedule and profit 74", "marks": 1.5}]$aef437a85$::jsonb, 5, $a9b37fddd$written$a9b37fddd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6c657087$b3159b70-be27-422d-9fd3-402d0b922971$a6c657087$::uuid, $a366b5116$**Ternary search** divides the sorted range [l, r] into three parts with two probes m1 and m2:

```
TERNARY-SEARCH(A, l, r, key)
1  if l > r  return -1
2  m1 = l + floor((r - l) / 3)
3  m2 = r - floor((r - l) / 3)
4  if A[m1] == key  return m1
5  if A[m2] == key  return m2
6  if key < A[m1]
7      return TERNARY-SEARCH(A, l, m1 - 1, key)          // first third
8  else if key > A[m2]
9      return TERNARY-SEARCH(A, m2 + 1, r, key)          // last third
10 else
11     return TERNARY-SEARCH(A, m1 + 1, m2 - 1, key)     // middle third
```

**Search for 13 in A = {2, 3, 5, 6, 8, 9, 12, 13, 14}** (indices 1..9):

| Call | l | r | m1 (A[m1]) | m2 (A[m2]) | Decision |
|---|---|---|---|---|---|
| 1 | 1 | 9 | 1 + 8/3 = 3 (5) | 9 - 8/3 = 7 (12) | 13 > 12 → search [8, 9] |
| 2 | 8 | 9 | 8 + 1/3 = 8 (13) | 9 - 0 = 9 (14) | A[m1] = 13 → **found** |

**Key 13 is found at index 8** after 2 calls (3 element comparisons with the probes).

**Complexity:** T(n) = T(n/3) + c → Θ(log<sub>3</sub> n). Although there are fewer levels than binary search (log<sub>3</sub> n vs log<sub>2</sub> n), each level makes up to 4 comparisons, so the worst-case comparisons ≈ 4 log<sub>3</sub> n ≈ 2.52 log<sub>2</sub> n > 2 log<sub>2</sub> n of binary search: ternary search is not faster in practice.$a366b5116$, $a65db64ba$Give the two-probe algorithm with the three recursive cases, trace l, r, m1, m2 for key 13, and state Θ(log n).$a65db64ba$, $a6afcbef7$[{"point": "Ternary search algorithm", "marks": 2.5}, {"point": "Trace for key 13", "marks": 2}, {"point": "Complexity remark", "marks": 0.5}]$a6afcbef7$::jsonb, 5, $af9b07ca9$written$af9b07ca9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26916372$d862f257-0b6c-4afe-b2e1-e40e5ada3cc5$a26916372$::uuid, $aa5a8c322$| Aspect | Quick sort | Insertion sort |
|---|---|---|
| Design technique | Divide and conquer (partition around a pivot) | Incremental (insert into sorted prefix) |
| Best case | Θ(n log n) (balanced partitions) | **Θ(n)** (already sorted) |
| Average case | **Θ(n log n)** (≈ 1.39 n log<sub>2</sub> n comparisons) | Θ(n²) (≈ n²/4 comparisons) |
| Worst case | Θ(n²) (sorted / reverse-sorted input with first/last pivot) | Θ(n²) (reverse-sorted input) |
| Recurrence | T(n) = T(q) + T(n - q - 1) + Θ(n) | T(n) = T(n - 1) + O(n) |
| Extra space | O(log n) average stack (O(n) worst) | O(1) |
| Stable | No | Yes |
| Adaptive (fast on nearly sorted data) | No (may even hit the worst case) | Yes, Θ(n + inversions) |
| Best for | Large, random data | Small (n ≲ 10-20) or nearly sorted data |

**Performance discussion:**
- For large random arrays, quick sort's Θ(n log n) average makes it far faster: n = 10<sup>6</sup> needs about 2.8 × 10<sup>7</sup> comparisons versus about 2.5 × 10<sup>11</sup> for insertion sort.
- On sorted or nearly sorted input the roles reverse: insertion sort runs in linear time, while quick sort with a fixed end pivot degrades to Θ(n²). Randomised or median-of-three pivots avoid this.
- Insertion sort has tiny constant factors, so practical quick sort implementations switch to insertion sort for small sub-arrays (hybrid sorting, as in introsort).$aa5a8c322$, $a7edd7920$Compare best/average/worst cases, space and stability in a table, then explain which input favours which algorithm.$a7edd7920$, $a224ae84d$[{"point": "Time complexity comparison (3 cases)", "marks": 2}, {"point": "Space, stability, adaptivity", "marks": 1.5}, {"point": "Discussion of when each is better", "marks": 1.5}]$a224ae84d$::jsonb, 5, $a506b40d9$written$a506b40d9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7e5dceba$d6710a5c-bab9-4b7a-9bb5-b7af80192d99$a7e5dceba$::uuid, $a321f5440$**Greedy by value/weight ratio** (fractional knapsack is optimal with this rule).

| Item | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| V | 7 | 15 | 10 | 7 | 6 | 18 | 3 |
| W | 2 | 3 | 5 | 7 | 1 | 5 | 1 |
| V/W | 3.5 | 5 | 2 | 1 | 6 | 3.6 | 3 |

Order: I5 (6), I2 (5), I6 (3.6), I1 (3.5), I7 (3), I3 (2), I4 (1).

| Item | Fraction | Weight | Capacity left | Value |
|---|---|---|---|---|
| I5 | 1 | 1 | 15 | 6 |
| I2 | 1 | 3 | 12 | 15 |
| I6 | 1 | 5 | 7 | 18 |
| I1 | 1 | 2 | 5 | 7 |
| I7 | 1 | 1 | 4 | 3 |
| I3 | 4/5 | 4 | 0 | 8 |
| I4 | 0 | 0 | 0 | 0 |

**Optimal solution:** x = (1, 1, 4/5, 0, 1, 1, 1), total weight 16, **maximum value = 57**.

**Time:** O(n log n) (sorting by ratio).$a321f5440$, $ad666d055$Show the ratio table, the order, and the capacity after each item; the last item is taken fractionally.$ad666d055$, $ad12435f2$[{"point": "Ratios and order", "marks": 1.5}, {"point": "Greedy filling", "marks": 2}, {"point": "Solution vector and value 57", "marks": 1.5}]$ad12435f2$::jsonb, 5, $afec64457$written$afec64457$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3c990a03$3c0a7360-0605-4fae-b5af-c020b447fdff$a3c990a03$::uuid, $a029673f4$Both are **divide-and-conquer** sorts, but they put the work in different places.

| Aspect | Quick sort | Merge sort |
|---|---|---|
| Divide step | PARTITION around a pivot: Θ(n) work | Split at the middle: Θ(1) |
| Combine step | nothing (sub-arrays already in place) | MERGE two sorted halves: Θ(n) |
| Recurrence | T(n) = T(q) + T(n - q - 1) + Θ(n) | T(n) = 2T(n/2) + Θ(n) |
| Best case | Θ(n log n) | Θ(n log n) |
| Average case | Θ(n log n) (≈ 1.39 n log<sub>2</sub> n comparisons) | Θ(n log n) |
| Worst case | **Θ(n²)** (most unbalanced splits, e.g. sorted input with last-element pivot) | **Θ(n log n)** guaranteed |
| Extra space | **O(log n)** stack on average (in place), O(n) worst case | **Θ(n)** auxiliary array |
| Stability | **Not stable** (long-distance swaps) | **Stable** (equal keys taken from the left half first) |
| Locality / constants | excellent cache behaviour, small constants | extra copying |
| Linked lists / external data | poor | excellent (sequential access) |

**Trade-offs:**
- **Speed vs guarantee:** quick sort is usually faster in practice, but only merge sort guarantees Θ(n log n). Randomised pivots or median-of-three make quick sort's worst case very unlikely; introsort switches to heap sort to guarantee O(n log n).
- **Memory vs guarantee:** quick sort sorts in place; merge sort needs Θ(n) extra memory, which matters for large arrays.
- **Stability:** when records must keep the relative order of equal keys (e.g. sorting by marks, then by name), merge sort is preferred.

> **Example:** sorting 10<sup>7</sup> integers in RAM → quick sort (fast, in place). Sorting a 100 GB file on disk or a linked list, or when stability is needed → merge sort.$a029673f4$, $ad1a6278d$Compare time (all three cases), space and stability in a table, then explain when each wins.$ad1a6278d$, $abedf9583$[{"point": "Time complexity comparison", "marks": 2}, {"point": "Space comparison", "marks": 1}, {"point": "Stability", "marks": 1}, {"point": "Trade-off discussion", "marks": 1}]$abedf9583$::jsonb, 5, $a4f96621c$written$a4f96621c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af287e146$480d7efb-4ff8-4a9f-8c77-2c09c96a2a97$af287e146$::uuid, $ad015eba4$**Selection sort:** in pass i, find the minimum of A[i..n] and swap it into position i.

```
SELECTION-SORT(A, n)                              cost   times
1  for i = 1 to n - 1                             c1     n
2      min = i                                    c2     n - 1
3      for j = i + 1 to n                         c3     Σ_{i=1}^{n-1} (n - i + 1)
4          if A[j] < A[min]                       c4     Σ_{i=1}^{n-1} (n - i)
5              min = j                            c5     Σ_{i=1}^{n-1} t_i   (0 <= t_i <= n - i)
6      exchange A[i] with A[min]                  c6     n - 1
```

Σ<sub>i=1</sub><sup>n-1</sup>(n - i) = (n - 1) + (n - 2) + ... + 1 = **n(n - 1)/2**, and Σ(n - i + 1) = n(n - 1)/2 + (n - 1).

```
T(n) = c1 n + (c2 + c6)(n - 1) + c3 [n(n-1)/2 + (n-1)] + c4 n(n-1)/2 + c5 Σ t_i
```

- **Best case** (sorted input, line 5 never runs, t<sub>i</sub> = 0): T(n) = (c<sub>3</sub> + c<sub>4</sub>)/2 · n² + ... = an² + bn + c = **Θ(n²)**.
- **Worst case** (line 5 runs every time, t<sub>i</sub> = n - i): adds c<sub>5</sub> n(n - 1)/2, still **Θ(n²)**.
- **Average case:** Θ(n²).

The number of **comparisons is always n(n - 1)/2**, independent of the input; the number of **swaps is at most n - 1** (useful when writes are expensive).

> **Example:** 64, 25, 12, 22, 11 → 11 25 12 22 64 → 11 12 25 22 64 → 11 12 22 25 64 → 11 12 22 25 64.

Selection sort is in place (O(1) space) but not stable in its usual swap form.$ad015eba4$, $a4e79dc56$Give the cost/times column for every line, sum the inner loop to n(n-1)/2, and note that best, average and worst cases are all Θ(n²).$a4e79dc56$, $a2f1e7384$[{"point": "Algorithm", "marks": 1.5}, {"point": "Step-count table", "marks": 1.5}, {"point": "Summation and Θ(n²) for all cases", "marks": 2}]$a2f1e7384$::jsonb, 5, $a658467b0$written$a658467b0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a96943ff4$2a247b07-749c-4f7d-9036-cc9383a6b3ab$a96943ff4$::uuid, $a6d09aa9b$```
MIN-HEAPIFY(A, i)
1  l = 2i;  r = 2i + 1;  smallest = i
2  if l <= A.heap-size and A[l] < A[smallest]  smallest = l
3  if r <= A.heap-size and A[r] < A[smallest]  smallest = r
4  if smallest != i
5      exchange A[i] with A[smallest]
6      MIN-HEAPIFY(A, smallest)

BUILD-MIN-HEAP(A, n)
1  A.heap-size = n
2  for i = floor(n/2) downto 1          // leaves are already heaps
3      MIN-HEAPIFY(A, i)
```

**A = 5, 7, 8, 2, 1, 0, 3, 9, 4, 5, 6** (n = 11, so i runs from ⌊11/2⌋ = 5 down to 1):

| i | A[i] | Children | Action | Array after |
|---|---|---|---|---|
| 5 | 1 | 5, 6 | none | 5 7 8 2 1 0 3 9 4 5 6 |
| 4 | 2 | 9, 4 | none | 5 7 8 2 1 0 3 9 4 5 6 |
| 3 | 8 | 0, 3 | swap with 0 (pos 6); pos 6 is a leaf | 5 7 0 2 1 8 3 9 4 5 6 |
| 2 | 7 | 2, 1 | swap with 1 (pos 5); then 7 vs 5, 6 → swap with 5 (pos 10) | 5 1 0 2 5 8 3 9 4 7 6 |
| 1 | 5 | 1, 0 | swap with 0 (pos 3); then 5 vs 8, 3 → swap with 3 (pos 7) | 0 1 3 2 5 8 5 9 4 7 6 |

![Input tree and min-heap](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748204/focus_fox/pyq_answers/daa/2a247b07-1.png)
*Input tree and the min-heap after BUILD-MIN-HEAP*

**Min-heap:** 0, 1, 3, 2, 5, 8, 5, 9, 4, 7, 6.

**Time complexity.** A simple bound is O(n log n) (n/2 calls × O(log n)). Tighter: a node at height h costs O(h), and there are at most ⌈n/2<sup>h+1</sup>⌉ nodes of height h:

```
T(n) = Σ_{h=0}^{floor(log n)} ceil(n / 2^(h+1)) · O(h)
     = O( n Σ_{h>=0} h / 2^h )
     = O( n · 2 )            since Σ h/2^h = 2
     = O(n)
```

So BUILD-MIN-HEAP runs in **Θ(n)** (linear) time.$a6d09aa9b$, $a277ecf34$Heapify from ⌊n/2⌋ down to 1 showing every swap, then derive the O(n) bound using the number of nodes per height and Σ h/2^h = 2.$a277ecf34$, $a91273a02$[{"point": "MIN-HEAPIFY and BUILD-MIN-HEAP algorithms", "marks": 1.5}, {"point": "Step-by-step construction", "marks": 2}, {"point": "O(n) derivation", "marks": 1.5}]$a91273a02$::jsonb, 5, $a8ff6ca0f$written$a8ff6ca0f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5998624e$ea9c2f36-5e0e-40f3-ad8a-23b3df730ff1$a5998624e$::uuid, $a1e90448a$**Huffman's algorithm:** repeatedly remove the two smallest frequencies from a min-priority queue and insert their sum.

| Step | Queue before | Merge | New node |
|---|---|---|---|
| 1 | e4, a5, c7, f12, d15, b25 | e4 + a5 | 9 |
| 2 | c7, 9, f12, d15, b25 | c7 + 9 | 16 |
| 3 | f12, d15, 16, b25 | f12 + d15 | 27 |
| 4 | 16, b25, 27 | 16 + b25 | 41 |
| 5 | 27, 41 | 27 + 41 | 68 (root) |

![Huffman decode tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748363/focus_fox/pyq_answers/daa/ea9c2f36-1.png)
*Huffman decode tree (left = 0, right = 1)*

| Char | Freq | Code | Length | Bits |
|---|---|---|---|---|
| a | 5 | 1011 | 4 | 20 |
| b | 25 | 11 | 2 | 50 |
| c | 7 | 100 | 3 | 21 |
| d | 15 | 01 | 2 | 30 |
| e | 4 | 1010 | 4 | 16 |
| f | 12 | 00 | 2 | 24 |
| | 68 | | | **161** |

Average code length = 161/68 ≈ **2.37 bits/character** (a fixed-length code needs 3 bits → 204 bits). The code is prefix-free, so the tree decodes any bit string unambiguously: start at the root, go left on 0 and right on 1, output the character at a leaf and restart.$a1e90448a$, $a8f6b92f8$Show the queue at each merge, draw the decode tree with 0/1 labels and tabulate the codes; total bits (161) is a good check.$a8f6b92f8$, $a41aa94fe$[{"point": "Merge steps", "marks": 2}, {"point": "Decode tree", "marks": 1.5}, {"point": "Codes", "marks": 1.5}]$a41aa94fe$::jsonb, 5, $a8c144a4b$written$a8c144a4b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2be6803b$bff58719-ba73-46e4-a103-2c68324ccc94$a2be6803b$::uuid, $abc203f96$Capacity M = 15 kg. Items: A (w 8, p 30), B (w 4, p 15), C (w 10, p 45). Ratios p/w: A 3.75, B 3.75, C 4.5.

**I. Greedy by profit (largest profit first): C, A, B**

| Item | Fraction | Weight | Left | Profit |
|---|---|---|---|---|
| C | 1 | 10 | 5 | 45 |
| A | 5/8 | 5 | 0 | 18.75 |
| B | 0 | 0 | 0 | 0 |

Total = **Rs 63.75**.

**II. Greedy by weight (lightest first): B, A, C**

| Item | Fraction | Weight | Left | Profit |
|---|---|---|---|---|
| B | 1 | 4 | 11 | 15 |
| A | 1 | 8 | 3 | 30 |
| C | 3/10 | 3 | 0 | 13.5 |

Total = **Rs 58.5**.

**III. Greedy by profit per unit weight: C (4.5), then A and B (3.75 each)**

| Item | Fraction | Weight | Left | Profit |
|---|---|---|---|---|
| C | 1 | 10 | 5 | 45 |
| A | 5/8 | 5 | 0 | 18.75 |
| B | 0 | 0 | 0 | 0 |

Total = **Rs 63.75** (taking B first instead gives 15 + 1/8 × 30 = 18.75 for the remaining 5 kg, the same total since A and B have equal ratios).

**Highest profit: cases I and III, Rs 63.75.** Case III (ratio) is the strategy that is **always** optimal for fractional knapsack; case I happens to coincide here only because the most profitable item C also has the best ratio.$abc203f96$, $a3dd893f2$Work out all three strategies in separate tables, compare the totals, and state that only the ratio rule is guaranteed optimal.$a3dd893f2$, $a9d83249c$[{"point": "Greedy by profit", "marks": 1.5}, {"point": "Greedy by weight", "marks": 1.5}, {"point": "Greedy by ratio", "marks": 1.5}, {"point": "Conclusion", "marks": 0.5}]$a9d83249c$::jsonb, 5, $a44afa902$written$a44afa902$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a196fdd03$e17401a6-4ac0-4664-949f-a2121c8459b6$a196fdd03$::uuid, $ad26ee8a7$```
MAX-HEAPIFY(A, i)                    // subtrees of i are max-heaps
1  l = 2i;  r = 2i + 1
2  if l <= A.heap-size and A[l] > A[i]  largest = l  else largest = i
3  if r <= A.heap-size and A[r] > A[largest]  largest = r
4  if largest != i
5      exchange A[i] with A[largest]
6      MAX-HEAPIFY(A, largest)

BUILD-MAX-HEAP(A, n)
1  A.heap-size = n
2  for i = floor(n/2) downto 1
3      MAX-HEAPIFY(A, i)
```

**Example:** A = 4, 1, 3, 2, 16, 9, 10, 14, 8, 7 (CLRS):

```
i=5 (16): ok             i=4 (2): swap with 14
i=3 (3): swap with 10    i=2 (1): swap 16, then 7
i=1 (4): swap 16, then 14, then 8
Max-heap: 16 14 10 8 7 9 3 2 4 1
```

**Time complexities:**
- **MAX-HEAPIFY:** T(n) ≤ T(2n/3) + Θ(1) (a child's subtree has at most 2n/3 nodes) → **O(log n)**, i.e. O(h) for a node of height h.
- **BUILD-MAX-HEAP:** n/2 calls × O(log n) gives O(n log n), but the tight bound is

```
Σ_{h=0}^{floor(log n)} ceil(n/2^(h+1)) · O(h) = O(n Σ h/2^h) = O(2n) = O(n)
```

  so BUILD-MAX-HEAP is **Θ(n)**.
- (Building by n successive HEAP-INSERTs costs O(n log n).)$ad26ee8a7$, $a7bb28f49$Write MAX-HEAPIFY and BUILD-MAX-HEAP, then give O(log n) for heapify and the tight O(n) for building using the per-height node count.$a7bb28f49$, $a4e0d73ad$[{"point": "MAX-HEAPIFY", "marks": 1.5}, {"point": "BUILD-MAX-HEAP", "marks": 1.5}, {"point": "Time complexities with O(n) derivation", "marks": 2}]$a4e0d73ad$::jsonb, 5, $a5da4653a$written$a5da4653a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa6c5ba90$37c1cb9d-51ca-4c49-92c6-a96296f68b3a$aa6c5ba90$::uuid, $ae19afe34$**Answer: (B)** 0 ≤ c<sub>1</sub>g(n) ≤ f(n) ≤ c<sub>2</sub>g(n) for all n ≥ n<sub>0</sub>, for **some** positive constants c<sub>1</sub>, c<sub>2</sub>, n<sub>0</sub>.

The definition of Θ requires the *existence* of such constants, not that the inequality holds for every choice (C), and the constants need not be fixed in advance (A states no quantifier). E.g. 3n + 2 = Θ(n) with c<sub>1</sub> = 3, c<sub>2</sub> = 5, n<sub>0</sub> = 1, but not with c<sub>2</sub> = 1.$ae19afe34$, $a4125ce27$The key word is "there exist" (some) constants.$a4125ce27$, null, 1, $a6240f20a$written$a6240f20a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b7eeaea$f933546f-e399-452d-a1db-be0f170c1e1d$a9b7eeaea$::uuid, $a19deae38$Take log<sub>2</sub> of each: log f4 = 2 log n, log f2 = (log n)², log f3 = √n log n, log f1 = n.

2 log n < (log n)² < √n log n < n for large n, so

**f4 = n² < f2 = n<sup>log n</sup> < f3 = n<sup>√n</sup> < f1 = 2<sup>n</sup>.**$a19deae38$, $a04a6f46b$Compare logarithms of the functions.$a04a6f46b$, null, 1, $a273f540b$written$a273f540b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00c5c920$6cdf5660-d43a-4688-9131-8efc3823f121$a00c5c920$::uuid, $af16675f3$Taking logs base 2 (so 2<sup>log n</sup> = n):

| Function | Simplified |
|---|---|
| 2<sup>0.5 log n</sup> | √n |
| 2<sup>log n</sup> | n |
| n<sup>2 log 2</sup> | n² (log<sub>2</sub>2 = 1) |
| 2<sup>√n log n</sup> | n<sup>√n</sup> |
| 3n<sup>√n</sup> | Θ(n<sup>√n</sup>) |
| n! | ≈ (n/e)<sup>n</sup>√(2πn) |
| 2<sup>n log n</sup> | n<sup>n</sup> |

**Non-decreasing order:** 2<sup>0.5 log n</sup> < 2<sup>log n</sup> < n<sup>2 log 2</sup> < 2<sup>√n log n</sup> ≤ 3n<sup>√n</sup> < n! < 2<sup>n log n</sup>

(2<sup>√n log n</sup> and 3n<sup>√n</sup> are of the same order Θ(n<sup>√n</sup>).)

> **Note:** log is taken to base 2. With base-10 logs, n<sup>2 log 2</sup> ≈ n<sup>0.6</sup>, which would sit between √n and n.$af16675f3$, $af04a9786$Rewrite each as a power of n or 2 first; mention equal-order pairs.$af04a9786$, null, 1, $a8c54186d$written$a8c54186d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5ec8b8a2$9328025d-ddc1-492a-959c-16975fd7d58f$a5ec8b8a2$::uuid, $af71f3608$**The master method does not apply**, because it requires a ≥ 1 (here a = 1/2) and f(n) = 1/n is not asymptotically positive-growing in the required form.

Solving directly by unrolling (n = 2<sup>k</sup>): level i contributes (1/2)<sup>i</sup> · 1/(n/2<sup>i</sup>) = 1/n, for log n levels, plus T(1)/n, so T(n) = (log n + c)/n = **Θ((log n)/n)**.$af71f3608$, $a431b6673$State the a ≥ 1 condition; optionally solve by iteration.$a431b6673$, null, 1, $afbb61a17$written$afbb61a17$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0d035625$a24cc627-7fa4-4974-8857-8013e0c8af34$a0d035625$::uuid, $a2070d39d$**Answer: (d) I and IV only.**

- I: quick sort with the first/last element as pivot splits n into 0 and n - 1 on sorted input → Θ(n²). **True.**
- II: bubble sort with the usual early-exit flag makes one pass with no swaps → Θ(n). Considered **false**.
- III: merge sort is Θ(n log n) on every input. **False.**
- IV: insertion sort makes n - 1 comparisons and no shifts → Θ(n). **True.**$a2070d39d$, $a3cb1affe$Remember which algorithms are adaptive (insertion, flagged bubble) and which are not (merge).$a3cb1affe$, null, 1, $a76fb7ba4$written$a76fb7ba4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5a82cdef$f36d58f3-2f95-4271-a1ed-06fde2d2e09d$a5a82cdef$::uuid, $a27c8df39$Each call does a constant amount of work (comparisons, one multiplication x·x, possibly one more ·x) and makes **one** recursive call with n halved:

T(n) = T(⌊n/2⌋) + c for n ≥ 2, T(0) = T(1) = c.

By the master theorem (a = 1, b = 2, f = Θ(1), case 2): **T(n) = Θ(log n)**. KIIT(x, n) computes x<sup>n</sup> by repeated squaring.$a27c8df39$, $a5fa820cb$One recursive call on n/2 plus constant work gives Θ(log n).$a5fa820cb$, null, 1, $a4aeb4f11$written$a4aeb4f11$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ed1bd0a$9a6373d9-12d8-40c9-8a88-7e76e005ac52$a6ed1bd0a$::uuid, $a5cb75472$Merge the two smallest each time: n 7 + i 16 = 23; d 17 + x 20 = 37; 23 + e 25 = 48; 37 + 48 = 85.

The root's children are 37 (left, 0) and 48 (right, 1); x is the right child (1) of node 37.

**Huffman code of x = 01** (2 bits). (Full code: d = 00, x = 01, n = 100, i = 101, e = 11; with the opposite 0/1 convention x = 10, still 2 bits.)$a5cb75472$, $af353a901$Show the merge order; the code length of x (2) does not depend on the 0/1 convention.$af353a901$, null, 1, $adecdcc2f$written$adecdcc2f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab2ed4df8$3e38bb1f-3d93-4229-9690-9ad37e22f79e$ab2ed4df8$::uuid, $a9db550f0$**Answer: (b) Θ(n log n).**

The outer loop runs n times; the inner loop doubles j from 1 to n, running ⌊log<sub>2</sub> n⌋ + 1 times independently of i. So k = n(⌊log<sub>2</sub> n⌋ + 1) = Θ(n log n).$a9db550f0$, $aebda87f5$Inner loop count does not depend on i, so multiply.$aebda87f5$, null, 1, $a630bf110$written$a630bf110$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a666d6e48$47ae544e-6cda-4d41-ab0a-8fc602499883$a666d6e48$::uuid, $a669a9b36$A spanning tree of a graph with n vertices has **n - 1 edges**, so increasing every edge weight by 3 increases the total weight by

**3(n - 1)** units.

Every spanning tree increases by the same amount, so an MST remains an MST.$a669a9b36$, $a0e2f37c5$Use |E(tree)| = n - 1.$a0e2f37c5$, null, 1, $a0a07390f$written$a0a07390f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b162c4b$4b313e26-3f72-45f7-9ad1-ca5c183161ba$a1b162c4b$::uuid, $a5b70e382$**Answer: (iii)** G has multiple distinct MSTs, each of cost n - 1.

G is the complete graph K<sub>n</sub> with every edge of weight 1. Every spanning tree has n - 1 edges, so every spanning tree costs exactly n - 1 and is therefore an MST. K<sub>n</sub> has n<sup>n-2</sup> spanning trees (Cayley's formula), so for n ≥ 3 the MST is not unique; (iv) is false because all costs are equal.$a5b70e382$, $a620c2d96$All edges have equal weight, so every spanning tree is minimum.$a620c2d96$, null, 1, $aaa7cfe7d$written$aaa7cfe7d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3b61ef0a$45fe54a3-e9ac-42ff-972f-cf218b717721$a3b61ef0a$::uuid, $a9b305c89$**Answer: (d) Dynamic Programming.**

LCS has optimal substructure (c[i, j] depends on c[i-1, j-1], c[i-1, j], c[i, j-1]) and overlapping sub-problems, so a Θ(mn) table is filled bottom-up instead of the exponential recursion.$a9b305c89$, $af4f2fe27$Mention both DP properties.$af4f2fe27$, null, 1, $a4d558796$written$a4d558796$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61059b12$1256d1fd-7b35-4aab-adee-872c7963086a$a61059b12$::uuid, $aeda6e94e$BUILD-MAX-HEAP calls MAX-HEAPIFY for i = ⌊n/2⌋ down to 1: with n = 10, that is **5 calls** (i = 5, 4, 3, 2, 1).

The array 25, 17, 16, 12, 11, 9, 6, 4, 3, 2 is already a max-heap (25 ≥ 17, 16; 17 ≥ 12, 11; 16 ≥ 9, 6; 12 ≥ 4, 3; 11 ≥ 2), so no call swaps or recurses further. **Total = 5 calls.**$aeda6e94e$, $a3ddd8366$Count ⌊n/2⌋ top-level calls and check whether any swap triggers extra recursive calls.$a3ddd8366$, null, 1, $a7f957d58$written$a7f957d58$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a71302fab$dc585114-29d3-43b6-ac7a-d6886dd93a60$a71302fab$::uuid, $aa93c187e$**Answer: (c) Sorting method.**

The three standard methods of amortized analysis are the **aggregate** method, the **accounting** method and the **potential function** method; "sorting method" is not one of them.$aa93c187e$, $a06e63c3e$Name the three real methods.$a06e63c3e$, null, 1, $a94fd378a$written$a94fd378a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a9349ad$1c04847b-6aad-414c-bfd3-6cdf01ccfcd5$a0a9349ad$::uuid, $afd9cd437$Choosing the (n/5)-th smallest element as pivot always splits the array into parts of size n/5 and 4n/5:

T(n) = T(n/5) + T(4n/5) + O(n).

Every level of the recursion tree costs O(n) and the depth is log<sub>5/4</sub> n, so the worst case is **Θ(n log n)**.$afd9cd437$, $a9877c4d1$A constant-fraction split keeps the depth logarithmic.$a9877c4d1$, null, 1, $a6997eb2b$written$a6997eb2b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acfecccbc$3410162d-4abb-4c15-b265-50235e6bd189$acfecccbc$::uuid, $a2cf94ef0$| Las Vegas | Monte Carlo |
|---|---|
| Always gives the **correct** answer. | May give a **wrong** answer with small (bounded) probability. |
| Running time is random (good in expectation). | Running time is fixed / bounded. |
| Example: randomized quick sort, randomized select. | Example: Miller-Rabin primality test, Karger's min-cut, Freivalds' matrix check. |$a2cf94ef0$, $adb8829ea$Correctness vs running time is the key contrast; give one example each.$adb8829ea$, null, 1, $a9b2ab0ff$written$a9b2ab0ff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad71c0203$d8659bf7-5110-479c-9d42-fac38aba3349$ad71c0203$::uuid, $ad48a2ace$**Answer: (b) "Superstar" is NP-complete.**

- Shahrukh: 3-SAT ≤<sub>p</sub> Superstar, and 3-SAT is NP-complete, so Superstar is **NP-hard**.
- Salman: Superstar ≤<sub>p</sub> 3-SAT, and 3-SAT ∈ NP, so Superstar is **in NP**.

NP-hard + in NP = NP-complete.$ad48a2ace$, $aad22026f$Each reduction gives one of the two conditions for NP-completeness.$aad22026f$, null, 1, $a6cc74e56$written$a6cc74e56$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9658e4ae$5bd60836-0a9b-449b-adf0-e7f7d7a5a30c$a9658e4ae$::uuid, $a87120ed5$T(n) = 2T(n/2) + 4n, T(1) = 1. Let n = 2<sup>k</sup>.

```
T(n) = 2T(n/2) + 4n
     = 4T(n/4) + 4n + 4n
     = 8T(n/8) + 3·4n
     ...
     = 2^k T(n/2^k) + k·4n
     = n·T(1) + 4n log2 n
     = n + 4n log2 n
```

**Check:** T(2) = 2 + 8 = 10 ✓ (= 2 + 4·2·1); T(4) = 2·10 + 16 = 36 ✓ (= 4 + 32).

**T(n) = 4n log<sub>2</sub> n + n = Θ(n log n)** (master theorem case 2 agrees).$a87120ed5$, $aa11da691$Unroll to k = log n levels, each adding 4n, then add the n leaves.$aa11da691$, null, 2, $a6d80a251$written$a6d80a251$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f9bb268$18f6b3b6-0f50-4af3-8c3b-fb99267bb694$a1f9bb268$::uuid, $afb47e6f4$T(n) = T(n/3) + n<sup>4/3</sup> for n > 3, T(3) = 1.

**Recursion tree (a chain, one child per node):**

| Level | Size | Cost |
|---|---|---|
| 0 | n | n<sup>4/3</sup> |
| 1 | n/3 | (n/3)<sup>4/3</sup> = n<sup>4/3</sup> · 3<sup>-4/3</sup> |
| 2 | n/9 | n<sup>4/3</sup> · (3<sup>-4/3</sup>)² |
| i | n/3<sup>i</sup> | n<sup>4/3</sup> · r<sup>i</sup>, with r = 3<sup>-4/3</sup> ≈ 0.231 |

The depth is log<sub>3</sub>(n/3) = log<sub>3</sub>n - 1 (when the size reaches 3).

```
T(n) = n^(4/3) Σ_{i=0}^{log3 n - 2} r^i + T(3)
     < n^(4/3) · 1/(1 - r) + 1
     = n^(4/3) / (1 - 3^(-4/3)) + 1
     ≈ 1.30 n^(4/3)
```

**Upper bound: T(n) = O(n<sup>4/3</sup>)**; since T(n) ≥ n<sup>4/3</sup> (root alone), in fact **T(n) = Θ(n<sup>4/3</sup>)**. (Numerically T(3<sup>15</sup>)/n<sup>4/3</sup> ≈ 1.3006 = 1/(1 - 3<sup>-4/3</sup>) ✓.)

**Change of variable check:** with n = 3<sup>m</sup>, S(m) = T(3<sup>m</sup>) = S(m - 1) + 3<sup>4m/3</sup>, a geometric series dominated by its last term 3<sup>4m/3</sup> = n<sup>4/3</sup>. Master theorem case 3 (a = 1, b = 3, f = n<sup>4/3</sup> ≫ n<sup>0</sup>, regularity (1/3)<sup>4/3</sup> < 1) agrees.$afb47e6f4$, $aca22c8d0$Write the level costs as a decreasing geometric series with ratio 3^(-4/3) and bound it by the root term.$aca22c8d0$, $abfcdd80f$[{"point": "Recursion tree / level costs", "marks": 1.5}, {"point": "Geometric series sum", "marks": 1.5}, {"point": "Bound Θ(n^(4/3))", "marks": 1}]$abfcdd80f$::jsonb, 4, $add813f43$written$add813f43$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a07c0a151$2a41b8ee-dee8-4c58-9dcf-83e3222bed38$a07c0a151$::uuid, $ae34f94c9$**PARTITION (Lomuto, pivot = last element):**

```
PARTITION(A, p, r)
  x = A[r];  i = p - 1
  for j = p to r - 1
      if A[j] <= x
          i = i + 1;  swap A[i], A[j]
  swap A[i+1], A[r]
  return i + 1
```

**First call, PARTITION(A, 1, 9):** pivot x = 10. Every A[j] (98, 87, ..., 21) is > 10, so i stays 0 and nothing is swapped in the loop (8 comparisons). Finally swap A[1] ↔ A[9]:

A = {**10**, 87, 76, 65, 54, 43, 32, 21, 98}, q = 1 → left part empty, right part has 8 elements.

**Further calls (quick sort continues on the non-empty side):**

| Call | Pivot | Comparisons | Array after the call | Split |
|---|---|---|---|---|
| A[1..9] | 10 | 8 | 10, 87, 76, 65, 54, 43, 32, 21, 98 | 0 : 8 |
| A[2..9] | 98 | 7 | 10, 87, 76, 65, 54, 43, 32, 21, 98 | 7 : 0 |
| A[2..8] | 21 | 6 | 10, 21, 76, 65, 54, 43, 32, 87, 98 | 0 : 6 |
| A[3..8] | 87 | 5 | 10, 21, 76, 65, 54, 43, 32, 87, 98 | 5 : 0 |
| A[3..7] | 32 | 4 | 10, 21, 32, 65, 54, 43, 76, 87, 98 | 0 : 4 |
| A[4..7] | 76 | 3 | 10, 21, 32, 65, 54, 43, 76, 87, 98 | 3 : 0 |
| A[4..6] | 43 | 2 | 10, 21, 32, 43, 54, 65, 76, 87, 98 | 0 : 2 |
| A[5..6] | 65 | 1 | 10, 21, 32, 43, 54, 65, 76, 87, 98 | 1 : 0 |

Every call puts the pivot at one end, so each split is **0 : n-1** (worst case).

**Recurrence:**

T(n) = T(0) + T(n-1) + Θ(n) = T(n-1) + cn

T(n) = c(n + (n-1) + ... + 2) + T(1) = c·n(n+1)/2 - c + Θ(1)

**T(n) = Θ(n²).** For this array: 8 + 7 + ... + 1 = **36 comparisons** = n(n-1)/2.$ae34f94c9$, $aac90edb4$Show the pivot, i and the final swap for the first call, state that every split is 0 : n-1, and solve T(n) = T(n-1) + Θ(n).$aac90edb4$, $a40f75561$[{"point": "PARTITION procedure", "marks": 1}, {"point": "Step-by-step partitioning", "marks": 1.5}, {"point": "Recurrence and Θ(n²)", "marks": 1.5}]$a40f75561$::jsonb, 4, $adab0d62d$written$adab0d62d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a20bf1079$bf302ee5-1ed1-4c39-bb86-c253b4bf7401$a20bf1079$::uuid, $a6b8ee88b$**Choice: insertion sort.**

**Justification:** when resorting starts, the first n - k elements are already sorted and only the last k ≤ 20 elements are new. Insertion sort keeps A[1..j-1] sorted and inserts A[j] into it. For the old, already sorted elements the inner loop stops at once (1 comparison each). Each new element moves left past at most n elements. So the work is about n + 20n = O(n), against O(n log n) for merge, heap or quick sort. Quick sort with a last-element pivot is even Θ(n²) on nearly sorted input. Insertion sort is also **in place**, **stable** and **adaptive**.

**Algorithm:**

```
INSERTION-SORT(A, n)
  for j = 2 to n
      key = A[j]
      i = j - 1
      while i >= 1 and A[i] > key
          A[i+1] = A[i]        // shift right
          i = i - 1
      A[i+1] = key
```

**Time complexity:**
- Running time = Θ(n + I), where I = number of inversions (pairs out of order).
- Only the k new elements can be out of order, and each new element forms at most n inversions, so I ≤ kn ≤ 20n.
- **T(n) = Θ(n + 20n) = Θ(n)** for each resort.
- General worst case (reverse-sorted input): Θ(n²). Best case (already sorted): Θ(n).

> **Note:** another linear method: sort only the 20 new elements (constant time) and merge them with the sorted part in O(n). Insertion sort does this in place with simpler code.$a6b8ee88b$, $a3e72f3a8$Link the choice to the nearly sorted input: running time Θ(n + inversions), and here inversions ≤ 20n.$a3e72f3a8$, $a4dda0164$[{"point": "Choice with justification", "marks": 1.5}, {"point": "Algorithm", "marks": 1.5}, {"point": "Time complexity", "marks": 1}]$a4dda0164$::jsonb, 4, $ad536f7ed$written$ad536f7ed$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae3fed646$4b836f5c-2904-4cf9-9876-832f925733eb$ae3fed646$::uuid, $a8e9012d3$**Kruskal:** sort the edges by weight; MAKE-SET(v) for every vertex; for edge (u, v), if FIND-SET(u) ≠ FIND-SET(v) accept it and UNION; otherwise it would form a **cycle**, so reject it.

Sorted edges: b-e 2, a-c 3, e-f 3, b-c 4, f-g 4, a-b 5, c-d 5, e-g 5, b-d 6, c-f 6, d-e 6, d-f 6.

| Edge | FIND(u), FIND(v) | Action | Disjoint sets after the step |
|---|---|---|---|
| (start) | | | {a} {b} {c} {d} {e} {f} {g} |
| b-e 2 | different | accept, UNION | {a} {b,e} {c} {d} {f} {g} |
| a-c 3 | different | accept | {a,c} {b,e} {d} {f} {g} |
| e-f 3 | different | accept | {a,c} {b,e,f} {d} {g} |
| b-c 4 | different | accept | {a,b,c,e,f} {d} {g} |
| f-g 4 | different | accept | {a,b,c,e,f,g} {d} |
| **a-b 5** | **same set** | **reject: cycle a-b-c-a** | {a,b,c,e,f,g} {d} |
| c-d 5 | different | accept | {a,b,c,d,e,f,g} |
| e-g 5 | same | reject: cycle e-f-g-e | {a,b,c,d,e,f,g} |
| b-d, c-f, d-e, d-f (6) | same | reject (cycles) | {a,b,c,d,e,f,g} |

**Disjoint-set contents when the first cycle forms** (edge a-b): **{a, b, c, e, f, g}** and **{d}**. Both a and b are in the first set, so FIND-SET(a) = FIND-SET(b) and the edge is discarded. After that every edge is rejected once all vertices are in a single set.

![Kruskal MST](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748221/focus_fox/pyq_answers/daa/4b836f5c-1.png)
*Graph with the minimum spanning tree*

**MST edges:** b-e, a-c, e-f, b-c, f-g, c-d → 6 = V - 1 edges, **total cost = 2 + 3 + 3 + 4 + 4 + 5 = 21**.$a8e9012d3$, $aca61a03b$Show the collection of sets after every UNION and point out exactly where FIND-SET(u) = FIND-SET(v) signals a cycle.$aca61a03b$, $af2150cab$[{"point": "Sorted edges", "marks": 0.5}, {"point": "Disjoint-set contents per step", "marks": 2}, {"point": "Cycle detection explained", "marks": 1}, {"point": "MST and cost 21", "marks": 0.5}]$af2150cab$::jsonb, 4, $a29640551$written$a29640551$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8cd8f59$70a3da46-6c7d-4033-bd95-56e4f7c1c989$ad8cd8f59$::uuid, $a355e59e7$> **Note:** Taking the deadline "by 1 PM" to be reachable, the session is assumed to run from **12 noon to 5 PM**, giving 5 one-hour slots: slot 1 = 12-1, slot 2 = 1-2, slot 3 = 2-3, slot 4 = 3-4, slot 5 = 4-5. Deadline k PM → slot number k - 12 (1 PM → 1, ..., 5 PM → 5).

**Greedy job sequencing:** sort by reward (descending); place each activity in the **latest free slot ≤ its deadline**; reject it if none is free.

| Activity | Deadline (slot) | Reward (Rs) |
|---|---|---|
| Meet the DG | 2 | 300 |
| Meet the Tutor Mentor | 5 | 200 |
| Meet course faculty | 3 | 190 |
| Visit the library | 3 | 180 |
| Activity at KSAC | 1 | 120 |
| Meet the Dean | 2 | 100 |

**Placing:**

| Activity | Try slots | Result |
|---|---|---|
| DG (300) | 2 | slot 2 (1-2 PM) |
| Tutor Mentor (200) | 5 | slot 5 (4-5 PM) |
| Course faculty (190) | 3 | slot 3 (2-3 PM) |
| Library (180) | 3, 2, 1 | slot 1 (12-1 PM) |
| KSAC (120) | 1 | full → **rejected** |
| Dean (100) | 2, 1 | full → **rejected** |

**Optimal schedule:**

| 12-1 | 1-2 | 2-3 | 3-4 | 4-5 |
|---|---|---|---|---|
| Library | Meet DG | Meet faculty | (free) | Meet Tutor Mentor |

**Maximum reward = 180 + 300 + 190 + 200 = Rs 870.**

Only 4 activities can be done: KSAC, Dean, DG, faculty and library all have deadlines ≤ 3 PM, so at most 3 of these 5 fit into the 3 slots up to 3 PM. The greedy picks the 3 best of them (300, 190, 180).

**Time:** O(n²) simple version (O(n log n) with disjoint sets).$a355e59e7$, $ae623bb65$Convert clock deadlines into slot numbers first and state the assumption; then fill the latest free slot for each activity in decreasing order of reward.$ae623bb65$, $aca5926a7$[{"point": "Deadlines as slots and sorting", "marks": 1}, {"point": "Greedy placement", "marks": 2}, {"point": "Schedule and Rs 870", "marks": 1}]$aca5926a7$::jsonb, 4, $a12eb309a$written$a12eb309a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad34ad1c8$34eefa93-13b2-47f4-b179-f6b4f5f82b77$ad34ad1c8$::uuid, $a2081f9e1$**Algorithm:**

```
MAX-HEAPIFY(A, i, n)
  l = 2i;  r = 2i + 1;  largest = i
  if l <= n and A[l] > A[largest]  largest = l
  if r <= n and A[r] > A[largest]  largest = r
  if largest != i
      swap A[i], A[largest]
      MAX-HEAPIFY(A, largest, n)

BUILD-MAX-HEAP(A, n)
  for i = floor(n/2) downto 1
      MAX-HEAPIFY(A, i, n)
```

**Trace** (n = 11, so i = 5 down to 1, indices 1-based):

| i | A[i] and children | Swaps | Array after |
|---|---|---|---|
| 5 | 1; 9, 6 | 1 ↔ 9 | 6 5 8 2 9 0 3 7 4 1 6 |
| 4 | 2; 7, 4 | 2 ↔ 7 | 6 5 8 7 9 0 3 2 4 1 6 |
| 3 | 8; 0, 3 | none | 6 5 8 7 9 0 3 2 4 1 6 |
| 2 | 5; 7, 9 | 5 ↔ 9, then 5 ↔ 6 (A[11]) | 6 9 8 7 6 0 3 2 4 1 5 |
| 1 | 6; 9, 8 | 6 ↔ 9, then 6 ↔ 7 (A[4]) | 9 7 8 6 6 0 3 2 4 1 5 |

![Build max-heap](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748213/focus_fox/pyq_answers/daa/34eefa93-1.png)
*Input tree and the final max-heap*

**Max-heap:** 9, 7, 8, 6, 6, 0, 3, 2, 4, 1, 5.

**Time complexity:** MAX-HEAPIFY at a node of height h costs O(h), and there are at most ⌈n/2<sup>h+1</sup>⌉ nodes of height h.

```
T(n) = Σ_{h=0}^{floor(log n)} ceil(n / 2^(h+1)) · O(h)
     = O( n · Σ_{h>=0} h / 2^h ) = O(2n) = O(n)
```

So BUILD-MAX-HEAP runs in **O(n)** (the simple bound n/2 × O(log n) = O(n log n) is not tight).$a2081f9e1$, $a3ed75eb9$Heapify from ⌊n/2⌋ down to 1 and show the second-level swaps too; derive O(n) with Σ h/2^h = 2.$a3ed75eb9$, $a62bf8466$[{"point": "Algorithm", "marks": 1}, {"point": "Step-by-step construction", "marks": 1.5}, {"point": "O(n) derivation", "marks": 1.5}]$a62bf8466$::jsonb, 4, $a0f8e99ca$written$a0f8e99ca$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7a5a1fdf$42976f90-53fd-46da-a8e0-64dace640877$a7a5a1fdf$::uuid, $a1792c779$**Idea:** the array is two sorted runs. Let m = ⌊2n/3⌋.
- A[1..m] is ascending.
- A[m+1..n] is descending, so **reversing** it makes it ascending.
- Then **merge** the two sorted runs, as in merge sort.

Reversing takes O(n) and merging takes O(n), so the whole sort is O(n).

```
SORT-TWO-RUNS(A, n)
  m = floor(2n/3)
  // 1. reverse the descending part A[m+1..n]
  i = m + 1;  j = n
  while i < j
      swap A[i], A[j];  i = i + 1;  j = j - 1
  // 2. merge A[1..m] and A[m+1..n] into B
  i = 1;  j = m + 1;  k = 1
  while i <= m and j <= n
      if A[i] <= A[j]  B[k] = A[i];  i = i + 1
      else             B[k] = A[j];  j = j + 1
      k = k + 1
  while i <= m:  B[k] = A[i];  i = i + 1;  k = k + 1
  while j <= n:  B[k] = A[j];  j = j + 1;  k = k + 1
  copy B[1..n] back to A
```

**Example:** A = 2, 5, 8, 11, 14, 20 | 9, 6, 1 (n = 9, m = 6).
Reverse the last third: 1, 6, 9. Merge 2 5 8 11 14 20 with 1 6 9 → **1, 2, 5, 6, 8, 9, 11, 14, 20**.

**Analysis:**
- Reversal: ⌊(n - m)/2⌋ ≈ n/6 swaps → O(n).
- Merge: each comparison outputs one element → at most n - 1 comparisons → O(n).
- Copy back: O(n).

**T(n) = O(n)**, extra space O(n) for B.

> **Note:** a general comparison sort needs Ω(n log n). O(n) is possible here only because the input already has this special structure.$a1792c779$, $a312d6f60$Reverse the descending third, then do one linear merge; give a small example and count the operations of each phase.$a312d6f60$, $a62243e09$[{"point": "Key idea (reverse + merge)", "marks": 1}, {"point": "Algorithm", "marks": 2}, {"point": "O(n) analysis", "marks": 1}]$a62243e09$::jsonb, 4, $a98a7060a$written$a98a7060a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afa016aa0$36a0b51d-0fba-4dc0-8538-a10922a5b38e$afa016aa0$::uuid, $a831c594a$"Each area reachable quickly from the other" = shortest paths between **all pairs** → **Floyd-Warshall**.

Vertices: 1 = Patia (P), 2 = Damana (D), 3 = Nandankanan (N).

D<sup>(k)</sup>[i][j] = min( D<sup>(k-1)</sup>[i][j], D<sup>(k-1)</sup>[i][k] + D<sup>(k-1)</sup>[k][j] )

**D<sup>(0)</sup> (direct roads, km):**

| | P | D | N |
|---|---|---|---|
| P | 0 | 5 | 3 |
| D | 2 | 0 | 7 |
| N | 4 | 10 | 0 |

**k = 1 (via Patia):**
- D→N: min(7, D→P + P→N = 2 + 3 = 5) = **5**
- N→D: min(10, N→P + P→D = 4 + 5 = 9) = **9**

| D<sup>(1)</sup> | P | D | N |
|---|---|---|---|
| P | 0 | 5 | 3 |
| D | 2 | 0 | **5** |
| N | 4 | **9** | 0 |

**k = 2 (via Damana):** P→N: min(3, 5 + 5) = 3; N→P: min(4, 9 + 2) = 4. No change.

**k = 3 (via Nandankanan):** P→D: min(5, 3 + 9) = 5; D→P: min(2, 5 + 4) = 2. No change.

**Final D<sup>(3)</sup> = D<sup>(1)</sup>.**

**Best routes:**

| From → To | Route | Distance |
|---|---|---|
| Patia → Damana | P → D (direct) | 5 km |
| Patia → Nandankanan | P → N (direct) | 3 km |
| Damana → Patia | D → P (direct) | 2 km |
| Damana → Nandankanan | D → P → N | **5 km** (saves 2 km) |
| Nandankanan → Patia | N → P (direct) | 4 km |
| Nandankanan → Damana | N → P → D | **9 km** (saves 1 km) |

So Patia works as the hub: deliveries between Damana and Nandankanan should go through Patia.

**Time:** Θ(n³) = 27 relaxation steps for n = 3.$a831c594a$, $ae85b33a7$Write the recurrence, show the matrix after each k (say "no change" where nothing improves) and list the final routes with the intermediate vertex.$ae85b33a7$, $a68a8ca22$[{"point": "Choice of Floyd-Warshall and initial matrix", "marks": 1}, {"point": "Iterations k = 1, 2, 3", "marks": 2}, {"point": "Final routes and distances", "marks": 1}]$a68a8ca22$::jsonb, 4, $aaa3a3ce8$written$aaa3a3ce8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8f19885b$c239fe21-8540-42b7-ba3f-8038c34477f5$a8f19885b$::uuid, $a79f0dc70$> **Note:** a9 is printed with s = 11, f = 10 (start after finish). It is taken as **s9 = 10, f9 = 11**. The selected set is the same either way.

**Greedy activity selection:** sort by finish time and pick each activity whose start ≥ finish time of the last selected one. This always gives a maximum-size set.

| Activity | a1 | a2 | a3 | a4 | a5 | a9 | a6 | a7 | a10 | a8 |
|---|---|---|---|---|---|---|---|---|---|---|
| Start | 2 | 2 | 4 | 3 | 7 | 10 | 8 | 8 | 12 | 9 |
| Finish | 3 | 5 | 6 | 7 | 9 | 11 | 11 | 14 | 15 | 18 |

**Selection** (last = finish time of the last chosen activity):

| Activity | Start ≥ last? | Decision | last |
|---|---|---|---|
| a1 | first | select | 3 |
| a2 | 2 ≥ 3? no | reject | 3 |
| a3 | 4 ≥ 3 | **select** | 6 |
| a4 | 3 ≥ 6? no | reject | 6 |
| a5 | 7 ≥ 6 | **select** | 9 |
| a9 | 10 ≥ 9 | **select** | 11 |
| a6 | 8 ≥ 11? no | reject | 11 |
| a7 | 8 ≥ 11? no | reject | 11 |
| a10 | 12 ≥ 11 | **select** | 15 |
| a8 | 9 ≥ 15? no | reject | 15 |

**Schedule on the stage:** a1 [2,3) → a3 [4,6) → a5 [7,9) → a9 [10,11) → a10 [12,15).

**Maximum number of activities = 5:** {a1, a3, a5, a9, a10}.

```
GREEDY-ACTIVITY-SELECTOR(s, f, n)    // sorted by f
  A = {a1};  k = 1
  for m = 2 to n
      if s[m] >= f[k]
          A = A ∪ {am};  k = m
  return A
```

**Time:** O(n log n) for sorting + O(n) for selection.$a79f0dc70$, $a4e65316b$Sort by finish time (not start time or duration), show the accept/reject test for every activity and state the final count.$a4e65316b$, $a52f78ee7$[{"point": "Sorting by finish time", "marks": 1}, {"point": "Selection trace", "marks": 2}, {"point": "Final schedule and complexity", "marks": 1}]$a52f78ee7$::jsonb, 4, $a234d7f46$written$a234d7f46$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6eb97cfd$32a0c018-eb7a-4878-a462-8bf4f0e2f55e$a6eb97cfd$::uuid, $a13cf9fb9$**Stages:** V1 = {1}, V2 = {2, 3, 4, 5}, V3 = {6, 7, 8}, V4 = {9, 10, 11}, V5 = {12}.

**Backward DP:** cost(v) = min over edges (v, w) of [ c(v, w) + cost(w) ], cost(12) = 0; d(v) = the chosen next vertex.

| Vertex | Choices c(v,w) + cost(w) | cost | d |
|---|---|---|---|
| 11 | 5 + 0 | 5 | 12 |
| 10 | 2 + 0 | 2 | 12 |
| 9 | 4 + 0 | 4 | 12 |
| 8 | 5 + 2 (→10), 6 + 5 (→11) | 7 | 10 |
| 7 | 4 + 4 (→9), 3 + 2 (→10) | 5 | 10 |
| 6 | 6 + 4 (→9), 5 + 2 (→10) | 7 | 10 |
| 5 | 11 + 5 (→7), 8 + 7 (→8) | 15 | 8 |
| 4 | 11 + 7 (→8) | 18 | 8 |
| 3 | 2 + 7 (→6), 7 + 5 (→7) | 9 | 6 |
| 2 | 4 + 7 (→6), 2 + 5 (→7), 1 + 7 (→8) | 7 | 7 |
| 1 | 9 + 7 (→2), 7 + 9 (→3), 3 + 18 (→4), 2 + 15 (→5) | **16** | 2 or 3 |

**Minimum cost from s = 1 to t = 12 is 16.** There are two optimal paths:
- **1 → 2 → 7 → 10 → 12**: 9 + 2 + 3 + 2 = 16
- **1 → 3 → 6 → 10 → 12**: 7 + 2 + 5 + 2 = 16

**Time complexity:** each vertex is handled once and each edge is examined once when computing cost(v):

T = Θ(|V| + |E|) = Θ(12 + 21) for this graph.

With an adjacency matrix it is Θ(n²).$a13cf9fb9$, $a392e8aea$Work stage by stage from t back to s, keep the d(v) column to trace the path, and mention that a tie gives two optimal paths.$a392e8aea$, $a81773a19$[{"point": "DP formulation", "marks": 1}, {"point": "Stage-wise cost table", "marks": 2}, {"point": "Path, cost 16 and complexity", "marks": 1}]$a81773a19$::jsonb, 4, $a736e48ee$written$a736e48ee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2883988a$a245f943-ce82-4e9e-9e65-3c45cc7d6de5$a2883988a$::uuid, $a877eed83$c<sub>i</sub> = i if i is an exact power of 2, otherwise 1.

**Aggregate analysis.** Split the total cost of n operations:

- The operations at i = 1, 2, 4, ..., 2<sup>k</sup> (with 2<sup>k</sup> ≤ n) cost

  1 + 2 + 4 + ... + 2<sup>k</sup> = 2<sup>k+1</sup> - 1 < 2n

- The remaining operations cost 1 each, at most n in total.

T(n) = Σ c<sub>i</sub> < n + 2n = **3n**

**Amortized cost per operation = T(n)/n < 3 = O(1).**

**Check (n = 8):** costs 1, 2, 1, 4, 1, 1, 1, 8 → total 19 ≤ 3 × 8 = 24.

**Accounting method (same result).** Charge **ĉ<sub>i</sub> = 3** for every operation.
- If i is not a power of 2: pay the actual cost 1 and store **2 credits**.
- If i = 2<sup>k</sup>: the operations 2<sup>k-1</sup>+1, ..., 2<sup>k</sup>-1 (2<sup>k-1</sup> - 1 of them) each stored 2 credits, i.e. 2<sup>k</sup> - 2 credits. This operation also brings 3. Available = 2<sup>k</sup> + 1 ≥ cost 2<sup>k</sup>.

The credit never becomes negative, so Σ c<sub>i</sub> ≤ Σ ĉ<sub>i</sub> = 3n.

**Amortized cost = 3 per operation, i.e. O(1)**, even though one operation can cost up to n.$a877eed83$, $afd46aa35$Separate power-of-2 and ordinary operations, use the geometric sum < 2n, and conclude 3n/n = O(1).$afd46aa35$, $a1af2630d$[{"point": "Cost split into two kinds", "marks": 1}, {"point": "Geometric sum and total ≤ 3n", "marks": 2}, {"point": "Amortized O(1) conclusion", "marks": 1}]$a1af2630d$::jsonb, 4, $a1b8e866d$written$a1b8e866d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a916d8c54$7b59c91e-1170-4428-9f2e-c810dd1c9e2d$a916d8c54$::uuid, $a97098c40$> **Note:** two vertices in the figure are labelled "1". The left one is called **1** and the middle-right one **1′**. Prim's method starts from vertex 1.

**Edges:** 1-2 (7), 1-8 (6), 1-7 (1), 2-9 (6), 9-4 (9), 9-8 (11), 8-1′ (5), 4-1′ (12), 1′-5 (8), 7-6 (2), 6-5 (4).

**Prim:** grow one tree; each step add the **cheapest edge joining the tree to a vertex outside it**.

| Step | Tree vertices | Candidate edges (cheapest in bold) | Edge added |
|---|---|---|---|
| 1 | 1 | **1-7 (1)**, 1-8 (6), 1-2 (7) | 1-7 (1) |
| 2 | 1, 7 | **7-6 (2)**, 1-8 (6), 1-2 (7) | 7-6 (2) |
| 3 | 1, 7, 6 | **6-5 (4)**, 1-8 (6), 1-2 (7) | 6-5 (4) |
| 4 | + 5 | **1-8 (6)**, 1-2 (7), 5-1′ (8) | 1-8 (6) |
| 5 | + 8 | **8-1′ (5)**, 1-2 (7), 8-9 (11) | 8-1′ (5) |
| 6 | + 1′ | **1-2 (7)**, 8-9 (11), 1′-4 (12) | 1-2 (7) |
| 7 | + 2 | **2-9 (6)**, 1′-4 (12) | 2-9 (6) |
| 8 | + 9 | **9-4 (9)**, 1′-4 (12) | 9-4 (9) |

All 9 vertices are now in the tree (8 edges). 1′-5 (8) and 9-8 (11) would form cycles, so they are never chosen. 1′-4 (12) is beaten by 9-4.

![Prim MST](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748249/focus_fox/pyq_answers/daa/7b59c91e-1.png)
*Minimum cost spanning tree*

**Minimum cost = 1 + 2 + 4 + 6 + 5 + 7 + 6 + 9 = 40.**

**Time:** O(V²) with an array, O(E log V) with a binary heap.$a97098c40$, $a19259cfa$Show the cut edges and the chosen edge at each step and confirm V - 1 edges; the cost must equal the Kruskal cost (40).$a19259cfa$, $a154e2148$[{"point": "Prim procedure", "marks": 1}, {"point": "Step-wise edge selection", "marks": 2}, {"point": "MST drawing and cost 40", "marks": 1}]$a154e2148$::jsonb, 4, $a4258693b$written$a4258693b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a36f9fa26$9a4d0ac0-3bc8-4faf-9940-c7e836764a3f$a36f9fa26$::uuid, $a1ec401e3$**Model:** each sale = one INSERT into a table that doubles when full: size 1 → 2 → 4 → 8 → ...
- Writing a new entry costs **1** (Rs 2 in the story).
- Doubling from size m to 2m costs **m** copies.

Each sale brings Rs 5: Rs 2 pays for its own entry, and **Rs 3 is saved** for later copying.

**Accounting (with Rs 1 = cost of one copy):**

| Sale i | Table size | Copy cost | Fund before | Fund after (+3 - copies) |
|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 3 |
| 2 | 2 | 1 | 3 | 5 |
| 3 | 4 | 2 | 5 | 6 |
| 4 | 4 | 0 | 6 | 9 |
| 5 | 8 | 4 | 9 | 8 |
| 6-8 | 8 | 0 | 8 | 17 |
| 9 | 16 | 8 | 17 | 12 |

The fund never becomes negative.

**Why Rs 3 is enough in general:** just after the table grows to size 2m, it holds m items and the fund has been used. Before the next doubling, m new items arrive and each saves Rs 3, giving 3m. The next doubling copies 2m items, and 3m ≥ 2m. So the fund always covers the copying.

**Aggregate check:** for n insertions,

Total cost = n (entries) + (1 + 2 + 4 + ... + 2<sup>⌊log n⌋</sup>) (copies) < n + 2n = **3n**

**Amortized cost per insertion = 3n/n = O(1).** In money terms each sale costs at most a constant Rs 5.

So, although one insertion can cost Θ(n) when the array is copied, the **amortized time complexity of each insertion is O(1)**.$a1ec401e3$, $aaad3c444$Show the fund after each doubling stays non-negative and add the aggregate sum n + 2n = 3n.$aaad3c444$, $a01093b70$[{"point": "Cost model", "marks": 1}, {"point": "Accounting / fund table", "marks": 2}, {"point": "Amortized O(1) conclusion", "marks": 1}]$a01093b70$::jsonb, 4, $a17da52ad$written$a17da52ad$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7d64e8d4$3da799eb-a3ed-416e-8d4f-08aa88c2e5bc$a7d64e8d4$::uuid, $ac8e795d1$**Answer: neither. Both have the same worst case, Θ(n²).**

**Worst-case recurrence (either algorithm).** PARTITION on m elements always makes m - 1 comparisons, whichever element is the pivot. If the pivot is the smallest or largest element, one side is empty:

T(n) = T(n-1) + T(0) + (n - 1)

T(n) = (n-1) + (n-2) + ... + 1 = n(n-1)/2 = **Θ(n²)**

**Ramesh (last element):** for an already sorted (or reverse sorted) array, the last element is always the maximum (or minimum). Every split is n-1 : 0, so the bound above is reached: **Θ(n²)**.

**Suresh (arbitrary pivot):**
- *Fixed rule* (e.g. first, middle or any fixed position): an adversary can build an input where that position always holds the smallest remaining key. Then every split is n-1 : 0 again → **Θ(n²)**.
- *Random choice*: with probability 2/m per call the pivot is an extreme element. So for any input the unlucky run with all splits n-1 : 0 can happen, and the **worst case is still Θ(n²)**. Only the **expected** time improves to Θ(n log n), and no particular input triggers the bad case.

**Upper bound for both:** the worst case satisfies

T(n) = max over q of [ T(q) + T(n-q-1) ] + Θ(n)

With the guess T(n) ≤ cn², q² + (n-q-1)² is largest at q = 0 or n-1, so T(n) ≤ c(n-1)² + Θ(n) ≤ cn² for large enough c. Hence T(n) = O(n²) for both.

**Conclusion:** worst case = Θ(n²) for both Ramesh and Suresh, so neither is better in the worst case. Suresh's randomised version is better on **average**, Θ(n log n) expected for every input. A guaranteed O(n log n) worst case needs a median-of-medians pivot.$ac8e795d1$, $a19d27c7e$Write the worst-case recurrence T(n) = T(n-1) + Θ(n) and argue that an arbitrary pivot can still be an extreme value; separate worst case from expected case.$a19d27c7e$, $ab620b607$[{"point": "Worst-case recurrence and solution", "marks": 1.5}, {"point": "Ramesh: last pivot analysis", "marks": 1}, {"point": "Suresh: arbitrary/random pivot analysis", "marks": 1}, {"point": "Conclusion", "marks": 0.5}]$ab620b607$::jsonb, 4, $a020aa1a4$written$a020aa1a4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7bc41a10$5f8548d5-f3c8-45d6-b9ce-b31502c4f613$a7bc41a10$::uuid, $adba7467d$**NP** is the class of decision problems for which a "yes" answer has a **certificate** that a deterministic algorithm can **verify in polynomial time**. Equivalently, a non-deterministic machine can solve them in polynomial time.

**Clique Decision Problem (CDP):** given an undirected graph G = (V, E) and an integer k, does G contain a **clique of size k**, i.e. k vertices that are all pairwise adjacent?

**CDP ∈ NP.** Certificate: a set C ⊆ V. Verifier:

```
VERIFY-CLIQUE(G, k, C)
  if |C| != k  return NO                      // O(k)
  for each vertex v in C
      if v not in V  return NO                // O(k)
  for each pair (u, v) with u, v in C, u != v // k(k-1)/2 pairs
      if (u, v) not in E  return NO           // O(1) with adjacency matrix
  return YES
```

- The certificate has size k ≤ n, so it is polynomial in the input size.
- The checks take O(k) + O(k²) = O(n²) time with an adjacency matrix (O(n²·|E|) even with plain edge lists). This is polynomial.
- If G has a k-clique, the certificate C = that clique makes the verifier say YES. If G has no k-clique, every C fails some test.

**Non-deterministic version:**

```
ND-CLIQUE(G, k)
  C = {}
  for each v in V
      choice(x)  in {0, 1}          // guess
      if x = 1  C = C ∪ {v}
  if VERIFY-CLIQUE(G, k, C) = YES  success
  else  failure
```

The guessing takes O(n) and the checking O(n²). So CDP is solvable non-deterministically in polynomial time, hence **CDP ∈ NP**.

> **Note:** CDP is also NP-hard (3-SAT ≤<sub>p</sub> CLIQUE), so it is **NP-complete**. No polynomial deterministic algorithm is known.$adba7467d$, $adc12ed11$Define NP through polynomial verification, give the certificate, a verifier with its O(n²) cost, and argue both yes and no instances.$adc12ed11$, $a93830c26$[{"point": "Definition of NP", "marks": 1}, {"point": "Clique decision problem", "marks": 1}, {"point": "Verification / non-deterministic algorithm", "marks": 2}, {"point": "Polynomial-time argument", "marks": 1}]$a93830c26$::jsonb, 5, $a4bf89a89$written$a4bf89a89$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af6a7d53e$e77954ba-17e4-4f4e-8408-89e8605e935c$af6a7d53e$::uuid, $af8d75435$**Hamiltonian Cycle (HC):** given an undirected graph G = (V, E), is there a simple cycle that visits **every vertex exactly once** and returns to the start?

**Decision TSP:** given a complete graph with edge costs c(i, j) ≥ 0 and a number k, is there a tour (Hamiltonian cycle) of total cost **≤ k**?

**Step 1: TSP ∈ NP.** Certificate = a sequence of the n vertices. The verifier checks that:
- each vertex appears exactly once and consecutive vertices (and last → first) are joined by edges: O(n);
- the sum of the n edge costs is ≤ k: O(n).

This is polynomial time.

**Step 2: HC ≤<sub>p</sub> TSP.** Given an HC instance G = (V, E) with n = |V|, build a TSP instance:
- G′ = complete graph on V;
- c(i, j) = 0 if (i, j) ∈ E, and c(i, j) = 1 if (i, j) ∉ E;
- k = 0.

Building G′ takes O(n²) time, which is polynomial.

**Correctness (both directions):**
- (⇒) If G has a Hamiltonian cycle H, every edge of H is in E and costs 0. So H is a tour of G′ with cost 0 ≤ k.
- (⇐) If G′ has a tour of cost ≤ 0, all its edges cost 0 (costs are 0 or 1). So all of them are in E, and the tour is a Hamiltonian cycle of G.

So G has an HC **iff** G′ has a tour of cost ≤ 0.

**Conclusion:** HC is NP-complete and HC ≤<sub>p</sub> TSP, so TSP is NP-hard. Together with TSP ∈ NP, **decision TSP is NP-complete**.$af8d75435$, $a2328a288$State both conditions (TSP ∈ NP and HC ≤p TSP), give the 0/1 cost construction with k = 0, and prove the "iff" in both directions.$a2328a288$, $ae23adf17$[{"point": "Definitions of HC and decision TSP", "marks": 1}, {"point": "TSP ∈ NP", "marks": 1}, {"point": "Reduction construction", "marks": 1}, {"point": "Correctness both ways and conclusion", "marks": 1}]$ae23adf17$::jsonb, 4, $af0479f9f$written$af0479f9f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad5f0c187$2e65fd8f-bea2-407b-9061-6a6e1fc431e3$ad5f0c187$::uuid, $a5bac3d15$**T(n) = Θ(1)** (constant time).

The array is sorted, so the smallest possible sum of two elements is Σ[1] + Σ[2]. Every other pair has a sum ≥ this.

```
if n >= 2 and Σ[1] + Σ[2] < 100  return YES
else                             return NO
```

If even the two smallest elements do not sum to less than 100, no pair can. This takes one addition and one comparison, independent of n, so **T(n) = O(1)**.$a5bac3d15$, $a5e80365c$Point out that only the two smallest elements need checking because the array is sorted.$a5e80365c$, null, 2, $a8d7335c0$written$a8d7335c0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac226f48a$5185298f-8d56-44da-bf7b-0970c0b53a01$ac226f48a$::uuid, $a1c4354f4$**Θ(n log² n).**

- Outer loop: i = n, n/2, n/4, ..., 1 → ⌊log<sub>2</sub> n⌋ + 1 iterations.
- Middle loop: j = 1, 2, 4, ... while j < n → ⌈log<sub>2</sub> n⌉ iterations. It does not depend on i.
- Inner loop: k = 0, 2, 4, ... while k < n → ⌈n/2⌉ iterations. It does not depend on i or j.

The loops are independent, so the counts multiply:

T(n) = (log n + 1) · log n · n/2 = **Θ(n log² n)**.$a1c4354f4$, $a79a407b5$Count each loop separately (halving, doubling, step 2) and multiply because the bounds are independent.$a79a407b5$, null, 2, $a8acd106a$written$a8acd106a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8beeef40$4e98a4aa-7a2d-432b-90e3-7e45a5c3b09e$a8beeef40$::uuid, $a1ab3701f$**Correct: (iii) Σ must include e.**

This is the **cut property**. Suppose an MST Σ does not contain e = (u, v), u ∈ T, v ∈ V - T. Adding e to Σ creates a cycle. That cycle must cross the cut (T, V - T) again through some other edge e′. Since all costs are distinct, cost(e) < cost(e′), so Σ + e - e′ is a spanning tree that costs less than Σ. This contradicts Σ being an MST.

With distinct costs the MST is unique, so (i) and (ii) are false. (iv) is false: cheaper edges may form cycles.$a1ab3701f$, $ad5915bb1$Name the cut property and prove it with the exchange (swap) argument.$ad5915bb1$, null, 2, $af35918b8$written$af35918b8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a468923bf$837112e3-cdcc-42b7-bbb7-83c1a1b60116$a468923bf$::uuid, $aa0f9f36f$**N - 1 merges.**

Huffman starts with N single-node trees (one per character) in a min-priority queue. Each merge removes the two smallest trees and inserts one new tree, so the number of trees falls by exactly 1. It stops when one tree remains, so the number of merges is N - 1.

Equivalently, the Huffman tree is a full binary tree with N leaves, and such a tree has exactly **N - 1 internal nodes**, one per merge. For example, 6 characters need 5 merges.$aa0f9f36f$, $a38424039$Use the "each merge reduces the count by one" argument or the full binary tree property.$a38424039$, null, 2, $a7efcedc2$written$a7efcedc2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a668f24e7$29324c1a-1006-4257-8710-bc7d6d702fd0$a668f24e7$::uuid, $a933a8ea2$**Disjoint-set (Union-Find) data structure.**

- MAKE-SET(v) for every vertex at the start.
- For each edge (u, v) in increasing order of weight:
  - if **FIND-SET(u) = FIND-SET(v)**, both ends are already connected and the edge would form a **cycle**, so reject it;
  - otherwise accept it and do **UNION(u, v)**.

With union by rank and path compression, each operation takes almost constant time, O(α(n)). So Kruskal runs in O(E log E), dominated by sorting.$a933a8ea2$, $a0871c3a8$Name union-find and explain how FIND-SET equality detects a cycle.$a0871c3a8$, null, 2, $a4cbd70df$written$a4cbd70df$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a21651841$047fc721-8af3-449c-a75a-292251f10d3d$a21651841$::uuid, $a8d542a6d$Buying part of an instrument is allowed, so this is a **fractional knapsack** problem:
- capacity = Rs 1,00,000;
- weight = money spent;
- value = profit.

The greedy choice is to buy in decreasing order of **profit per rupee** (profit ÷ price).

| Instrument | Price | Profit | Available | Profit/Rs | Total cost of all units | Total profit |
|---|---|---|---|---|---|---|
| A | 1000 | 150 | 6 | 0.150 | 6,000 | 900 |
| B | 4000 | 700 | 8 | 0.175 | 32,000 | 5,600 |
| C | 2000 | 200 | 5 | 0.100 | 10,000 | 1,000 |
| D | 8000 | 1500 | 4 | 0.1875 | 32,000 | 6,000 |
| E | 4000 | 500 | 8 | 0.125 | 32,000 | 4,000 |
| F | 5000 | 600 | 4 | 0.120 | 20,000 | 2,400 |
| G | 2000 | 300 | 3 | 0.150 | 6,000 | 900 |

**Order:** D (0.1875) > B (0.175) > A = G (0.15) > E (0.125) > F (0.12) > C (0.10).

| Buy | Amount spent (Rs) | Fund left (Rs) | Profit (Rs) |
|---|---|---|---|
| D: all 4 | 32,000 | 68,000 | 6,000 |
| B: all 8 | 32,000 | 36,000 | 5,600 |
| A: all 6 | 6,000 | 30,000 | 900 |
| G: all 3 | 6,000 | 24,000 | 900 |
| E: 24,000/4000 = 6 of 8 (fraction 3/4) | 24,000 | 0 | 3,000 |
| F, C | 0 | 0 | 0 |

**Investment strategy:** buy 4 D, 8 B, 6 A, 3 G and 6 E, and nothing of F and C.

**Maximum expected profit = 6000 + 5600 + 900 + 900 + 3000 = Rs 16,400.**

**Why greedy is optimal:** any rupee spent on a lower-ratio instrument while a higher-ratio one is still available can be moved to the higher-ratio one. This never lowers the profit, so the ratio order is optimal.

**Time:** O(n log n) for sorting the n instruments.$a8d542a6d$, $a11588bae$Compute profit per rupee, treat each instrument type as one item whose weight is price × available units, and fill the fund in ratio order.$a11588bae$, $a7dd3b986$[{"point": "Modelling as fractional knapsack and ratios", "marks": 1.5}, {"point": "Greedy filling table", "marks": 2}, {"point": "Strategy and Rs 16,400", "marks": 1.5}]$a7dd3b986$::jsonb, 5, $a13929d5f$written$a13929d5f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7a5d1107$0d34ac3b-5c0c-4c63-90ed-5de01b8d11c1$a7a5d1107$::uuid, $a12d4baae$Let k = log n lists, each of size n/k, so there are **n elements in total**.

**Method: k-way merge with a min-heap.**
1. Put the first element of each list into a min-heap of size k: O(k).
2. Repeat n times:
   - EXTRACT-MIN gives the next output element;
   - insert the next element from the same list.

   Each heap operation costs O(log k).

**Total time** = O(k) + n · O(log k) = O(n log k) = **O(n log log n)**.

**Alternative: pairwise merging in rounds** (like the merge tree of merge sort):
- Round 1 merges k/2 pairs of lists, and every element moves once → O(n).
- Each round halves the number of lists, so there are log k rounds.

Total = O(n log k) = **O(n log log n)** as well.

**A naive method is slower.** Merging the lists one after another into a growing result costs

(n/k)(2 + 3 + ... + k) = O((n/k) · k²) = O(nk) = **O(n log n)**.

So that loses the benefit.

**Lower bound:** there are n!/((n/k)!)<sup>k</sup> possible merged orders. The log of this is Θ(n log k), so any comparison-based merge needs Ω(n log log n).

**Answer: Θ(n log log n).**$a12d4baae$, $ac4416d20$Use the k-way merge with a heap and substitute k = log n; mention why sequential merging gives the worse O(n log n).$ac4416d20$, $a313c60bc$[{"point": "Setting up k = log n, total n elements", "marks": 1}, {"point": "Heap / pairwise merge method", "marks": 2}, {"point": "Time O(n log log n) derivation", "marks": 1.5}, {"point": "Comparison with naive", "marks": 0.5}]$a313c60bc$::jsonb, 5, $a8d27bbb3$written$a8d27bbb3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a14b57d3f$1822cd2a-5183-4dbf-9fe1-785bd2f9878e$a14b57d3f$::uuid, $aa71749bf$**Undirected edges (from the figure):** A-B 20, A-D 30, A-C 10, B-E 10, D-E 20, D-C 40, C-E 80, C-F 90, E-G 40, F-G 50.

**Dijkstra:** d[A] = 0, all other d = ∞. Repeatedly extract the unvisited vertex u with the smallest d and **relax** each edge (u, v):

if d[u] + w(u, v) < d[v] then d[v] = d[u] + w(u, v) and π[v] = u.

| Step | Vertex extracted | Relaxations | d[A] | d[B] | d[C] | d[D] | d[E] | d[F] | d[G] |
|---|---|---|---|---|---|---|---|---|---|
| 0 | - | initial | 0 | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ |
| 1 | A (0) | B=20, D=30, C=10 | **0** | 20 | 10 | 30 | ∞ | ∞ | ∞ |
| 2 | C (10) | D: 50 > 30 no; E=90; F=100 | | 20 | **10** | 30 | 90 | 100 | ∞ |
| 3 | B (20) | E: 20+10=30 < 90 ✓ | | **20** | | 30 | 30 | 100 | ∞ |
| 4 | D (30) | E: 50 > 30 no | | | | **30** | 30 | 100 | ∞ |
| 5 | E (30) | G=30+40=70; C: 110 no | | | | | **30** | 100 | 70 |
| 6 | G (70) | F: 120 > 100 no | | | | | | 100 | **70** |
| 7 | F (100) | - | | | | | | **100** | |

(D and E tie at 30; D is taken first in alphabetical order. The result is the same either way.)

**Predecessors:** π[B] = A, π[C] = A, π[D] = A, π[E] = B, π[F] = C, π[G] = E.

**Path to G** (follow π back from G): G ← E ← B ← A.

**Shortest path A → B → E → G, distance = 20 + 10 + 40 = 70.**

![Shortest path tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748189/focus_fox/pyq_answers/daa/1822cd2a-1.png)
*Shortest-path tree from A*

Other routes are longer: A-D-E-G = 90, A-C-F-G = 150, A-C-E-G = 130.

**Time:** O(V²) with an array, or O((V + E) log V) with a binary heap.$aa71749bf$, $a3b7e3fd6$Show the distance table after each extraction, mark the vertex made permanent, and rebuild the path from the predecessor array.$a3b7e3fd6$, $a3016377e$[{"point": "Initialisation and relaxation rule", "marks": 1}, {"point": "Step-by-step table", "marks": 2.5}, {"point": "Path and distance 70", "marks": 1.5}]$a3016377e$::jsonb, 5, $acae9de91$written$acae9de91$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b60ea08$8d93d9d9-ae81-4c7f-9931-1dd56de052f5$a9b60ea08$::uuid, $ac83745ac$| Job | J1 | J2 | J3 | J4 | J5 | J6 | J7 | J8 | J9 |
|---|---|---|---|---|---|---|---|---|---|
| Profit | 15 | 20 | 30 | 18 | 18 | 10 | 23 | 1 | 25 |
| Deadline | 7 | 2 | 5 | 3 | 4 | 5 | 2 | 7 | 3 |

**Greedy rule:** sort jobs by profit (descending). Put each job in the **latest free slot ≤ its deadline**; if there is none, reject it. The maximum deadline is 7, so there are 7 slots.

**Sorted:** J3 (30), J9 (25), J7 (23), J2 (20), J4 (18), J5 (18), J1 (15), J6 (10), J8 (1).

| Job | Deadline | Slots tried | Result | Slots 1-7 after |
|---|---|---|---|---|
| J3 | 5 | 5 | slot 5 | - - - - J3 - - |
| J9 | 3 | 3 | slot 3 | - - J9 - J3 - - |
| J7 | 2 | 2 | slot 2 | - J7 J9 - J3 - - |
| J2 | 2 | 2, 1 | slot 1 | J2 J7 J9 - J3 - - |
| J4 | 3 | 3, 2, 1 | **rejected** | |
| J5 | 4 | 4 | slot 4 | J2 J7 J9 J5 J3 - - |
| J1 | 7 | 7 | slot 7 | J2 J7 J9 J5 J3 - J1 |
| J6 | 5 | 5, ..., 1 | **rejected** | |
| J8 | 7 | 7, 6 | slot 6 | J2 J7 J9 J5 J3 J8 J1 |

**Optimal sequence (by time slot):** **J2 → J7 → J9 → J5 → J3 → J8 → J1**

**Maximum profit = 20 + 23 + 25 + 18 + 30 + 1 + 15 = 132.**

J4 and J6 are dropped. Seven jobs (J2, J3, J4, J5, J6, J7, J9) have deadlines ≤ 5 but only 5 slots exist up to time 5, and the greedy keeps the most profitable ones.

**Time:** O(n²) (or O(n log n) with union-find for slot search).$ac83745ac$, $a1c8dcb35$Sort by profit, fill the latest free slot before the deadline and show the slot array after each job; list rejected jobs.$a1c8dcb35$, $abc032041$[{"point": "Sorting by profit", "marks": 1}, {"point": "Slot assignment trace", "marks": 2.5}, {"point": "Sequence and profit 132", "marks": 1.5}]$abc032041$::jsonb, 5, $a59cd82c1$written$a59cd82c1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26281920$873ff849-1ea4-470b-89ee-b1f2294c117e$a26281920$::uuid, $aca524056$**Huffman's algorithm:** keep a min-priority queue of trees keyed by frequency. Repeatedly remove the two smallest, merge them under a new node whose frequency is their sum, and insert it back. N = 6 characters, so there are N - 1 = 5 merges.

| Step | Queue (ascending) | Merge | New node |
|---|---|---|---|
| 1 | F5, E9, C12, D13, B16, A45 | F5 + E9 | 14 |
| 2 | C12, D13, 14, B16, A45 | C12 + D13 | 25 |
| 3 | 14, B16, 25, A45 | 14 + B16 | 30 |
| 4 | 25, 30, A45 | 25 + 30 | 55 |
| 5 | A45, 55 | A45 + 55 | 100 (root) |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748264/focus_fox/pyq_answers/daa/873ff849-1.png)
*Huffman tree (left edge = 0, right edge = 1)*

| Char | Freq | Code | Length | Freq × length |
|---|---|---|---|---|
| A | 45 | 0 | 1 | 45 |
| B | 16 | 111 | 3 | 48 |
| C | 12 | 100 | 3 | 36 |
| D | 13 | 101 | 3 | 39 |
| E | 9 | 1101 | 4 | 36 |
| F | 5 | 1100 | 4 | 20 |
| **Total** | 100 | | | **224 bits** |

No code is a prefix of another, so decoding is unambiguous.
- **Average length** = 224/100 = 2.24 bits per character.
- A fixed-length code needs 3 bits (6 symbols), i.e. 300 bits for 100 characters.
- Saving = (300 - 224)/300 ≈ **25%**.

**Time:** O(n log n) with a binary heap.$aca524056$, $afb623699$Show the queue before each merge, draw the tree with 0/1 on the edges and compute the total cost Σ f·l = 224.$afb623699$, $a8dfaf898$[{"point": "Merge steps", "marks": 2}, {"point": "Huffman tree", "marks": 1.5}, {"point": "Codes and cost 224", "marks": 1.5}]$a8dfaf898$::jsonb, 5, $ab3abecc5$written$ab3abecc5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad68e2913$133fbd24-f44b-4d84-b5bf-3ffe06823f69$ad68e2913$::uuid, $a37bb1b2b$**Answer: (ii) Dynamic Programming, Greedy.**

Optimal substructure means an optimal solution contains optimal solutions to its subproblems. Both **DP** and **greedy** methods depend on it:
- DP combines the optimal answers of overlapping subproblems.
- Greedy makes one choice and then solves the single remaining subproblem optimally.

Divide and conquer just splits a problem into independent parts and combines the results. It is not tied to optimisation, so it does not need this property.$a37bb1b2b$, $ac9a506a0$Remember: optimal substructure is the shared requirement of DP and greedy; greedy also needs the greedy-choice property.$ac9a506a0$, null, 1, $afe8f3f9a$written$afe8f3f9a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae0467ebe$f444ea2a-ef9d-4ace-afe7-508d01982f85$ae0467ebe$::uuid, $ac0973113$**Answer: Θ(n²).**

Binary search finds the insertion position in O(log j) comparisons, so the comparisons fall to O(n log n) in total. But the element must still be inserted by **shifting** all larger elements one place right. That is up to j - 1 moves for the j-th element. For reverse-sorted input the moves are 1 + 2 + ... + (n - 1) = n(n-1)/2, so the worst case stays **Θ(n²)**.$ac0973113$, $aaf585e2a$Separate comparisons (n log n) from data movements (n²).$aaf585e2a$, null, 1, $a6ed9ee6e$written$a6ed9ee6e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7bdc23df$9ddb1930-6bf6-44c4-9014-e2024e8edd1f$a7bdc23df$::uuid, $ade65a8ec$**Answer: (i) Las Vegas algorithm.**

A Las Vegas algorithm uses randomness only to make the expected running time or memory smaller. Its output is **always correct**; only the running time is random. Randomised quick sort is an example.

A Monte Carlo algorithm is the opposite: it runs in bounded time but may give a **wrong** answer with small probability (e.g. the Miller-Rabin primality test).$ade65a8ec$, $a17e67502$Las Vegas: always correct, random time. Monte Carlo: bounded time, possibly wrong.$a17e67502$, null, 1, $a13be1e98$written$a13be1e98$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adbf34c27$2b9b80fe-b7f8-4eae-bbea-b8b969f66419$adbf34c27$::uuid, $a9cc4f141$**Answer: (a) f1(n)·f2(n) = O(g1(n)·g2(n)).**

f1 ≤ c1·g1 and f2 ≤ c2·g2 for large n, so f1·f2 ≤ (c1c2)·g1g2.

The others fail:
- (b) take f1 = g1 = g2 = n and f2 = 1: f1/f2 = n, but g1/g2 = 1.
- (d) take f1 = 2n and g1 = n: 2<sup>2n</sup> = 4<sup>n</sup> ≠ O(2<sup>n</sup>).
- (c) fails in the same way.$a9cc4f141$, $a4b6bd604$Prove the true one from the definitions with constants and kill the others with one counterexample each.$a4b6bd604$, null, 1, $a76e42e15$written$a76e42e15$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f8c678b$c3f27a6b-2def-4d6e-9823-ff8dcdc040ae$a1f8c678b$::uuid, $ad8fe074c$**It checks whether A is a symmetric matrix**, i.e. A = A<sup>T</sup>.

The loops visit every pair (i, j) with i < j, which is the whole upper triangle, and compare A[i, j] with its mirror A[j, i]. If any pair differs it returns false at once. Otherwise it returns true. The diagonal does not need checking.

It makes n(n-1)/2 comparisons in the worst case → **O(n²)**.$ad8fe074c$, $a056b89f8$State "symmetric matrix" and justify with the i < j loop bounds.$a056b89f8$, null, 1, $a73a45662$written$a73a45662$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0f8c1fa0$540f02c7-f5e0-4f7c-a3ea-723b43f325e7$a0f8c1fa0$::uuid, $a76cb4296$The rotation count k is given by the position of the **minimum element** (the pivot), the only element smaller than its predecessor. Find it with a modified binary search:

```
lo = 0; hi = n - 1
while lo < hi
    mid = (lo + hi) / 2
    if A[mid] > A[hi]  lo = mid + 1   // minimum is to the right
    else               hi = mid
m = lo   // index of minimum
```

For an anti-clockwise (left) rotation, **k = (n - m) mod n**. For a clockwise rotation, k = m. E.g. 3 4 5 1 2 → m = 3, k = 2.

**Time: O(log n).**$a76cb4296$, $a0d03f288$Reduce the problem to finding the minimum by comparing A[mid] with A[hi].$a0d03f288$, null, 1, $a1eb06888$written$a1eb06888$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6fffce1b$183b7b5a-9513-4486-a69f-df5612aa332d$a6fffce1b$::uuid, $addb4ac96$**Answer: (ii) decreases the time complexity and increases the space complexity.**

Top-down DP is **memoised recursion**: each subproblem's answer is stored in a table the first time it is computed and looked up afterwards. Repeated work on overlapping subproblems disappears. For example, Fibonacci drops from O(2<sup>n</sup>) to O(n). The price is extra memory for the table plus the recursion stack.$addb4ac96$, $a62c8d671$Memoisation trades space for time.$a62c8d671$, null, 1, $ab9c028bb$written$ab9c028bb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a838fd6d5$906609b9-0dea-4768-aa03-3d0380d0259f$a838fd6d5$::uuid, $a73e92641$**Θ(1).**

We only need *some* element smaller than the maximum, not the second largest. Look at the root and at most one child (n ≥ 2):
- If the root has a right child, the maximum lies in the right subtree, so the **root** is smaller than the maximum.
- If it has no right child, the root itself is the maximum, so its **left child** is smaller.

A constant number of steps is needed, independent of n and of the height.$a73e92641$, $a3a61b166$Do not walk to the maximum (that is O(h)); a fixed look at the root and one child is enough.$a3a61b166$, null, 1, $a2dfc9f92$written$a2dfc9f92$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7a902150$de7425bd-8d1c-4b45-ba38-027c379d5b06$a7a902150$::uuid, $a8d4ce11f$**Matrix Chain Multiplication problem:** given a chain of n matrices A<sub>1</sub>, A<sub>2</sub>, ..., A<sub>n</sub>, where A<sub>i</sub> has dimensions p<sub>i-1</sub> × p<sub>i</sub>, find the **parenthesisation** (order of multiplication) of the product A<sub>1</sub>A<sub>2</sub>...A<sub>n</sub> that minimises the total number of **scalar multiplications**.

Multiplying a p × q matrix by a q × r matrix costs pqr. The problem only chooses the order; it does not multiply the matrices.

It is solved by DP:

m[i, j] = min over i ≤ k ≤ j-1 of { m[i, k] + m[k+1, j] + p<sub>i-1</sub>p<sub>k</sub>p<sub>j</sub> }

This takes Θ(n³) time.$a8d4ce11f$, $af9316625$Mention dimensions p(i-1) × p(i), the goal (minimum scalar multiplications) and that only the order is chosen.$af9316625$, null, 1, $aab74a697$written$aab74a697$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae3e8199f$0e8cf1f3-546a-4681-bd25-e00bf5a17d70$ae3e8199f$::uuid, $a79c3ad6b$**Answer: 1.**

G is taken as the complete graph on 5 nodes. Any spanning tree has 4 edges, and every edge weight |i - j| is ≥ 1, so every spanning tree costs ≥ 4.

The only edges of weight 1 are v1v2, v2v3, v3v4, v4v5. They form a path through all 5 nodes, so this is a spanning tree of cost exactly 4. Any other spanning tree uses an edge of weight ≥ 2 and costs more. Hence the MST is **unique**.$a79c3ad6b$, $aa7b7ce7b$Lower-bound any spanning tree by 4 and show the weight-1 path is the only tree that reaches it.$aa7b7ce7b$, null, 1, $af56580e3$written$af56580e3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6c1a8854$dbc6a3ca-dd03-4c91-afa5-f754529c4cd7$a6c1a8854$::uuid, $a588fc95a$**Only (iii) is true.**

- g(n) = 2<sup>√n log<sub>2</sub> n</sup> = (2<sup>log<sub>2</sub> n</sup>)<sup>√n</sup> = n<sup>√n</sup>
- f(n) = 3n<sup>√n</sup> = 3·g(n)

So f = Θ(g): (iii) is true and (iv) is false.

h(n) = n! ≈ (n/e)<sup>n</sup>, and log h = Θ(n log n) while log g = Θ(√n log n). So n! grows much faster than f and g, and (i) and (ii) are false.$a588fc95a$, $a60294909$Rewrite 2^(√n log n) as n^√n; compare logarithms for n!.$a60294909$, null, 1, $aa31021f8$written$aa31021f8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adbe186a9$9593b1e6-375c-42e6-b561-9866cfbb0065$adbe186a9$::uuid, $ac5ee5dea$**False.**

Counterexample: root r with edges r → v and r → u. DFS from r visits v first:
- d[r] = 1
- d[v] = 2, f[v] = 3
- d[u] = 4, f[u] = 5
- f[r] = 6

Here u and v are in the same DFS tree and f[u] = 5 > f[v] = 3, but u and v are **siblings**, so u is not an ancestor of v.

The parenthesis theorem needs d[u] < d[v] < f[v] < f[u] (nested intervals). f[u] > f[v] alone is not enough.$ac5ee5dea$, $a6d5959db$Give a tiny sibling counterexample with discovery/finish times.$a6d5959db$, null, 1, $a4157daee$written$a4157daee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6935389f$8ca9d3e1-0ff6-48e1-9c60-6b38af46ffdf$a6935389f$::uuid, $aa6a55bc2$**Answer: (iii) Every MST remains an MST, and SPs need not remain SPs.**

- Every spanning tree has exactly V - 1 edges, so each tree's cost rises by the same (V - 1)α. The order of tree costs does not change.
- A path's cost rises by α × (number of edges), so paths with fewer edges gain less. Example: path A-B-C with weights 1 + 1 = 2 against direct edge A-C = 3. After adding α = 2, the two-edge path costs 6 but the direct edge costs 5, so the shortest path changes.$aa6a55bc2$, $a05e7a5b9$Contrast the fixed edge count of spanning trees with the varying edge count of paths.$a05e7a5b9$, null, 1, $a320a8729$written$a320a8729$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae1cf3607$892e7231-0897-46fe-a816-4ccf244b64a0$ae1cf3607$::uuid, $a3e28f158$**Answer: (c) Floyd-Warshall algorithm.**

Floyd-Warshall is a **dynamic programming** algorithm. It builds D<sup>(k)</sup> from D<sup>(k-1)</sup> using

d<sub>ij</sub><sup>(k)</sup> = min(d<sub>ij</sub><sup>(k-1)</sup>, d<sub>ik</sub><sup>(k-1)</sup> + d<sub>kj</sub><sup>(k-1)</sup>)

and does not make greedy choices.

Prim, Kruskal and Dijkstra are greedy: each repeatedly commits to the locally cheapest edge or vertex.$a3e28f158$, $a3886a4c2$Name the paradigm of the odd one out (DP) and why the others are greedy.$a3886a4c2$, null, 1, $a7995b0ff$written$a7995b0ff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abce742b8$59fdfa44-a07a-4db7-8053-e1e93e750766$abce742b8$::uuid, $a434983f1$**val(j) = Θ(n).**

The loop adds i = n, ⌊n/2⌋, ⌊n/4⌋, ..., 1 to j, so

j = n + n/2 + n/4 + ... + 1 ≤ n(1 + 1/2 + 1/4 + ...) < 2n.

Also j ≥ n (the first term). So n ≤ val(j) < 2n, i.e. **val(j) = Θ(n)**. The loop runs Θ(log n) times, but the question asks about the **value**, not the running time.$a434983f1$, $a40c80fbe$Sum the geometric series; do not confuse the value of j with the loop count (log n).$a40c80fbe$, null, 1, $aaa0b39a8$written$aaa0b39a8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aae50f374$02cd3169-afc4-4511-98bc-c21af0f248bd$aae50f374$::uuid, $a63f948b7$**O(V²).**

With an unsorted array indexed by vertex:
- EXTRACT-MIN scans all vertices: O(V), done V times → O(V²).
- DECREASE-KEY just overwrites d[v]: O(1), done at most E times → O(E).

Total = O(V² + E) = **O(V²)** because E ≤ V². This is optimal for dense graphs. A binary heap gives O((V + E) log V), which is better for sparse graphs.$a63f948b7$, $acc509e3d$Count EXTRACT-MIN (V × V) and DECREASE-KEY (E × 1) separately.$acc509e3d$, null, 1, $ae7c24666$written$ae7c24666$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a931f7750$8b929832-39b9-4895-8bd4-f03baba3b30e$a931f7750$::uuid, $a5f51e0e5$**Answer: (ii) Q is NP-hard.**

3CNF-SAT is NP-complete, and 3CNF-SAT ≤<sub>p</sub> Q. So every NP problem reduces to Q (by transitivity), which means Q is **NP-hard**.

The statement says nothing about Q being in NP, so NP-complete is not guaranteed. Q ∈ P would imply P = NP, which is not known.$a5f51e0e5$, $a6362d06d$A reduction *from* an NP-complete problem *to* Q proves Q is NP-hard only.$a6362d06d$, null, 1, $af47cc8db$written$af47cc8db$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a92580970$dbdcb954-3f59-48a4-ae17-1544c66ac2a1$a92580970$::uuid, $a7daf287f$**Average length = 1.9375 bits (31/16).**

Huffman merges e + f → 1/16, then with d → 1/8, then with c → 1/4, then with b → 1/2, then with a. The code lengths are a = 1, b = 2, c = 3, d = 4, e = 5, f = 5.

Average = 1(1/2) + 2(1/4) + 3(1/8) + 4(1/16) + 5(1/32) + 5(1/32)
= 0.5 + 0.5 + 0.375 + 0.25 + 0.15625 + 0.15625 = **1.9375**.

This equals the entropy, because the probabilities are powers of 1/2.$a7daf287f$, $a645af3e5$Get the code lengths from the skewed tree, then compute Σ p·l.$a645af3e5$, null, 1, $a4f1c405b$written$a4f1c405b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a302e3ce5$a45631d6-afb3-468a-90a8-a70c5f6ee9d4$a302e3ce5$::uuid, $aebeab3fb$**Equal (fixed) length encoding** gives every character a code of the same length, ⌈log<sub>2</sub> n⌉ bits for n distinct characters. For example, 6 characters need 3 bits each.

**Difference from Huffman encoding:**
- Huffman uses **variable-length** prefix codes: frequent characters get short codes and rare ones get long codes, so the total encoded length is minimised.
- Fixed-length codes ignore the frequencies. They are simpler to decode but usually take more bits.
- Example: frequencies 45, 13, 12, 16, 9, 5 need 300 bits fixed but 224 bits with Huffman.$aebeab3fb$, $a32897b61$Define with the ⌈log2 n⌉ formula and contrast with variable-length, frequency-based prefix codes.$a32897b61$, null, 1, $aecf9bfe4$written$aecf9bfe4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1c2dd493$1f35735b-f4a7-408e-9715-9c7f8519d386$a1c2dd493$::uuid, $a9beba836$**Minimum = 1500 scalar multiplications**, for the order **A1((A2A3)A4)**. Here p = (10, 5, 20, 10, 5).

| Step | Product | Cost |
|---|---|---|
| 1 | A2A3: 5×20 by 20×10 | 5·20·10 = 1000 |
| 2 | (A2A3)A4: 5×10 by 10×5 | 5·10·5 = 250 |
| 3 | A1(...): 10×5 by 5×5 | 10·5·5 = 250 |
| | **Total** | **1500** |

The other splits cost more: (A1A2)(A3A4) = 1000 + 1000 + 1000 = 3000, ((A1A2A3)A4) = 1500 + 500 = 2000.$a9beba836$, $a24e16cac$Fill the MCM table m[i,j]; check all three splits for m[1,4].$a24e16cac$, null, 1, $a40ce5d41$written$a40ce5d41$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09aeb468$409f7c0d-16f4-48ef-910e-45a06075dd02$a09aeb468$::uuid, $ad7b743d0$**Idea:** in a unimodal array, compare A[mid] with A[mid+1]:
- if A[mid] < A[mid+1], we are on the **increasing** part, so the peak is to the right of mid;
- otherwise we are on the **decreasing** part (or at the peak), so the peak is at mid or to its left.

Each step discards half of the array → **binary search**.

```
UNIMODAL-MAX(A, n)
  lo = 1;  hi = n
  while lo < hi
      mid = floor((lo + hi) / 2)
      if A[mid] < A[mid + 1]
          lo = mid + 1        // peak in A[mid+1 .. hi]
      else
          hi = mid            // peak in A[lo .. mid]
  return A[lo]
```

**Example:** A = 2, 5, 9, 14, 20, 17, 8, 3 (n = 8).

| lo | hi | mid | A[mid] vs A[mid+1] | Action |
|---|---|---|---|---|
| 1 | 8 | 4 | 14 < 20 | lo = 5 |
| 5 | 8 | 6 | 17 > 8 | hi = 6 |
| 5 | 6 | 5 | 20 > 17 | hi = 5 |
| 5 | 5 | - | stop | return **20** |

**Correctness:** the invariant "the maximum lies in A[lo..hi]" holds at the start. Each branch keeps the half that contains the peak, because the elements are distinct and strictly increase up to it and strictly decrease after it. mid + 1 ≤ hi always holds because mid < hi.

**Time:** T(n) = T(n/2) + O(1). By the master theorem (a = 1, b = 2) this gives **T(n) = O(log n)**. Space O(1).$ad7b743d0$, $aae84d8fb$Compare A[mid] with A[mid+1] (not with A[mid-1] only), keep the invariant, and solve T(n) = T(n/2) + 1.$aae84d8fb$, $a4fb32dbc$[{"point": "Key observation", "marks": 1}, {"point": "Algorithm", "marks": 1.5}, {"point": "Example / correctness", "marks": 0.5}, {"point": "O(log n) analysis", "marks": 1}]$a4fb32dbc$::jsonb, 4, $a373b9d20$written$a373b9d20$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad0c3ae60$c5fe0871-d834-4f4b-8f2d-53d0ec1bee7e$ad0c3ae60$::uuid, $a8b5e9182$T(n) = 3T(n/3) + n, so a = 3, b = 3, f(n) = n.

n<sup>log<sub>b</sub> a</sup> = n<sup>log<sub>3</sub> 3</sup> = n<sup>1</sup> = n.

f(n) = Θ(n<sup>log<sub>b</sub> a</sup>), so this is **Case 2** of the master theorem:

T(n) = Θ(n<sup>log<sub>b</sub> a</sup> log n) = **Θ(n log n)**.

**Check with a recursion tree:** every level costs n and there are log<sub>3</sub> n levels.$a8b5e9182$, $a3c8094b7$Compute n^(log_b a) first and compare it with f(n) to pick the case.$a3c8094b7$, null, 2, $af3dacb6c$written$af3dacb6c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7467bf5f$84b30dde-29da-41d8-9164-6d6c9197b52a$a7467bf5f$::uuid, $ac3365c7f$ax + by = c has an integer solution **iff g = gcd(a, b) divides c**. The **extended Euclidean algorithm** finds x0, y0 with ax0 + by0 = g. Scaling by c/g then gives a solution.

```
EXT-EUCLID(a, b)            // returns (g, x, y) with ax + by = g
  if b = 0  return (a, 1, 0)
  (g, x1, y1) = EXT-EUCLID(b, a mod b)
  return (g, y1, x1 - floor(a/b)·y1)

DIOPHANTINE(a, b, c)
  (g, x0, y0) = EXT-EUCLID(a, b)
  if c mod g != 0  return "no integer solution"
  x = x0·(c/g);  y = y0·(c/g)
  return (x, y)   // all solutions: x + (b/g)t, y - (a/g)t, t integer
```

**Example: 79x + 37y = 634.**

Euclid:
- 79 = 2·37 + 5
- 37 = 7·5 + 2
- 5 = 2·2 + 1
- 2 = 2·1 + 0

So gcd = 1, and 1 divides 634: a solution exists.

Back-substitution:

1 = 5 - 2·2 = 5 - 2(37 - 7·5) = 15·5 - 2·37 = 15(79 - 2·37) - 2·37 = **15·79 - 32·37**

So x0 = 15, y0 = -32. Multiply by 634: x = 9510, y = -20288.

**General solution:** x = 9510 + 37t, y = -20288 - 79t. Taking t = -257 gives the smallest non-negative solution **x = 1, y = 15**.

**Check:** 79·1 + 37·15 = 79 + 555 = 634 ✓.

**Time:** O(log min(a, b)) recursive calls (Lamé's theorem).$ac3365c7f$, $ab7dac485$State the gcd condition, give extended Euclid, and verify your numerical solution by substitution.$ab7dac485$, $a43268e40$[{"point": "Solvability condition (gcd | c)", "marks": 1}, {"point": "Extended Euclid algorithm", "marks": 1.5}, {"point": "Worked solution and general form", "marks": 1}, {"point": "Complexity", "marks": 0.5}]$a43268e40$::jsonb, 4, $a4924d20b$written$a4924d20b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($addc3226a$64f98a23-2740-4f32-8eca-14d1863d1b3c$addc3226a$::uuid, $a47ab6d5f$**Rule:**
- Push the i-th digit d into A[i].
- If i is a power of two (i = 2<sup>k</sup>, k ≥ 1), also update every earlier cell: A[p] = 10·A[p] + d for p = i-1 down to 1.

```
PUSH-DIGITS(D, n)          // D[1..n] are the digits to push
  for i = 1 to n
      d = D[i]
      A[i] = d                              // push: cost 1
      if i >= 2 and (i AND (i - 1)) = 0     // i is a power of 2
          for p = i - 1 downto 1            // update: cost i - 1
              A[p] = 10 * A[p] + d
  return A
```

(i AND (i - 1)) = 0 tests "power of two" in O(1). One can also keep a variable `next = 2` and double it each time i reaches it.

**Trace** (digits 3, 1, 4, 1, 5, 9, 2, 6):

| i | d | Power of 2? | Cost | A[1..i] after |
|---|---|---|---|---|
| 1 | 3 | no (k ≥ 1) | 1 | 3 |
| 2 | 1 | yes | 2 | 31, 1 |
| 3 | 4 | no | 1 | 31, 1, 4 |
| 4 | 1 | yes | 4 | 311, 11, 41, 1 |
| 5 | 5 | no | 1 | 311, 11, 41, 1, 5 |
| 6 | 9 | no | 1 | ..., 5, 9 |
| 7 | 2 | no | 1 | ..., 5, 9, 2 |
| 8 | 6 | yes | 8 | 3116, 116, 416, 16, 56, 96, 26, 6 |

**Cost of step i:** 1 if i is not a power of 2, and i if it is (1 push + i - 1 updates).

**Worst case of a single step:** O(n), when i = n is a power of 2. A naive bound for the whole run is therefore O(n²). The amortized analysis (next part) shows the total is actually only O(n).$a47ab6d5f$, $a9b4f0ad3$Show the power-of-two test and the downward update loop, and trace a few pushes to show the cost pattern 1, 2, 1, 4, 1, 1, 1, 8.$a9b4f0ad3$, $a134e9716$[{"point": "Algorithm with power-of-2 test", "marks": 2}, {"point": "Trace / example", "marks": 1}, {"point": "Cost per step", "marks": 1}]$a134e9716$::jsonb, 4, $a0d360124$written$a0d360124$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ada8dd5a5$7303a5ea-fc57-4e65-977c-fea7a64d2bb6$ada8dd5a5$::uuid, $aa0e98582$From the algorithm: step i costs **c<sub>i</sub> = i** if i is a power of 2 (1 push + i - 1 updates), and **c<sub>i</sub> = 1** otherwise.

**Aggregate analysis** for n pushes:

T(n) = Σ (non-powers) 1 + Σ<sub>j=0</sub><sup>⌊log n⌋</sup> 2<sup>j</sup>
  ≤ n + (2<sup>⌊log n⌋+1</sup> - 1)
  < n + 2n = **3n**

**Amortized cost per operation = T(n)/n < 3 = O(1).**

**Check (n = 8):** 1 + 2 + 1 + 4 + 1 + 1 + 1 + 8 = 19 ≤ 24.

**Accounting method.** Charge **ĉ = 3** for every push.

| Operation | Actual cost | Charged | Credit change |
|---|---|---|---|
| Ordinary push (i not a power of 2) | 1 | 3 | +2 stored |
| Push at i = 2<sup>k</sup> | 2<sup>k</sup> | 3 | uses stored credit |

Between 2<sup>k-1</sup> and 2<sup>k</sup> there are 2<sup>k-1</sup> - 1 ordinary pushes, which store 2(2<sup>k-1</sup> - 1) = 2<sup>k</sup> - 2 credits. Adding the 3 charged at step 2<sup>k</sup> gives 2<sup>k</sup> + 1 ≥ 2<sup>k</sup> = actual cost. The credit stays ≥ 0 after every step (it starts at 0, and step 1 stores 2). So

Σ c<sub>i</sub> ≤ Σ ĉ<sub>i</sub> = 3n.

**Result:** although a single push and update can cost Θ(n), the **amortized cost per operation is O(1)** (at most 3), and n operations cost O(n) in total.$aa0e98582$, $aaff02c51$Write c_i for the two cases, bound the geometric sum by 2n, and show the stored credit never goes negative.$aaff02c51$, $a9ffa89c2$[{"point": "Cost function per operation", "marks": 1}, {"point": "Aggregate sum ≤ 3n", "marks": 1.5}, {"point": "Accounting credits / invariant", "marks": 1}, {"point": "Conclusion O(1)", "marks": 0.5}]$a9ffa89c2$::jsonb, 4, $a40b78394$written$a40b78394$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3c0956cc$42eebe83-41c2-43a0-ab20-f7df0ab62d4a$a3c0956cc$::uuid, $adc1ba803$**Idea (selection sort with an O(1) selector):** repeatedly find the largest element among A[1..i] with Select and put it at position i. Select returns its position in O(1) on the non-deterministic machine: it *guesses* the position and verifies the guess in O(1) time.

```
ND-SORT(A, n)
  for i = n downto 2
      j = Select(A, i)        // position of the largest of A[1..i], O(1)
      swap A[j], A[i]         // largest goes to its final place, O(1)
  return A
```

**Correctness (loop invariant):** before the iteration for i, A[i+1..n] holds the n - i largest elements in sorted order, and each of them is ≥ every element of A[1..i].
- The iteration moves the largest element of A[1..i] to position i.
- So the invariant holds for i - 1.
- When the loop ends (i = 1), A[2..n] is sorted and A[1] is the smallest, so A is sorted.

**Example:** A = 7, 2, 9, 4.

| i | Select(A, i) | Swap | A |
|---|---|---|---|
| 4 | 3 (value 9) | A[3] ↔ A[4] | 7, 2, 4, **9** |
| 3 | 1 (value 7) | A[1] ↔ A[3] | 4, 2, **7, 9** |
| 2 | 1 (value 4) | A[1] ↔ A[2] | **2, 4, 7, 9** |

**Running time:** the loop runs n - 1 times and each iteration does O(1) work (one Select call and one swap):

T(n) = Σ<sub>i=2</sub><sup>n</sup> O(1) = **O(n)** on the non-deterministic machine.

Deterministically, finding the maximum needs i - 1 comparisons, which gives Θ(n²) selection sort. This shows how the power of non-determinism reduces the time.$adc1ba803$, $ac64d487f$Use Select inside a selection-sort loop, state the invariant and conclude n - 1 iterations × O(1) = O(n).$ac64d487f$, $a205b54a0$[{"point": "Algorithm using Select", "marks": 2}, {"point": "Correctness / example", "marks": 1}, {"point": "Running time O(n)", "marks": 1}]$a205b54a0$::jsonb, 4, $a91fc9348$written$a91fc9348$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a1a07d1$86daf7f1-1805-45e7-ae4e-aac237ca4bb3$a9a1a07d1$::uuid, $aa476584f$Frequencies in thousands: a 38, b 14, c 11, d 15, e 12, f 10 (total 100).

**Huffman merges** (always take the two smallest):

| Step | Queue | Merge | New |
|---|---|---|---|
| 1 | f10, c11, e12, b14, d15, a38 | f + c | 21 |
| 2 | e12, b14, d15, 21, a38 | e + b | 26 |
| 3 | d15, 21, 26, a38 | d + 21 | 36 |
| 4 | 26, 36, a38 | 26 + 36 | 62 |
| 5 | a38, 62 | a + 62 | 100 |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748258/focus_fox/pyq_answers/daa/86daf7f1-1.png)
*Huffman tree (frequencies in thousands; left = 0, right = 1)*

| Char | Freq | Code | Bits used |
|---|---|---|---|
| a | 38,000 | 0 | 38,000 |
| e | 12,000 | 100 | 36,000 |
| b | 14,000 | 101 | 42,000 |
| d | 15,000 | 110 | 45,000 |
| f | 10,000 | 1110 | 40,000 |
| c | 11,000 | 1111 | 44,000 |
| **Total** | 1,00,000 | | **2,45,000 bits** |

**Fixed-length code:** 6 characters need ⌈log<sub>2</sub> 6⌉ = 3 bits each, so 1,00,000 × 3 = **3,00,000 bits**.

**Variable-length (Huffman) code:** 2,45,000 bits, an average of 2.45 bits per character.

**Saving** = 55,000 bits = (55,000 / 3,00,000) × 100 ≈ **18.3%**.

This justifies the claim. A variable-length prefix code gives the most frequent character (a, 38%) a 1-bit code and only the rare ones (c, f) 4 bits. A fixed-length code wastes bits on frequent characters. Because the code is prefix-free, decoding is still unambiguous.$aa476584f$, $a613b732c$Show every merge, label the tree 0/1, then compare Σ f·l with 3 bits × 1 lakh and give the percentage saving.$a613b732c$, $a51e71f2c$[{"point": "Huffman merges and tree", "marks": 1.5}, {"point": "Codes table", "marks": 1}, {"point": "Fixed vs variable comparison with numbers", "marks": 1.5}]$a51e71f2c$::jsonb, 4, $a78fdef94$written$a78fdef94$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aad85bc8c$50cd5bf5-0cfc-4685-884f-6d142a586c3e$aad85bc8c$::uuid, $a95ff04de$The frequencies are Fibonacci numbers, so every merge combines the newest subtree with the next character. This gives a completely **skewed** tree.

| Step | Merge | New node |
|---|---|---|
| 1 | a1 + b1 | 2 |
| 2 | c2 + 2 | 4 |
| 3 | d3 + 4 | 7 |
| 4 | e5 + 7 | 12 |
| 5 | f8 + 12 | 20 |
| 6 | g13 + 20 | 33 |
| 7 | h21 + 33 | 54 |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748225/focus_fox/pyq_answers/daa/50cd5bf5-1.png)
*Huffman tree (smaller child on the left = 0, right = 1)*

| Char | h | g | f | e | d | c | a | b |
|---|---|---|---|---|---|---|---|---|
| Code | 0 | 10 | 110 | 1110 | 11110 | 111110 | 1111110 | 1111111 |

**Decoding 110111100111010** (walk from the root; at a leaf, output the character and restart):

| Bits read | Leaf reached |
|---|---|
| 110 | f |
| 11110 | d |
| 0 | h |
| 1110 | e |
| 10 | g |

All 15 bits are used: 3 + 5 + 1 + 4 + 2 = 15.

**Decoded string: "fdheg".**

> **Note:** with the opposite convention (left = 1, right = 0) the codes are complemented. The question says the bit string is valid, which matches the convention used here.$a95ff04de$, $a8ac60f6c$Build the skewed tree, write the codes, then split the bit string greedily from the left; check that all bits are used.$a8ac60f6c$, $a24acac0b$[{"point": "Huffman tree construction", "marks": 1.5}, {"point": "Codes", "marks": 1}, {"point": "Decoding to fdheg", "marks": 1.5}]$a24acac0b$::jsonb, 4, $a1291d79b$written$a1291d79b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7fc674ef$0fc232f1-ba13-441f-aa8b-12ec0bedd8a6$a7fc674ef$::uuid, $a6db8bc63$**Setting:** jobs are sorted so that F[1] ≤ F[2] ≤ ... ≤ F[n]. Two jobs are compatible when one starts after the other finishes. i is the smallest index with S[i] > F[1].

**Fact 1.** Every job j < i (j ≠ 1) has S[j] ≤ F[1], so it overlaps job 1. Hence every job compatible with job 1 has index ≥ i.

**Which optimal solution to choose:** the subproblem S[i..n] can contain a job j > i that starts **before** F[1]. Such a job conflicts with job 1. So we must choose an optimal solution B to S[i..n] that contains **only jobs starting after F[1]**. The **greedy solution** of S[i..n] is one: it takes job i first (S[i] > F[1]), and every later job starts after F[i] ≥ F[1].

**Claim:** {1} ∪ B is optimal for S[1..n].

**Step 1 (greedy choice: some optimal solution contains job 1).** Let A be any optimal solution and let j be its job with the earliest finish time. Then F[1] ≤ F[j]. Every other job of A starts after F[j] ≥ F[1], so A′ = A - {j} ∪ {1} is feasible and |A′| = |A|. So A′ is optimal and contains job 1.

**Step 2 (optimal substructure).** A′ - {1} consists of jobs that start after F[1]. By Fact 1 they all lie in S[i..n], so they form a feasible solution there. Hence |A′| - 1 ≤ OPT(S[i..n]) = |B|.

**Step 3 (feasibility and size).** {1} ∪ B is feasible: B is feasible and every job in B starts after F[1]. Its size is 1 + |B| ≥ |A′| = OPT(S[1..n]). It cannot be larger than the optimum, so **{1} ∪ B is an optimal solution**.

**Why an arbitrary optimal solution of S[i..n] can fail:** take job 1 = [1, 4), job 2 = [5, 6), job 3 = [2, 10). Then i = 2, and {job 3} is optimal for S[2..3], but job 3 overlaps job 1.$a6db8bc63$, $a9250c433$Prove the exchange step (replace the first job by job 1), then optimal substructure; explicitly name the greedy/compatible optimal solution of the subproblem.$a9250c433$, $a410b14b1$[{"point": "Greedy-choice exchange argument", "marks": 1.5}, {"point": "Optimal substructure argument", "marks": 1.5}, {"point": "Which sub-solution to choose (with reason)", "marks": 1}]$a410b14b1$::jsonb, 4, $ae177f9a9$written$ae177f9a9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a204f0cb4$c55d83ef-b8b2-4555-aba4-e65e5358734d$a204f0cb4$::uuid, $a91195907$**DP recurrence** (V[i][w] = best benefit using the first i objects with capacity w):

V[i][w] = V[i-1][w] if w<sub>i</sub> > w, otherwise max( V[i-1][w], b<sub>i</sub> + V[i-1][w - w<sub>i</sub>] ). V[0][w] = 0.

Objects (benefit, weight): a (12, 4), b (10, 6), c (8, 5), d (11, 7), e (14, 3), f (7, 1), g (9, 6). Capacity W = 18.

**Table V[i][w]** (columns are w = 0 to 18):

| i (item) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 (a) | 0 | 0 | 0 | 0 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 | 12 |
| 2 (b) | 0 | 0 | 0 | 0 | 12 | 12 | 12 | 12 | 12 | 12 | 22 | 22 | 22 | 22 | 22 | 22 | 22 | 22 | 22 |
| 3 (c) | 0 | 0 | 0 | 0 | 12 | 12 | 12 | 12 | 12 | 20 | 22 | 22 | 22 | 22 | 22 | 30 | 30 | 30 | 30 |
| 4 (d) | 0 | 0 | 0 | 0 | 12 | 12 | 12 | 12 | 12 | 20 | 22 | 23 | 23 | 23 | 23 | 30 | 31 | 33 | 33 |
| 5 (e) | 0 | 0 | 0 | 14 | 14 | 14 | 14 | 26 | 26 | 26 | 26 | 26 | 34 | 36 | 37 | 37 | 37 | 37 | 44 |
| 6 (f) | 0 | 7 | 7 | 14 | 21 | 21 | 21 | 26 | 33 | 33 | 33 | 33 | 34 | 41 | 43 | 44 | 44 | 44 | 44 |
| 7 (g) | 0 | 7 | 7 | 14 | 21 | 21 | 21 | 26 | 33 | 33 | 33 | 33 | 34 | 41 | 43 | 44 | 44 | 44 | 44 |

**Answer V[7][18] = 44.**

**Traceback** (from i = 7, w = 18):

| Step | Comparison | Decision | Capacity left |
|---|---|---|---|
| g | V[7][18] = V[6][18] = 44 | g not taken | 18 |
| f | V[6][18] = V[5][18] = 44 | f not taken | 18 |
| e | V[5][18] = 44 ≠ V[4][18] = 33 | **e taken** | 18 - 3 = 15 |
| d | V[4][15] = V[3][15] = 30 | d not taken | 15 |
| c | V[3][15] = 30 ≠ V[2][15] = 22 | **c taken** | 10 |
| b | V[2][10] = 22 ≠ V[1][10] = 12 | **b taken** | 4 |
| a | V[1][4] = 12 ≠ 0 | **a taken** | 0 |

**Optimal solution:** {a, b, c, e}, weight 4 + 6 + 5 + 3 = 18, **benefit 12 + 10 + 8 + 14 = 44**.

> **Note:** {a, d, e, f} (weight 15, benefit 12 + 11 + 14 + 7 = 44) is an equally optimal alternative.

**Time:** Θ(nW) = 7 × 19 table entries.$a91195907$, $a769f0301$Write the recurrence, fill the table row by row, and trace back which objects are taken; mention ties if there are multiple optima.$a769f0301$, $a0ebdc498$[{"point": "Recurrence", "marks": 1}, {"point": "DP table", "marks": 1.5}, {"point": "Traceback and optimal set (44)", "marks": 1.5}]$a0ebdc498$::jsonb, 4, $afb661f55$written$afb661f55$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0e38cbf7$b93275ea-9b2f-4962-80dc-2c472d6b75e9$a0e38cbf7$::uuid, $addddc718$**Data structures used in Kruskal's algorithm:**
1. **Edge list** E[1..m] of records (u, v, w), sorted by weight; a min-heap can be used instead.
2. **Disjoint-set forest** (parent[] and rank[] arrays) for FIND-SET/UNION, used to detect cycles.
3. **MST storage:** an array **T[1..n-1]** of edges (u, v, w), or a 2-D array t[1..n-1][1..2], filled as edges are accepted, plus a variable for the total cost. If the tree is needed for traversal later, the accepted edges can also be added to an adjacency list.

**Algorithm (build and display):**

```
KRUSKAL-DISPLAY(V, E)
  for each v in V:  MAKE-SET(v)
  sort E by weight (non-decreasing)
  k = 0;  cost = 0
  for each edge (u, v, w) in sorted E
      if FIND-SET(u) != FIND-SET(v)
          k = k + 1
          T[k] = (u, v, w);  cost = cost + w
          UNION(u, v)
          if k = |V| - 1  break
  if k < |V| - 1
      print "graph is not connected: no spanning tree"
  else
      for i = 1 to k
          print "Edge", i, ":", T[i].u, "-", T[i].v, " weight", T[i].w
      print "Minimum cost =", cost

FIND-SET(x)
  if parent[x] != x  parent[x] = FIND-SET(parent[x])   // path compression
  return parent[x]

UNION(x, y)                                             // union by rank
  a = FIND-SET(x);  b = FIND-SET(y)
  if rank[a] < rank[b]  parent[a] = b
  else  parent[b] = a;  if rank[a] = rank[b]  rank[a] = rank[a] + 1
```

**Complexity:**
- Sorting: O(E log E).
- Disjoint-set operations: O(E α(V)).
- Display: O(V).

Total **O(E log E) = O(E log V)**.$addddc718$, $ae99da878$Name the edge array for the tree and the disjoint-set structure; the display loop prints the n - 1 stored edges and the total cost.$ae99da878$, $a6586a01d$[{"point": "Data structures for MST and sets", "marks": 1.5}, {"point": "Kruskal with storage", "marks": 1.5}, {"point": "Display and complexity", "marks": 1}]$a6586a01d$::jsonb, 4, $acdcdc71c$written$acdcdc71c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac9861af4$150170ab-90b0-4e12-8429-10efa72a1afd$ac9861af4$::uuid, $a899be181$**LCS problem:** a *subsequence* of X is obtained by deleting zero or more elements of X without changing the order of the rest. Given X = ⟨x<sub>1</sub>...x<sub>m</sub>⟩ and Y = ⟨y<sub>1</sub>...y<sub>n</sub>⟩, find a **longest sequence that is a subsequence of both**.

Brute force checks 2<sup>m</sup> subsequences. DP uses optimal substructure:

c[i][j] = 0 if i = 0 or j = 0

c[i][j] = c[i-1][j-1] + 1 if x<sub>i</sub> = y<sub>j</sub>

c[i][j] = max( c[i-1][j], c[i][j-1] ) otherwise

**X = a a b a b a b a** (m = 8), **Y = b a b a b b a a b** (n = 9).

Table c with arrows (↖ match, ↑ up, ← left):

| | | b | a | b | a | b | b | a | a | b |
|---|---|---|---|---|---|---|---|---|---|---|
| | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| a | 0 | ↑0 | ↖1 | ←1 | ↖1 | ←1 | ←1 | ↖1 | ↖1 | ←1 |
| a | 0 | ↑0 | ↖1 | ↑1 | ↖2 | ←2 | ←2 | ↖2 | ↖2 | ←2 |
| b | 0 | ↖1 | ↑1 | ↖2 | ↑2 | ↖3 | ↖3 | ←3 | ←3 | ↖3 |
| a | 0 | ↑1 | ↖2 | ↑2 | ↖3 | ↑3 | ↑3 | ↖4 | ↖4 | ←4 |
| b | 0 | ↖1 | ↑2 | ↖3 | ↑3 | ↖4 | ↖4 | ↑4 | ↑4 | ↖5 |
| a | 0 | ↑1 | ↖2 | ↑3 | ↖4 | ↑4 | ↑4 | ↖5 | ↖5 | ↑5 |
| b | 0 | ↖1 | ↑2 | ↖3 | ↑4 | ↖5 | ↖5 | ↑5 | ↑5 | ↖6 |
| a | 0 | ↑1 | ↖2 | ↑3 | ↖4 | ↑5 | ↑5 | ↖6 | ↖6 | ↑6 |

**Traceback** from c[8][9] = 6, following the arrows and collecting the characters at ↖ cells, gives

**LCS = "aabaab", length 6.**

**Check:**
- in X: **a a b a** b **a b** a ✓
- in Y: b **a** b **a b** b **a a b** ✓

Other LCSs of length 6 exist (e.g. "ababab", "bababa"); any one is a correct answer.

**Time:** Θ(mn) = 72 cells.$a899be181$, $af720507d$Define subsequence and LCS, write the recurrence, fill the full table with arrows, then trace back and verify the LCS in both strings.$af720507d$, $ace10cbf1$[{"point": "LCS definition and recurrence", "marks": 1.5}, {"point": "Table", "marks": 1.5}, {"point": "Traceback and LCS", "marks": 1}]$ace10cbf1$::jsonb, 4, $aaa48a219$written$aaa48a219$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aba00bf0b$794c8806-5636-4b95-a21a-986a30b7b87b$aba00bf0b$::uuid, $acfee88d0$Recurrence: L[i][j] = L[i-1][j-1] + 1 if X[i] = Y[j]; otherwise L[i][j] = max(L[i-1][j], L[i][j-1]). Row 0 and column 0 are 0.

X = skullandbones (rows), Y = lullabybabies (columns). ↖ = match, ↑ = from above, ← = from the left.

| | | l | u | l | l | a | b | y | b | a | b | i | e | s |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| s | 0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↖1 |
| k | 0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑0 | ↑1 |
| u | 0 | ↑0 | ↖1 | ←1 | ←1 | ←1 | ←1 | ←1 | ←1 | ←1 | ←1 | ←1 | ←1 | ↑1 |
| l | 0 | ↖1 | ↑1 | ↖2 | ↖2 | ←2 | ←2 | ←2 | ←2 | ←2 | ←2 | ←2 | ←2 | ←2 |
| l | 0 | ↖1 | ↑1 | ↖2 | ↖3 | ←3 | ←3 | ←3 | ←3 | ←3 | ←3 | ←3 | ←3 | ←3 |
| a | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↖4 | ←4 | ←4 | ←4 | ↖4 | ←4 | ←4 | ←4 | ←4 |
| n | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 |
| d | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 | ↑4 |
| b | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↖5 | ←5 | ↖5 | ←5 | ↖5 | ←5 | ←5 | ←5 |
| o | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 |
| n | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 |
| e | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↖6 | ←6 |
| s | 0 | ↑1 | ↑1 | ↑2 | ↑3 | ↑4 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑5 | ↑6 | ↖7 |

**Traceback** from L[13][13] = 7, collecting the characters at ↖ cells:

| Cell | Match |
|---|---|
| s (13) - s (13) | s |
| e (12) - e (12) | e |
| b (9) - b (10) | b |
| a (6) - a (9) | a |
| l (5) - l (4) | l |
| l (4) - l (3) | l |
| u (3) - u (2) | u |

Read in reverse order: **LCS = "ullabes", length 7.** It is the only LCS of length 7.

**Check:**
- in X: u, l, l, a at positions 3-6, b at 9, e, s at 12-13 → u l l a b e s ✓
- in Y: u, l, l at positions 2-4, a at 9, b at 10, e, s at 12-13 → u l l a b e s ✓

**Time:** Θ(mn) = 13 × 13 = 169 entries.$acfee88d0$, $ac0e7003d$Fill all 169 entries with arrows, then trace back from the bottom-right cell, listing each diagonal match.$ac0e7003d$, $ae0c55a29$[{"point": "Recurrence", "marks": 1}, {"point": "Full L table", "marks": 2}, {"point": "Traceback and LCS \"ullabes\"", "marks": 1}]$ae0c55a29$::jsonb, 4, $ac8328a5f$written$ac8328a5f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9bbb8892$d2791f1c-f970-4d91-83c3-893638181a62$a9bbb8892$::uuid, $ad414ebfd$**Idea:** start a DFS (or BFS) from every vertex not yet visited. Each such start discovers exactly one connected component, so the number of starts is the number of components.

```
COUNT-COMPONENTS(G[1..n][1..n])      // adjacency matrix
  for v = 1 to n
      visited[v] = false
  count = 0
  for v = 1 to n
      if visited[v] = false
          count = count + 1
          DFS(G, v)
  return count

DFS(G, u)
  visited[u] = true
  for w = 1 to n
      if G[u][w] = 1 and visited[w] = false
          DFS(G, w)
```

**Example** (n = 6): edges 1-2, 2-3, 4-5; vertex 6 has no edges.

| Start | Vertices visited | count |
|---|---|---|
| 1 | 1, 2, 3 | 1 |
| 4 | 4, 5 | 2 |
| 6 | 6 | 3 |

**3 connected components.**

**Correctness:** DFS(u) visits exactly the vertices reachable from u, i.e. u's whole component. A later start vertex is unvisited, so it belongs to a new component. Every vertex is visited exactly once.

**Time:**
- Each vertex is passed to DFS once, and DFS scans its whole row of the matrix (n entries).
- T(n) = n × n = **Θ(n²)**, independent of the number of edges. With adjacency lists it would be Θ(V + E).
- Space Θ(n) for visited[] and the recursion stack.$ad414ebfd$, $ad25a54c7$Count the DFS/BFS restarts from unvisited vertices, and note that scanning matrix rows makes it Θ(n²).$ad25a54c7$, $a98503480$[{"point": "Idea", "marks": 1}, {"point": "Algorithm", "marks": 2}, {"point": "Complexity", "marks": 1}]$a98503480$::jsonb, 4, $a06360d33$written$a06360d33$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2c441d2b$b4f317ab-246a-42ca-97c7-b5f990de7a7c$a2c441d2b$::uuid, $a93c7a363$In an unweighted graph, **BFS from s gives the shortest-path distance (number of edges) from s to every vertex**. So:
- the **eccentricity** of s is ecc(s) = max over v of dist(s, v);
- the **diameter** is max over s of ecc(s).

Run BFS from every vertex.

```
DIAMETER(G)                 // G: adjacency lists, vertices 1..n
  diam = 0
  for s = 1 to n
      d = BFS(G, s)
      for v = 1 to n
          if d[v] = ∞  return ∞          // disconnected graph
          diam = max(diam, d[v])
  return diam

BFS(G, s)
  for each v:  d[v] = ∞
  d[s] = 0;  Q = {s}
  while Q not empty
      u = DEQUEUE(Q)
      for each w in Adj[u]
          if d[w] = ∞
              d[w] = d[u] + 1;  ENQUEUE(Q, w)
  return d
```

**Example:** path 1-2-3-4 with an extra edge 2-5.
- BFS(1) gives distances 0, 1, 2, 3, 2 → ecc(1) = 3.
- The other vertices give at most 3.
- **Diameter = 3** (between 1 and 4, or 5 and 4).

**Complexity:**
- One BFS costs O(n + e); n of them cost **O(n(n + e))**, which is O(n³) for dense graphs.
- With an adjacency matrix each BFS is O(n²), so O(n³) in total.
- Space O(n).

> **Note:** a single "double BFS" (BFS from any vertex, then from the farthest vertex found) is exact only for **trees**, not for general graphs.$a93c7a363$, $ac2d10b8f$Base it on BFS distances, take the max over all sources, handle disconnected graphs, and give O(n(n + e)).$ac2d10b8f$, $a1b9cbe60$[{"point": "Key idea (BFS distances, eccentricity)", "marks": 1}, {"point": "Algorithm", "marks": 2}, {"point": "Complexity / remark", "marks": 1}]$a1b9cbe60$::jsonb, 4, $a59ef7fee$written$a59ef7fee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a29b53983$cc284150-22cc-4f9f-808c-03899e1d9bd2$a29b53983$::uuid, $a995fadbe$All weights are positive → **Dijkstra's algorithm** from source 0. Each step: extract the vertex u with the smallest tentative distance d, then relax every edge (u, v): d[v] = min(d[v], d[u] + w).

| Step | Extract (d) | d0 | d1 | d2 | d3 | d4 | d5 | d6 | d7 | d8 |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | - | 0 | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ | ∞ |
| 1 | 0 (0) | **0** | 4 | ∞ | ∞ | ∞ | ∞ | ∞ | 8 | ∞ |
| 2 | 1 (4) | | **4** | 12 | ∞ | ∞ | ∞ | ∞ | 8 | ∞ |
| 3 | 7 (8) | | | 12 | ∞ | ∞ | ∞ | 9 | **8** | 15 |
| 4 | 6 (9) | | | 12 | ∞ | ∞ | 11 | **9** | | 15 |
| 5 | 5 (11) | | | 12 | 25 | 21 | **11** | | | 15 |
| 6 | 2 (12) | | | **12** | 19 | 21 | | | | 14 |
| 7 | 8 (14) | | | | 19 | 21 | | | | **14** |
| 8 | 3 (19) | | | | **19** | 21 | | | | |
| 9 | 4 (21) | | | | | **21** | | | | |

**Final shortest distances and paths from 0:**

| Vertex | Distance | Path |
|---|---|---|
| 1 | 4 | 0 → 1 |
| 2 | 12 | 0 → 1 → 2 |
| 3 | 19 | 0 → 1 → 2 → 3 |
| 4 | 21 | 0 → 7 → 6 → 5 → 4 |
| 5 | 11 | 0 → 7 → 6 → 5 |
| 6 | 9 | 0 → 7 → 6 |
| 7 | 8 | 0 → 7 |
| 8 | 14 | 0 → 1 → 2 → 8 |

![Shortest path tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748328/focus_fox/pyq_answers/daa/cc284150-1.png)
*Shortest-path tree from vertex 0*

**Time:** O(V²) with an array, or O(E log V) with a binary heap.$a995fadbe$, $a21ba2ce3$Show the distance row after each extraction and give each final path from the predecessors; a common slip is d[8] (14 via 2, not 15 via 7).$a21ba2ce3$, $ae78e457b$[{"point": "Method and initialisation", "marks": 0.5}, {"point": "Step-by-step relaxation table", "marks": 2}, {"point": "Final distances and paths", "marks": 1.5}]$ae78e457b$::jsonb, 4, $ae76eb7fe$written$ae76eb7fe$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ace301feb$30fd7a8e-8719-4aa9-9765-b87fb03937e2$ace301feb$::uuid, $adaa876b6$### (i) Asymptotic notation

Asymptotic notations describe how the running time f(n) grows for **large n**, ignoring constant factors and lower-order terms.

| Notation | Definition | Meaning |
|---|---|---|
| f(n) = O(g(n)) | ∃ c > 0, n<sub>0</sub>: 0 ≤ f(n) ≤ c·g(n) for all n ≥ n<sub>0</sub> | upper bound (at most) |
| f(n) = Ω(g(n)) | ∃ c > 0, n<sub>0</sub>: f(n) ≥ c·g(n) ≥ 0 for all n ≥ n<sub>0</sub> | lower bound (at least) |
| f(n) = Θ(g(n)) | c<sub>1</sub>g(n) ≤ f(n) ≤ c<sub>2</sub>g(n) for all n ≥ n<sub>0</sub> | tight bound |
| o, ω | the strict versions (for **every** c > 0) | strictly smaller / larger growth |

**Example:** 3n² + 5n + 2 = Θ(n²), with c<sub>1</sub> = 3, c<sub>2</sub> = 4, n<sub>0</sub> = 6.

These notations let us compare algorithms independently of the machine. For instance, merge sort Θ(n log n) beats insertion sort Θ(n²) for large n. They are also used for the best, worst and average cases.

### (ii) Optimal substructure

A problem has **optimal substructure** if an optimal solution to it contains, within it, **optimal solutions to its subproblems**.

- **Shortest paths:** if u ⇝ w ⇝ v is a shortest u-v path, then its u-w part is a shortest u-w path. Otherwise we could swap in a shorter piece (the "cut-and-paste" argument).
- **Matrix chain:** if the optimal split of A<sub>i..j</sub> is at k, then A<sub>i..k</sub> and A<sub>k+1..j</sub> must themselves be parenthesised optimally.
- **Counter-example:** the **longest simple path** does not have this property, because the sub-paths are not independent.

Optimal substructure is the key requirement of **dynamic programming** (together with overlapping subproblems) and of **greedy algorithms** (together with the greedy-choice property). It lets us write a recurrence such as

m[i, j] = min over k of ( m[i, k] + m[k+1, j] + p<sub>i-1</sub>p<sub>k</sub>p<sub>j</sub> ).$adaa876b6$, $a9fdbd47e$Give formal definitions with constants for the notations and one worked example; for optimal substructure, give the definition, a cut-and-paste example and where it is used.$a9fdbd47e$, $acb956d7e$[{"point": "Asymptotic notation definitions", "marks": 1.5}, {"point": "Example / use", "marks": 0.5}, {"point": "Optimal substructure definition", "marks": 1}, {"point": "Example and use in DP/greedy", "marks": 1}]$acb956d7e$::jsonb, 4, $af4ba541a$written$af4ba541a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a69fc29$8e004b9b-44fc-4b6f-a9ab-c6e08d4470ce$a9a69fc29$::uuid, $a80a23560$**P:** decision problems solvable by a **deterministic** algorithm in **polynomial time** O(n<sup>k</sup>). Examples: sorting (decision form), shortest path, MST.

**NP:** decision problems whose "yes" answers can be **verified in polynomial time** given a certificate. Equivalently, they are solvable in polynomial time by a **non-deterministic** algorithm. Examples: SAT, Hamiltonian cycle, clique, subset sum.

**NP-hard:** a problem X is NP-hard if **every problem in NP reduces to X in polynomial time** (L ≤<sub>p</sub> X for all L ∈ NP). X need not be in NP and need not be a decision problem. Examples: optimisation TSP, the halting problem.

**NP-complete (NPC):** X is NP-complete if **X ∈ NP and X is NP-hard**. These are the hardest problems in NP. Examples: SAT (Cook-Levin), 3-SAT, clique, vertex cover, Hamiltonian cycle.

To prove a new X is NP-complete: (1) show X ∈ NP; (2) reduce a known NPC problem to X.

**Relations:**
- **P ⊆ NP**: a polynomial algorithm can just solve the problem and ignore the certificate.
- **NPC = NP ∩ NP-hard.**
- If **any** NPC problem is solved in polynomial time, then **P = NP**. Whether P = NP is unknown, but it is widely believed that P ≠ NP.

![P, NP, NPC, NP-hard](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748269/focus_fox/pyq_answers/daa/8e004b9b-1.png)
*Relationship assuming P ≠ NP*

| Class | In NP? | Every NP problem reduces to it? |
|---|---|---|
| P | yes | not known (only if P = NP) |
| NP | yes | not necessarily |
| NP-complete | yes | yes |
| NP-hard | not necessarily | yes |$a80a23560$, $a887cca4d$Define each class precisely (polynomial verification, reductions), state P ⊆ NP and NPC = NP ∩ NP-hard, and draw the Venn diagram assuming P ≠ NP.$a887cca4d$, $afcd9d7c9$[{"point": "P and NP definitions", "marks": 1.5}, {"point": "NP-hard and NPC definitions", "marks": 1.5}, {"point": "Relationship / diagram", "marks": 1}]$afcd9d7c9$::jsonb, 4, $adede6602$written$adede6602$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a465d80bc$04fa08a8-814f-4b43-a9e0-9bede856c72e$a465d80bc$::uuid, $a82034729$**Definition:** f(n) = O(g(n)) if there exist positive constants c and n<sub>0</sub> such that 0 ≤ f(n) ≤ c·g(n) for all n ≥ n<sub>0</sub>. So g is an **asymptotic upper bound** on f.

**Example:** 3n + 5 = O(n), since 3n + 5 ≤ 4n for all n ≥ 5 (c = 4, n<sub>0</sub> = 5).

**Importance:**
- It gives a machine-independent guarantee on worst-case growth.
- It lets us compare algorithms (O(n log n) beats O(n²) for large n).
- It predicts scalability without exact operation counts.$a82034729$, $abef93cc1$Write the definition with c and n0 and give one numeric example.$abef93cc1$, null, 2, $a554dd05d$written$a554dd05d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a91864438$2a02e8ab-54be-4cf8-b6be-b84bc5a5a06e$a91864438$::uuid, $ac2e38f46$**Increasing order:** f3 = n log n < f2 = n<sup>3/2</sup> < f4 = n<sup>log n</sup> < f1 = 2<sup>n</sup>.

Compare logarithms (base 2):
- log f3 = log n + log log n
- log f2 = 1.5 log n
- log f4 = (log n)²
- log f1 = n

Also log n = o(√n), so n log n = o(n<sup>1.5</sup>). Finally (log n)² = o(n), so the quasi-polynomial n<sup>log n</sup> is beaten by the exponential 2<sup>n</sup>.$ac2e38f46$, $add3be871$Taking log of each function makes the comparison easy.$add3be871$, null, 2, $aa4488fc3$written$aa4488fc3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a84128d01$6d5d0edb-0fea-42c4-8475-6cf1df23f8de$a84128d01$::uuid, $a2c003e60$**Answer: O(log<sub>2</sub> log<sub>2</sub> n).**

Read i = i^2 as squaring. Then i takes the values 2, 2<sup>2</sup>, 2<sup>4</sup>, 2<sup>8</sup>, ..., i.e. 2<sup>2<sup>k</sup></sup> after k iterations. The loop stops when 2<sup>2<sup>k</sup></sup> ≥ n, i.e. 2<sup>k</sup> ≥ log<sub>2</sub> n, i.e. k ≥ log<sub>2</sub> log<sub>2</sub> n.

> **Note:** in C, ^ is bitwise XOR, so 2 ^ 2 = 0 and the loop would never end for n > 2. The intended meaning is i = i * i.$a2c003e60$, $a51b9ee1d$Write i after k iterations as 2^(2^k) and solve for k.$a51b9ee1d$, null, 2, $a0b7cff20$written$a0b7cff20$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09cddb0d$8b5616f8-4942-470c-b7a0-80f5cb20529b$a09cddb0d$::uuid, $af1079024$**Worst case: Θ(n²)**, for reverse-sorted input.

For the j-th element (j = 2..n), the key is smaller than all of A[1..j-1]. The inner while loop therefore compares and shifts j - 1 times. The total is

Σ<sub>j=2</sub><sup>n</sup> (j - 1) = n(n-1)/2

comparisons and about as many shifts. So T(n) = an² + bn + c = **Θ(n²)**.

The best case (already sorted input) is Θ(n), with one comparison per element.$af1079024$, $a1ddd1997$Identify the reverse-sorted input and sum 1 + 2 + ... + (n - 1).$a1ddd1997$, null, 2, $a56cc5c52$written$a56cc5c52$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a88ca99a8$5064d8ad-9c5d-4eb2-9963-84f28a204b34$a88ca99a8$::uuid, $af78a278a$**O(log n)**, using exponentiation by squaring (divide and conquer):

```
power(x, n)
  if n = 0  return 1
  h = power(x, n / 2)        // integer division
  if n is even  return h * h
  else          return h * h * x
```

The exponent halves at each call, so T(n) = T(n/2) + O(1) = **O(log n)** multiplications. The naive loop needs n - 1 multiplications, O(n).$af78a278a$, $af9e5f474$Compute power(x, n/2) once and square it; the recurrence T(n) = T(n/2) + 1 gives log n.$af9e5f474$, null, 2, $aac4ecdf6$written$aac4ecdf6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af2b2f251$aa427d05-d712-40a0-8f78-e523863c465e$af2b2f251$::uuid, $a97aa18d5$**(log n)<sup>n</sup> grows faster.**

Rewrite both as powers of 2:
- n<sup>log n</sup> = 2<sup>log n · log n</sup> = **2<sup>(log n)²</sup>**
- (log n)<sup>n</sup> = 2<sup>n · log log n</sup>

Compare the exponents: (log n)² against n log log n. Since (log n)² = o(n), and log log n ≥ 1 for n ≥ 4, we get (log n)² = o(n log log n). So n<sup>log n</sup> = o((log n)<sup>n</sup>).$a97aa18d5$, $ac1e45408$Use a^b = 2^(b log a) and compare the exponents.$ac1e45408$, null, 2, $a66c23756$written$a66c23756$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1c4dc502$773bc9e0-a3a9-4a33-80fe-66a37d7b34ce$a1c4dc502$::uuid, $a0a692262$**Answer: (iii) 100, 90.**

The value/weight ratios are 3, 2 and 4.

**Divisible (fractional) knapsack** — fill by ratio:
- item 3: weight 15, value 60;
- item 1: weight 10, value 30;
- 5/20 of item 2: value 10.

Total = 100.

**Non-divisible (0/1) knapsack** — check the feasible sets:
- {1, 3}: weight 25, value 90;
- {1, 2}: weight 30, value 70;
- {2}: 40, {3}: 60;
- {2, 3}: weight 35 > 30, not allowed.

Best = 90.$a0a692262$, $a0accf730$Use the ratio greedy for the fractional case and enumerate subsets for the 0/1 case.$a0accf730$, null, 2, $ad55e1dd9$written$ad55e1dd9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab6b88096$7d5151aa-068c-45c5-a069-b0183942fe68$ab6b88096$::uuid, $a3276b8ec$The heap is a complete binary tree of height h = ⌊log<sub>2</sub> n⌋. Levels 0..h-1 are full and hold 2<sup>h</sup> - 1 elements, so the last level holds

**n - 2<sup>⌊log<sub>2</sub> n⌋</sup> + 1** elements.

- **Minimum = 1:** when n = 2<sup>h</sup>, a single node starts a new level.
- **Maximum = 2<sup>h</sup> = (n + 1)/2:** when n = 2<sup>h+1</sup> - 1 and the tree is perfect.

So the last level holds between 1 and ⌈n/2⌉ elements.$a3276b8ec$, $a8ce6eda6$Count the nodes in the full levels (2^h - 1) and subtract from n.$a8ce6eda6$, null, 2, $a3f61d410$written$a3f61d410$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a99f35651$bf26c19f-5049-4dd4-8b89-e522b37e25d6$a99f35651$::uuid, $a91e0c525$**Answer: (iii) O(n).**

The array consists of two sorted runs.
1. Reverse the second half, which is in descending order: n/4 swaps, O(n).
2. Merge the two ascending halves with the merge procedure of merge sort: at most n - 1 comparisons, O(n).

Total **O(n)**. Every element must be looked at, so Ω(n) is also needed, and O(n) is the minimum.$a91e0c525$, $a190960e7$Reverse the descending half, then one linear merge.$a190960e7$, null, 2, $a62b9789a$written$a62b9789a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad338e76f$d92517c8-2f0a-4c1e-819c-e1a32470dd30$ad338e76f$::uuid, $ab96ca202$If the pivot is the (n/4)-th smallest element, PARTITION (Θ(n)) leaves n/4 - 1 ≈ n/4 elements on the left and 3n/4 on the right. (Finding that pivot is assumed to take O(n), e.g. by linear-time selection.)

**Recurrence:** T(n) = T(n/4) + T(3n/4) + cn, T(1) = c.

**Recursion tree:**

![Recursion tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748339/focus_fox/pyq_answers/daa/d92517c8-1.png)
*Recursion tree for T(n) = T(n/4) + T(3n/4) + cn*

- **Level i cost:** the sizes at each full level add up to n (n/4 + 3n/4 = n). So every complete level costs **cn**, and the deeper partial levels cost **≤ cn**.
- **Shortest root-to-leaf path:** always take n/4, so n/4<sup>i</sup> = 1 gives i = **log<sub>4</sub> n**.
- **Longest path:** always take 3n/4, so (3/4)<sup>i</sup> n = 1 gives i = **log<sub>4/3</sub> n**.

**Bounds:**
- Upper: T(n) ≤ cn × (log<sub>4/3</sub> n + 1) = O(n log n).
- Lower: the first log<sub>4</sub> n levels are complete, so T(n) ≥ cn log<sub>4</sub> n = Ω(n log n).

**T(n) = Θ(n log n).**

**Check by substitution:** guess T(n) ≤ dn lg n.

T(n) ≤ d(n/4) lg(n/4) + d(3n/4) lg(3n/4) + cn
= dn lg n - dn[(1/4)·2 + (3/4) lg(4/3)] + cn
= dn lg n - dn(0.811) + cn
≤ dn lg n for d ≥ c/0.811 ✓

**Conclusion:** even a fixed 1 : 3 split keeps quick sort at Θ(n log n). Only the constant grows: log<sub>4/3</sub> n ≈ 2.41 lg n levels against lg n for the balanced split.$ab96ca202$, $a48c52295$Draw at least three levels with their sizes, show each level sums to cn, use the longest path log_{4/3} n for the upper bound and the shortest log_4 n for the lower bound.$a48c52295$, $aa8c8e685$[{"point": "Recurrence", "marks": 1}, {"point": "Recursion tree with level costs", "marks": 2}, {"point": "Height / bounds", "marks": 1}, {"point": "Θ(n log n) conclusion", "marks": 1}]$aa8c8e685$::jsonb, 5, $a695d4044$written$a695d4044$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af7a247b8$c03b03e6-3a42-4adb-b279-d05f8fa1b72d$af7a247b8$::uuid, $adc605e80$T(n) = 3T(n-2) + log n, with T(0) and T(1) constant.

This is a **decreasing-function** recurrence (a = 3 > 1, b = 2), so we expect an exponential solution 3<sup>n/2</sup>.

**Iteration (back substitution):**

```
T(n) = log n + 3T(n-2)
     = log n + 3 log(n-2) + 3² T(n-4)
     = log n + 3 log(n-2) + 3² log(n-4) + 3³ T(n-6)
     ...
     = Σ_{i=0}^{k-1} 3^i log(n - 2i) + 3^k T(n - 2k)
```

Stop when n - 2k ≤ 1, i.e. k = ⌈n/2⌉ (the last log term is log 2 or log 3):

T(n) = Σ<sub>i=0</sub><sup>k-1</sup> 3<sup>i</sup> log(n - 2i) + 3<sup>k</sup>·T(0 or 1).

**Lower bound:** T(n) ≥ 3<sup>k</sup>·c = Ω(3<sup>n/2</sup>).

**Upper bound:** substitute j = k - i, so n - 2i ≤ 2j + 1 (the largest terms are the ones with the *smallest* logarithms):

Σ<sub>i=0</sub><sup>k-1</sup> 3<sup>i</sup> log(n - 2i) ≤ 3<sup>k</sup> Σ<sub>j=1</sub><sup>k</sup> log(2j + 1)/3<sup>j</sup> ≤ 3<sup>k</sup> · C,

because Σ<sub>j≥1</sub> log(2j + 1)/3<sup>j</sup> converges (log grows slower than 3<sup>j</sup>); C is about 0.95 with log base 2.

So T(n) ≤ (C + T(1))·3<sup>k</sup> = O(3<sup>n/2</sup>).

**Result:** T(n) = Θ(3<sup>n/2</sup>) = **Θ((√3)<sup>n</sup>)** ≈ Θ(1.732<sup>n</sup>).

**Master theorem for decreasing functions:** for T(n) = aT(n - b) + f(n) with a > 1 and f(n) = O(n<sup>k</sup>), T(n) = O(n<sup>k</sup> a<sup>n/b</sup>). Here f = log n = O(n<sup>ε</sup>) gives the upper bound O(n<sup>ε</sup>·3<sup>n/2</sup>), and the tighter series argument above removes the extra factor.

> **Note:** answers written as O(3<sup>n/2</sup> log n) are valid upper bounds but not tight.$adc605e80$, $ab8730bf4$Unroll to a sum Σ 3^i log(n - 2i), recognise the number of levels n/2, and show the sum is dominated by the 3^(n/2) term.$ab8730bf4$, $ad8055960$[{"point": "Unrolling the recurrence", "marks": 2}, {"point": "Number of levels and sum", "marks": 1}, {"point": "Bounding the sum", "marks": 1}, {"point": "Final Θ(3^(n/2))", "marks": 1}]$ad8055960$::jsonb, 5, $a7be41b7d$written$a7be41b7d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab2283093$a4dfb8a3-8a8b-4551-829a-bc428333d3ea$ab2283093$::uuid, $a6b6e2441$Frequencies: a 6, b 4, c 12, d 15, e 23, f 40 (total 100).

**Huffman merges:**

| Step | Queue | Merge | New |
|---|---|---|---|
| 1 | b4, a6, c12, d15, e23, f40 | b + a | 10 |
| 2 | 10, c12, d15, e23, f40 | 10 + c | 22 |
| 3 | d15, 22, e23, f40 | d + 22 | 37 |
| 4 | e23, 37, f40 | e + 37 | 60 |
| 5 | f40, 60 | f + 60 | 100 |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748283/focus_fox/pyq_answers/daa/a4dfb8a3-1.png)
*Huffman tree (left = 0, right = 1)*

| Char | Freq | Code | Length | f × l |
|---|---|---|---|---|
| f | 40 | 0 | 1 | 40 |
| e | 23 | 10 | 2 | 46 |
| d | 15 | 110 | 3 | 45 |
| c | 12 | 1111 | 4 | 48 |
| a | 6 | 11101 | 5 | 30 |
| b | 4 | 11100 | 5 | 20 |
| **Total** | 100 | | | **229** |

**Average code length** = 229/100 = 2.29 bits per character.

**For a file of 2000 characters** (the frequencies are taken as percentages):

| Encoding | Bits |
|---|---|
| Equal length: 6 symbols → ⌈log<sub>2</sub> 6⌉ = 3 bits | 2000 × 3 = **6000** |
| Huffman | 2000 × 2.29 = **4580** |

**Saving** = 6000 - 4580 = 1420 bits.

**% saving** = 1420 / 6000 × 100 ≈ **23.67%**.

Huffman gives the most frequent character f a 1-bit code and the rarest (a, b) 5-bit codes, which reduces the file size.$a6b6e2441$, $a24daafc1$Show the merges, tree and codes; compute Σ f·l = 229, scale to 2000 characters, and compare with 3 bits per character.$a24daafc1$, $a531934ed$[{"point": "Huffman merges and tree", "marks": 2}, {"point": "Codes and average length", "marks": 1.5}, {"point": "File size and % saving", "marks": 1.5}]$a531934ed$::jsonb, 5, $a82dca955$written$a82dca955$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a41ca1ea4$343bbb65-49a0-4d6d-b605-ddd9cf8c033e$a41ca1ea4$::uuid, $a39c8b5b3$**Divide and conquer (tromino tiling).**
1. Split the n × n board into four n/2 × n/2 quadrants. Exactly one quadrant contains the missing cell.
2. Place **one L-tile at the centre** so that it covers the corner cell (next to the centre) of each of the **other three** quadrants.
3. Now each quadrant has exactly one cell that is missing or covered. Solve the four quadrants recursively.
4. Base case n = 2: one L-tile fills the three remaining cells.

```
TILE(n, top, left, mr, mc)      // board of size n at (top, left); (mr, mc) = missing/covered cell
  if n = 2
      place one L-tile on the 3 cells other than (mr, mc);  return
  h = n / 2
  cr = top + h - 1;  cc = left + h - 1        // centre: cells (cr,cc), (cr,cc+1), (cr+1,cc), (cr+1,cc+1)
  for each quadrant Q with origin (qr, qc) in {(top,left), (top,left+h), (top+h,left), (top+h,left+h)}
      if (mr, mc) lies in Q
          hole[Q] = (mr, mc)
      else
          hole[Q] = the centre cell that lies in Q
  place one L-tile on the three centre cells hole[Q] of the quadrants without the missing cell
  for each quadrant Q
      TILE(h, qr, qc, hole[Q].r, hole[Q].c)
```

**Example (4 × 4, cell (1,1) missing):** the centre tile C covers one cell of each of the top-right, bottom-left and bottom-right quadrants. Each 2 × 2 quadrant is then finished with one tile.

![Tromino tiling of a 4 × 4 board](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748210/focus_fox/pyq_answers/daa/343bbb65-1.png)
*Tiling a 4 × 4 board with one missing cell*

**Correctness (induction on k, n = 2<sup>k</sup>):**
- Base case n = 2: one L-tile fills the board.
- Inductive step: after placing the centre tile, each quadrant is a 2<sup>k-1</sup> board with exactly one unavailable cell, so by the hypothesis it can be tiled.
- The number of tiles is (n² - 1)/3, an integer because 4<sup>k</sup> ≡ 1 (mod 3).

**Time complexity:**

T(n) = 4T(n/2) + c (finding the quadrant and placing one tile), T(2) = c.

Master theorem: a = 4, b = 2, n<sup>log<sub>2</sub> 4</sup> = n², and f(n) = c = O(n<sup>2-ε</sup>), so **Case 1** applies: **T(n) = Θ(n²)**.

This is optimal, since (n² - 1)/3 tiles must be placed anyway.$a39c8b5b3$, $ab5f2f73d$State the key trick (one centre tile makes all four sub-boards defective), write T(n) = 4T(n/2) + O(1) and solve it to Θ(n²).$ab5f2f73d$, $ac0cefdc0$[{"point": "Divide-and-conquer idea", "marks": 1}, {"point": "Algorithm", "marks": 2}, {"point": "Correctness / example", "marks": 1}, {"point": "Recurrence and Θ(n²)", "marks": 1}]$ac0cefdc0$::jsonb, 5, $afc074fbc$written$afc074fbc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a68f398a7$eab7af45-3f48-47e8-a6db-57cce2cb067f$a68f398a7$::uuid, $a770907c5$**Model:** follow pred[] back from the destination to count the flights k (edges on the shortest path). Takeoff j loses 2<sup>j-1</sup> kg, so the total weight loss is

1 + 2 + 4 + ... + 2<sup>k-1</sup> = **2<sup>k</sup> - 1 kg**.

The flight takes off at the source and at every intermediate capital: k takeoffs for a path of k edges.

```
WEIGHT-LOSS(pred, s, d)
  if s = d  return 0                     // no flight
  k = 0;  v = d
  while v != s
      if pred[v] = NIL                   // d not reachable from s
          return "no route"
      v = pred[v]
      k = k + 1                          // one more flight (takeoff)
  // total = sum of 2^(j-1) for j = 1..k
  loss = 0;  w = 1
  for j = 1 to k
      loss = loss + w                    // weight lost at the j-th takeoff
      w = 2 * w
  return loss                            // equals 2^k - 1
```

The second loop can be replaced by `return (1 << k) - 1`.

**Example:** path s → A → B → d has k = 3 flights. Loss = 1 + 2 + 4 = **7 kg** = 2³ - 1.

**Time analysis** (n vertices, pred[] already computed by Dijkstra). Both loops run k times, so T = Θ(k), where k = number of edges on the shortest path.
- **Best case:** d = s (k = 0) or d is adjacent to s (k = 1): **Θ(1)**.
- **Worst case:** the shortest path passes through all n vertices, so k = n - 1: **Θ(n)**.

The pred walk can never loop forever, because a shortest-path tree has no cycles, so at most n - 1 steps are taken.

> **Note:** if the time for Dijkstra itself is included, add O(n²) with an array (or O((n + e) log n) with a heap), and that term dominates.$a770907c5$, $a63bf945a$Count the edges by walking pred[] from the destination, use the geometric sum 2^k - 1, and give best Θ(1) / worst Θ(n) in terms of path length.$a63bf945a$, $a52f8798e$[{"point": "Interpreting takeoffs and the geometric sum", "marks": 1}, {"point": "Algorithm using pred[]", "marks": 2}, {"point": "Example", "marks": 0.5}, {"point": "Best and worst case", "marks": 1.5}]$a52f8798e$::jsonb, 5, $a026c250a$written$a026c250a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1a1db11a$4bf06b36-fb4d-4d8e-bfaa-2d7c4fa33627$a1a1db11a$::uuid, $a0b53c29d$T(n) = 3T(n/3) + n², with T(3) = 1. Take n = 3<sup>k</sup>.

**Master theorem:** a = 3, b = 3, so n<sup>log<sub>3</sub> 3</sup> = n.
- f(n) = n² = Ω(n<sup>1+ε</sup>) with ε = 1.
- Regularity: a·f(n/b) = 3(n/3)² = n²/3 ≤ (1/3)·f(n), with c = 1/3 < 1.

So **Case 3** applies: **T(n) = Θ(n²)**.

**Exact solution by iteration (recursion tree):**

```
T(n) = n² + 3T(n/3)
     = n² + 3(n/3)² + 9T(n/9)       = n² + n²/3 + 9T(n/9)
     = n² + n²/3 + n²/9 + 27T(n/27)
     ...
     = n² Σ_{i=0}^{k-2} (1/3)^i + 3^(k-1) T(3)
```

- Level i has 3<sup>i</sup> nodes of size n/3<sup>i</sup>, so the level cost is n²/3<sup>i</sup>, a decreasing geometric series.
- The recursion stops at size 3, after k - 1 levels, and there are 3<sup>k-1</sup> = n/3 leaves, each costing T(3) = 1.

T(n) = n² · (1 - (1/3)<sup>k-1</sup>)/(1 - 1/3) + n/3
  = (3/2) n² (1 - 3/n) + n/3
  = **(3/2)n² - (25/6)n**

**Check:**
- n = 3: 13.5 - 12.5 = 1 ✓
- n = 9: 3T(3) + 81 = 84, and the formula gives 121.5 - 37.5 = 84 ✓
- n = 27: 3·84 + 729 = 981, and the formula gives 1093.5 - 112.5 = 981 ✓

**T(n) = Θ(n²).** The root's cost n² dominates, because the level costs shrink by a factor of 3 each level.$a0b53c29d$, $af596ef81$Use Case 3 of the master theorem with the regularity check, and back it up with the geometric-series iteration (level costs n², n²/3, n²/9 ...).$af596ef81$, $a1cf71587$[{"point": "Master theorem case and regularity", "marks": 2}, {"point": "Iteration / recursion tree", "marks": 2}, {"point": "Final answer Θ(n²)", "marks": 1}]$a1cf71587$::jsonb, 5, $a71582b94$written$a71582b94$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a68e44710$aa033494-caec-46eb-b6c7-676daee33b69$a68e44710$::uuid, $ae5df74e4$Frequencies: a 10, e 15, i 12, o 3, u 4, s 13, t 1 (total 58).

**Huffman merges** (take the two smallest each time):

| Step | Queue (ascending) | Merge | New |
|---|---|---|---|
| 1 | t1, o3, u4, a10, i12, s13, e15 | t + o | 4 |
| 2 | u4, 4, a10, i12, s13, e15 | u + 4 | 8 |
| 3 | 8, a10, i12, s13, e15 | 8 + a | 18 |
| 4 | i12, s13, e15, 18 | i + s | 25 |
| 5 | e15, 18, 25 | e + 18 | 33 |
| 6 | 25, 33 | 25 + 33 | 58 |

![Huffman tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748286/focus_fox/pyq_answers/daa/aa033494-1.png)
*Huffman tree (left = 0, right = 1)*

**1. Huffman codes:**

| Char | Freq | Code | Length | f × l |
|---|---|---|---|---|
| a | 10 | 111 | 3 | 30 |
| e | 15 | 10 | 2 | 30 |
| i | 12 | 00 | 2 | 24 |
| o | 3 | 11011 | 5 | 15 |
| u | 4 | 1100 | 4 | 16 |
| s | 13 | 01 | 2 | 26 |
| t | 1 | 11010 | 5 | 5 |
| **Total** | 58 | | | **146** |

**2. Average code length** = Σ f·l / Σ f = 146 / 58 ≈ **2.52 bits per character**.

A fixed-length code for 7 characters needs 3 bits, i.e. 174 bits for 58 characters. Huffman needs 146 bits, about 16% less.

> **Note:** ties (u4 and the node 4) can be broken either way. The individual codes may then differ, but the total of 146 bits and the average of 2.52 stay the same.$ae5df74e4$, $a59e5c7a9$Show each merge, label the tree, list the codes and compute Σ f·l / Σ f; mention that tie-breaking does not change the cost.$a59e5c7a9$, $ab9724f85$[{"point": "Merge steps", "marks": 1.5}, {"point": "Huffman tree", "marks": 1}, {"point": "Codes", "marks": 1.5}, {"point": "Average length 2.52", "marks": 1}]$ab9724f85$::jsonb, 5, $a4c425a55$written$a4c425a55$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a90662dbe$5825a7d9-873a-48f2-a8aa-05ba805b23d4$a90662dbe$::uuid, $a984c75ff$| Job | a | b | c | d | e | f | g | h | i |
|---|---|---|---|---|---|---|---|---|---|
| Profit | 15 | 20 | 30 | 18 | 18 | 10 | 23 | 16 | 25 |
| Deadline | 7 | 2 | 5 | 3 | 4 | 5 | 2 | 7 | 3 |

**Greedy job sequencing:** sort by profit (descending). Put each job in the **latest free slot ≤ its deadline**; reject it if there is none. The maximum deadline is 7, so there are slots 1-7.

**Order:** c (30), i (25), g (23), b (20), d (18), e (18), h (16), a (15), f (10).

| Job | Deadline | Slot given | Slots 1..7 after |
|---|---|---|---|
| c | 5 | 5 | - - - - c - - |
| i | 3 | 3 | - - i - c - - |
| g | 2 | 2 | - g i - c - - |
| b | 2 | 2 full → 1 | b g i - c - - |
| d | 3 | 3, 2, 1 full → **rejected** | |
| e | 4 | 4 | b g i e c - - |
| h | 7 | 7 | b g i e c - h |
| a | 7 | 7 full → 6 | b g i e c a h |
| f | 5 | 5..1 full → **rejected** | |

**Optimal schedule:** **b → g → i → e → c → a → h** (slots 1 to 7).

**Maximum profit = 20 + 23 + 25 + 18 + 30 + 15 + 16 = 147.**

**Why d and f are dropped:** seven jobs (b, c, d, e, f, g, i) have deadlines ≤ 5, but only 5 slots exist up to time 5. The greedy keeps the five most profitable of them (c, i, g, b, e) and drops d (18) and f (10).

**Time:** O(n²) with a simple slot search, or O(n log n) with disjoint sets.$a984c75ff$, $ae0747683$Sort by profit, assign each job the latest free slot before its deadline and show the slot array after every job; state the profit.$ae0747683$, $a22d4b7fb$[{"point": "Sorting by profit", "marks": 1}, {"point": "Slot assignment trace", "marks": 2.5}, {"point": "Schedule and profit 147", "marks": 1.5}]$a22d4b7fb$::jsonb, 5, $a19a73fe7$written$a19a73fe7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8bd25b46$0f906f90-43c6-494f-96b1-46a1c44dba23$a8bd25b46$::uuid, $a2a94f7db$**Observation:** in a max-heap A[1..n] the largest element is A[1]. The second largest must be a child of the root, because every other node has an ancestor (other than the root) that is at least as large. So it is **A[2] or A[3]**, whichever is bigger.

**Delete it:** move the last element into its place, shrink the heap, and restore the heap property with MAX-HEAPIFY. The last element is ≤ the root, so it can only need to move **down**, never up.

```
DELETE-SECOND-LARGEST(A, n)
  if n < 2  error "no second largest"
  if n = 2  n = n - 1;  return n        // A[2] is the only candidate
  if n >= 3 and A[3] > A[2]  i = 3  else  i = 2
  A[i] = A[n]                            // copy last element into the hole
  n = n - 1
  if i <= n  MAX-HEAPIFY(A, i, n)        // sift down
  return n

MAX-HEAPIFY(A, i, n)
  l = 2i;  r = 2i + 1;  largest = i
  if l <= n and A[l] > A[largest]  largest = l
  if r <= n and A[r] > A[largest]  largest = r
  if largest != i
      swap A[i], A[largest]
      MAX-HEAPIFY(A, largest, n)
```

**Example:** A = 20, 15, 10, 8, 12, 9, 4, 3.
- Second largest = max(15, 10) = 15 at i = 2.
- A[2] = A[8] = 3, n = 7 → 20, 3, 10, 8, 12, 9, 4.
- MAX-HEAPIFY(2): 3 against children 8 and 12 → swap with 12 → **20, 12, 10, 8, 3, 9, 4**.

![Deleting the second largest](https://res.cloudinary.com/y5uz1na7/image/upload/v1796748185/focus_fox/pyq_answers/daa/0f906f90-1.png)
*Before and after deleting the second largest element*

**Time:**
- Finding the element: O(1), one comparison.
- MAX-HEAPIFY: at most the height, **O(log n)**.

Total **O(log n)**.$a2a94f7db$, $a189d99f6$Argue that the second largest is a child of the root, then reuse the delete-and-heapify pattern; show a small example.$a189d99f6$, $a3c0952f0$[{"point": "Second largest is A[2] or A[3] (with reason)", "marks": 1.5}, {"point": "Algorithm", "marks": 2}, {"point": "Example and O(log n)", "marks": 1.5}]$a3c0952f0$::jsonb, 5, $a57822d1d$written$a57822d1d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aea7e48b3$80af20eb-c0f8-4730-99b3-2db08c1cc285$aea7e48b3$::uuid, $a49382bf4$focus_fox/pyq_answers/daa/80af20eb-1$a49382bf4$, $ae111a1bc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748254/focus_fox/pyq_answers/daa/80af20eb-1.png$ae111a1bc$, $ae45d2f0d$Recursion tree of the 2:1 merge sort$ae45d2f0d$, 1200, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2aed5afe$6741a95f-0ac9-4ba2-ae57-dbcc5415b97a$a2aed5afe$::uuid, $a8f6b8f86$focus_fox/pyq_answers/daa/6741a95f-1$a8f6b8f86$, $afaeabb0c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748244/focus_fox/pyq_answers/daa/6741a95f-1.png$afaeabb0c$, $a7a2f9068$Graphical meaning of O, Ω and Θ$a7a2f9068$, 1275, 480, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9bbd45c1$87f51714-4d3e-4e75-ba8f-63a7c03b5a5d$a9bbd45c1$::uuid, $abe503b0b$focus_fox/pyq_answers/daa/87f51714-1$abe503b0b$, $a3b24b1cb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748265/focus_fox/pyq_answers/daa/87f51714-1.png$a3b24b1cb$, $a5e92e0cc$Recursion tree for T(n) = 4T(n/2) + n²$a5e92e0cc$, 1250, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a88e36dc3$6530aa70-0728-45ec-a4a1-32ee7465c7bc$a88e36dc3$::uuid, $ab423109e$focus_fox/pyq_answers/daa/6530aa70-1$ab423109e$, $af87e474c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748242/focus_fox/pyq_answers/daa/6530aa70-1.png$af87e474c$, $a9d7b5b26$Step-by-step PARTITION with pivot 5$a9d7b5b26$, 1200, 700, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a40717cc4$f7a0049a-3264-443e-a3cf-b148a5c828ad$a40717cc4$::uuid, $ad21260f5$focus_fox/pyq_answers/daa/f7a0049a-1$ad21260f5$, $a5589fa3a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748366/focus_fox/pyq_answers/daa/f7a0049a-1.png$a5589fa3a$, $a703caa66$Input tree and the min-heap after BUILD-MIN-HEAP$a703caa66$, 1250, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a419b285f$9f76419a-4d27-4939-99ce-4b5c1a32c43d$a419b285f$::uuid, $a874ef1eb$focus_fox/pyq_answers/daa/9f76419a-1$a874ef1eb$, $a33d64a55$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748280/focus_fox/pyq_answers/daa/9f76419a-1.png$a33d64a55$, $a47634714$Max-heap after inserting 2 and 8$a47634714$, 900, 458, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acbc9b6df$d21cd7d1-25ed-46b5-b580-27a466fbad59$acbc9b6df$::uuid, $a971ad88b$focus_fox/pyq_answers/daa/d21cd7d1-1$a971ad88b$, $aecdaa5f2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748333/focus_fox/pyq_answers/daa/d21cd7d1-1.png$aecdaa5f2$, $afa842a33$Recursion tree for T(n) = 3T(n/4) + cn²$afa842a33$, 1300, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae7d83286$bb96fc74-fb6d-47f5-9df7-1357ed096249$ae7d83286$::uuid, $a327bdf17$focus_fox/pyq_answers/daa/bb96fc74-1$a327bdf17$, $afb28c632$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748309/focus_fox/pyq_answers/daa/bb96fc74-1.png$afb28c632$, $a426e5020$Merge sort on 38, 27, 43, 3, 9, 82, 10$a426e5020$, 900, 695, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0190ed8c$5477817c-ec8e-458a-bfa0-f8511c999ab6$a0190ed8c$::uuid, $afcd4a1fd$focus_fox/pyq_answers/daa/5477817c-1$afcd4a1fd$, $a244bc009$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748227/focus_fox/pyq_answers/daa/5477817c-1.png$a244bc009$, $a7e4eb301$MAX-HEAPIFY(A, 3) before and after$a7e4eb301$, 1300, 445, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a80ec53df$682e3bf3-8f65-4b91-8029-6ec0a73706c9$a80ec53df$::uuid, $a6f1d19af$focus_fox/pyq_answers/daa/682e3bf3-1$a6f1d19af$, $aa5b0ff34$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748246/focus_fox/pyq_answers/daa/682e3bf3-1.png$aa5b0ff34$, $a73fbc54a$PARTITION trace with pivot 6$a73fbc54a$, 1050, 780, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abb844e45$098ab809-45b3-4284-b307-cc6b622768f3$abb844e45$::uuid, $ad0afa57c$focus_fox/pyq_answers/daa/098ab809-1$ad0afa57c$, $a9cf5968e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748183/focus_fox/pyq_answers/daa/098ab809-1.png$a9cf5968e$, $ac9820bb2$Min-heap before and after HEAP-EXTRACT-MIN$ac9820bb2$, 1250, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aafa45a59$38dcd529-b185-430b-b782-03d16f2bfe27$aafa45a59$::uuid, $abad71c78$focus_fox/pyq_answers/daa/38dcd529-1$abad71c78$, $a182a908a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748215/focus_fox/pyq_answers/daa/38dcd529-1.png$a182a908a$, $a6bf1a62f$A binary max-heap$a6bf1a62f$, 800, 433, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac6886e9c$871deb36-300e-45a1-bef4-1706a6967085$ac6886e9c$::uuid, $a26ff2dd7$focus_fox/pyq_answers/daa/871deb36-1$a26ff2dd7$, $a2060add6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748261/focus_fox/pyq_answers/daa/871deb36-1.png$a2060add6$, $a16bd576b$Parenthesization tree$a16bd576b$, 900, 593, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a41ea9317$38e57aa1-8cf0-46fc-baf7-8ab7108dc46c$a41ea9317$::uuid, $ad4fa80f0$focus_fox/pyq_answers/daa/38e57aa1-1$ad4fa80f0$, $a6a186034$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748217/focus_fox/pyq_answers/daa/38e57aa1-1.png$a6a186034$, $a03b2046b$Parenthesization tree$a03b2046b$, 900, 593, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abb72a736$c2a8c134-57f2-4e65-8571-2adbea44385e$abb72a736$::uuid, $ad312b940$focus_fox/pyq_answers/daa/c2a8c134-1$ad312b940$, $acbc73e0a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748312/focus_fox/pyq_answers/daa/c2a8c134-1.png$acbc73e0a$, $a159b01dc$DFS forest with discovery/finish times and edge types$a159b01dc$, 1150, 763, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae47897c3$addfc17d-270b-4154-b70f-d65e037b28d6$ae47897c3$::uuid, $acbe4290e$focus_fox/pyq_answers/daa/addfc17d-1$acbe4290e$, $a194bef0e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748294/focus_fox/pyq_answers/daa/addfc17d-1.png$a194bef0e$, $a48f70cca$MST found by Kruskal$a48f70cca$, 1150, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a561ba2dd$aa0828b2-db70-4bac-9591-f6f65939f9be$a561ba2dd$::uuid, $ab55ab1ce$focus_fox/pyq_answers/daa/aa0828b2-1$ab55ab1ce$, $a75afc7f0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748288/focus_fox/pyq_answers/daa/aa0828b2-1.png$a75afc7f0$, $a13a882f4$O, Ω and Θ$a13a882f4$, 1275, 480, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8727246b$c5fbeb6a-ebc8-499d-b266-aaa41973b245$a8727246b$::uuid, $af89b75fe$focus_fox/pyq_answers/daa/c5fbeb6a-1$af89b75fe$, $a1488c7cc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748317/focus_fox/pyq_answers/daa/c5fbeb6a-1.png$a1488c7cc$, $a4097b18a$Insertion sort passes$a4097b18a$, 1000, 700, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac9b13986$1ab347ea-59ce-4687-bba0-c29a46f24ea7$ac9b13986$::uuid, $ad2ff47f2$focus_fox/pyq_answers/daa/1ab347ea-1$ad2ff47f2$, $af9c601ca$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748191/focus_fox/pyq_answers/daa/1ab347ea-1.png$af9c601ca$, $a549d9767$Binary search as divide and conquer$a549d9767$, 1100, 423, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2c32ea7b$28a20903-5036-4e7f-81f4-eb7d51c39230$a2c32ea7b$::uuid, $add85e0ce$focus_fox/pyq_answers/daa/28a20903-1$add85e0ce$, $adce861a7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748202/focus_fox/pyq_answers/daa/28a20903-1.png$adce861a7$, $a0c9df4af$Relationship of P, NP and NP-complete$a0c9df4af$, 1000, 580, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5ca5775c$04b472e0-b440-41e8-aa50-fd5ea4601089$a5ca5775c$::uuid, $a5c124a3f$focus_fox/pyq_answers/daa/04b472e0-1$a5c124a3f$, $a8dc1f23d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748181/focus_fox/pyq_answers/daa/04b472e0-1.png$a8dc1f23d$, $a3046e3c7$Heap before and after fixing node 3$a3046e3c7$, 1300, 445, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9681c52c$debf01c0-781b-43d1-bdba-22918ea99c2e$a9681c52c$::uuid, $a31122b9a$focus_fox/pyq_answers/daa/debf01c0-1$a31122b9a$, $ae5c6b8f0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748344/focus_fox/pyq_answers/daa/debf01c0-1.png$ae5c6b8f0$, $a131ad1ee$Recursion tree of DC-MAXMIN for n = 8$a131ad1ee$, 1050, 403, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0c1e812a$8fcfe7a7-3f82-485b-bdf8-cc906adf6fd3$a0c1e812a$::uuid, $abccf4f54$focus_fox/pyq_answers/daa/8fcfe7a7-1$abccf4f54$, $a0197e2d1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748272/focus_fox/pyq_answers/daa/8fcfe7a7-1.png$a0197e2d1$, $a26768102$DFS tree from s with d/f times$a26768102$, 1150, 588, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a47d2eabe$e516262f-c778-4c13-9a1f-e5b64ef1d43f$a47d2eabe$::uuid, $a4626b7a0$focus_fox/pyq_answers/daa/e516262f-1$a4626b7a0$, $a000c1b02$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748357/focus_fox/pyq_answers/daa/e516262f-1.png$a000c1b02$, $a60398957$Shortest-path tree from a$a60398957$, 1100, 650, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a628a084c$78b029bc-ef61-40df-a9f9-e9402d7ea710$a628a084c$::uuid, $a14ac3c41$focus_fox/pyq_answers/daa/78b029bc-1$a14ac3c41$, $ab7217660$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748247/focus_fox/pyq_answers/daa/78b029bc-1.png$ab7217660$, $ae536e169$Huffman tree$ae536e169$, 1000, 608, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a510daa70$dfa2f549-b629-4558-bc54-fd64aae0ddcc$a510daa70$::uuid, $a3e7a2375$focus_fox/pyq_answers/daa/dfa2f549-1$a3e7a2375$, $af4a25415$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748347/focus_fox/pyq_answers/daa/dfa2f549-1.png$af4a25415$, $acb2d46f4$Min-heap after inserting 2 and then 0$acb2d46f4$, 1300, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a065ad7c2$b5a911e3-6da4-4440-9e56-643d6e2c9d19$a065ad7c2$::uuid, $a099507ce$focus_fox/pyq_answers/daa/b5a911e3-1$a099507ce$, $a4f6b9947$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748301/focus_fox/pyq_answers/daa/b5a911e3-1.png$a4f6b9947$, $ab0a345dc$Heap before and after MAX-HEAP-CHANGE-KEY(A, 12, 2, 2)$ab0a345dc$, 1300, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2cd31238$c7d71322-2d69-42f7-9d81-91625851a252$a2cd31238$::uuid, $ad6cad353$focus_fox/pyq_answers/daa/c7d71322-1$ad6cad353$, $a1318e2b9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748318/focus_fox/pyq_answers/daa/c7d71322-1.png$a1318e2b9$, $aeb7e7d22$Input tree and max-heap$aeb7e7d22$, 1200, 465, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab632a96b$c869abba-354d-479e-b3dc-25f17f2080f0$ab632a96b$::uuid, $ac140238e$focus_fox/pyq_answers/daa/c869abba-1$ac140238e$, $aeb5d9990$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748325/focus_fox/pyq_answers/daa/c869abba-1.png$aeb5d9990$, $a821ccbfa$Optimal parenthesization$a821ccbfa$, 1050, 498, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa0c661f8$d69a2f6e-a2aa-46b9-9452-d8a52acd78cf$aa0c661f8$::uuid, $a190adb78$focus_fox/pyq_answers/daa/d69a2f6e-1$a190adb78$, $a9bf20945$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748335/focus_fox/pyq_answers/daa/d69a2f6e-1.png$a9bf20945$, $a69ab9e52$Huffman tree$a69ab9e52$, 1000, 583, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac784ccc5$d69a2f6e-a2aa-46b9-9452-d8a52acd78cf$ac784ccc5$::uuid, $adf8ce398$focus_fox/pyq_answers/daa/d69a2f6e-2$adf8ce398$, $a5682af1c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748338/focus_fox/pyq_answers/daa/d69a2f6e-2.png$a5682af1c$, $ab4588a89$Fixed-length decode tree$ab4588a89$, 1000, 545, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3553c78c$b76889f8-4808-4fc9-a1c3-81a71fbb239a$a3553c78c$::uuid, $a2054e31a$focus_fox/pyq_answers/daa/b76889f8-1$a2054e31a$, $a877348ff$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748304/focus_fox/pyq_answers/daa/b76889f8-1.png$a877348ff$, $aab60f121$DFS tree with edge classification$aab60f121$, 1050, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6e8e8fc0$aad5418c-90ed-4f8e-ae2f-1bb8a666aa7e$a6e8e8fc0$::uuid, $a06f45f04$focus_fox/pyq_answers/daa/aad5418c-1$a06f45f04$, $ae01c1465$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748291/focus_fox/pyq_answers/daa/aad5418c-1.png$ae01c1465$, $ae8d7a513$Input graph$ae8d7a513$, 900, 588, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac2f60d78$2ef8c290-2394-45ac-af16-387758db0ae4$ac2f60d78$::uuid, $a85a8b694$focus_fox/pyq_answers/daa/2ef8c290-1$a85a8b694$, $af46af3d6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748206/focus_fox/pyq_answers/daa/2ef8c290-1.png$af46af3d6$, $a52111866$Shortest-path tree from a$a52111866$, 1175, 800, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a16c0a8a1$1b5c5cbc-03a1-434b-b493-805c77f03c9f$a16c0a8a1$::uuid, $a9de9ad26$focus_fox/pyq_answers/daa/1b5c5cbc-1$a9de9ad26$, $a4e859b9e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748193/focus_fox/pyq_answers/daa/1b5c5cbc-1.png$a4e859b9e$, $a15676159$BFS tree from S$a15676159$, 1125, 663, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a201c5be6$e4dca830-4273-49d5-b710-31a1922cceeb$a201c5be6$::uuid, $a953f5eb8$focus_fox/pyq_answers/daa/e4dca830-1$a953f5eb8$, $a439487fc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748352/focus_fox/pyq_answers/daa/e4dca830-1.png$a439487fc$, $a31fe229e$MST by Kruskal$a31fe229e$, 1150, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afb9cfdb3$cd2deba4-6c20-4d78-a34d-8c96e0922344$afb9cfdb3$::uuid, $a078314dc$focus_fox/pyq_answers/daa/cd2deba4-1$a078314dc$, $a0ca9a6a6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748331/focus_fox/pyq_answers/daa/cd2deba4-1.png$a0ca9a6a6$, $af199b521$MST by Prim$af199b521$, 1200, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a20084377$deb8f0df-afb1-4474-9af1-8331b0e2924d$a20084377$::uuid, $a450e9712$focus_fox/pyq_answers/daa/deb8f0df-1$a450e9712$, $a6172ebbf$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748343/focus_fox/pyq_answers/daa/deb8f0df-1.png$a6172ebbf$, $a62b91b32$Recursion tree for T(n) = T(n/3) + T(2n/3) + cn$a62b91b32$, 1200, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a49e52486$85779b53-2c2e-44c4-9e4c-740ddc7d0185$a49e52486$::uuid, $aef687095$focus_fox/pyq_answers/daa/85779b53-1$aef687095$, $a92925727$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748256/focus_fox/pyq_answers/daa/85779b53-1.png$a92925727$, $ad8222f59$Min-heap 1, 3, 2, 7, 5, 4, 9$ad8222f59$, 850, 458, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a10200848$580b13b2-0ef9-46f9-9701-f6a87ba5bca1$a10200848$::uuid, $ac478f3ec$focus_fox/pyq_answers/daa/580b13b2-1$ac478f3ec$, $ad5a52d07$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748234/focus_fox/pyq_answers/daa/580b13b2-1.png$ad5a52d07$, $a2eff1237$Deleting index 9$a2eff1237$, 1300, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a64a4a68c$580b13b2-0ef9-46f9-9701-f6a87ba5bca1$a64a4a68c$::uuid, $a0b64dedb$focus_fox/pyq_answers/daa/580b13b2-2$a0b64dedb$, $acc844c15$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748237/focus_fox/pyq_answers/daa/580b13b2-2.png$acc844c15$, $a19e33a89$Deleting index 1$a19e33a89$, 1300, 463, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a58c94fff$5477c00d-4c22-4810-9490-ec5865f00a42$a58c94fff$::uuid, $a29651ba1$focus_fox/pyq_answers/daa/5477c00d-1$a29651ba1$, $a5c66b19d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748231/focus_fox/pyq_answers/daa/5477c00d-1.png$a5c66b19d$, $a2de85e4c$Huffman tree$a2de85e4c$, 1000, 593, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9e99987b$27b3885b-4954-45a9-a1b8-953113c17a76$a9e99987b$::uuid, $a55f6dc21$focus_fox/pyq_answers/daa/27b3885b-1$a55f6dc21$, $a96c2f2c9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748198/focus_fox/pyq_answers/daa/27b3885b-1.png$a96c2f2c9$, $a32197777$Resulting max-heap$a32197777$, 950, 573, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7d6771b5$93ea8af2-0f04-40b5-a309-8d340ac69488$a7d6771b5$::uuid, $a2118f50f$focus_fox/pyq_answers/daa/93ea8af2-1$a2118f50f$, $aee62460d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748275/focus_fox/pyq_answers/daa/93ea8af2-1.png$aee62460d$, $a6c1304d1$P, NP, NP-complete and NP-hard$a6c1304d1$, 1225, 555, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a89064f84$e177f405-2d4f-4b9a-bb6e-e9dfaa5c3f8d$a89064f84$::uuid, $a85f29b11$focus_fox/pyq_answers/daa/e177f405-1$a85f29b11$, $a2b77da56$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748350/focus_fox/pyq_answers/daa/e177f405-1.png$a2b77da56$, $ac8d1194b$Recursion tree$ac8d1194b$, 1200, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a29722c38$8c318b92-fce8-4556-9a2e-d25fbd98160a$a29722c38$::uuid, $a5e7fad0a$focus_fox/pyq_answers/daa/8c318b92-1$a5e7fad0a$, $ace509003$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748268/focus_fox/pyq_answers/daa/8c318b92-1.png$ace509003$, $a59b0627b$DFS tree with edge classification$a59b0627b$, 1050, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a98b2c804$b2ba5b0a-d6f1-492d-989e-5b2a0bb7326b$a98b2c804$::uuid, $afeee7b05$focus_fox/pyq_answers/daa/b2ba5b0a-1$afeee7b05$, $a36c2ef49$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748300/focus_fox/pyq_answers/daa/b2ba5b0a-1.png$a36c2ef49$, $aae77ba3b$Huffman tree$aae77ba3b$, 1000, 553, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a711adef7$9eb0b520-99e0-4cba-beb9-552d0991becc$a711adef7$::uuid, $a75181723$focus_fox/pyq_answers/daa/9eb0b520-1$a75181723$, $ac4f76553$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748278/focus_fox/pyq_answers/daa/9eb0b520-1.png$ac4f76553$, $ad1113262$Shortest-path tree from P$ad1113262$, 950, 700, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac3ec4a97$0197e9b6-d3ee-4c8f-899e-9f6f9ae8d07c$ac3ec4a97$::uuid, $af219e757$focus_fox/pyq_answers/daa/0197e9b6-1$af219e757$, $a01ec70fd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748176/focus_fox/pyq_answers/daa/0197e9b6-1.png$a01ec70fd$, $ae1e1bf90$Path compression$ae1e1bf90$, 500, 403, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acdcdb096$0197e9b6-d3ee-4c8f-899e-9f6f9ae8d07c$acdcdb096$::uuid, $a978e6dea$focus_fox/pyq_answers/daa/0197e9b6-2$a978e6dea$, $a60d0172a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748179/focus_fox/pyq_answers/daa/0197e9b6-2.png$a60d0172a$, $a6764334c$Path compression result$a6764334c$, 500, 278, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a04fca92b$3c231177-0c9c-4767-9dfc-666919a45a19$a04fca92b$::uuid, $a8c66526a$focus_fox/pyq_answers/daa/3c231177-1$a8c66526a$, $a67800e43$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748219/focus_fox/pyq_answers/daa/3c231177-1.png$a67800e43$, $aa94e4e37$Huffman tree$aa94e4e37$, 950, 555, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aec5bcaa8$7bc52ae2-38e7-40e4-8098-e2b30f41689c$aec5bcaa8$::uuid, $a4a70e034$focus_fox/pyq_answers/daa/7bc52ae2-1$a4a70e034$, $a552ee8a5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748251/focus_fox/pyq_answers/daa/7bc52ae2-1.png$a552ee8a5$, $a0ab5af6e$P, NP and NP-complete$a0ab5af6e$, 1000, 580, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ade5f70a9$235a4252-b42c-440a-ac6e-7d22fe30309f$ade5f70a9$::uuid, $a8f319338$focus_fox/pyq_answers/daa/235a4252-1$a8f319338$, $a51e46370$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748195/focus_fox/pyq_answers/daa/235a4252-1.png$a51e46370$, $ac8d1bc20$P, NP and NPC$ac8d1bc20$, 1000, 580, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa3416f90$da7c4a26-9d80-4765-bd57-d48c783c4c3f$aa3416f90$::uuid, $a08ad735e$focus_fox/pyq_answers/daa/da7c4a26-1$a08ad735e$, $ae7566f33$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748341/focus_fox/pyq_answers/daa/da7c4a26-1.png$ae7566f33$, $ac06c8442$Recursion tree$ac06c8442$, 900, 383, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a72ef41fd$13018484-e09b-41c0-883a-59693acff8a6$a72ef41fd$::uuid, $a8636c19d$focus_fox/pyq_answers/daa/13018484-1$a8636c19d$, $aa867c3ba$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748187/focus_fox/pyq_answers/daa/13018484-1.png$aa867c3ba$, $a95d69c73$Min-heaps$a95d69c73$, 1200, 465, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a09cf062c$80a96fc4-199f-473b-a45e-02d6d35373fb$a09cf062c$::uuid, $a4f450c80$focus_fox/pyq_answers/daa/80a96fc4-1$a4f450c80$, $a0e43c14f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748253/focus_fox/pyq_answers/daa/80a96fc4-1.png$a0e43c14f$, $a708535cd$Recursion tree$a708535cd$, 1200, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a46cfe414$2a247b07-749c-4f7d-9036-cc9383a6b3ab$a46cfe414$::uuid, $af63fae28$focus_fox/pyq_answers/daa/2a247b07-1$af63fae28$, $a65dc7de4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748204/focus_fox/pyq_answers/daa/2a247b07-1.png$a65dc7de4$, $a5406f914$Input tree and min-heap$a5406f914$, 1300, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a77eb708e$ea9c2f36-5e0e-40f3-ad8a-23b3df730ff1$a77eb708e$::uuid, $a4c0f6b4e$focus_fox/pyq_answers/daa/ea9c2f36-1$a4c0f6b4e$, $ad2c5d535$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748363/focus_fox/pyq_answers/daa/ea9c2f36-1.png$ad2c5d535$, $abf1e2cfd$Huffman decode tree$abf1e2cfd$, 1050, 670, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aeb891a54$4b836f5c-2904-4cf9-9876-832f925733eb$aeb891a54$::uuid, $a753208c6$focus_fox/pyq_answers/daa/4b836f5c-1$a753208c6$, $a1eee6a8b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748221/focus_fox/pyq_answers/daa/4b836f5c-1.png$a1eee6a8b$, $a00c90b0f$Kruskal MST$a00c90b0f$, 1225, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a34be2f30$34eefa93-13b2-47f4-b179-f6b4f5f82b77$a34be2f30$::uuid, $ab5ab264e$focus_fox/pyq_answers/daa/34eefa93-1$ab5ab264e$, $a00794216$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748213/focus_fox/pyq_answers/daa/34eefa93-1.png$a00794216$, $a6484b58f$Build max-heap$a6484b58f$, 1300, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a97682e3e$7b59c91e-1170-4428-9f2e-c810dd1c9e2d$a97682e3e$::uuid, $aed909daa$focus_fox/pyq_answers/daa/7b59c91e-1$aed909daa$, $a245b8bce$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748249/focus_fox/pyq_answers/daa/7b59c91e-1.png$a245b8bce$, $ac6a3517d$Prim MST$ac6a3517d$, 1225, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afc5a7634$1822cd2a-5183-4dbf-9fe1-785bd2f9878e$afc5a7634$::uuid, $aaa3f2264$focus_fox/pyq_answers/daa/1822cd2a-1$aaa3f2264$, $a7e684655$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748189/focus_fox/pyq_answers/daa/1822cd2a-1.png$a7e684655$, $aaf5c1372$Shortest path tree$aaf5c1372$, 1175, 763, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abb655386$873ff849-1ea4-470b-89ee-b1f2294c117e$abb655386$::uuid, $a76688372$focus_fox/pyq_answers/daa/873ff849-1$a76688372$, $a93f15be1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748264/focus_fox/pyq_answers/daa/873ff849-1.png$a93f15be1$, $a97717edf$Huffman tree$a97717edf$, 1100, 670, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6eb95d2a$86daf7f1-1805-45e7-ae4e-aac237ca4bb3$a6eb95d2a$::uuid, $ae15293cf$focus_fox/pyq_answers/daa/86daf7f1-1$ae15293cf$, $ae95e507c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748258/focus_fox/pyq_answers/daa/86daf7f1-1.png$ae95e507c$, $ab44bb44e$Huffman tree$ab44bb44e$, 1100, 670, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a41d0b77c$50cd5bf5-0cfc-4685-884f-6d142a586c3e$a41d0b77c$::uuid, $a67395707$focus_fox/pyq_answers/daa/50cd5bf5-1$a67395707$, $a1e7beff8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748225/focus_fox/pyq_answers/daa/50cd5bf5-1.png$a1e7beff8$, $a61681d97$Huffman tree$a61681d97$, 1100, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af097e901$cc284150-22cc-4f9f-808c-03899e1d9bd2$af097e901$::uuid, $afc75a30c$focus_fox/pyq_answers/daa/cc284150-1$afc75a30c$, $ac367fb29$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748328/focus_fox/pyq_answers/daa/cc284150-1.png$ac367fb29$, $a95d652da$Shortest path tree$a95d652da$, 1225, 738, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afe90fe6d$8e004b9b-44fc-4b6f-a9ab-c6e08d4470ce$afe90fe6d$::uuid, $aa2500617$focus_fox/pyq_answers/daa/8e004b9b-1$aa2500617$, $add75747c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748269/focus_fox/pyq_answers/daa/8e004b9b-1.png$add75747c$, $ab02ff069$P, NP, NPC, NP-hard$ab02ff069$, 1000, 580, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3a432a3c$d92517c8-2f0a-4c1e-819c-e1a32470dd30$a3a432a3c$::uuid, $a3ef4db6d$focus_fox/pyq_answers/daa/d92517c8-1$a3ef4db6d$, $a86bcfff3$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748339/focus_fox/pyq_answers/daa/d92517c8-1.png$a86bcfff3$, $a27a98d79$Recursion tree$a27a98d79$, 1200, 530, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4335dd52$a4dfb8a3-8a8b-4551-829a-bc428333d3ea$a4335dd52$::uuid, $a16113f8b$focus_fox/pyq_answers/daa/a4dfb8a3-1$a16113f8b$, $a65764f6f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748283/focus_fox/pyq_answers/daa/a4dfb8a3-1.png$a65764f6f$, $aa7c8bf3e$Huffman tree$aa7c8bf3e$, 1050, 753, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a809b7afb$343bbb65-49a0-4d6d-b605-ddd9cf8c033e$a809b7afb$::uuid, $a33ffa863$focus_fox/pyq_answers/daa/343bbb65-1$a33ffa863$, $a7b9b70a5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748210/focus_fox/pyq_answers/daa/343bbb65-1.png$a7b9b70a5$, $aadf5088d$Tromino tiling of a 4 × 4 board$aadf5088d$, 1150, 600, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6f2f0638$aa033494-caec-46eb-b6c7-676daee33b69$a6f2f0638$::uuid, $a7361a633$focus_fox/pyq_answers/daa/aa033494-1$a7361a633$, $a7d925566$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748286/focus_fox/pyq_answers/daa/aa033494-1.png$a7d925566$, $aac0974b7$Huffman tree$aac0974b7$, 1100, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab5b8b401$0f906f90-43c6-494f-96b1-46a1c44dba23$ab5b8b401$::uuid, $a261f4455$focus_fox/pyq_answers/daa/0f906f90-1$a261f4455$, $a0e19ae45$https://res.cloudinary.com/y5uz1na7/image/upload/v1796748185/focus_fox/pyq_answers/daa/0f906f90-1.png$a0e19ae45$, $a4c5dc3c9$Deleting the second largest$a4c5dc3c9$, 1300, 463, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
commit;
