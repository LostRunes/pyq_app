-- Seed: Operating Systems (CS20002) model answers. Generated; re-running it updates in place.
-- Content project hoihnpzdlivaoywrshmk. Apply after 20261208120000_create_question_answers.sql.
begin;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2c17aefb$6fe3911d-dbb6-458e-ae8e-c1125f9c8397$a2c17aefb$::uuid, $a54020128$**Given:** block size = 1024 B, block address = 8 B.

```
Pointers per index block = 1024 / 8 = 128

Direct          = 8              =         8 blocks
Single indirect = 128            =       128 blocks
Double indirect = 128^2          =    16,384 blocks
Triple indirect = 128^3          = 2,097,152 blocks
                                   -------------
Total                            = 2,113,672 blocks

Max file size = 2,113,672 x 1024 B
              = 2,164,400,128 bytes  (about 2.02 GB, roughly 2 GB)
```

![i-node with 8 direct, single, double and triple indirect pointers](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736154/focus_fox/pyq_answers/operating_systems/6fe3911d-1.png)
*i-node with 8 direct, single, double and triple indirect pointers*

> **Note:** The triple-indirect part dominates: 128<sup>3</sup> x 1 KB = 2 GB.$a54020128$, $ab3e129bc$Always compute pointers per block first (block size / address size) and show each level separately; examiners award marks for the per-level breakdown.$ab3e129bc$, null, 2, $ab99170a9$written$ab99170a9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a24b85986$0693bb8b-e1b4-4293-b872-e54f228b28d8$a24b85986$::uuid, $a89342fd9$**Initial values:** A = 0, B = 0, C = 1, D = 1. Each process waits on one semaphore and signals another:

| Process | Waits on | Signals | Can start initially? |
|---|---|---|---|
| P1 | A (0) | C | No, needs P4's V(A) |
| P2 | B (0) | D | No, needs P3's V(B) |
| P3 | C (1) | B | Yes |
| P4 | D (1) | A | Yes |

So the only constraints are **P3 before P2** and **P4 before P1**. Interleaving these two chains gives 4!/(2!·2!) = **6 possible orders**:

1. P3 → P2 → P4 → P1
2. P3 → P4 → P2 → P1
3. P3 → P4 → P1 → P2
4. P4 → P1 → P3 → P2
5. P4 → P3 → P2 → P1
6. P4 → P3 → P1 → P2

> **Note:** Each process is assumed to run its body once. The V(C) of P1 and V(D) of P2 only raise C and D back to 1; no process is waiting on them.$a89342fd9$, $af6771a10$Find which processes can start (semaphore value 1), then list the precedence pairs; counting interleavings (here 6) shows you have not missed any order.$af6771a10$, null, 2, $a77c52e9c$written$a77c52e9c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a71c5da55$f35c6523-0786-45b1-969b-7d0b0ca46a8c$a71c5da55$::uuid, $aeed234ef$| Deadlock | Starvation |
|---|---|
| A set of processes each wait for a resource held by another process in the set; **none** can ever proceed. | A process waits **indefinitely** because others keep getting the resource ahead of it. |
| Caused by circular wait (with mutual exclusion, hold-and-wait, no preemption). | Caused by unfair scheduling or allocation policy (e.g. priority scheduling). |
| All involved processes are blocked. | Other processes keep running; only the victim waits. |
| Handled by prevention, avoidance (Banker's), detection and recovery. | Handled by **aging** (gradually raising the priority of waiting processes). |

> **Example:** P1 holds R1 and wants R2 while P2 holds R2 and wants R1: deadlock. A low-priority process that never gets the CPU because high-priority jobs keep arriving: starvation.$aeed234ef$, $a87b4b748$State that every deadlock implies starvation of the involved processes but not vice versa, and name aging as the cure for starvation.$a87b4b748$, null, 2, $a9d42b0a5$written$a9d42b0a5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d944b08$cfe944c8-dd00-4449-bd7e-c0e93910c9ae$a6d944b08$::uuid, $ae5b43e40$| Counting semaphore | Binary semaphore |
|---|---|
| Integer value can range over an unrestricted domain (0, 1, 2, ...). | Value is only 0 or 1. |
| Controls access to a resource with **multiple instances**. | Provides **mutual exclusion** (acts like a mutex lock). |
| Initialised to the number of available instances. | Initialised to 1. |

> **Example (counting):** a pool of 5 printers: `semaphore printers = 5;` each process does `wait(printers)` before using a printer and `signal(printers)` after; the 6th process blocks.

> **Example (binary):** `semaphore mutex = 1; wait(mutex); /* critical section */ signal(mutex);` lets only one process into the critical section.$ae5b43e40$, $acb7765aa$Give one code-level example of each; just saying "binary = 0/1" earns only half the marks.$acb7765aa$, null, 2, $af4ac79c9$written$af4ac79c9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a16fe66f0$f2118a47-b09e-4df1-8724-a4e2b22e2a48$a16fe66f0$::uuid, $afa4a495b$**SPOOLing** (Simultaneous Peripheral Operations On-Line) uses the **disk as a large buffer** between slow I/O devices and the CPU. Input cards/jobs are read to disk in advance, and output meant for the printer is written to disk and printed later.

**How it improves a batch system:**
- The CPU reads input from and writes output to the fast disk instead of the slow device, so it does not sit idle.
- I/O of one job **overlaps with computation of other jobs**, which raises CPU utilisation and throughput.
- A **job pool** builds up on disk, so the OS can choose which job to run next (job scheduling).
- Shared devices such as printers can serve many jobs one after another without mixing their output.$afa4a495b$, $a9ffe7d2f$Mention the disk acting as a buffer and the overlap of I/O of one job with the computation of another; that overlap is the key point.$a9ffe7d2f$, null, 2, $a20ac681e$written$a20ac681e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a70f2b8c6$00715d59-f157-421d-9b22-21a87a0b3bcc$a70f2b8c6$::uuid, $af6286d60$| Compile-time binding | Load-time binding |
|---|---|
| Physical address is known **when the program is compiled**; the compiler generates **absolute code**. | Final address is not known at compile time; the compiler generates **relocatable code**. |
| Binding is done by the compiler. | Binding is done by the **loader** when the program is loaded into memory. |
| If the starting location changes, the program must be **recompiled**. | If the starting location changes, the program only needs to be **reloaded**. |
| Example: MS-DOS `.COM` programs. | Example: relocatable object code loaded at a base address. |

> **Note:** In both cases the address is fixed once the program starts; only **execution-time binding** allows the process to move during execution (needs an MMU/relocation register).$af6286d60$, $a53fa96ee$Use the terms "absolute code" and "relocatable code"; examiners look for these two keywords.$a53fa96ee$, null, 2, $a6d5f15a2$written$a6d5f15a2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04f74430$c4d210a3-ce41-420d-a77f-636250e262ee$a04f74430$::uuid, $ac78e3b22$> **Note:** The wait-for graph from the original paper is not available, so the method is shown; apply it to the given graph.

**Method:**
1. In a wait-for graph an edge **Pi → Pj** means Pi is waiting for a resource held by Pj.
2. With single-instance resources, **a deadlock exists if and only if the graph has a cycle**.
3. Search for a cycle (follow edges from each node; depth-first search).
   - **Cycle found:** write it, e.g. P1 → P2 → P4 → P1; those processes are deadlocked.
   - **No cycle:** repeatedly remove a node with **no outgoing edge** (it is not waiting, so it can finish) along with the edges pointing to it. The order of removal is a valid execution sequence.

> **Example:** edges P1→P2, P2→P3, P3→P5, P4→P5. P5 waits for no one, so it runs first; then P3, P4, P2, P1. Sequence: P5, P3, P4, P2, P1. No deadlock.$ac78e3b22$, $ab44ba202$Write the cycle explicitly with arrows, or the full safe execution order; a bare yes/no gets little credit.$ab44ba202$, null, 2, $a9c4c5a27$written$a9c4c5a27$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afe210dd5$3b9f4d17-f87e-4f6b-9fbd-5e1b179611eb$afe210dd5$::uuid, $a7839cb37$A **thread** is called a **light-weight process (LWP)** because it is the basic unit of CPU utilisation but carries very little of its own state: only a **thread ID, program counter, register set and stack**. It **shares the code, data, open files and address space** of its process with the other threads. So creating, switching and terminating a thread is much cheaper than for a full process.

**Types of threads:**
- **User-level threads:** managed by a thread library in user space (e.g. POSIX Pthreads library, Java green threads); fast, but the kernel does not see them, so one blocking call can block the whole process.
- **Kernel-level threads:** created and scheduled by the OS kernel (e.g. Windows, Linux threads); slower to manage but can run in parallel on multiple CPUs.

They are linked by the **many-to-one, one-to-one and many-to-many** models.$a7839cb37$, $a3c71cc11$Say what a thread shares and what it owns; that is the reason for "light weight".$a3c71cc11$, null, 2, $ae25c2a8d$written$ae25c2a8d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac25d5961$a153c431-706e-4108-8b3f-4948274a115d$ac25d5961$::uuid, $a9d5347ce$Partitions in order: **100K, 500K, 200K, 300K, 600K**. Processes in order: **212K, 417K, 112K, 426K**. Each hole can be split; the leftover stays a free hole.

### First-fit (first hole big enough)
| Process | Placed in | Hole left |
|---|---|---|
| 212K | 500K | 288K |
| 417K | 600K | 183K |
| 112K | 288K (left of 500K) | 176K |
| 426K | **must wait** (largest hole 300K) | — |

### Best-fit (smallest hole big enough)
| Process | Placed in | Hole left |
|---|---|---|
| 212K | 300K | 88K |
| 417K | 500K | 83K |
| 112K | 200K | 88K |
| 426K | 600K | 174K |

### Worst-fit (largest hole)
| Process | Placed in | Hole left |
|---|---|---|
| 212K | 600K | 388K |
| 417K | 500K | 83K |
| 112K | 388K (left of 600K) | 276K |
| 426K | **must wait** (largest hole 300K) | — |

### Most efficient
**Best-fit** is the most efficient here: it is the only algorithm that places **all four** processes, because it saves the large 600K hole for the 426K process. First-fit and worst-fit leave 426K waiting even though the total free memory is enough (external fragmentation).$a9d5347ce$, $a6dfe0a0f$Show a table for every algorithm and state clearly which process cannot be allocated; conclude with the reason best-fit wins.$a6dfe0a0f$, $ac833a151$[{"point": "First-fit allocation", "marks": 1.5}, {"point": "Best-fit allocation", "marks": 1.5}, {"point": "Worst-fit allocation", "marks": 1.5}, {"point": "Conclusion with reason", "marks": 0.5}]$ac833a151$::jsonb, 5, $a39ef9a8c$written$a39ef9a8c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aab5b9b16$663fde4b-bb7c-4a34-833a-88cd252e6d0a$aab5b9b16$::uuid, $ae2d82bee$The three file allocation methods decide how disk blocks are given to a file.

![Contiguous, linked and indexed allocation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736151/focus_fox/pyq_answers/operating_systems/663fde4b-1.png)
*Contiguous, linked and indexed allocation*

### 1. Contiguous allocation
Each file occupies a set of **consecutive blocks**; the directory stores the start block and length.
- **Advantages:** simple; supports both sequential and **direct access** (block i = start + i); minimum disk seeks, so fast.
- **Disadvantages:** **external fragmentation**; file size must be known in advance; a file is hard to grow; needs compaction.

### 2. Linked allocation
Each file is a **linked list of blocks** scattered anywhere; each block holds a pointer to the next. The directory stores the first and last block.
- **Advantages:** no external fragmentation; files can grow easily; no need to declare size.
- **Disadvantages:** only **sequential access** is efficient (to reach block i, follow i pointers); space is used by pointers; **reliability**: one damaged pointer loses the rest of the file. (FAT keeps the links in a table to reduce this.)

### 3. Indexed allocation
All pointers of a file are kept together in an **index block**; the directory stores the index block address.
- **Advantages:** supports **direct access** without external fragmentation; file can grow.
- **Disadvantages:** **index block overhead** (wasteful for small files); a large file needs linked, multilevel or combined (UNIX i-node) index schemes.

| Method | Direct access | External fragmentation | Growth |
|---|---|---|---|
| Contiguous | Yes (fast) | Yes | Difficult |
| Linked | No | No | Easy |
| Indexed | Yes | No | Easy |$ae2d82bee$, $a19a137ef$A neat sketch of the three methods plus a comparison table covers what examiners look for; always mention external fragmentation and direct access.$a19a137ef$, $a213a0570$[{"point": "Contiguous with pros/cons", "marks": 1.5}, {"point": "Linked with pros/cons", "marks": 1.5}, {"point": "Indexed with pros/cons", "marks": 1.5}, {"point": "Diagram/comparison", "marks": 0.5}]$a213a0570$::jsonb, 5, $ad8e40fa6$written$ad8e40fa6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad5cb887e$30ed260d-e1ae-48d8-859c-717ceafab4d3$ad5cb887e$::uuid, $affd2cb59$**Why a monitor is necessary:** semaphores are powerful but error-prone. A single programmer mistake such as `signal(mutex) ... wait(mutex)` (wrong order), `wait(mutex) ... wait(mutex)` or a forgotten `wait()` breaks mutual exclusion or causes deadlock, and such timing errors are hard to detect. A **monitor** is a high-level language construct (abstract data type) that **guarantees mutual exclusion automatically**: only one process can be active inside the monitor at a time.

![Schematic view of a monitor with condition variables](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736095/focus_fox/pyq_answers/operating_systems/30ed260d-1.png)
*Schematic view of a monitor with condition variables*

**Components of a monitor:**
1. **Shared (private) data:** variables that can be accessed only by the monitor's procedures.
2. **Procedures (operations):** the only way to access the shared data.
3. **Initialization code:** sets the shared data when the monitor is created.
4. **Entry queue:** processes waiting to enter the monitor.
5. **Condition variables** (`condition x, y;`) with two operations:
   - `x.wait()`: the calling process is suspended and releases the monitor;
   - `x.signal()`: resumes exactly one suspended process (no effect if none is waiting, unlike a semaphore's signal).

**Example: bounded buffer**
```
monitor BoundedBuffer {
    item buffer[N]; int count = 0, in = 0, out = 0;
    condition notFull, notEmpty;

    void insert(item x) {
        if (count == N) notFull.wait();
        buffer[in] = x; in = (in + 1) % N; count++;
        notEmpty.signal();
    }
    item remove() {
        if (count == 0) notEmpty.wait();
        item x = buffer[out]; out = (out + 1) % N; count--;
        notFull.signal();
        return x;
    }
}
```
The producer calls `insert()` and the consumer calls `remove()`; the monitor handles mutual exclusion, and the condition variables handle the full/empty waiting.$affd2cb59$, $a4e05ed0e$Draw the monitor schematic and stress that x.signal() does nothing if no process is waiting; this contrast with semaphores is a favourite viva/exam point.$a4e05ed0e$, $acca7dc78$[{"point": "Need for monitor (semaphore problems)", "marks": 1}, {"point": "Components incl. condition variables", "marks": 2}, {"point": "Diagram", "marks": 1}, {"point": "Example", "marks": 1}]$acca7dc78$::jsonb, 5, $a67fa14e8$written$a67fa14e8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0558ec33$01d962e7-c1ed-4c83-a2fd-a2db16ed731f$a0558ec33$::uuid, $aedb0ae7d$**Assumptions:** a smaller priority number means higher priority; in RR, a process arriving at the same instant a quantum expires joins the ready queue **before** the preempted process.

### (a) Round Robin, q = 2
Ready-queue trace: t=0 P3 · t=2 P0, P2, P3 · t=4 P2, P3, P1, P4, P0 · ...

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736059/focus_fox/pyq_answers/operating_systems/01d962e7-1.png)
*RR Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P0 | 1 | 7 | 2 | 23 | 22 | 15 | 1 |
| P1 | 3 | 2 | 1 | 9 | 6 | 4 | 4 |
| P2 | 2 | 5 | 4 | 20 | 18 | 13 | 2 |
| P3 | 0 | 3 | 7 | 7 | 7 | 4 | 0 |
| P4 | 3 | 7 | 2 | 24 | 21 | 14 | 6 |

**Average TAT = 74/5 = 14.8**, **Average WT = 50/5 = 10**

### (b) Preemptive priority
- t=0: only P3 (priority 7) runs.
- t=1: P0 (priority 2) arrives and preempts P3.
- t=3: P1 (priority 1) arrives and preempts P0; finishes at 5.
- t=5: P0 and P4 both have priority 2; P0 arrived first, runs to 10. Then P4 (10–17), P2 (17–22), P3 (22–24).

![Preemptive priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736061/focus_fox/pyq_answers/operating_systems/01d962e7-2.png)
*Preemptive priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P0 | 1 | 7 | 2 | 10 | 9 | 2 | 0 |
| P1 | 3 | 2 | 1 | 5 | 2 | 0 | 0 |
| P2 | 2 | 5 | 4 | 22 | 20 | 15 | 15 |
| P3 | 0 | 3 | 7 | 24 | 24 | 21 | 0 |
| P4 | 3 | 7 | 2 | 17 | 14 | 7 | 7 |

**Average TAT = 69/5 = 13.8**, **Average WT = 45/5 = 9**

> **Note:** Preemptive priority gives the lower average waiting time here, but P3 (lowest priority) waits 21 units: a sign of possible starvation.$aedb0ae7d$, $a7fdf82f7$Write the ready queue at each quantum boundary for RR and state your tie-breaking rule; most lost marks come from a wrong queue order.$a7fdf82f7$, $a38992d16$[{"point": "RR Gantt chart", "marks": 1.5}, {"point": "RR average WT and TAT", "marks": 1}, {"point": "Priority Gantt chart", "marks": 1.5}, {"point": "Priority average WT and TAT", "marks": 1}]$a38992d16$::jsonb, 5, $a9ed5842c$written$a9ed5842c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a202da9eb$60e26605-3826-44dc-9aec-77ea1894abbd$a202da9eb$::uuid, $abeba850a$**Paging** is a memory-management scheme that allows the physical address space of a process to be **non-contiguous**. Physical memory is divided into fixed-size blocks called **frames**, and logical memory into blocks of the same size called **pages**. Any page can be loaded into any free frame, so there is **no external fragmentation** (only a little internal fragmentation in the last page).

**Address translation:**
1. Every logical address generated by the CPU is split into a **page number (p)** and a **page offset (d)**. For a logical address space of 2<sup>m</sup> and page size 2<sup>n</sup>, p = high-order m − n bits, d = low-order n bits.
2. p is used as an index into the process's **page table**, which gives the **frame number f**.
3. The physical address is **f × page size + d**, i.e. f concatenated with d.

![Paging hardware with TLB](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736147/focus_fox/pyq_answers/operating_systems/60e26605-1.png)
*Paging hardware with TLB*

**Hardware implementation using a TLB:**
- The page table is kept in main memory, pointed to by the **page-table base register (PTBR)**. Then every data access needs **two memory accesses** (page table + data).
- To avoid this, a small, fast associative cache called the **Translation Look-aside Buffer (TLB)** holds recently used (page, frame) pairs. All entries are searched in parallel.
- **TLB hit:** frame number obtained immediately; one memory access for data.
- **TLB miss:** page table in memory is consulted, the frame number is used, and the (p, f) pair is added to the TLB (replacing an entry, e.g. by LRU).
- Some TLBs store **ASIDs** (address-space identifiers) so they need not be flushed on every context switch.

**Effective memory access time** (hit ratio h, TLB time t, memory time m):

$$EAT = h(t + m) + (1 - h)(t + 2m)$$

> **Example:** h = 0.8, t = 20 ns, m = 100 ns: EAT = 0.8 × 120 + 0.2 × 220 = 140 ns.$abeba850a$, $aca258773$Draw the TLB-paging diagram with p, d, f labelled and give the EAT formula; those two items carry most of the marks.$aca258773$, $a84e9cc32$[{"point": "Paging concept (pages/frames)", "marks": 1}, {"point": "Address translation (p, d, f)", "marks": 1.5}, {"point": "Diagram", "marks": 1}, {"point": "TLB hit/miss and EAT", "marks": 1.5}]$a84e9cc32$::jsonb, 5, $a01caaead$written$a01caaead$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9fec6842$5a103485-b3f7-49bc-acb6-875e957501f4$a9fec6842$::uuid, $ab4312ced$### (i) Removing `(Number[j] != 0)` from step 6
`Number[j] = 0` means process j is **not interested** in entering its critical section. Without the test, the condition `(Number[j], j) < (Number[i], i)` becomes `(0, j) < (Number[i], i)`, which is **always true** for an idle process (0 is smaller than any ticket). Process i would therefore keep waiting for processes that are not even competing.
- If any other process is in its remainder section, process i waits **forever**.
- So the **progress** requirement is violated (and even a single process could be blocked whenever others are idle). Mutual exclusion still holds, but the solution becomes useless.

### (ii) Significance of step 5 `while (Entering[j]);`
Step 5 makes process i wait while process j is **in the middle of choosing its number**. Without it:
1. j computes `max` but has not yet stored `Number[j]` (still 0).
2. i sees `Number[j] = 0`, skips j and enters the critical section.
3. j then stores the **same** number as i; if j < i, j wins the tie-break and also enters.

Both are in the critical section, so **mutual exclusion is violated**. Step 5 guarantees that i always reads j's final ticket.

### (iii) Replacing max by min
With `min`, a later process must get a **smaller** number than all current ticket holders, so the order of service has to be reversed: **larger number = arrived earlier = served first**. Required changes:
```
2. Number[i] = min{ Number[k] : Number[k] != 0 } - 1;
   // if no other process holds a ticket, use a large constant, e.g. Number[i] = MAX
6. while ((Number[j] != 0) &&
          ((Number[j] > Number[i]) ||
           (Number[j] == Number[i] && j < i)));
```
- The minimum must be taken over **non-zero** tickets only, since 0 still means "not interested".
- The comparison in step 6 is reversed so that the process with the **largest** ticket (earliest arrival) enters first; ties are still broken by the smaller process index.

> **Note:** Writing `1 + min(...)` literally would give almost every process ticket 1 (because idle processes have 0), so FCFS ordering would be lost; that is why the above changes are needed.$ab4312ced$, $a5ff9d795$For each part link the change to the three CS requirements (mutual exclusion, progress, bounded waiting); naming the violated property is what earns marks.$a5ff9d795$, $a6753486f$[{"point": "(i) effect: unnecessary/indefinite waiting, progress violated", "marks": 1.5}, {"point": "(ii) role of Entering[] for mutual exclusion", "marks": 1.5}, {"point": "(iii) min with reversed comparison", "marks": 2}]$a6753486f$::jsonb, 5, $aaf3423d9$written$aaf3423d9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4b2036b$eb0761c6-0ca3-4259-adf9-c1ab28716ecd$ae4b2036b$::uuid, $acb090831$**Total instances:** R1 = 5, R2 = 10, R3 = 6.

```
Sum of Allocation = (1+2+0+1+1, 1+2+1+1+3, 1+1+0+1+0) = (5, 8, 3)
Available         = (5, 10, 6) - (5, 8, 3)            = (0, 2, 3)
```

### (i) Deadlock detection algorithm
Work = Available = (0, 2, 3); Finish[i] = false for all.

| Step | Process | Request ≤ Work? | Work after release (Work + Allocation) |
|---|---|---|---|
| 1 | P0 (0,3,1) | No (R2: 3 > 2) | — |
| 1 | P1 (1,4,4) | No | — |
| 1 | P2 (0,1,3) | Yes | (0,2,3) + (0,1,0) = (0,3,3) |
| 2 | P0 (0,3,1) | Yes | (0,3,3) + (1,1,1) = (1,4,4) |
| 3 | P1 (1,4,4) | Yes | (1,4,4) + (2,2,1) = (3,6,5) |
| 4 | P3 (1,2,1) | Yes | (3,6,5) + (1,1,1) = (4,7,6) |
| 5 | P4 (2,6,1) | Yes | (4,7,6) + (1,3,0) = (5,10,6) |

All Finish[i] = true, so there is **no deadlock**; the system is in a **safe state** with sequence **⟨P2, P0, P1, P3, P4⟩**.

### (ii) P3 needs one more unit of R1
P3's request becomes (1+1, 2, 1) = **(2, 2, 1)**. Run the algorithm again with Work = (0, 2, 3):
- P2 → Work (0,3,3); P0 → (1,4,4); P1 → (3,6,5);
- P3: (2,2,1) ≤ (3,6,5), yes → (4,7,6);
- P4: (2,6,1) ≤ (4,7,6), yes → (5,10,6).

All processes can finish (sequence **⟨P2, P0, P1, P3, P4⟩**), so the system is **still not deadlocked**.

> **Note:** The detection algorithm works on the current **Request** matrix (not Need); a process is considered able to finish if its request can be met from Work.$acb090831$, $a7e989a71$Always compute Available first and show the Work vector after every step; examiners check the sequence and the final conclusion.$a7e989a71$, $a98aad90e$[{"point": "Available computation", "marks": 1}, {"point": "Detection steps (i) with sequence", "marks": 2}, {"point": "(ii) modified request and conclusion", "marks": 2}]$a98aad90e$::jsonb, 5, $a45708b69$written$a45708b69$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39a19702$ad8925db-db22-49ad-8eb2-ccfaa76f31f9$a39a19702$::uuid, $abfbca5de$A **process** is a **program in execution**. It is an active entity consisting of the program code (text section), the current activity (program counter and registers), a stack, a data section and a heap. The OS represents each process by a **Process Control Block (PCB)**.

![Process state transition diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736198/focus_fox/pyq_answers/operating_systems/ad8925db-1.png)
*Process state transition diagram*

**Transitions:**
| Transition | Cause |
|---|---|
| New → Ready | Process is created and **admitted** by the long-term scheduler. |
| Ready → Running | Short-term scheduler (**dispatcher**) selects it for the CPU. |
| Running → Ready | **Interrupt**: time quantum expires or a higher-priority process arrives (preemption). |
| Running → Waiting | Process requests I/O or waits for an event (e.g. `wait()` on a semaphore). |
| Waiting → Ready | The I/O completes or the event occurs. |
| Running → Terminated | Process finishes execution (`exit()`) or is killed. |

**Operations performed during preemptive scheduling:**
1. A timer or device **interrupt** transfers control to the kernel.
2. **Save the context** (PC, registers, state) of the running process in its PCB and change its state to Ready (or Waiting).
3. Insert its PCB into the appropriate queue (ready queue or device queue).
4. **Select** the next process from the ready queue using the scheduling algorithm (CPU scheduler).
5. **Dispatch** it: load its context from its PCB, switch to user mode, and jump to the saved PC.

Steps 2–5 are the **context switch**; the time taken is pure overhead (**dispatch latency**).$abfbca5de$, $acd0bd4e5$Label every arrow in the state diagram with its cause; an unlabelled diagram usually loses half the marks.$acd0bd4e5$, $a6156eab7$[{"point": "Definition of process", "marks": 1}, {"point": "State diagram", "marks": 1.5}, {"point": "Transitions explained", "marks": 1.5}, {"point": "Scheduler operations in preemption", "marks": 1}]$a6156eab7$::jsonb, 5, $ab97983cb$written$ab97983cb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac6483884$ce6aa575-5a41-42d9-8988-42087980fea5$ac6483884$::uuid, $a9971ef64$**Given:** tracks 0–99, head at **13**, previous request at **61**, so the head is moving **towards 0** (decreasing).
Requests: 5, 35, 21, 67, 55, 12, 47, 87, 34, 51.

> **Note:** The paper prints "0 to 89", but 100 tracks means 0–99 and a request (87) lies near the top. The totals below do not depend on the upper end, because neither algorithm goes to it.

### SCAN (elevator)
The head moves down serving requests, goes to the end (track 0), then reverses.

Order: 13 → 12 → 5 → 0 → 21 → 34 → 35 → 47 → 51 → 55 → 67 → 87

```
(13-12) + (12-5) + (5-0) + (87-0)
= 1 + 7 + 5 + 87 = 100
```
**Total head movement (SCAN) = 100 tracks**

![SCAN head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736242/focus_fox/pyq_answers/operating_systems/ce6aa575-1.png)
*SCAN head movement*

### C-LOOK
The head moves down only as far as the last request (5), then **jumps to the farthest request at the other end (87)** and continues in the same (downward) direction.

Order: 13 → 12 → 5 → 87 → 67 → 55 → 51 → 47 → 35 → 34 → 21

```
(13-12) + (12-5) + (87-5) + (87-21)
= 1 + 7 + 82 + 66 = 156
```
**Total head movement (C-LOOK) = 156 tracks** (counting the return jump 5 → 87 of 82 tracks; without it: 74).

![C-LOOK head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736244/focus_fox/pyq_answers/operating_systems/ce6aa575-2.png)
*C-LOOK head movement*$a9971ef64$, $ac86adac2$Determine the direction from the previous request before anything else, and say whether you count the C-LOOK return jump.$ac86adac2$, $af1f54c23$[{"point": "Direction from previous position", "marks": 0.5}, {"point": "SCAN order and total", "marks": 2}, {"point": "C-LOOK order and total", "marks": 2}, {"point": "Charts", "marks": 0.5}]$af1f54c23$::jsonb, 5, $ac9881f7f$written$ac9881f7f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeb4f8319$567791dc-00cc-4bf5-b638-cb34946eacd4$aeb4f8319$::uuid, $a97f54297$### Services of an operating system
1. **User interface:** CLI, GUI or batch interface.
2. **Program execution:** load a program, run it, end it normally or abnormally.
3. **I/O operations:** provide I/O to programs, since users cannot control devices directly.
4. **File-system manipulation:** create, delete, read, write, search files and directories; permissions.
5. **Communication:** between processes, by shared memory or message passing.
6. **Error detection:** in CPU, memory, I/O devices and user programs, and take action.
7. **Resource allocation:** CPU cycles, memory, files and devices among users/jobs.
8. **Accounting:** track which users use how much of which resource.
9. **Protection and security:** control access to resources; authenticate users.

### Definitions
- **Multiprocessor (parallel / tightly coupled) OS:** two or more CPUs in **one computer** share the bus, clock and memory. Gives more throughput, economy of scale and reliability. Types: symmetric (SMP) and asymmetric.
- **Distributed OS:** a collection of **independent computers** (each with its own memory and clock) connected by a network, which appears to users as a single system. Gives resource sharing, computation speed-up, reliability and communication.
- **Time-sharing (multitasking) OS:** a single CPU is switched among many interactive users/jobs so frequently (small time slices) that **each user feels they have the machine** to themselves. Aim: short response time.

| Feature | Multiprocessor | Distributed | Time-sharing |
|---|---|---|---|
| CPUs | Many, in one machine | Many, in separate machines | Usually one (shared) |
| Memory / clock | Shared | Separate (own per node) | Single |
| Coupling | Tightly coupled | Loosely coupled (network) | — |
| Communication | Shared memory | Message passing | — |
| Main goal | Throughput, parallelism | Resource sharing, reliability | Fast response, interactivity |$a97f54297$, $ab19fe2e1$List at least six services, then give a comparison table; the coupling (shared vs separate memory) is the key differentiator.$ab19fe2e1$, $a79faf388$[{"point": "OS services", "marks": 2}, {"point": "Definitions of three systems", "marks": 1.5}, {"point": "Differences", "marks": 1.5}]$a79faf388$::jsonb, 5, $a39bc646a$written$a39bc646a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b9f551a$422e68b4-3bf4-4116-9d7d-fb2eaec1a778$a4b9f551a$::uuid, $a5f3d583a$**Problem:** five philosophers sit around a table with **five chopsticks**, one between each pair. A philosopher alternates between thinking and eating, and needs **both** the left and the right chopstick to eat. Each chopstick is a binary semaphore `chopstick[5] = {1,1,1,1,1}`.

**Naive solution:**
```
do {
    wait(chopstick[i]);            // left
    wait(chopstick[(i+1) % 5]);    // right
    eat();
    signal(chopstick[i]);
    signal(chopstick[(i+1) % 5]);
    think();
} while (true);
```
**How it deadlocks:** if all five philosophers become hungry at the same time and each picks up the **left** chopstick, every `chopstick` semaphore becomes 0. Each then waits forever for the right chopstick, held by a neighbour. All four Coffman conditions hold: mutual exclusion, hold and wait, no preemption, and **circular wait** (P0 → P1 → P2 → P3 → P4 → P0).

**Solution using semaphores (deadlock- and starvation-free):**
Allow at most **four** philosophers to try to pick up chopsticks at the same time, using a counting semaphore `room`.
```
semaphore chopstick[5] = {1, 1, 1, 1, 1};
semaphore room = 4;

void philosopher(int i) {
    while (true) {
        think();
        wait(room);                    // at most 4 at the table
        wait(chopstick[i]);
        wait(chopstick[(i + 1) % 5]);
        eat();
        signal(chopstick[(i + 1) % 5]);
        signal(chopstick[i]);
        signal(room);
    }
}
```
**Why it works:**
- **No deadlock:** with only 4 philosophers holding at most 4 chopsticks, at least one philosopher always gets **both** chopsticks (pigeonhole principle), eats, and releases them. Circular wait cannot form.
- **No starvation:** semaphores are assumed to be **fair (FIFO queues)**. A philosopher waiting on `room` or on a chopstick is queued; every eating philosopher eventually signals, so each waiting philosopher is admitted in turn and eventually eats.

> **Note:** Other accepted remedies: pick up both chopsticks only if both are free (inside a critical section / monitor), or an **asymmetric** rule where odd philosophers pick left first and even philosophers pick right first.$a5f3d583a$, $a60e9bcdf$Show the exact interleaving that causes deadlock (all pick left), then argue clearly why your fix breaks circular wait and why no philosopher waits forever.$a60e9bcdf$, $ac9a13ca5$[{"point": "Problem statement and naive code", "marks": 1}, {"point": "How deadlock occurs", "marks": 1}, {"point": "Semaphore solution code", "marks": 2}, {"point": "Justification: no deadlock, no starvation", "marks": 1}]$ac9a13ca5$::jsonb, 5, $a2cb862a3$written$a2cb862a3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af5fb16ab$51804cf7-de82-4ece-a1b5-d075fac8f6d2$af5fb16ab$::uuid, $a444998b5$Reference string (16 references): 2, 1, 5, 3, 4, 1, 6, 3, 5, 7, 4, 3, 6, 1, 7, 5. Frames = 4. (F = page fault, H = hit)

### FIFO
Replace the page that has been in memory the **longest**.

| Ref | 2 | 1 | 5 | 3 | 4 | 1 | 6 | 3 | 5 | 7 | 4 | 3 | 6 | 1 | 7 | 5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 2 | 2 | 2 | 2 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 5 |
| F1 |  | 1 | 1 | 1 | 1 | 1 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 |
| F2 |  |  | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 7 | 7 | 7 | 7 | 7 | 7 | 7 |
| F3 |  |  |  | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 1 | 1 | 1 |
| F/H | **F** | **F** | **F** | **F** | **F** | H | **F** | H | H | **F** | H | H | H | **F** | H | **F** |

Page faults = **9**, hits = **7**
**Hit ratio = 7/16 = 0.4375 ≈ 43.75%**

### LRU
Replace the page that has **not been used for the longest time**.

| Ref | 2 | 1 | 5 | 3 | 4 | 1 | 6 | 3 | 5 | 7 | 4 | 3 | 6 | 1 | 7 | 5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 2 | 2 | 2 | 2 | 4 | 4 | 4 | 4 | 5 | 5 | 5 | 5 | 6 | 6 | 6 | 6 |
| F1 |  | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 7 | 7 | 7 | 7 | 1 | 1 | 1 |
| F2 |  |  | 5 | 5 | 5 | 5 | 6 | 6 | 6 | 6 | 4 | 4 | 4 | 4 | 7 | 7 |
| F3 |  |  |  | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 5 |
| F/H | **F** | **F** | **F** | **F** | **F** | H | **F** | H | **F** | **F** | **F** | H | **F** | **F** | **F** | **F** |

Page faults = **13**, hits = **3**
**Hit ratio = 3/16 = 0.1875 ≈ 18.75%**

> **Note:** LRU is usually better than FIFO, but for this particular string FIFO happens to give more hits (7 vs 3).$a444998b5$, $a05028b25$Show the frame contents after every reference and mark each fault; the ratio must be hits/total references, not faults.$a05028b25$, $aa0fdfd76$[{"point": "FIFO table", "marks": 2}, {"point": "FIFO hit ratio", "marks": 0.5}, {"point": "LRU table", "marks": 2}, {"point": "LRU hit ratio", "marks": 0.5}]$aa0fdfd76$::jsonb, 5, $a87618509$written$a87618509$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a52f81443$0b488bb2-5fc7-4e03-a7cd-b6fe2f65646a$a52f81443$::uuid, $a6276740d$**Given:** logical address space = 2 GB = 2<sup>31</sup> B, physical memory = 8 GB = 2<sup>33</sup> B, page size = 32 KB = 2<sup>15</sup> B.

### (i) Simple paging
```
Logical address size  = log2(2^31)          = 31 bits
Offset bits           = log2(2^15)          = 15 bits
Page-number bits      = 31 - 15             = 16 bits -> 2^16 = 65,536 pages
Number of frames      = 2^33 / 2^15 = 2^18  -> frame number = 18 bits

PTE size  = frame no + reference bit + protection bits
          = 18 + 1 + 3 = 22 bits
Page table size = 2^16 x 22 bits = 1,441,792 bits
                = 180,224 bytes = 176 KB
```
**Page table size = 176 KB** (if each entry is rounded up to 3 bytes: 2<sup>16</sup> × 3 B = 192 KB). **Logical address = 31 bits** (16-bit page number + 15-bit offset).

### (ii) Inverted page table
One entry per **physical frame**, so 2<sup>18</sup> entries.
```
Entry = process id + page number + reference bit
      = 16 + 16 + 1 = 33 bits
IPT size = 2^18 x 33 bits = 8,650,752 bits
         = 1,081,344 bytes = 1056 KB (about 1.03 MB)
```
**Inverted page table size = 1056 KB.** The logical address is still **31 bits** (page number 16 + offset 15); with the 16-bit process id the address searched in the table is ⟨pid, p, d⟩ = 16 + 31 = 47 bits.

> **Note:** The inverted table is larger here only because the 8 GB physical memory has more frames (2<sup>18</sup>) than one process has pages (2<sup>16</sup>); its advantage is that there is **one table for the whole system**, not one per process.$a6276740d$, $ade877973$Convert every size to a power of two first, then build the entry width; state your assumption about rounding entries to bytes.$ade877973$, $a9f1d2a3f$[{"point": "(i) bit split and PTE size", "marks": 1.5}, {"point": "(i) page table size", "marks": 1}, {"point": "(ii) IPT entries and entry size", "marks": 1.5}, {"point": "(ii) IPT size and logical address", "marks": 1}]$a9f1d2a3f$::jsonb, 5, $a024f6714$written$a024f6714$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a06c11f8d$b5012547-fa5a-417b-8e09-f53fe9e30967$a06c11f8d$::uuid, $ae54d201c$In **dynamic (variable) partition** allocation, memory has a set of free **holes** of different sizes. To place a process of size n:

- **First fit:** allocate the **first** hole that is big enough. Search stops as soon as one is found.
- **Best fit:** allocate the **smallest** hole that is big enough. The whole list must be searched (unless sorted by size).
- **Worst fit:** allocate the **largest** hole. The whole list must be searched; leaves the largest leftover hole.

| Point | First fit | Best fit | Worst fit |
|---|---|---|---|
| Hole chosen | First adequate hole | Smallest adequate hole | Largest hole |
| Search time | Fastest | Slow (full search) | Slow (full search) |
| Leftover hole | Variable | Smallest (often unusable slivers) | Largest (may still be usable) |
| Memory utilisation | Good | Good | Generally worst |
| Simulation results | Fast and as good as best fit | Good utilisation | Worse in time and storage |

**Effect on fragmentation:**
- **External fragmentation:** all three suffer from it, because free memory gets split into many small, non-contiguous holes. **Best fit** produces many tiny useless holes; **worst fit** tries to keep leftovers large but quickly uses up the big holes needed by large processes; **first fit** tends to fragment the beginning of memory. By the **50-percent rule**, with first fit about N/2 blocks are lost for every N allocated blocks, i.e. **one-third of memory may be unusable**.
- **Internal fragmentation:** in pure variable partitioning there is none, because each process gets exactly what it asks for. If the allocator rounds requests up to a block size (to avoid keeping track of tiny holes), the extra space inside a block is internal fragmentation; this is the same for all three algorithms.

**Remedies:** compaction, or non-contiguous allocation such as paging and segmentation.

> **Example:** holes 100K, 500K, 200K, 300K, 600K and requests 212K, 417K, 112K, 426K: only **best fit** places all four; first fit and worst fit leave 426K waiting.$ae54d201c$, $a3fdba030$Combine a comparison table with a clear statement that variable partitioning causes external (not internal) fragmentation; mention the 50-percent rule for extra credit.$a3fdba030$, $afca4ef84$[{"point": "Definitions of the three algorithms", "marks": 1.5}, {"point": "Comparison", "marks": 1.5}, {"point": "Effect on external/internal fragmentation", "marks": 2}]$afca4ef84$::jsonb, 5, $ade4cb1ef$written$ade4cb1ef$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a57885012$5efd10cc-f1a5-4d95-8da8-be34327582f8$a57885012$::uuid, $a84adc99c$An **i-node (index node)** is the on-disk data structure used by UNIX/Linux file systems to store **all information about a file except its name and its data**. Each file has exactly one i-node, identified by an **i-number**; a directory entry simply maps a file name to an i-number.

**Contents of an i-node:**
- File type and **mode** (permission bits).
- **Owner** (UID) and group (GID).
- **Size** of the file in bytes.
- **Timestamps:** last access, last modification, last i-node change.
- **Link count:** number of directory entries (hard links) pointing to it.
- **Block pointers:** 12 **direct** pointers, 1 **single indirect**, 1 **double indirect** and 1 **triple indirect** pointer (combined scheme).

![UNIX i-node with direct and indirect block pointers](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736145/focus_fox/pyq_answers/operating_systems/5efd10cc-1.png)
*UNIX i-node with direct and indirect block pointers*

**Why this design:** small files (most files) are reached quickly through the direct pointers with no extra disk reads, while the indirect pointers let a file grow very large.

> **Example:** block = 4 KB, pointer = 4 B, so 1024 pointers per block. Max file = (12 + 1024 + 1024<sup>2</sup> + 1024<sup>3</sup>) × 4 KB ≈ **4 TB**.

**Advantages:** fast access for small files, supports huge files, supports **hard links** (many names, one i-node), and the file can be found without searching the data.$a84adc99c$, $a2ae7e991$Draw the i-node with direct, single, double and triple indirect pointers; a quick max-file-size calculation is a common add-on.$a2ae7e991$, $a28630928$[{"point": "Definition and role", "marks": 1}, {"point": "Contents/attributes", "marks": 1.5}, {"point": "Diagram of pointers", "marks": 1.5}, {"point": "Advantage/example", "marks": 1}]$a28630928$::jsonb, 5, $a9d4395c8$written$a9d4395c8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad4200357$3664c5f8-d5f9-47c9-901c-084b6faba4f3$ad4200357$::uuid, $a560eb0e8$The **access matrix** is the general **model of protection**. Rows represent **domains** (users/processes), columns represent **objects** (files, devices, other domains), and each entry `access(i, j)` is the set of operations a process in domain D<sub>i</sub> may perform on object O<sub>j</sub>.

| Domain \ Object | F1 | F2 | F3 | Printer | D1 | D2 |
|---|---|---|---|---|---|---|
| D1 | read | | read | | | switch |
| D2 | | | | print | | |
| D3 | | read | execute | | | |
| D4 | read, write | | read, write | | switch | |

**Special rights** (allow controlled change of the matrix itself):
- **switch:** a process can move from one domain to another (D1 → D2 above).
- **copy (`*`):** `read*` lets the right be copied to another domain in the same column.
- **owner:** the owner of an object can add or remove any right in its column.
- **control:** a domain can remove rights from a row of another domain.

**Implementation** (the matrix is large and sparse):
1. **Global table** of triples ⟨domain, object, rights⟩: simple but large.
2. **Access lists** (by column): each object keeps a list of ⟨domain, rights⟩; used in file permissions (ACLs).
3. **Capability lists** (by row): each domain keeps a list of objects and their rights; the capability is a protected "ticket".
4. **Lock–key mechanism:** objects have locks, domains have keys; access is allowed if a key matches a lock.

**Advantage:** separates **policy** (what rights to give) from **mechanism** (checking them), so it can express many protection policies.$a560eb0e8$, $a2782b34c$Draw a small domain-by-object matrix with rights, and mention ACLs and capability lists as its column- and row-wise implementations.$a2782b34c$, $a092a5544$[{"point": "Definition: domains, objects, rights", "marks": 1.5}, {"point": "Example matrix", "marks": 1.5}, {"point": "Special rights and implementation", "marks": 2}]$a092a5544$::jsonb, 5, $a1e6177a7$written$a1e6177a7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a897bc277$98810204-84b4-4871-bb9e-dbf60fc3e2f9$a897bc277$::uuid, $a613da828$A **spinlock** is a mutual-exclusion lock in which a process that cannot acquire the lock **keeps looping (spinning)**, repeatedly testing the lock until it becomes free. The waiting is called **busy waiting**.

**Implementation with an atomic hardware instruction:**
```
boolean lock = false;

void acquire() {
    while (test_and_set(&lock))
        ;            /* busy wait (spin) */
}
void release() {
    lock = false;
}
```
`test_and_set` atomically returns the old value and sets the lock to true, so only one process can see `false` and enter the critical section. (`compare_and_swap` can be used similarly.) A semaphore whose `wait()` uses busy waiting is also called a spinlock.

**Advantages:**
- **No context switch** is needed while waiting; when locks are held for a short time, spinning is cheaper than blocking and rescheduling.
- Very useful on **multiprocessor** systems: one thread spins on one CPU while another runs its critical section on another CPU.
- Widely used inside OS kernels (e.g. Linux, Windows) for short critical sections.

**Disadvantages:**
- **Wastes CPU cycles** that another process could use, especially on a single CPU (the lock holder cannot run while the spinner uses the CPU).
- Not suitable for long critical sections.
- Simple spinlocks do not guarantee **bounded waiting** (a process may keep losing the race).

> **Note:** On a uniprocessor, kernels usually disable interrupts instead of spinning; spinlocks are meant for short waits on multiprocessors.$a613da828$, $a913a17cc$Define busy waiting, show the test_and_set loop, and explain when spinning is better than blocking (short waits, multiprocessor).$a913a17cc$, $a9211882f$[{"point": "Definition and busy waiting", "marks": 1.5}, {"point": "Implementation code", "marks": 1.5}, {"point": "Advantages/disadvantages and use", "marks": 2}]$a9211882f$::jsonb, 5, $a4245406f$written$a4245406f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a35a25096$3c333f29-8c4d-447c-88da-147fb748702a$a35a25096$::uuid, $a3150e9e7$A **virtual machine (VM)** is a software abstraction that makes a single physical computer appear as **several separate machines**, each with its own (virtual) CPU, memory, disks and network interface. A layer called the **virtual-machine manager (VMM) or hypervisor** runs on the hardware and lets each VM run its own guest operating system as if it owned the hardware.

![Non-virtual machine vs virtual machines](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736108/focus_fox/pyq_answers/operating_systems/3c333f29-1.png)
*Non-virtual machine vs virtual machines*

**Advantages:**
- **Isolation and protection:** each VM is isolated; a crash or virus in one does not affect the others.
- **Run several OSes** (e.g. Windows and Linux) on one machine at the same time.
- **Server consolidation:** better hardware utilisation and lower cost.
- Ideal for **OS development and testing**; a buggy kernel cannot crash the host.
- Easy **snapshots, cloning and live migration** of a running VM to another host.$a3150e9e7$, $a0bc622ec$Mention the hypervisor and isolation; a layered diagram (hardware, VMM, VMs) earns quick marks.$a0bc622ec$, null, 2, $ad8bc1d3d$written$ad8bc1d3d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a31e333a3$d3f63bdb-bdef-485c-adac-f34a56bff149$a31e333a3$::uuid, $a92a5a946$**Demand paging** is a virtual-memory technique in which a page is brought into main memory **only when it is referenced (demanded)**, not when the process starts. It is paging with **swapping by a lazy swapper (pager)**: pages never accessed are never loaded.

**Hardware support:**
- **Valid–invalid bit** in each page-table entry: *v* = page is legal and in memory; *i* = page is not in memory (or not legal).
- **Secondary memory (swap space)** to hold the pages that are not in memory.
- Ability to **restart an instruction** after a page fault.

**Handling a page fault:**

![Steps in handling a page fault](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736256/focus_fox/pyq_answers/operating_systems/d3f63bdb-1.png)
*Steps in handling a page fault*

1. The process references a page; the page-table entry is marked invalid.
2. The MMU **traps** to the OS (page fault).
3. The OS checks that the reference is legal and finds the page on the backing store.
4. It finds a **free frame** (or runs page replacement) and schedules a disk read of the page into it.
5. When the read completes, the page table is updated (valid bit set).
6. The faulting **instruction is restarted**.

**Performance:** with page-fault rate p, memory access time ma and page-fault service time:

$$EAT = (1 - p) \times ma + p \times \text{page-fault time}$$

> **Example:** ma = 200 ns, fault time = 8 ms, p = 1/1000: EAT ≈ 8.2 µs, a 40× slowdown. So p must be kept very small.

**Advantages:** less I/O and memory per process, faster start-up, more processes in memory (higher degree of multiprogramming), programs larger than physical memory can run.
**Disadvantages:** page-fault overhead; risk of **thrashing** if too many processes compete for frames.$a92a5a946$, $a420cbe90$Draw the six-step page-fault diagram and mention the valid–invalid bit; the EAT formula is a bonus point.$a420cbe90$, $a7ae14487$[{"point": "Definition (lazy loading)", "marks": 1}, {"point": "Valid-invalid bit/hardware", "marks": 1}, {"point": "Page-fault handling steps with diagram", "marks": 2}, {"point": "EAT/advantages", "marks": 1}]$a7ae14487$::jsonb, 5, $ae45d2b1e$written$ae45d2b1e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac93ac51b$3edda362-0729-4e20-bd30-a5f2bd7a9c78$ac93ac51b$::uuid, $a99003615$Use a semaphore **synch initialised to 0**. P2 must wait on it before S2, and P1 signals it after S1.

```
semaphore synch = 0;

/* Process P1 */            /* Process P2 */
S1;                          wait(synch);
signal(synch);               S2;
```

**Why it works:**
- If P2 runs first, `wait(synch)` finds the value 0, so P2 **blocks** until P1 executes `signal(synch)` after S1.
- If P1 runs first, `signal(synch)` sets it to 1, so P2's `wait` passes immediately.

In both cases **S2 executes only after S1**.$a99003615$, $a53dac778$Initialise the semaphore to 0 and put signal() after S1 and wait() before S2; reversing them is the most common mistake.$a53dac778$, null, 2, $ab4ededd1$written$ab4ededd1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a103518d1$568a10cc-f936-47c8-89cf-0c671fee3f22$a103518d1$::uuid, $a4c2a8080$**Optimal (OPT):** replace the page that will **not be used for the longest time** in the future. Frames = 3.

| Ref | 4 | 3 | 2 | 1 | 4 | 3 | 2 | 1 | 5 |
|---|---|---|---|---|---|---|---|---|---|
| F0 | 4 | 4 | 4 | 4 | 4 | 4 | 2 | 2 | 2 |
| F1 |  | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 5 |
| F2 |  |  | 2 | 1 | 1 | 1 | 1 | 1 | 1 |
| F/H | **F** | **F** | **F** | **F** | H | H | **F** | H | **F** |

```
Page faults = 6,  references = 9
Page fault % = 6/9 x 100 = 66.67%
```
**Percentage of page faults = 66.67%** (hit ratio 33.33%).$a4c2a8080$, $afb03656a$Show which page is replaced at each fault and why (farthest next use); state the final percentage clearly.$afb03656a$, null, 2, $ac379c2ec$written$ac379c2ec$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b1c8bcf$53fbeaee-3603-438d-8a58-e51e946d382a$a9b1c8bcf$::uuid, $af87ced0d$**Given:** memory access = 150 ns, TLB hit ratio = 0.75, TLB access time ≈ 0.

- **TLB hit:** frame number found in the TLB, one memory access for the data = 150 ns.
- **TLB miss:** one access for the page table + one for the data = 2 × 150 = 300 ns.

```
EAT = 0.75 x 150 + 0.25 x 300
    = 112.5 + 75
    = 187.5 ns
```
**Effective access time = 187.5 ns.**$af87ced0d$, $a54549a86$Remember that a TLB miss costs two memory accesses (page table + data).$a54549a86$, null, 2, $a99a3f856$written$a99a3f856$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adb3449bb$908bf117-ec98-4cb2-af90-c4b004660216$adb3449bb$::uuid, $ae68a30e0$**Round Robin (RR)** gives every ready process the CPU for a fixed **time quantum** in circular order. Its advantages:

| Compared with | Advantage of RR |
|---|---|
| FCFS | No **convoy effect**: a long job cannot hold the CPU while short jobs wait; better **response time**. |
| SJF | No need to **know or predict burst lengths**; long jobs do not **starve**. |
| Priority | Every process gets an **equal share**; no starvation of low-priority processes. |

In general RR is **fair**, **preemptive**, gives a **bounded waiting time** (at most (n − 1) × q before a process runs again) and is ideal for **time-sharing / interactive** systems.$ae68a30e0$, $adc84aee1$Mention fairness, response time and the bound (n − 1)q; contrasting with each algorithm separately scores best.$adc84aee1$, null, 2, $a6314cd1d$written$a6314cd1d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a068cacd0$e530337e-3030-46c3-a782-7fc0b3dcc06b$a068cacd0$::uuid, $a0e06fd4c$**Thrashing** is a situation where a process spends **more time paging (swapping pages in and out) than executing**. It happens when a process does not have enough frames for its **working set**, so it page-faults continuously; CPU utilisation drops, the OS raises the degree of multiprogramming, and the problem gets worse.

**Ways to reduce thrashing:**
- **Working-set model:** give each process enough frames for its working set; suspend a process if the total demand exceeds available frames.
- **Page-fault frequency (PFF) control:** set upper and lower bounds on the fault rate; add frames if it is too high, take frames away if too low.
- **Lower the degree of multiprogramming** (swap out some processes).
- Use **local replacement** so one thrashing process cannot steal frames from others.$a0e06fd4c$, $aebfadf4c$Define thrashing in terms of paging time vs execution time and name the working-set model and PFF as remedies.$aebfadf4c$, null, 2, $ade44a49c$written$ade44a49c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8710862f$cafb9aa8-8762-40ad-b56e-b83c0a51a1f1$a8710862f$::uuid, $a35581c74$A **dirty bit (modify bit)** is a bit kept for each page (in the page-table entry) that the hardware **sets automatically whenever the page is written to**.

**Why it is needed:** when a page is chosen as a victim for replacement:
- **Dirty bit = 1:** the page was modified since it was loaded, so it must be **written back to disk** before the frame is reused.
- **Dirty bit = 0:** the disk copy is still up to date, so the page can simply be **overwritten**, with no write-back.

This **halves the page-fault service time** for clean pages (one transfer instead of two) and reduces disk I/O.$a35581c74$, $ab649dddb$The key point is avoiding unnecessary write-back of unmodified pages during replacement.$ab649dddb$, null, 2, $a28529b7c$written$a28529b7c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae6d95e89$6065272e-cdd1-40a9-9c85-8ddbe0dd7fea$ae6d95e89$::uuid, $a14e97846$| Point | First fit | Best fit | Worst fit |
|---|---|---|---|
| Rule | First hole large enough | Smallest hole large enough | Largest hole |
| Search | Stops at first match: **fastest** | Whole list (unless sorted) | Whole list (unless sorted) |
| Leftover hole | Varies | Smallest (tiny slivers) | Largest |
| Memory use | Good | Good | Usually worst |

All three suffer from **external fragmentation**. Simulations show **first fit and best fit are better than worst fit** in both time and storage use, and first fit is generally the fastest.$a14e97846$, $a5f68741a$A compact table with the selection rule, speed and fragmentation effect is enough for 2 marks.$a5f68741a$, null, 2, $ab37751ab$written$ab37751ab$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abb3625d2$9cd931f1-945a-4606-b6e7-28f378c7da33$abb3625d2$::uuid, $a8622151d$```
Pages          = 8    = 2^3   -> 3 bits for page number
Words per page = 1024 = 2^10  -> 10 bits for offset

Logical address = 3 + 10 = 13 bits
```
**Logical address = 13 bits.** (For comparison, physical address = 32 frames × 1024 words = 2<sup>5</sup> × 2<sup>10</sup>, i.e. **15 bits**.)$a8622151d$, $a714ab80c$Split the address into page-number bits and offset bits; the number of frames affects only the physical address.$a714ab80c$, null, 2, $adde831ff$written$adde831ff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad9a563b1$6a444a89-15a0-4060-b3b1-f204e3a24301$ad9a563b1$::uuid, $a6baa1e1d$```
Page size      = 4 KB = 2^12 bytes -> offset = 12 bits
Logical address = 22 bits
Page-number bits = 22 - 12 = 10 bits

Max page-table entries = 2^10 = 1024
```
**Maximum number of entries = 1024** (one per page).$a6baa1e1d$, $abbbc4f70$Page-table entries = number of pages = 2^(logical bits − offset bits).$abbbc4f70$, null, 2, $ad663e95a$written$ad663e95a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9c55510$c9c7fa6c-e3d4-4739-894a-5e4d8f1952c3$ae9c55510$::uuid, $adee12575$| Resource-allocation graph (RAG) | Wait-for graph (WFG) |
|---|---|
| Has **two kinds of nodes**: processes (circles) and resources (rectangles with dots for instances). | Has **only process nodes**. |
| Request edge P → R and assignment edge R → P. | Edge Pi → Pj means Pi waits for a resource held by Pj. |
| Works for single and **multiple instances**; a cycle is necessary but not sufficient for deadlock with multiple instances. | Used only when every resource has a **single instance**; a cycle means deadlock. |

The WFG is obtained from the RAG by **removing resource nodes and collapsing edges**: Pi → R → Pj becomes Pi → Pj.

![RAG and its wait-for graph](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736237/focus_fox/pyq_answers/operating_systems/c9c7fa6c-1.png)
*RAG and its wait-for graph*$adee12575$, $ac13f264c$Show how the WFG is derived from the RAG by collapsing resource nodes; a small example diagram is expected.$ac13f264c$, null, 2, $af8480eab$written$af8480eab$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a88023506$37f322d2-867c-43c0-b899-8d49587df6a3$a88023506$::uuid, $afefbe0fc$**Given:** tracks 0–299, head at **23** (previous 44, so moving towards 0). Requests: 34, 184, 98, 122, 14, 65, 200, 255, 234, 168. The direction does not matter for FCFS and SSTF.

### FCFS
Serve in arrival order: 23 → 34 → 184 → 98 → 122 → 14 → 65 → 200 → 255 → 234 → 168

```
11 + 150 + 86 + 24 + 108 + 51 + 135 + 55 + 21 + 66 = 707
```
**Total head movement (FCFS) = 707 tracks**

![FCFS head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736100/focus_fox/pyq_answers/operating_systems/37f322d2-1.png)
*FCFS head movement*

### SSTF (shortest seek time first)
From each position choose the nearest pending request. From 23: 14 is 9 away, 34 is 11 away, so go to 14 first.

Order: 23 → 14 → 34 → 65 → 98 → 122 → 168 → 184 → 200 → 234 → 255

```
9 + 20 + 31 + 33 + 24 + 46 + 16 + 16 + 34 + 21 = 250
```
**Total head movement (SSTF) = 250 tracks**

![SSTF head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736101/focus_fox/pyq_answers/operating_systems/37f322d2-2.png)
*SSTF head movement*

SSTF reduces the head movement from 707 to 250 tracks, but it may **starve** requests far from the head.$afefbe0fc$, $a0198c4d0$Write each seek distance in the sum so partial marks are possible; for SSTF, show the nearest-request choice at the first step.$a0198c4d0$, $a2297daa1$[{"point": "FCFS order and total", "marks": 2}, {"point": "SSTF order and total", "marks": 2.5}, {"point": "Comparison/charts", "marks": 0.5}]$a2297daa1$::jsonb, 5, $a298316c1$written$a298316c1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43bdcddb$445db1bf-d370-4ae6-9da6-4ddec9946677$a43bdcddb$::uuid, $a2990f718$**Belady's anomaly** is the unexpected situation in which **increasing the number of page frames increases the number of page faults**. It occurs with **FIFO** page replacement (and other non-stack algorithms), but never with **LRU or Optimal**, which are **stack algorithms** (the set of pages in memory with n frames is always a subset of the set with n + 1 frames).

**Example:** reference string 1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5 with FIFO.

**3 frames:**

| Ref | 1 | 2 | 3 | 4 | 1 | 2 | 5 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 4 | 4 | 4 | 5 | 5 | 5 | 5 | 5 | 5 |
| F1 |  | 2 | 2 | 2 | 1 | 1 | 1 | 1 | 1 | 3 | 3 | 3 |
| F2 |  |  | 3 | 3 | 3 | 2 | 2 | 2 | 2 | 2 | 4 | 4 |
| F/H | **F** | **F** | **F** | **F** | **F** | **F** | **F** | H | H | **F** | **F** | H |

Page faults = **9**

**4 frames:**

| Ref | 1 | 2 | 3 | 4 | 1 | 2 | 5 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 1 | 1 | 5 | 5 | 5 | 5 | 4 | 4 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 2 | 1 | 1 | 1 | 1 | 5 |
| F2 |  |  | 3 | 3 | 3 | 3 | 3 | 3 | 2 | 2 | 2 | 2 |
| F3 |  |  |  | 4 | 4 | 4 | 4 | 4 | 4 | 3 | 3 | 3 |
| F/H | **F** | **F** | **F** | **F** | H | H | **F** | **F** | **F** | **F** | **F** | **F** |

Page faults = **10**

With **more frames (4) the faults rise from 9 to 10**: this is Belady's anomaly.

**Why it happens:** in FIFO, the pages kept with 4 frames are not a superset of those kept with 3 frames, so a larger memory can evict exactly the page about to be used.$a2990f718$, $a8c0c6305$Use the standard string 1,2,3,4,1,2,5,1,2,3,4,5 and show both tables (9 vs 10 faults); mention stack algorithms are immune.$a8c0c6305$, $a9bc5a070$[{"point": "Definition", "marks": 1}, {"point": "3-frame FIFO trace", "marks": 1.5}, {"point": "4-frame FIFO trace", "marks": 1.5}, {"point": "Conclusion / stack algorithm note", "marks": 1}]$a9bc5a070$::jsonb, 5, $a2409f17d$written$a2409f17d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a57829dcd$d72b219d-ea5d-46df-8c7c-b75ab5db0c1c$a57829dcd$::uuid, $a1297d36a$### Deadlock detection algorithm (several instances per resource type)
Data structures: **Available[m]**, **Allocation[n][m]**, **Request[n][m]**.
```
1. Work = Available
   for each i: Finish[i] = (Allocation[i] == 0) ? true : false
2. Find an i such that Finish[i] == false and Request[i] <= Work.
   If none exists, go to step 4.
3. Work = Work + Allocation[i];  Finish[i] = true;  go to step 2.
4. If Finish[i] == false for some i, the system is deadlocked,
   and every such Pi is deadlocked.
```
It is optimistic: it assumes a process whose request can be met will finish and release everything. Complexity O(m × n<sup>2</sup>).

**Available:** totals (7, 2, 6) − allocated (7, 2, 6) = **(0, 0, 0)**.

### (i) With the given snapshot
| Step | Process | Request ≤ Work? | Work |
|---|---|---|---|
| start | — | — | (0,0,0) |
| 1 | P0 (0,0,0) | Yes | (0,1,0) |
| 2 | P1 (2,0,2) | No | — |
| 2 | P2 (0,0,1) | No (C: 1 > 0) | — |
| 2 | P3 (1,0,0) | No (A: 1 > 0) | — |
| 2 | P4 (0,0,2) | No | — |

Only P0 can finish. Work = (0, 1, 0) cannot satisfy any other request, so **the system is deadlocked; P1, P2, P3 and P4 are deadlocked**.

### (ii) P2's request for A increased by one
P2's request becomes (1, 0, 1). After P0 finishes, Work = (0, 1, 0), which still satisfies nobody. **Deadlock persists** (P1–P4 deadlocked).

> **Note:** In the standard textbook version of this snapshot, P2's request is (0, 0, 0). Then the sequence **⟨P0, P2, P3, P4, P1⟩** (Work: (0,1,0) → (3,1,3) → (5,2,4) → (5,2,6) → (7,2,6)) shows **no deadlock**; if P2 then requests one more instance (e.g. (1,0,0)), only P0 can finish and **P1–P4 are deadlocked**. Check which request values your paper used.$a1297d36a$, $ac290f1e7$Write the algorithm with Work/Finish, compute Available first, and show the Work vector after each process; conclude with the names of deadlocked processes.$ac290f1e7$, $aa35bbd5c$[{"point": "Algorithm with explanation", "marks": 2}, {"point": "Available computation", "marks": 0.5}, {"point": "(i) trace and conclusion", "marks": 1.5}, {"point": "(ii) trace and conclusion", "marks": 1}]$aa35bbd5c$::jsonb, 5, $a33fa53c3$written$a33fa53c3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab8e84e33$6103464c-8190-4a0e-bb37-089ebc6e5318$ab8e84e33$::uuid, $a9a3c886b$Reference string (12 references): 7, 6, 5, 6, 7, 6, 4, 7, 5, 5, 4, 8. Frames = 4. Only **5 distinct pages** (7, 6, 5, 4, 8) appear.

### Optimal
Replace the page not used for the longest time in the future.

| Ref | 7 | 6 | 5 | 6 | 7 | 6 | 4 | 7 | 5 | 5 | 4 | 8 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 8 |
| F1 |  | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 |
| F2 |  |  | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 |
| F3 |  |  |  |  |  |  | 4 | 4 | 4 | 4 | 4 | 4 |
| F/H | **F** | **F** | **F** | H | H | H | **F** | H | H | H | H | **F** |

At the last reference (8) all of 7, 6, 5, 4 are never used again, so any one can be replaced. **Page faults (Optimal) = 5.**

### LRU
Replace the least recently used page.

| Ref | 7 | 6 | 5 | 6 | 7 | 6 | 4 | 7 | 5 | 5 | 4 | 8 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 |
| F1 |  | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 8 |
| F2 |  |  | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 |
| F3 |  |  |  |  |  |  | 4 | 4 | 4 | 4 | 4 | 4 |
| F/H | **F** | **F** | **F** | H | H | H | **F** | H | H | H | H | **F** |

At reference 8 the least recently used page is 6 (last used at position 6). **Page faults (LRU) = 5.**

Both give **5 page faults**: 4 compulsory faults for loading 7, 6, 5, 4 and 1 replacement fault for 8.$a9a3c886b$, $ab96ef6ac$With only five distinct pages and four frames, at most one replacement can happen; noticing this lets you check your answer quickly.$ab96ef6ac$, $abf93d3da$[{"point": "Optimal trace", "marks": 2}, {"point": "Optimal fault count", "marks": 0.5}, {"point": "LRU trace", "marks": 2}, {"point": "LRU fault count", "marks": 0.5}]$abf93d3da$::jsonb, 5, $ae9c50948$written$ae9c50948$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2293f9e4$6ca4e041-d337-4a69-b197-7d12236d53ea$a2293f9e4$::uuid, $a10365bb6$**Protection** in a file system controls which processes/users can access which files and in what way. The **access matrix** is the general model for this.

**Structure:** rows = **domains** (users, groups or processes), columns = **objects** (files, directories, devices), entry `access(i, j)` = set of operations (read, write, execute, append, delete, ...) that a process in domain D<sub>i</sub> may perform on object O<sub>j</sub>.

| Domain \ File | F1 | F2 | F3 |
|---|---|---|---|
| D1 (owner) | owner, read, write | read | |
| D2 | read | read*, write | execute |
| D3 | | | read, execute |

**How it provides protection:**
1. When a process in domain D<sub>i</sub> tries operation *op* on file O<sub>j</sub>, the OS checks whether *op* ∈ access(i, j). If not, the access is **denied** (protection violation).
2. **owner** right: the owner of a file can grant or revoke rights in that file's column.
3. **copy (`*`)** right: `read*` allows a domain to copy the read right to other domains.
4. **switch** right lets a process move between domains (e.g. user mode to a privileged domain), as in UNIX setuid.

**Implementation in file systems:**
- **Access-control lists (ACL)**, column-wise: each file keeps a list of (domain, rights). UNIX uses a condensed form: **owner / group / others** with rwx bits.
- **Capability lists**, row-wise: each domain keeps a list of files and rights it can use.

**Advantage:** separates the **mechanism** (checking the matrix) from the **policy** (what rights are given), so flexible and fine-grained protection is possible.$a10365bb6$, $ad4017dd0$Draw a small domain-by-file matrix and explain the check made on each access; mention ACL (UNIX rwx) as the practical implementation.$ad4017dd0$, $a68f7ee64$[{"point": "Definition: domains, objects, rights", "marks": 1.5}, {"point": "Example matrix", "marks": 1}, {"point": "How access is checked / special rights", "marks": 1.5}, {"point": "Implementation (ACL/capability)", "marks": 1}]$a68f7ee64$::jsonb, 5, $aaf703789$written$aaf703789$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a356aadc6$5aad8198-955e-4cc6-980a-ac9ce9eb995c$a356aadc6$::uuid, $a40c22ef2$**Assumptions:** smaller number = higher priority; ties broken by arrival time then process number; in RR, processes arriving when a quantum ends join the queue before the preempted process.

### (a) Round Robin, q = 3
Queue trace: t=0 [P1, P4] · t=3 [P4, P2, P5, P1] · t=6 [P2, P5, P1, P3, P4] · t=8 [P5, P1, P3, P4] · ...

![RR Gantt chart, q = 3](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736136/focus_fox/pyq_answers/operating_systems/5aad8198-1.png)
*RR Gantt chart, q = 3*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 7 | 3 | 23 | 23 | 16 | 0 |
| P2 | 2 | 2 | 1 | 8 | 6 | 4 | 4 |
| P3 | 4 | 7 | 2 | 28 | 24 | 17 | 10 |
| P4 | 0 | 5 | 3 | 19 | 19 | 14 | 3 |
| P5 | 2 | 7 | 6 | 27 | 25 | 18 | 6 |

**Average TAT = 97/5 = 19.4**, **Average WT = 69/5 = 13.8**

### (b) Preemptive priority
- t=0: P1 and P4 (both priority 3); P1 starts.
- t=2: P2 (priority 1) preempts P1, finishes at 4.
- t=4: P3 (priority 2) runs to completion at 11.
- Then P1 (remaining 5) 11–16, P4 16–21, P5 (priority 6) 21–28.

![Preemptive priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736137/focus_fox/pyq_answers/operating_systems/5aad8198-2.png)
*Preemptive priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 7 | 3 | 16 | 16 | 9 | 0 |
| P2 | 2 | 2 | 1 | 4 | 2 | 0 | 0 |
| P3 | 4 | 7 | 2 | 11 | 7 | 0 | 0 |
| P4 | 0 | 5 | 3 | 21 | 21 | 16 | 16 |
| P5 | 2 | 7 | 6 | 28 | 26 | 19 | 19 |

**Average TAT = 72/5 = 14.4**, **Average WT = 44/5 = 8.8**$a40c22ef2$, $adc0ae9a4$Write the ready queue for RR at each quantum and state the priority convention used; always show TAT = CT − AT and WT = TAT − BT columns.$adc0ae9a4$, $ada1074f1$[{"point": "RR Gantt chart", "marks": 1.5}, {"point": "RR averages", "marks": 1}, {"point": "Priority Gantt chart", "marks": 1.5}, {"point": "Priority averages", "marks": 1}]$ada1074f1$::jsonb, 5, $adea92dee$written$adea92dee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abdc7af78$1a0eaf40-1eaf-4f29-87f0-8dc737b10aed$abdc7af78$::uuid, $a43cb30a7$### Requirements of a critical-section solution
1. **Mutual exclusion:** if one process is executing in its critical section, no other process can be in its critical section.
2. **Progress:** if no process is in its critical section and some want to enter, only processes not in their remainder section take part in deciding who enters next, and the decision **cannot be postponed indefinitely**.
3. **Bounded waiting:** there is a **limit** on the number of times other processes may enter their critical sections after a process has requested entry and before it is granted.

### Peterson's solution (two processes P<sub>i</sub> and P<sub>j</sub>, j = 1 − i)
Shared variables: `int turn; boolean flag[2] = {false, false};`
```
do {
    flag[i] = true;          // I want to enter
    turn = j;                // but let the other go first
    while (flag[j] && turn == j)
        ;                    // busy wait
        /* critical section */
    flag[i] = false;         // I am out
        /* remainder section */
} while (true);
```

### How the conditions are satisfied
- **Mutual exclusion:** P<sub>i</sub> enters only if `flag[j] == false` or `turn == i`. If both are inside, then flag[0] = flag[1] = true, so both must have found `turn` equal to their own id, which is impossible because `turn` holds only one value (whoever wrote it last gave the turn away). So only one enters.
- **Progress:** if P<sub>j</sub> is not interested, flag[j] = false and P<sub>i</sub> enters at once. If both are interested, `turn` decides immediately; a process in its remainder section (flag = false) never blocks the other.
- **Bounded waiting:** when P<sub>j</sub> leaves, it sets flag[j] = false; if it wants to re-enter, it sets `turn = i`, which lets the waiting P<sub>i</sub> in. So P<sub>i</sub> waits for **at most one** entry of P<sub>j</sub>.

> **Note:** Peterson's solution may fail on modern architectures that reorder memory operations, unless memory barriers are used.$a43cb30a7$, $a162adb49$State all three conditions precisely, then prove each one for Peterson using flag[] and turn; examiners give marks for each proof separately.$a162adb49$, $a55947b74$[{"point": "Three requirements", "marks": 1.5}, {"point": "Peterson's algorithm code", "marks": 1.5}, {"point": "Proof of mutual exclusion, progress, bounded waiting", "marks": 2}]$a55947b74$::jsonb, 5, $a940d52a8$written$a940d52a8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acba36e2b$937be8b9-f3ad-4515-9bfe-227c9b38e3ec$acba36e2b$::uuid, $abacd3eb2$**Paging:** divides the logical address space into **fixed-size pages** and physical memory into frames of the same size; any page can go in any frame. Address = (page number p, offset d).

**Segmentation:** divides the program into **variable-size logical units (segments)** such as main program, functions, stack, arrays, symbol table. Address = (segment number s, offset d). It supports the **user's view** of memory.

| Point | Paging | Segmentation |
|---|---|---|
| Unit size | Fixed (page) | Variable (segment) |
| Division by | Hardware/OS | Programmer/compiler (logical units) |
| User view | Invisible to user | Visible; matches program structure |
| Fragmentation | Internal | External |
| Table | Page table: frame number | Segment table: base and limit |
| Sharing/protection | Per page (awkward) | Per segment (natural, e.g. share a code segment) |

### Segmentation hardware

![Segmentation hardware](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736169/focus_fox/pyq_answers/operating_systems/937be8b9-1.png)
*Segmentation hardware*

1. The logical address is **⟨s, d⟩**.
2. **s** indexes the **segment table** (located via the segment-table base register, STBR; checked against the segment-table length register, STLR). Each entry has a **base** (starting physical address) and a **limit** (length).
3. Offset **d is compared with limit**: if d ≥ limit, the hardware **traps** (addressing error).
4. If valid, **physical address = base + d**.

> **Example:** segment 2 has base 4300 and limit 400. Address ⟨2, 53⟩ → 4300 + 53 = 4353. Address ⟨2, 500⟩ → trap, since 500 ≥ 400.$abacd3eb2$, $ab6cea8e0$Draw the segment table with limit and base, the comparison d < limit, and the trap path; a worked example with base + d earns full marks.$ab6cea8e0$, $a79f27675$[{"point": "Definitions", "marks": 1}, {"point": "Differences", "marks": 1.5}, {"point": "Segmentation hardware diagram", "marks": 1.5}, {"point": "Translation steps/example", "marks": 1}]$a79f27675$::jsonb, 5, $a55665257$written$a55665257$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a715f1752$43fac9f9-5787-45fc-a936-0fff03a6f64a$a715f1752$::uuid, $a0904cef5$### Mount point
A **mount point** is an (empty) directory in the existing file-system tree where a new file system (on another disk, partition or USB drive) is **attached**. After mounting, the files of the new file system are reached through that directory.
> **Example:** `mount /dev/sdb1 /home/users` makes the file system on sdb1 appear under /home/users.

### File control block (FCB)
An **FCB** (an **i-node** in UNIX) is the per-file data structure that stores the file's **attributes**: permissions, owner, group, dates (create, access, write), size, and **pointers to the file's data blocks**. Opening a file copies its FCB into the in-memory open-file table.

### Comparison of file allocation methods

![Contiguous, linked and indexed allocation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736111/focus_fox/pyq_answers/operating_systems/43fac9f9-1.png)
*Contiguous, linked and indexed allocation*

| Point | Contiguous | Linked | Indexed |
|---|---|---|---|
| Idea | Consecutive blocks; dir stores start, length | Each block points to the next; dir stores first, last | All block numbers in an **index block** |
| Example | File at blocks 2–5 (start 2, length 4) | 9 → 16 → 1 → nil | Index block 19 holds 9, 16, 1 |
| Direct access | Yes, fast | No (sequential only) | Yes |
| External fragmentation | Yes | No | No |
| File growth | Hard | Easy | Easy |
| Overhead | None | Pointer in every block | Index block |
| Reliability | Good | A broken pointer loses the rest | Index block loss is serious |

FAT (MS-DOS) is a variant of linked allocation; UNIX i-nodes use a **combined** indexed scheme (direct + single/double/triple indirect).$a0904cef5$, $aa8afc7e2$Answer all three parts; for the comparison include direct access, fragmentation and growth for each method with a small example.$aa8afc7e2$, $a25f72d78$[{"point": "Mount point", "marks": 1}, {"point": "File control block", "marks": 1}, {"point": "Comparison of allocation methods with examples", "marks": 3}]$a25f72d78$::jsonb, 5, $a57a2580a$written$a57a2580a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4fc56827$7bcbcba6-a707-4543-8754-2035c13e19e1$a4fc56827$::uuid, $a509e3fd3$**Busy waiting:** in the simple definition of a semaphore,
```
wait(S) {
    while (S <= 0)
        ;        // busy wait
    S--;
}
```
a process that cannot enter keeps **looping and testing S**, consuming CPU cycles that another process could use. Such a semaphore is called a **spinlock**.

**Implementation without busy waiting:** each semaphore has an integer value and a **list (queue) of waiting processes**. A process that must wait **blocks itself** (moves to the waiting state) instead of spinning; `signal()` **wakes up** one waiting process.
```
typedef struct {
    int value;
    struct process *list;
} semaphore;

wait(semaphore *S) {
    S->value--;
    if (S->value < 0) {
        add this process to S->list;
        block();              // suspend; CPU given to another process
    }
}

signal(semaphore *S) {
    S->value++;
    if (S->value <= 0) {
        remove a process P from S->list;
        wakeup(P);            // move P to the ready queue
    }
}
```
- `block()` and `wakeup()` are basic OS system calls.
- A **negative value** gives the number of processes waiting on the semaphore.
- A FIFO list gives **bounded waiting**.
- `wait()` and `signal()` themselves must be **atomic**; on a uniprocessor this is done by disabling interrupts, on multiprocessors with short spinlocks. Busy waiting is thus moved from the application's (possibly long) critical section to the very short critical sections of wait/signal.$a509e3fd3$, $a905c673c$Write both versions of wait(): the spinning one and the block/wakeup one with a waiting list; state what a negative value means.$a905c673c$, $af013a93c$[{"point": "Busy waiting explained", "marks": 1.5}, {"point": "Semaphore structure with list", "marks": 1}, {"point": "wait()/signal() with block/wakeup", "marks": 2}, {"point": "Atomicity note", "marks": 0.5}]$af013a93c$::jsonb, 5, $a9213b702$written$a9213b702$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a514e43ad$1181f498-96fb-445e-8d64-2893cc409c13$a514e43ad$::uuid, $a19314ef7$A **distributed operating system** manages a collection of **independent, loosely coupled computers** (nodes), each with its **own processor, memory and clock**, connected by a communication network, and presents them to users as a **single coherent system**. Users access remote resources the same way they access local ones.

**Characteristics:**
- No shared memory or global clock; nodes communicate by **message passing** (e.g. RPC).
- **Transparency:** location, access, migration, replication and failure transparency.
- Resource management across the whole network.

**Advantages:**
1. **Resource sharing:** files, printers, databases on remote sites can be used.
2. **Computation speed-up:** a job can be split and run on several sites in parallel; **load sharing** moves work from busy sites to idle ones.
3. **Reliability:** if one site fails, the others continue (fault tolerance).
4. **Communication:** users at different sites can exchange data (mail, file transfer).
5. **Scalability:** new machines can be added easily.

**Disadvantages:** complex software, network delays/failures, security of data on the network, difficult global synchronisation and consistency.

| Network OS | Distributed OS |
|---|---|
| Users are aware of multiple machines; log in remotely (ssh, ftp). | Users see one system; remote access is transparent. |
| Each machine runs its own OS. | One OS controls all machines. |

> **Example:** Amoeba, Mach, cluster and cloud systems.$a19314ef7$, $a31014378$Define with "independent computers, own memory and clock, message passing, single-system image" and list advantages; contrasting with a network OS adds value.$a31014378$, $a36996497$[{"point": "Definition", "marks": 1.5}, {"point": "Characteristics/transparency", "marks": 1}, {"point": "Advantages", "marks": 1.5}, {"point": "Disadvantages/example", "marks": 1}]$a36996497$::jsonb, 5, $ac7f69c49$written$ac7f69c49$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af7c1e8d1$af857311-f803-4f67-94e4-9594efb35838$af7c1e8d1$::uuid, $abf56e24c$**Virtual memory** is a technique that allows the execution of processes that are **not completely in main memory**. It separates the **logical memory** seen by the user from the physical memory, so a program can be **larger than physical memory**, and the programmer sees a large, uniform address space.

**How it works:**
- Only the needed parts (pages) of a process are kept in RAM; the rest stay on **secondary storage (swap space)**.
- Implemented by **demand paging** (most common) or demand segmentation.
- The MMU translates virtual addresses; a reference to a page not in memory causes a **page fault**, and the OS loads the page (replacing another if no frame is free, using FIFO, LRU, Optimal, etc.).

**Benefits:**
1. Programs are not limited by the size of physical memory.
2. Each program uses less memory, so **more programs run at once**, raising CPU utilisation and throughput.
3. Less I/O to load or swap programs, so they start faster.
4. Easy **sharing** of libraries and memory between processes; efficient `fork()` with **copy-on-write**.

**Costs and issues:** page-fault overhead (EAT = (1 − p) × ma + p × fault time), need for page replacement and frame allocation, and the risk of **thrashing** when processes do not get enough frames for their working sets.

> **Example:** a 4 GB virtual address space per process on a machine with 2 GB RAM; only the pages actually in use occupy frames.$abf56e24c$, $ac900777a$Define virtual memory as executing processes not completely in memory, then link it to demand paging, page faults and page replacement; mention thrashing as the main risk.$ac900777a$, $acaad8da6$[{"point": "Definition", "marks": 1.5}, {"point": "Mechanism (demand paging, page fault)", "marks": 1.5}, {"point": "Benefits", "marks": 1.5}, {"point": "Drawback/thrashing", "marks": 0.5}]$acaad8da6$::jsonb, 5, $a5fa5a012$written$a5fa5a012$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4acda8ff$a96bf21b-c3d9-413d-bdc5-4f5ce284eb29$a4acda8ff$::uuid, $a08b8d688$**Fragmentation** is wasted memory that cannot be used to satisfy requests.

![Internal vs external fragmentation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736190/focus_fox/pyq_answers/operating_systems/a96bf21b-1.png)
*Internal vs external fragmentation*

**Internal fragmentation:** memory allocated to a process is **slightly larger** than requested; the unused space is **inside** the allocated block and cannot be used by others.
- Occurs in **fixed partitioning** and **paging** (last page of a process is partly empty; on average half a page per process).
- Example: an 18 KB process in a 20 KB partition wastes 2 KB.

**External fragmentation:** enough total free memory exists to satisfy a request, but it is **not contiguous**; it is broken into small holes **between** allocated blocks.
- Occurs in **variable (dynamic) partitioning** and **segmentation**.
- Example: holes of 30 KB and 20 KB (50 KB free) cannot hold a 40 KB process.
- By the **50-percent rule**, with first fit, for N allocated blocks about 0.5 N blocks are lost, i.e. one-third of memory may be unusable.

| Internal | External |
|---|---|
| Wasted space inside allocated block | Wasted space between allocated blocks |
| Fixed-size allocation (paging, fixed partitions) | Variable-size allocation (dynamic partitions, segmentation) |
| Reduced by smaller block/page size | Reduced by **compaction**, paging/segmentation, better fit policies |$a08b8d688$, $abe45775d$Give one numerical example for each type and state which allocation schemes cause which; the remedy (compaction vs smaller pages) is often asked.$abe45775d$, $a543680ea$[{"point": "Internal fragmentation with example", "marks": 2}, {"point": "External fragmentation with example", "marks": 2}, {"point": "Differences/remedies", "marks": 1}]$a543680ea$::jsonb, 5, $afd714b38$written$afd714b38$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad076e722$8fc2b7b3-e00c-47b7-a1e5-02b476ada42a$ad076e722$::uuid, $a36bcfce6$An operating system provides an environment for executing programs and offers certain **services** to programs and users. They fall into two groups.

### Services helpful to the user
1. **User interface (UI):** command-line (CLI), graphical (GUI) or batch interface.
2. **Program execution:** load a program into memory, run it, and end it normally or abnormally (with an error).
3. **I/O operations:** a running program may need file or device I/O; users cannot control devices directly, so the OS does it.
4. **File-system manipulation:** create, delete, read, write, search and list files and directories; manage permissions.
5. **Communication:** exchange information between processes on the same or different computers, via **shared memory** or **message passing**.
6. **Error detection:** detect and handle errors in CPU, memory, I/O devices and user programs (e.g. power failure, parity error, divide by zero).

### Services for efficient operation of the system
7. **Resource allocation:** allocate CPU cycles, main memory, file storage and devices among multiple users/jobs.
8. **Accounting (logging):** keep track of which users use how much of which resources.
9. **Protection and security:** control all access to system resources; authenticate users; defend against outside attacks.

These services are made available to programs through **system calls** (e.g. `fork()`, `open()`, `read()`), usually via an API such as POSIX or Win32.$a36bcfce6$, $a59c2c175$List the services under the two headings (user-oriented and system-oriented) with one line each; mention system calls as the interface.$a59c2c175$, $a4f9fc151$[{"point": "User-oriented services", "marks": 3}, {"point": "System-oriented services", "marks": 1.5}, {"point": "System call link", "marks": 0.5}]$a4f9fc151$::jsonb, 5, $a7c1834f4$written$a7c1834f4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a69935c00$d9013f1d-e1f2-473d-90f2-89b817d478c2$a69935c00$::uuid, $a99aefb6a$SRTF (preemptive SJF) and non-preemptive SJF give **identical schedules** when **preemption never happens**, i.e. when no newly arriving process ever has a burst shorter than the remaining time of the running process. Common cases:
- **All processes arrive at the same time** (e.g. all at t = 0): SRTF has no new arrivals to preempt, so it behaves exactly like SJF.
- Processes arrive such that each new arrival's burst is **≥ the remaining burst** of the running process (e.g. jobs arrive in increasing order of burst time after each other).$a99aefb6a$, $aa473efb2$The key phrase is "no preemption ever occurs", with all-arrive-together as the standard example.$aa473efb2$, null, 2, $af3f0e66f$written$af3f0e66f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aec54c45e$8d421a7d-4058-4151-b0ab-8626320c4296$aec54c45e$::uuid, $ab17092e0$```
Main memory  = 4 GB = 2^32 bytes
Page (frame) = 1 KB = 2^10 bytes

Number of frames = 2^32 / 2^10 = 2^22
Bits for frame number = 22
```
**22 bits** are needed to specify the frame (page) address. (The full physical address is 32 bits = 22-bit frame number + 10-bit offset.)$ab17092e0$, $ac574deae$Divide memory size by page size and take log2; do not confuse frame-number bits with physical-address bits.$ac574deae$, null, 2, $a4fd18ecc$written$a4fd18ecc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a25524df1$07ded09a-4eaa-40bf-b44a-2f64b4bd1aa3$a25524df1$::uuid, $a48a5ebb9$When a parent process creates a child (e.g. with `fork()`), there are two possibilities in the **execution phase**:
1. The **parent continues to execute concurrently** with its children, or
2. The **parent waits** (e.g. using `wait()`) until some or all of its children have terminated.

In UNIX, after `fork()` the child usually calls `exec()` to load a new program into its address space, and the parent either continues or calls `wait()` to collect the child's exit status. (For the address space, the child is either a duplicate of the parent or has a new program loaded into it.)$a48a5ebb9$, $a10d48d3c$Name both execution possibilities (concurrent vs parent waits) and link them to fork/exec/wait.$a10d48d3c$, null, 2, $af36463ea$written$af36463ea$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab151377b$8ea47b5d-1114-4446-9722-757ab71ea765$ab151377b$::uuid, $a85055ccc$**Starvation (indefinite blocking)** is a situation in which a ready process **waits indefinitely** for the CPU (or a resource) because other processes are always chosen ahead of it. It is common in **priority scheduling** and SJF: a steady stream of high-priority (or short) processes can keep a low-priority (or long) process from ever running.

**Solution: aging.** Gradually **increase the priority** of processes that have waited in the system for a long time (e.g. raise the priority by 1 every 15 minutes). Eventually even the lowest-priority process gets the highest priority and runs. Using fair policies such as Round Robin or FIFO queues on semaphores also prevents starvation.$a85055ccc$, $a3cd566b1$Define with "indefinitely" and name aging as the standard remedy.$a3cd566b1$, null, 2, $aed914a6b$written$aed914a6b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af4ecbfaf$f3af88d3-6a7c-43b9-8ffb-06a58c68d4bf$af4ecbfaf$::uuid, $a8f8482bf$Reference string: C, D, A, B, E, A, B, C, D, E. Frames = 4. **Optimal:** replace the page whose next use is farthest in the future.

| Ref | C | D | A | B | E | A | B | C | D | E |
|---|---|---|---|---|---|---|---|---|---|---|
| F0 | C | C | C | C | C | C | C | C | D | D |
| F1 |  | D | D | D | E | E | E | E | E | E |
| F2 |  |  | A | A | A | A | A | A | A | A |
| F3 |  |  |  | B | B | B | B | B | B | B |
| F/H | **F** | **F** | **F** | **F** | **F** | H | H | H | **F** | H |

- At **E** (5th ref): next uses are A (6), B (7), C (8), D (9); D is farthest, so replace **D**.
- At **D** (9th ref): next uses are E (10); A, B, C are never used again, so replace one of them (C).

**Number of page faults = 6** (4 compulsory + 2 replacement).$a8f8482bf$, $a571e4437$Justify each replacement by the distance to next use; the first four faults are compulsory.$a571e4437$, null, 2, $a42214a65$written$a42214a65$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8d9c2de1$9579763a-264e-4f99-a709-ed78d2b27cd9$a8d9c2de1$::uuid, $aa755d674$SSTF chooses the pending request **closest to the current head position**. Seek time is roughly proportional to the **distance in cylinders** the head must move, so SSTF really selects the request with the **smallest cylinder distance**. Because the selection is based entirely on **cylinder numbers** (not on the order of arrival, sectors or rotational position), it is called a **cylinder-oriented** scheduling scheme.

It ignores **rotational latency**, so the request with the shortest seek may not have the shortest total access time.$aa755d674$, $a895fa7dc$Link "shortest seek time" to "minimum cylinder distance"; mention that rotational latency is ignored.$a895fa7dc$, null, 2, $a776829eb$written$a776829eb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae359878a$5733173b-7177-42f1-a736-bd65760a2697$ae359878a$::uuid, $afeb92d8c$**Benefits of threads over processes:**
1. **Responsiveness:** if one thread blocks (e.g. on I/O), other threads of the same application keep running (e.g. a browser loads a page while the UI stays responsive).
2. **Resource sharing:** threads share the code, data and files of their process by default; no special IPC (shared memory or message passing) is needed.
3. **Economy:** creating and context-switching threads is much **cheaper** than processes (e.g. in Solaris, process creation is about 30 times slower than thread creation).
4. **Scalability:** threads of one process can run **in parallel on multiple cores**, whereas a single-threaded process uses only one CPU.$afeb92d8c$, $a39af2533$The four textbook benefits are responsiveness, resource sharing, economy and scalability; listing these earns full marks.$a39af2533$, null, 2, $a18dfe708$written$a18dfe708$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a47fae4c7$2f4fd1e2-aca5-418b-98a0-9610c2786fc2$a47fae4c7$::uuid, $a626c80d6$A **process** is a **program in execution**. It includes the program code (text section), the program counter and CPU registers, a stack, a data section and a heap. It is represented in the OS by a **Process Control Block (PCB)**.

### Scheduling queues
- **Job queue:** all processes in the system.
- **Ready queue:** processes in main memory, ready and waiting to execute (a linked list of PCBs).
- **Device (I/O) queues:** processes waiting for a particular I/O device.

![Queueing diagram of process scheduling](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736093/focus_fox/pyq_answers/operating_systems/2f4fd1e2-1.png)
*Queueing diagram of process scheduling*

### How a process moves through the queues
1. A new process is put in the **ready queue** and waits until it is selected (**dispatched**).
2. Once it is running on the CPU, one of these events can occur:
   - it issues an **I/O request** and is placed in an **I/O queue**; after the I/O completes it returns to the ready queue;
   - its **time slice expires**, so it is put back in the ready queue;
   - it **creates a child process** (fork) and may wait for the child to execute/terminate;
   - it **waits for an interrupt**, and returns to the ready queue when the interrupt occurs.
3. The cycle repeats until the process **terminates**; it is then removed from all queues and its PCB and resources are released.

### Schedulers involved
- **Long-term scheduler (job scheduler):** chooses jobs from the job pool and loads them into memory; controls the degree of multiprogramming.
- **Short-term scheduler (CPU scheduler):** picks the next process from the ready queue very frequently.
- **Medium-term scheduler:** swaps processes out of and back into memory to improve the process mix.$a626c80d6$, $a78daa0fd$Draw the queueing diagram with all four events (I/O, time slice, fork, interrupt) and name the three schedulers.$a78daa0fd$, $a0733de4f$[{"point": "Definition of process", "marks": 1}, {"point": "Queues defined", "marks": 1}, {"point": "Queueing diagram", "marks": 2}, {"point": "Explanation of movement/schedulers", "marks": 1}]$a0733de4f$::jsonb, 5, $ad5c26359$written$ad5c26359$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab2fd48b6$b70640ea-78b2-49d3-87a6-2d42398a68e7$ab2fd48b6$::uuid, $a839f64eb$A **semaphore** S is an integer variable that, apart from initialisation, is accessed only through two **atomic** operations:
```
wait(S)   { while (S <= 0) ; S--; }     // also called P()
signal(S) { S++; }                       // also called V()
```
(In practice `wait` blocks the process on a queue instead of spinning.) A **binary** semaphore (0/1) gives mutual exclusion; a **counting** semaphore controls a resource with several instances.

### First readers–writers problem
Many **readers** may read the shared data at the same time, but a **writer** needs **exclusive** access. In the *first* version, **no reader is kept waiting unless a writer already has access** (readers have priority).

**Shared data:**
```
semaphore rw_mutex = 1;   // exclusive access for writers (and first/last reader)
semaphore mutex = 1;      // protects read_count
int read_count = 0;       // number of readers currently reading
```

**Writer:**
```
do {
    wait(rw_mutex);
        /* writing is performed */
    signal(rw_mutex);
} while (true);
```

**Reader:**
```
do {
    wait(mutex);
    read_count++;
    if (read_count == 1)      // first reader locks out writers
        wait(rw_mutex);
    signal(mutex);

        /* reading is performed */

    wait(mutex);
    read_count--;
    if (read_count == 0)      // last reader lets writers in
        signal(rw_mutex);
    signal(mutex);
} while (true);
```

**How it works:**
- `mutex` makes updates of `read_count` mutually exclusive.
- The **first reader** acquires `rw_mutex`, blocking writers; later readers enter freely.
- The **last reader** releases `rw_mutex`, allowing a waiting writer in.
- If a writer is writing, the first reader blocks on `rw_mutex` and the other readers block on `mutex`.

> **Note:** Writers may **starve** if readers keep arriving; the second readers–writers problem gives writers priority.$a839f64eb$, $af5d607fe$Write both reader and writer code with read_count protected by mutex; explain the first/last reader logic and mention writer starvation.$af5d607fe$, $ad1dabcf2$[{"point": "Semaphore definition", "marks": 1}, {"point": "Shared variables", "marks": 0.5}, {"point": "Writer code", "marks": 1}, {"point": "Reader code", "marks": 1.5}, {"point": "Explanation", "marks": 1}]$ad1dabcf2$::jsonb, 5, $aa96a5ee2$written$aa96a5ee2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adac66cf1$96149862-9acd-4b7c-85d9-bc72d015c0ac$adac66cf1$::uuid, $a82ff949a$An operating system is a program that acts as an **intermediary between the user and the computer hardware**; it is a **resource manager** and a **control program**. Its main functionalities are:

1. **Process management:** create and delete processes, schedule them on the CPU, suspend/resume, and provide mechanisms for **process synchronisation**, **communication** and **deadlock handling**.
2. **Memory management:** keep track of which parts of memory are used and by whom, decide which processes to load, and allocate/deallocate memory (paging, segmentation, virtual memory).
3. **File management:** create/delete files and directories, provide primitives to manipulate them, map files onto secondary storage, and back them up.
4. **Secondary-storage (disk) management:** free-space management, storage allocation and **disk scheduling**.
5. **I/O system management:** hide device peculiarities using device drivers, buffering, caching and spooling.
6. **Protection and security:** control access of processes/users to resources; defend against attacks.
7. **User interface / command interpreter:** CLI, GUI, batch.
8. **Networking / communication:** in distributed systems, access to remote resources.
9. **Error detection and accounting:** detect hardware/software errors, keep usage statistics.

> **Example:** when you run a program, the OS creates a process (process management), gives it memory (memory management), opens its files (file management) and schedules its disk reads (I/O management).$a82ff949a$, $aae4f5e3e$Organise the answer by the managers (process, memory, file, storage, I/O, protection) and give the key activities of each.$aae4f5e3e$, $acb1d67b1$[{"point": "Process management", "marks": 1}, {"point": "Memory management", "marks": 1}, {"point": "File and storage management", "marks": 1}, {"point": "I/O, protection, UI and others", "marks": 2}]$acb1d67b1$::jsonb, 5, $a61c54395$written$a61c54395$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adc8e11ca$f954a28c-f736-4bdd-8183-49414567577e$adc8e11ca$::uuid, $ae3085fd9$Reference string (12 references): 0, 1, 2, 6, 1, 4, 0, 10, 2, 3, 5, 7. Frames = **5** (as stated in the question).

### FIFO
| Ref | 0 | 1 | 2 | 6 | 1 | 4 | 0 | 10 | 2 | 3 | 5 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 | 10 | 10 | 10 | 10 |
| F1 |  | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 3 | 3 | 3 |
| F2 |  |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 5 | 5 |
| F3 |  |  |  | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 7 |
| F4 |  |  |  |  |  | 4 | 4 | 4 | 4 | 4 | 4 | 4 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | **F** | **F** | **F** |

**Page faults (FIFO) = 9**

### LRU
| Ref | 0 | 1 | 2 | 6 | 1 | 4 | 0 | 10 | 2 | 3 | 5 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 7 |
| F1 |  | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 3 | 3 | 3 |
| F2 |  |  | 2 | 2 | 2 | 2 | 2 | 10 | 10 | 10 | 10 | 10 |
| F3 |  |  |  | 6 | 6 | 6 | 6 | 6 | 2 | 2 | 2 | 2 |
| F4 |  |  |  |  |  | 4 | 4 | 4 | 4 | 4 | 5 | 5 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | **F** | **F** | **F** | **F** |

**Page faults (LRU) = 10**

| Algorithm | Faults | Hits |
|---|---|---|
| FIFO | 9 | 3 |
| LRU | 10 | 2 |

> **Note:** The data are inconsistent: 8K words / 1K pages gives only pages 0–7, yet page 10 appears; and 4K words of main memory / 1K pages would give **4 frames**, not 5. The answer uses 5 frames and treats 10 as just another page. With **4 frames** the counts would be FIFO = 11 and LRU = 11.$ae3085fd9$, $af0f647be$State your assumption when the data conflict (number of frames, page 10) and show a full frame table for each algorithm.$af0f647be$, $ae59e43f4$[{"point": "FIFO table", "marks": 2}, {"point": "FIFO fault count", "marks": 0.5}, {"point": "LRU table", "marks": 2}, {"point": "LRU fault count", "marks": 0.5}]$ae59e43f4$::jsonb, 5, $a02f91882$written$a02f91882$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adf9ac8fd$b3d7f769-3eaf-4359-88fd-8a371bb4df4e$adf9ac8fd$::uuid, $a2d6e092d$**Segmented paging:** logical address = ⟨segment number, page number, offset⟩.

```
Segments           = 128 = 2^7   -> 7 bits
Pages per segment  = 32  = 2^5   -> 5 bits
Words per page     = 4K  = 2^12  -> 12 bits

Logical address = 7 + 5 + 12 = 24 bits
```

```
Physical blocks (frames) = 4K = 2^12 -> 12 bits (frame number)
Words per block          = 4K = 2^12 -> 12 bits (offset)

Physical address = 12 + 12 = 24 bits
```

| Address | Fields | Bits |
|---|---|---|
| Logical | segment (7) + page (5) + offset (12) | **24** |
| Physical | frame (12) + offset (12) | **24** |

So **both the logical and physical addresses need 24 bits** (addressing words).$a2d6e092d$, $a087f5399$Break each address into its fields and show the power of two for each; the offset width equals log2(page size).$a087f5399$, $a10b0b74b$[{"point": "Logical address fields", "marks": 2.5}, {"point": "Physical address fields", "marks": 2.5}]$a10b0b74b$::jsonb, 5, $a14b39bb3$written$a14b39bb3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aba34e312$1a92f6c1-58df-45cc-9973-b3993f8f70ee$aba34e312$::uuid, $a6a13523c$### (a) Round Robin, q = 4
P4 arrives at 0 and runs first (burst 3 < q). P1 and P5 arrive at 1; P2 and P3 at 3.
Queue at t = 3: [P1, P5, P2, P3] · t = 7: [P5, P2, P3, P1] · t = 11: [P2, P3, P1, P5] · ...

![RR Gantt chart, q = 4](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736073/focus_fox/pyq_answers/operating_systems/1a92f6c1-1.png)
*RR Gantt chart, q = 4*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 1 | 8 | 23 | 22 | 14 | 2 |
| P2 | 3 | 4 | 15 | 12 | 8 | 8 |
| P3 | 3 | 6 | 26 | 23 | 17 | 12 |
| P4 | 0 | 3 | 3 | 3 | 0 | 0 |
| P5 | 1 | 5 | 24 | 23 | 18 | 6 |

**Average TAT = 83/5 = 16.6**, **Average WT = 57/5 = 11.4**

### (b) SRTF (preemptive SJF)
- t = 0: P4 (3) runs. At t = 1, P1 (8) and P5 (5) arrive, but P4's remaining 2 is shortest.
- t = 3: P4 done. Remaining: P1 8, P5 5, P2 4, P3 6, so P2 runs 3–7.
- Then P5 (5) 7–12, P3 (6) 12–18, P1 (8) 18–26.

![SRTF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736075/focus_fox/pyq_answers/operating_systems/1a92f6c1-2.png)
*SRTF Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 1 | 8 | 26 | 25 | 17 | 17 |
| P2 | 3 | 4 | 7 | 4 | 0 | 0 |
| P3 | 3 | 6 | 18 | 15 | 9 | 9 |
| P4 | 0 | 3 | 3 | 3 | 0 | 0 |
| P5 | 1 | 5 | 12 | 11 | 6 | 6 |

**Average TAT = 58/5 = 11.6**, **Average WT = 32/5 = 6.4**

SRTF gives a much lower average waiting time than RR, as expected (it is optimal for average waiting time).$a6a13523c$, $a03b82316$Show the queue for RR and the remaining-time comparison at every arrival for SRTF; compute TAT = CT − AT and WT = TAT − BT in a table.$a03b82316$, $af74e93c9$[{"point": "RR Gantt chart", "marks": 1.5}, {"point": "RR averages", "marks": 1}, {"point": "SRTF Gantt chart", "marks": 1.5}, {"point": "SRTF averages", "marks": 1}]$af74e93c9$::jsonb, 5, $a1c6edd8b$written$a1c6edd8b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a27be082a$1b9b5184-4ac6-4eca-be85-1440ec7b6cb5$a27be082a$::uuid, $a1c95624c$**Given:** tracks 0–199, head at **23** (previous 44, moving towards 0). Requests: 34, 184, 98, 122, 14, 65, 168. Direction does not affect FCFS or SSTF.

### FCFS
Order: 23 → 34 → 184 → 98 → 122 → 14 → 65 → 168
```
11 + 150 + 86 + 24 + 108 + 51 + 103 = 533
```
**Total head movement (FCFS) = 533 tracks**

![FCFS head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736079/focus_fox/pyq_answers/operating_systems/1b9b5184-1.png)
*FCFS head movement*

### SSTF
From 23 the nearest request is 14 (distance 9) rather than 34 (distance 11); from 14 the nearest is 34, and so on upward.

Order: 23 → 14 → 34 → 65 → 98 → 122 → 168 → 184
```
9 + 20 + 31 + 33 + 24 + 46 + 16 = 179
```
**Total head movement (SSTF) = 179 tracks**

![SSTF head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736081/focus_fox/pyq_answers/operating_systems/1b9b5184-2.png)
*SSTF head movement*$a1c95624c$, $ac19e0792$Write out each seek distance; for SSTF, justify the first move (14 vs 34) since that is where most students go wrong.$ac19e0792$, $abd04e5d0$[{"point": "FCFS order and total", "marks": 2}, {"point": "SSTF order and total", "marks": 2.5}, {"point": "Charts", "marks": 0.5}]$abd04e5d0$::jsonb, 5, $a0265e71c$written$a0265e71c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ee23f68$947f533f-8e17-4851-883f-b17b9ca6006f$a4ee23f68$::uuid, $a0ab7ba4d$A **monitor** is a high-level synchronisation construct (an abstract data type) that encapsulates **shared data**, the **procedures** that operate on it and **initialisation code**. Only **one process can be active inside the monitor at a time**, so mutual exclusion is automatic. To wait for a condition, a monitor uses **condition variables** with `x.wait()` and `x.signal()`.

![Monitor with condition variables](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736174/focus_fox/pyq_answers/operating_systems/947f533f-1.png)
*Monitor with condition variables*

### Problem with monitors
Suppose process **P** executes `x.signal()` and a process **Q** is waiting on x. If Q is resumed, **both P and Q would be active inside the monitor at the same time**, which violates the monitor's basic rule. Other related problems:
- Mutual exclusion inside the monitor is broken unless one of them waits.
- Processes may access resources without calling the monitor procedures in the correct order (e.g. use a resource without `acquire()`), or never release it.
- Nested monitor calls can deadlock.

### How a monitor recovers (signal semantics)
1. **Signal-and-wait (Hoare):** P waits until Q leaves the monitor or waits on another condition. P is placed in a **"next"** queue (semaphore `next`, count `next_count`) and has priority to re-enter.
2. **Signal-and-continue (Mesa):** Q waits until P leaves the monitor or waits on another condition. Q must re-check its condition (`while (!cond) x.wait();`).
3. **Compromise (Concurrent Pascal):** `signal` must be the **last statement** of a procedure, so P leaves the monitor immediately and Q resumes.

**Implementation using semaphores** (Hoare style):
```
semaphore mutex = 1, next = 0;  int next_count = 0;
// each procedure F:
wait(mutex);  ... body of F ...
if (next_count > 0) signal(next); else signal(mutex);

// x.wait():                      // x.signal():
x_count++;                         if (x_count > 0) {
if (next_count > 0) signal(next);      next_count++;
else signal(mutex);                    signal(x_sem);
wait(x_sem);                           wait(next);
x_count--;                             next_count--;
                                   }
```
For incorrect use of resources, the monitor can be combined with access-control checks so that every access goes through the monitor procedures.$a0ab7ba4d$, $a4c76a5ef$Explain the signal problem (two processes active inside the monitor) and the signal-and-wait vs signal-and-continue choices; examiners look for these two terms.$a4c76a5ef$, $abda479d1$[{"point": "Monitor definition and structure", "marks": 1.5}, {"point": "Problem when signal is called", "marks": 1.5}, {"point": "Resolution (signal-and-wait/continue)", "marks": 1.5}, {"point": "Implementation/details", "marks": 0.5}]$abda479d1$::jsonb, 5, $ab0cec0ca$written$ab0cec0ca$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a18e8cf12$e1e5109b-d3fb-4388-8786-3fc22d3d1583$a18e8cf12$::uuid, $a1b3c590b$**Safe state:** a state is **safe** if the system can allocate resources to every process (up to its maximum) in some order and still avoid deadlock, i.e. there exists a **safe sequence** ⟨P<sub>1</sub>, ..., P<sub>n</sub>⟩ in which each P<sub>i</sub>'s remaining need can be met by the currently available resources plus those held by all P<sub>j</sub> with j < i. A safe state has no deadlock; an unsafe state *may* lead to deadlock.

### Safety algorithm (Banker's)
```
1. Work = Available;  Finish[i] = false for all i
2. Find i with Finish[i] == false and Need[i] <= Work
   If no such i, go to step 4
3. Work = Work + Allocation[i];  Finish[i] = true;  go to step 2
4. If Finish[i] == true for all i, the state is SAFE
```
**Deadlock avoidance:** when a process requests resources, the OS pretends to grant them and runs the safety algorithm. The request is granted **only if the resulting state is safe**; otherwise the process waits. Need = Max − Allocation.

### (a)
```
Total     = (9, 5, 8)
Allocated = (0+2+3+2+1, 1+0+1+1+0, 1+0+3+1+2) = (8, 3, 7)
Available = (1, 2, 1)
```
| Process | Allocation | Max | Need |
|---|---|---|---|
| P0 | 0 1 1 | 5 2 3 | 5 1 2 |
| P1 | 2 0 0 | 2 2 3 | 0 2 3 |
| P2 | 3 1 3 | 4 2 3 | 1 1 0 |
| P3 | 2 1 1 | 3 1 1 | 1 0 0 |
| P4 | 1 0 2 | 2 0 2 | 1 0 0 |

| Step | Process | Need ≤ Work? | Work after |
|---|---|---|---|
| 1 | P0 (5,1,2) | No | (1,2,1) |
| 1 | P1 (0,2,3) | No (C) | (1,2,1) |
| 1 | P2 (1,1,0) | Yes | (4,3,4) |
| 2 | P3 (1,0,0) | Yes | (6,4,5) |
| 3 | P4 (1,0,0) | Yes | (7,4,7) |
| 4 | P0 (5,1,2) | Yes | (7,5,8) |
| 5 | P1 (0,2,3) | Yes | (9,5,8) |

**Safe**, with safe sequence **⟨P2, P3, P4, P0, P1⟩**.

### (b) P4's allocation becomes (2, 0, 2)
Available = (1, 2, 1) − (1, 0, 0) = **(0, 2, 1)**; P4's Need = (2,0,2) − (2,0,2) = **(0, 0, 0)**.

| Step | Process | Need ≤ Work? | Work after |
|---|---|---|---|
| 1 | P4 (0,0,0) | Yes (P0, P1, P2, P3 fail first) | (2,2,3) |
| 2 | P1 (0,2,3) | Yes | (4,2,3) |
| 3 | P2 (1,1,0) | Yes | (7,3,6) |
| 4 | P3 (1,0,0) | Yes | (9,4,7) |
| 5 | P0 (5,1,2) | Yes | (9,5,8) |

**Still safe**, with safe sequence **⟨P4, P1, P2, P3, P0⟩**.$a1b3c590b$, $a83274fc8$Compute Available and the Need matrix before running the algorithm, and show Work after every step; a safe sequence must be written explicitly.$a83274fc8$, $a04cc23da$[{"point": "Safe state definition", "marks": 0.5}, {"point": "Safety algorithm and avoidance", "marks": 1.5}, {"point": "(a) Need, Available and sequence", "marks": 1.5}, {"point": "(b) recomputation and conclusion", "marks": 1.5}]$a04cc23da$::jsonb, 5, $ab2d1f339$written$ab2d1f339$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a68d02ce1$d1046718-0165-422b-804d-f275cefaa9b9$a68d02ce1$::uuid, $acec8d93d$A **wait-for graph (WFG)** is a directed graph used for **deadlock detection** when **every resource type has a single instance**.

- **Nodes:** processes only.
- **Edge Pi → Pj:** process Pi is waiting for a resource currently held by Pj.

**Construction:** obtained from the resource-allocation graph (RAG) by **removing the resource nodes and collapsing the edges**: if the RAG has Pi → Rq and Rq → Pj, the WFG has Pi → Pj.

![RAG and its wait-for graph](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736252/focus_fox/pyq_answers/operating_systems/d1046718-1.png)
*RAG and its wait-for graph*

**Deadlock rule:** the system is deadlocked **if and only if the wait-for graph contains a cycle**. The OS maintains the WFG and periodically runs a **cycle-detection algorithm**, which needs **O(n<sup>2</sup>)** operations for n processes.

**When to invoke detection:** after every request that cannot be granted immediately (expensive) or periodically (e.g. once per hour, or when CPU utilisation drops below 40%).

**Limitation:** not applicable when resources have **multiple instances**; then the matrix-based detection algorithm (Available, Allocation, Request) is used.

> **Example:** P1 → P2 → P3 → P1 is a cycle, so P1, P2 and P3 are deadlocked; P1 → P2 → P3 with no edge back has no deadlock (P3 can finish first).$acec8d93d$, $ab9bf5259$Explain how the WFG is derived from the RAG and state "cycle ⇔ deadlock (single instance)"; the O(n²) complexity is a common extra point.$ab9bf5259$, $a1c4bb2b4$[{"point": "Definition and edges", "marks": 1.5}, {"point": "Derivation from RAG with diagram", "marks": 1.5}, {"point": "Cycle = deadlock, detection use", "marks": 1.5}, {"point": "Limitation", "marks": 0.5}]$a1c4bb2b4$::jsonb, 5, $af53b1736$written$af53b1736$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a346e8cfc$da81948c-e183-4d41-b6db-d13e39310cb7$a346e8cfc$::uuid, $aa1c17541$**Multilevel feedback queue (MLFQ)** scheduling uses several ready queues of different priorities and, unlike plain multilevel queue scheduling, **allows a process to move between queues** based on its CPU-burst behaviour.

![Multilevel feedback queues](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736260/focus_fox/pyq_answers/operating_systems/da81948c-1.png)
*Multilevel feedback queues*

**Working (typical three-queue example):**
1. A new process enters **queue 0** (highest priority, RR with quantum 8 ms).
2. If it does not finish within 8 ms, it is moved to the tail of **queue 1** (RR, quantum 16 ms).
3. If it still does not finish, it is moved to **queue 2** (FCFS, lowest priority).
4. Queue 1 runs only when queue 0 is empty; queue 2 only when queues 0 and 1 are empty. A process arriving in a higher queue **preempts** a process from a lower queue.
5. **Aging:** a process that waits too long in a lower queue can be moved up, which prevents starvation.

So **I/O-bound and interactive processes** (short bursts) stay in high-priority queues and get fast response, while **CPU-bound** processes sink to lower queues.

**Parameters that define an MLFQ scheduler:**
- number of queues;
- scheduling algorithm for each queue;
- method to **upgrade** a process to a higher queue;
- method to **demote** a process to a lower queue;
- which queue a process enters when it needs service.

**Advantages:** most flexible and general scheduler; favours short jobs without knowing burst times in advance; aging avoids starvation.
**Disadvantages:** most **complex** to design and tune; CPU-bound jobs may get little service under heavy interactive load.$aa1c17541$, $a7279e3a9$Draw the three queues with quanta 8, 16 and FCFS and explain demotion and aging; listing the five defining parameters earns extra marks.$a7279e3a9$, $a69553680$[{"point": "Definition", "marks": 1}, {"point": "Diagram", "marks": 1}, {"point": "Working with example", "marks": 2}, {"point": "Parameters/advantages", "marks": 1}]$a69553680$::jsonb, 5, $a06666293$written$a06666293$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5baa94f1$f36a69e1-b63d-47fa-a436-a19516ef9e41$a5baa94f1$::uuid, $a46f33cb5$| Multiprogramming OS | Real-time OS |
|---|---|
| Goal: **maximise CPU utilisation** by keeping several jobs in memory and switching when one waits for I/O. | Goal: **meet deadlines**; correctness depends on producing results within fixed time constraints. |
| No guarantee on when a job finishes; response time can vary. | Response time is **bounded and predictable** (deterministic). |
| Used for general-purpose / batch computing. | Used in embedded and control systems (air-bag control, robots, medical devices). |$a46f33cb5$, $aa3eef7fd$Two clear contrasts (goal: utilisation vs deadlines; timing guarantee) are enough for 2 marks.$aa3eef7fd$, null, 2, $a99620265$written$a99620265$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad2fb46f4$5df86954-5d56-433f-a1fd-2c43cf3d399a$ad2fb46f4$::uuid, $a43c758dd$**No.** Progress does **not** imply bounded waiting.

- **Progress** only guarantees that when the critical section is free, **some** waiting process will be allowed to enter without indefinite postponement of the decision.
- **Bounded waiting** guarantees that **a particular** process will enter after at most a bounded number of entries by others.

A solution can satisfy progress but let one process be **bypassed forever**. Example: the simple `test_and_set()` lock:
```
while (test_and_set(&lock)) ;   // spin
/* critical section */
lock = false;
```
Whenever the lock is free, someone enters (progress holds), but a slow process P<sub>i</sub> may lose the race every time to the others, so it can wait indefinitely; bounded waiting is violated.$a43c758dd$, $a3b2c6420$Answer "No" clearly and justify with a counter-example such as the plain test_and_set lock.$a3b2c6420$, null, 2, $a18ee3ccc$written$a18ee3ccc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a22762d36$b59f81d0-1557-4fe1-b77a-8880163c008c$a22762d36$::uuid, $a2dea4a8f$**Shortest-Job-First (SJF)** scheduling, and its preemptive form **SRTF**, gives the **minimum average waiting time** for a given set of processes; it is **provably optimal**.

**Justification:** moving a short process **before** a long one decreases the waiting time of the short process by more than it increases the waiting time of the long one. For jobs run in order with bursts b<sub>1</sub>, b<sub>2</sub>, ..., the total waiting time is (n−1)b<sub>1</sub> + (n−2)b<sub>2</sub> + ... + b<sub>n−1</sub>; it is minimised when the smallest burst gets the largest multiplier, i.e. bursts in increasing order.

> **Example:** bursts 6, 8, 7, 3. SJF order 3, 6, 7, 8 gives waits 0, 3, 9, 16, average 7; FCFS gives 0, 6, 14, 21, average 10.25.

Its drawback: the length of the next CPU burst must be **predicted** (exponential averaging) and long jobs may starve.$a2dea4a8f$, $aa2d7374f$Name SJF/SRTF and give the exchange argument or a small numeric example as justification.$aa2d7374f$, null, 2, $ae2eb7e98$written$ae2eb7e98$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a054f5283$f8924197-a19a-4d66-8a1e-e403d3f05061$a054f5283$::uuid, $a48a88bd5$`wait(S)` must be **atomic**: no two processes may execute wait/signal on the same semaphore at the same time (the test of S and the decrement must be indivisible). Ways to ensure it:

1. **Uniprocessor:** **disable interrupts** while executing `wait()` (and `signal()`); since no interrupt can occur, no other process can run in between. Re-enable them afterwards.
2. **Multiprocessor:** disabling interrupts on every CPU is too slow, so protect the semaphore's code with a short **spinlock** built from atomic hardware instructions such as **`test_and_set()`** or **`compare_and_swap()`**:
```
while (test_and_set(&S.lock)) ;   // acquire
S.value--;  if (S.value < 0) { add to list; S.lock = false; block(); }
else S.lock = false;               // release
```
Busy waiting is therefore limited to the very short wait/signal code, not the application's critical section.$a48a88bd5$, $ac9cdee6b$Give both answers: disable interrupts on a uniprocessor, atomic hardware instructions (spinlocks) on a multiprocessor.$ac9cdee6b$, null, 2, $a9371189b$written$a9371189b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac0a0d363$40cba129-94ae-4782-b61c-cfc17ec6969f$ac0a0d363$::uuid, $aecc2be95$**Problem:** `readcount` is shared but **not protected**, so the test in line 2 is not atomic with the increment in line 1.

**Execution sequence violating mutual exclusion** (readcount = 0, wrt = 1):

| Step | Process | Action | readcount | wrt |
|---|---|---|---|---|
| 1 | R1 | line 1: readcount++ | 1 | 1 |
| 2 | R2 | line 1: readcount++ | 2 | 1 |
| 3 | R1 | line 2: readcount == 1? No, skip P(wrt) | 2 | 1 |
| 4 | R2 | line 2: readcount == 1? No, skip P(wrt) | 2 | 1 |
| 5 | R1, R2 | line 3: read() | 2 | 1 |
| 6 | W | line 6: P(wrt) succeeds, write() | 2 | 0 |

The writer writes **while two readers are reading**: mutual exclusion between readers and writers is violated. (Similarly, two readers decrementing together can both see 0 and call V(wrt) twice.)

**Correct solution:** protect `readcount` with a semaphore `mutex`:
```
semaphore wrt = 1, mutex = 1;  int readcount = 0;

Writer() { P(wrt); write(); V(wrt); }

Reader() {
    P(mutex);
    readcount++;
    if (readcount == 1) P(wrt);
    V(mutex);
    read();
    P(mutex);
    readcount--;
    if (readcount == 0) V(wrt);
    V(mutex);
}
```$aecc2be95$, $a7df0652f$Give the interleaving step by step with the variable values, then add the mutex around both readcount updates.$a7df0652f$, null, 2, $aed1a39ef$written$aed1a39ef$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a65c5cea7$3bcc9dcc-cb99-4ab9-9c66-ed6778cc226d$a65c5cea7$::uuid, $add784dbd$### Process state transition diagram

![Process state transition diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736105/focus_fox/pyq_answers/operating_systems/3bcc9dcc-1.png)
*Process state transition diagram*

| Transition | Cause | Occurs in |
|---|---|---|
| New → Ready | Process admitted by the long-term scheduler | Both |
| Ready → Running | Dispatcher selects the process | Both |
| Running → Waiting | Process requests I/O or waits for an event | Both (voluntary) |
| Running → Terminated | Process completes | Both (voluntary) |
| Waiting → Ready | I/O/event completes | Both (in preemptive scheduling the scheduler may then preempt the running process if this one has higher priority) |
| **Running → Ready** | **Timer interrupt** (quantum expired) or a **higher-priority / shorter process arrives** | **Preemptive only** |

**Non-preemptive scheduling:** a scheduling decision is made only when the running process **switches to waiting** or **terminates**; the process keeps the CPU until it releases it voluntarily (FCFS, SJF, non-preemptive priority).
**Preemptive scheduling:** decisions are also made on **Running → Ready** and **Waiting → Ready** transitions, so the OS can take the CPU away (RR, SRTF, preemptive priority).

### Multilevel (priority) feedback queue

![Multilevel feedback queue](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736106/focus_fox/pyq_answers/operating_systems/3bcc9dcc-2.png)
*Multilevel feedback queue*

- The ready queue is split into several queues of **different priorities**, each with its own algorithm (e.g. Q0: RR q = 8, Q1: RR q = 16, Q2: FCFS).
- A new process enters Q0. If it uses its full quantum, it is **demoted** to the next lower queue; I/O-bound processes that give up the CPU early stay high.
- A lower queue runs only if all higher queues are empty; an arrival in a higher queue **preempts** a lower-queue process.
- **Aging:** a process waiting too long in a low queue is **promoted**, preventing starvation.
- Defined by: number of queues, algorithm per queue, promotion rule, demotion rule, entry queue.$add784dbd$, $aafa38d49$Mark clearly which transitions exist only under preemptive scheduling (Running → Ready); for MLFQ explain both demotion and aging.$aafa38d49$, $a2da1a92c$[{"point": "State diagram", "marks": 1.5}, {"point": "Transitions: preemptive vs non-preemptive", "marks": 1.5}, {"point": "MLFQ explanation with diagram", "marks": 2}]$a2da1a92c$::jsonb, 5, $ab656e170$written$ab656e170$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac2bab8d6$c5426682-be93-4b03-b841-906d229df9f0$ac2bab8d6$::uuid, $adf021c5f$The **Process Control Block (PCB)**, also called a task control block, is the data structure in which the OS keeps **all information about one process**. It is created with the process and deleted when it terminates; during a context switch the state of the outgoing process is saved in its PCB and the state of the incoming process is loaded from its PCB.

![Process control block](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736232/focus_fox/pyq_answers/operating_systems/c5426682-1.png)
*Process control block*

| Field | Contents | Why it is needed |
|---|---|---|
| **Pointer** | Link to the next PCB in a queue | PCBs are kept in ready/device queues as linked lists. |
| **Process state** | New, ready, running, waiting, terminated | The scheduler must know which processes can run. |
| **Process number (PID)** | Unique identifier | To name the process in system calls (`kill`, `wait`) and tables. |
| **Program counter** | Address of the next instruction | To resume execution at the right place after an interrupt. |
| **CPU registers** | Accumulators, index registers, stack pointer, condition codes | Must be saved and restored so the process continues correctly after a context switch. |
| **CPU-scheduling information** | Priority, pointers to scheduling queues, other parameters | Used by the scheduler to choose the next process. |
| **Memory-management information** | Base and limit registers, page or segment tables | To translate addresses and protect memory of this process. |
| **Accounting information** | CPU time used, time limits, job/account numbers | For billing, statistics and enforcing limits. |
| **I/O status information** | Allocated devices, list of open files | To release resources and continue pending I/O when the process ends or resumes. |$adf021c5f$, $af951f275$Draw the PCB and give a one-line justification for each field; the program counter and registers are needed for context switching, which examiners always look for.$af951f275$, $ae3de2f07$[{"point": "Definition and role", "marks": 1}, {"point": "PCB diagram", "marks": 1}, {"point": "Fields with justification", "marks": 3}]$ae3de2f07$::jsonb, 5, $a82d8169a$written$a82d8169a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a685e7779$5228cb1b-02e3-401a-9ff0-2ff6e3582b42$a685e7779$::uuid, $a57d865fc$A **multithreading operating system** supports **several threads of control within a single process**. A thread is the basic unit of CPU utilisation: it has its own thread ID, program counter, register set and stack, but **shares the code, data, open files and other resources** of its process with the other threads. The OS (kernel threads) or a thread library (user threads) schedules threads, and on a multicore machine threads of the same process can run **in parallel**.

![Single-threaded vs multithreaded process](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736126/focus_fox/pyq_answers/operating_systems/5228cb1b-1.png)
*Single-threaded vs multithreaded process*

**Benefits:** responsiveness, resource sharing, economy (cheap creation and switching), scalability on multiprocessors. **Models:** many-to-one, one-to-one, many-to-many.

> **Example:** a word processor uses one thread to accept keystrokes, another to display graphics and another to check spelling, all inside one process.

### Multithreading OS vs time-sharing OS
| Multithreading OS | Time-sharing OS |
|---|---|
| Concurrency **within one process**: many threads of the same program. | Concurrency **among many users/processes**: the CPU is switched between users' jobs. |
| Threads share one address space and resources. | Each process/user has a separate address space. |
| Switching between threads is cheap (no address-space change). | Switching between processes is costlier (full context switch). |
| Aim: responsiveness and parallelism of an application. | Aim: give each **interactive user** a fast response, as if they had their own computer. |
| Threads cooperate (shared data, need synchronisation). | Processes are mostly independent and protected from one another. |

A modern OS is usually both: it time-shares the CPU among processes, and each process may have several threads.$a57d865fc$, $a96415012$Define a thread by what it owns and what it shares, then contrast "many threads of one process" with "many users/processes sharing the CPU".$a96415012$, $a1a20e882$[{"point": "Multithreading OS explained", "marks": 2}, {"point": "Diagram/example", "marks": 1}, {"point": "Differences from time sharing", "marks": 2}]$a1a20e882$::jsonb, 5, $a50e7dc79$written$a50e7dc79$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a302b56b4$5b93b566-f550-4557-9a1f-8263f46bf922$a302b56b4$::uuid, $affa1ea6f$**Assumption (RR):** a process arriving when a time slice ends joins the queue before the preempted process. The CPU is **idle from 14 to 16** because no process has arrived yet.

### (a) Round Robin, time slice = 2
- 0–4: only P1 is present, so it keeps getting slices (P2 arrives at 3).
- 4–14: P2 and P1 alternate; P2 finishes at 10, P1 at 14.
- 16 onwards: P3, P4, P5 (and P6 at 30) share the CPU in 2-unit slices.

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736139/focus_fox/pyq_answers/operating_systems/5b93b566-1.png)
*RR Gantt chart (consecutive slices of the same process merged)*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 10 | 14 | 14 | 4 | 0 |
| P2 | 3 | 4 | 10 | 7 | 3 | 1 |
| P3 | 16 | 8 | 33 | 17 | 9 | 0 |
| P4 | 17 | 5 | 31 | 14 | 9 | 1 |
| P5 | 20 | 12 | 44 | 24 | 12 | 2 |
| P6 | 30 | 3 | 38 | 8 | 5 | 3 |

**Average waiting time = (4 + 3 + 9 + 9 + 12 + 5)/6 = 42/6 = 7**
**Sequence of completion:** P2 (10) → P1 (14) → P4 (31) → P3 (33) → P6 (38) → P5 (44)

### (b) SRTF (SJF with preemption)
- t = 3: P2 (4) preempts P1 (remaining 7); P2 runs 3–7, then P1 7–14.
- t = 17: P4 (5) preempts P3 (remaining 7); P4 runs 17–22, then P3 22–29.
- t = 29: P5 starts; at t = 30 P6 (3) preempts P5 (remaining 11); P6 30–33; P5 33–44.

![SRTF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736140/focus_fox/pyq_answers/operating_systems/5b93b566-2.png)
*SRTF Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 10 | 14 | 14 | 4 | 0 |
| P2 | 3 | 4 | 7 | 4 | 0 | 0 |
| P3 | 16 | 8 | 29 | 13 | 5 | 0 |
| P4 | 17 | 5 | 22 | 5 | 0 | 0 |
| P5 | 20 | 12 | 44 | 24 | 12 | 9 |
| P6 | 30 | 3 | 33 | 3 | 0 | 0 |

**Average waiting time = (4 + 0 + 5 + 0 + 12 + 0)/6 = 21/6 = 3.5**
**Sequence of completion:** P2 (7) → P1 (14) → P4 (22) → P3 (29) → P6 (33) → P5 (44)$affa1ea6f$, $ae59f1759$Show the idle gap 14–16 in both Gantt charts and state the completion order explicitly, since the question asks for it.$ae59f1759$, $ad5773868$[{"point": "RR Gantt chart", "marks": 1.5}, {"point": "RR average WT and completion order", "marks": 1}, {"point": "SRTF Gantt chart", "marks": 1.5}, {"point": "SRTF average WT and completion order", "marks": 1}]$ad5773868$::jsonb, 5, $a9576f4f8$written$a9576f4f8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2a1ea5e1$865d79f4-8d61-44e3-b263-fdc40159ec29$a2a1ea5e1$::uuid, $a49adef01$A **semaphore** S is an integer variable that, apart from initialisation, is accessed only through two **atomic** operations, `wait()` (P, from Dutch *proberen*, "to test") and `signal()` (V, *verhogen*, "to increment").

**WAIT:** decrements S; if the value becomes negative, the calling process **blocks** on S's waiting queue.
**SIGNAL:** increments S; if processes are waiting, **one is woken up** and moved to the ready queue.
```
wait(S) {                         signal(S) {
    S.value--;                        S.value++;
    if (S.value < 0) {                if (S.value <= 0) {
        add P to S.list;                  remove a P from S.list;
        block();                          wakeup(P);
    }                                 }
}                                 }
```
(The simple busy-waiting form is `wait(S){ while (S <= 0); S--; }` and `signal(S){ S++; }`.) Binary semaphores give mutual exclusion; counting semaphores manage resources with several instances.

### Deadlock-free dining philosophers
Five philosophers share five chopsticks, `semaphore chopstick[5] = {1,1,1,1,1}`. If every philosopher picks up the left chopstick at the same time, all wait forever for the right one (circular wait). **Asymmetric solution:** an odd philosopher picks up the **left** chopstick first, an even philosopher the **right** first.
```
void philosopher(int i) {
    while (true) {
        think();
        if (i % 2 == 1) {                 // odd: left then right
            wait(chopstick[i]);
            wait(chopstick[(i + 1) % 5]);
        } else {                          // even: right then left
            wait(chopstick[(i + 1) % 5]);
            wait(chopstick[i]);
        }
        eat();
        signal(chopstick[i]);
        signal(chopstick[(i + 1) % 5]);
    }
}
```
**Why it is deadlock-free:** two neighbours always compete for the **same first chopstick**, so they can never each hold one chopstick while waiting for the other's in a full circle; the **circular-wait** condition cannot arise, so some philosopher can always get both chopsticks and eat.

> **Note:** Alternatives: allow at most 4 philosophers at the table (`semaphore room = 4`), or pick up both chopsticks only if both are free (monitor solution).$a49adef01$, $a4eee85bb$Define wait and signal precisely (with code) and explain which deadlock condition your dining-philosophers fix breaks (circular wait).$a4eee85bb$, $a798b0e99$[{"point": "Semaphore definition", "marks": 1}, {"point": "WAIT and SIGNAL operations", "marks": 1.5}, {"point": "Deadlock-free solution code", "marks": 1.5}, {"point": "Justification", "marks": 1}]$a798b0e99$::jsonb, 5, $ac174dabc$written$ac174dabc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8908df4$d22a084b-dce8-46f9-b9b6-91c175f9b082$ad8908df4$::uuid, $a8de00a04$**Exactly-once semantics:** the remote procedure is executed **once and only once**, even if messages are lost or duplicated. ("At most once" alone could execute zero times; "at least once" could execute twice.)

### Algorithm
**Client side:**
```
1. Build request = (procedure, params, unique request-id / timestamp)
2. send(request); start timer
3. wait for reply (ACK + result)
4. if timer expires before reply: resend the SAME request (same id); go to 3
5. on reply: deliver result to caller; send final ACK (optional)
```
**Server side:**
```
1. receive(request)
2. if request-id is in history table:      // duplicate
       resend stored reply (ACK + result); do NOT execute again
   else:
       execute procedure once
       store (request-id, result) in history table
       send reply (ACK + result)
3. discard history entry when the client's final ACK arrives
   (or when its timestamp is older than the client's retransmission window)
```

### If the ACK (reply) to the client is lost
**Yes, the algorithm still works.**
1. The client times out because it never received the reply.
2. It **retransmits** the request with the **same id/timestamp**.
3. The server finds the id in its **history**, recognises a **duplicate**, and **resends the saved result** without executing the procedure again.

So the procedure runs once, and the client eventually receives the result.

### Message sequence
```
Client                                  Server
  |--- REQUEST(id=17, args) ------------>|  execute once, save (17, result)
  |<--- REPLY/ACK(id=17, result) ---X    |  (lost in network)
  | timeout                              |
  |--- REQUEST(id=17, args) [resend] --->|  duplicate: no re-execution
  |<--- REPLY/ACK(id=17, result) --------|  saved result resent
  |--- ACK(id=17) ---------------------->|  server deletes history entry
```
Key ingredients: **unique request identifiers (timestamps)**, **client retransmission on timeout**, and a **server history of completed requests**.$a8de00a04$, $a23841eba$The marks are for: unique id/timestamp, client retransmission, and server duplicate detection with a saved reply; show the lost-ACK case as a message sequence.$a23841eba$, $a11a8595d$[{"point": "Exactly-once definition", "marks": 0.5}, {"point": "Client and server algorithm", "marks": 2}, {"point": "Lost ACK handling", "marks": 1.5}, {"point": "Message sequence", "marks": 1}]$a11a8595d$::jsonb, 5, $aea30b644$written$aea30b644$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af1227e79$3ec6ebe2-d45b-48d8-867b-f5f468c39856$af1227e79$::uuid, $a94bc39d5$| Long-term (job) scheduler | Short-term (CPU) scheduler | Medium-term scheduler |
|---|---|---|
| Selects jobs from the job pool on disk and **loads them into memory** (new → ready). | Selects a process from the **ready queue** and allocates the CPU (ready → running). | **Swaps** processes out of memory and later back in (suspend/resume). |
| Runs **infrequently** (minutes). | Runs **very frequently** (every few ms); must be fast. | Runs occasionally, when memory is over-committed. |
| Controls the **degree of multiprogramming**; chooses a good mix of I/O-bound and CPU-bound jobs. | Decides which process runs next. | Reduces the degree of multiprogramming; improves the process mix. |
| Absent or minimal in time-sharing systems. | Present in all systems. | Used in time-sharing systems. |$a94bc39d5$, $aef3d8e5c$Compare on three points: what they select, how often they run, and what they control.$aef3d8e5c$, null, 2, $ade3f6a11$written$ade3f6a11$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ca854ee$9e9cb67d-4633-4aa4-bac9-82edff807441$a6ca854ee$::uuid, $addd27dc8$On a **context switch** (triggered by an interrupt, system call or timer), the kernel:
1. **Saves the context** of the running process (program counter, CPU registers, stack pointer, process state, memory-management info) into its **PCB**.
2. Changes the process state (to ready or waiting) and moves its PCB to the proper queue.
3. Runs the **scheduler** to select the next process.
4. **Loads the context** of the selected process from its PCB, switching memory-management information (page-table base register; TLB flush if needed).
5. Changes the state to running, switches to **user mode** and **jumps** to the saved program counter.

The switch time is pure **overhead** (typically microseconds); no useful work is done during it.$addd27dc8$, $a98b72e63$Mention save to PCB, select, restore from PCB, and that the switch is overhead.$a98b72e63$, null, 2, $adbdca995$written$adbdca995$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a180ec16c$65ff2396-83ab-4584-b4a7-505f4c3decc3$a180ec16c$::uuid, $a3e1a9dbb$**(ii) Shortest job first** and **(iv) Priority** scheduling can cause **starvation**.
- **SJF:** a long job may wait forever if shorter jobs keep arriving.
- **Priority:** a low-priority process may never run if higher-priority processes keep arriving (fixed by **aging**).

**FCFS** and **Round Robin** do not cause starvation: in FCFS every process eventually reaches the head of the queue, and in RR each process gets a quantum within (n − 1) × q time.$a3e1a9dbb$, $a4b89a04b$Pick SJF and priority and give a one-line reason for each, including why FCFS and RR are starvation-free.$a4b89a04b$, null, 2, $a02ae7c29$written$a02ae7c29$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad4d862d9$ba16d12a-401f-486c-ae81-1b429026c9c7$ad4d862d9$::uuid, $acf40ca5a$**Given:** memory access = 1 µs, page-fault service time = 10 ms = 10,000 µs, hit ratio = 99.99% (so fault rate p = 0.0001).

```
EAT = (1 - p) x memory access + p x page-fault time
    = 0.9999 x 1 µs + 0.0001 x 10,000 µs
    = 0.9999 + 1.0
    = 1.9999 µs  ≈ 2 µs
```
**Effective memory access time ≈ 2 µs**: even 1 fault in 10,000 references doubles the access time.$acf40ca5a$, $a43db3023$Convert both times to the same unit (µs) before substituting into EAT = (1 − p)·ma + p·fault time.$a43db3023$, null, 2, $a17ced260$written$a17ced260$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26b4236c$e0d740d7-4e32-4be6-a6c4-904c4b337133$a26b4236c$::uuid, $a2e3af813$**Rule:** when a philosopher requests a chopstick, **refuse the request only if**
1. it would take the **last remaining chopstick** in the centre, **and**
2. after the allocation **no philosopher would have two chopsticks** (i.e. the requester has none and nobody else holds two).

Otherwise grant it.

**Why:** if the last chopstick goes to a philosopher who then holds one and everyone holds at most one, nobody can eat and nobody releases: **deadlock**. If at least one philosopher can obtain two chopsticks (e.g. the requester already holds one), that philosopher eats and later releases both, so the system can always progress. This is a simple form of the **Banker's safety check**.$a2e3af813$, $a25a8c865$State the rule in terms of the last chopstick and whether anyone can then hold two; relate it to the safe-state idea.$a25a8c865$, null, 2, $a1c8a0567$written$a1c8a0567$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afd92195d$f9e0c69f-c3e7-47a1-84d4-85c87bf7df54$afd92195d$::uuid, $a54847ada$Physical address = **base + offset**, valid only if **offset < length (limit)**.

| Logical (s, d) | Base | Length | Check d < length | Physical address |
|---|---|---|---|---|
| (0, 430) | 219 | 600 | 430 < 600 ✓ | 219 + 430 = **649** |
| (1, 10) | 2300 | 14 | 10 < 14 ✓ | 2300 + 10 = **2310** |
| (2, 500) | 90 | 100 | 500 ≥ 100 ✗ | **Illegal reference: trap (addressing error)** |
| (3, 400) | 1327 | 580 | 400 < 580 ✓ | 1327 + 400 = **1727** |$a54847ada$, $a1b7c8396$Always check the offset against the segment length before adding the base; the illegal address (2, 500) is the trap the examiner expects.$a1b7c8396$, null, 2, $a90c2f6fc$written$a90c2f6fc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aece118df$6d1ba6da-904f-4c73-aff4-b22c99fff01c$aece118df$::uuid, $a90bed686$**System calls** provide the **interface between a user program and the operating system kernel**. A program uses them (usually through an API such as POSIX or Win32) to request OS services it cannot perform itself in user mode, e.g. `fork()`, `open()`, `read()`, `write()`. A system call causes a trap that switches the CPU to **kernel mode**, runs the service, and returns.

**Device drivers** are kernel modules that **hide the details of specific hardware devices**. Each driver understands its device controller (registers, commands, interrupts) and presents a **uniform interface** to the I/O subsystem, so the rest of the OS can perform I/O without knowing device specifics; new devices can be supported just by adding a driver.$a90bed686$, $a020875b0$System calls = user–kernel interface; device drivers = kernel–hardware interface. That pairing is what examiners want.$a020875b0$, null, 2, $ae6c8bc37$written$ae6c8bc37$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a041102b1$d3a60ee6-1102-4533-8052-92dfc04f60bf$a041102b1$::uuid, $a749eb56d$With **only non-preemptive scheduling**, a running process keeps the CPU until it **terminates** or **blocks** for I/O/event. There is **no Running → Ready (interrupt/time-out) transition**.

![Process life cycle under non-preemptive scheduling](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736254/focus_fox/pyq_answers/operating_systems/d3a60ee6-1.png)
*Process life cycle under non-preemptive scheduling*

Transitions: New → Ready (admitted), Ready → Running (dispatch), Running → Waiting (I/O or event wait), Waiting → Ready (I/O or event completion), Running → Terminated (exit).$a749eb56d$, $a2d04ef63$The key point is omitting the Running → Ready arrow; label all remaining arrows.$a2d04ef63$, null, 2, $aab15f642$written$aab15f642$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2e279502$4c6a26da-8c43-436e-a97b-b53872251564$a2e279502$::uuid, $aac6d6dd8$**Answer: (ii) Deadlock.**

Process P[i] waits on m[i] and then m[(i+1) mod 4]:
| Process | First wait | Second wait |
|---|---|---|
| P[0] | m[0] | m[1] |
| P[1] | m[1] | m[2] |
| P[2] | m[2] | m[3] |
| P[3] | m[3] | m[0] |
| P[4] | m[4] | m[1] |

If P[0], P[1], P[2] and P[3] each execute their first `wait` (holding m[0], m[1], m[2], m[3]), each then waits for a semaphore held by the next: P0 → P1 → P2 → P3 → P0. This **circular wait** is a deadlock. (Thrashing is a paging issue, so (i) is irrelevant.)$aac6d6dd8$, $aa4e577c6$Write the wait pairs for each process and exhibit the cycle P0 → P1 → P2 → P3 → P0.$aa4e577c6$, null, 2, $a7f9f3b73$written$a7f9f3b73$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a73a9b26c$f5061b66-82ad-4d03-85ee-2531f4c3964d$a73a9b26c$::uuid, $a1f61110c$All five processes arrive at time 0 in the order P1, P2, P3, P4, P5. Smaller priority number = higher priority.

### (i) Gantt charts

![FCFS](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736273/focus_fox/pyq_answers/operating_systems/f5061b66-1.png)
*FCFS*

![SJF](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736274/focus_fox/pyq_answers/operating_systems/f5061b66-2.png)
*SJF (P2 1, P1 2, P4 4, P5 5, P3 8)*

![Non-preemptive priority](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736276/focus_fox/pyq_answers/operating_systems/f5061b66-3.png)
*Non-preemptive priority (P2 1, P1 2, P4 2, P5 3, P3 4; tie P1/P4 by arrival order)*

![RR, quantum 1](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736277/focus_fox/pyq_answers/operating_systems/f5061b66-4.png)
*RR, quantum = 1*

### (ii) Turnaround time (= completion time, since arrival = 0)
| Process | FCFS | SJF | Priority | RR |
|---|---|---|---|---|
| P1 | 2 | 3 | 3 | 6 |
| P2 | 3 | 1 | 1 | 2 |
| P3 | 11 | 20 | 20 | 20 |
| P4 | 15 | 7 | 7 | 14 |
| P5 | 20 | 12 | 12 | 17 |
| **Average** | **10.2** | **8.6** | **8.6** | **11.8** |

### (iii) Waiting time (= TAT − burst)
| Process | FCFS | SJF | Priority | RR |
|---|---|---|---|---|
| P1 | 0 | 1 | 1 | 4 |
| P2 | 2 | 0 | 0 | 1 |
| P3 | 3 | 12 | 12 | 12 |
| P4 | 11 | 3 | 3 | 10 |
| P5 | 15 | 7 | 7 | 12 |
| **Average** | **6.2** | **4.6** | **4.6** | **7.8** |

### (iv) Minimum average waiting time
**SJF** gives the minimum average waiting time, **4.6 ms**. Here non-preemptive priority happens to produce the same order and also gives 4.6 ms, but SJF is the algorithm that is provably optimal.$a1f61110c$, $affdd19d3$Draw all four Gantt charts with time marks, then tabulate TAT and WT per process per algorithm; for RR with q = 1 track the queue carefully.$affdd19d3$, $a58e94725$[{"point": "Gantt charts (4)", "marks": 2}, {"point": "Turnaround times", "marks": 1}, {"point": "Waiting times", "marks": 1}, {"point": "Minimum average WT conclusion", "marks": 1}]$a58e94725$::jsonb, 5, $ab5e18842$written$ab5e18842$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac64effd2$b88ebb57-f376-460b-ace3-34908a82b0c3$ac64effd2$::uuid, $af0309c3d$CPU-scheduling algorithms are compared using the following **criteria**:

| Criterion | Meaning | Goal |
|---|---|---|
| **CPU utilisation** | Percentage of time the CPU is busy (40% light load to 90% heavy load in real systems). | Maximise |
| **Throughput** | Number of processes completed per unit time. | Maximise |
| **Turnaround time** | Time from submission to completion = completion time − arrival time (includes waiting in memory, ready queue, CPU execution and I/O). | Minimise |
| **Waiting time** | Total time spent waiting in the **ready queue** = turnaround − burst time. The scheduling algorithm affects only this. | Minimise |
| **Response time** | Time from submission of a request until the **first response** is produced (first time on CPU), important for interactive systems. | Minimise |

Additional considerations:
- **Fairness:** every process gets a fair share of the CPU; no starvation.
- **Predictability / variance:** for interactive systems it is often better to minimise the *variance* of response time than the average.
- **Scheduling overhead:** context-switch cost should be small.

> **Example:** a process arrives at 2, first runs at 5, finishes at 15, with burst 6: response time = 3, turnaround = 13, waiting = 7.$af0309c3d$, $af84fadb3$List the five standard criteria with formula and whether each is maximised or minimised; a tiny numeric example makes the definitions unambiguous.$af84fadb3$, $ad794c513$[{"point": "CPU utilisation and throughput", "marks": 1.5}, {"point": "Turnaround and waiting time with formula", "marks": 2}, {"point": "Response time", "marks": 1}, {"point": "Other considerations/example", "marks": 0.5}]$ad794c513$::jsonb, 5, $a0ad9c175$written$a0ad9c175$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a19e3de26$efe61a2a-9313-42b5-85a8-d0a1ed21fb4a$a19e3de26$::uuid, $a40cba2b0$Any solution to the critical-section problem must satisfy:

1. **Mutual exclusion:** if process P<sub>i</sub> is executing in its critical section, then **no other process** can be executing in its critical section.
2. **Progress:** if no process is in its critical section and some processes wish to enter, only those processes **not in their remainder sections** can take part in deciding which enters next, and this selection **cannot be postponed indefinitely**.
3. **Bounded waiting:** there is a **bound (limit)** on the number of times other processes are allowed to enter their critical sections after a process has made a request to enter its critical section and before that request is granted (no starvation).

It is assumed that each process runs at non-zero speed and **no assumption is made about the relative speeds** of the processes.$a40cba2b0$, $a372f4748$Write the three conditions in textbook wording; "progress" must mention that the decision cannot be postponed indefinitely.$a372f4748$, $ac214111b$[{"point": "Mutual exclusion", "marks": 1}, {"point": "Progress", "marks": 1}, {"point": "Bounded waiting", "marks": 1}]$ac214111b$::jsonb, 3, $a41814f1a$written$a41814f1a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9e0565a8$52adbe5b-fdd6-4fe7-a22e-85bb2149a2b4$a9e0565a8$::uuid, $a4eb061cf$**Paging** is a memory-management scheme that lets the **physical address space of a process be non-contiguous**, which avoids external fragmentation and the need for compaction.

**Basic idea:**
- Physical memory is divided into fixed-size blocks called **frames**.
- Logical memory is divided into blocks of the **same size** called **pages** (a power of 2, e.g. 4 KB).
- When a process runs, its pages are loaded into **any available frames**; a **page table** per process records which frame holds each page.

![Paging model of logical and physical memory](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736129/focus_fox/pyq_answers/operating_systems/52adbe5b-1.png)
*Paging model of logical and physical memory*

**Address translation:**
1. A CPU-generated logical address is split into **page number p** (high m − n bits) and **offset d** (low n bits), for logical space 2<sup>m</sup> and page size 2<sup>n</sup>.
2. p indexes the page table to obtain **frame number f**.
3. Physical address = **f × page size + d**.

![Paging hardware with TLB](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736131/focus_fox/pyq_answers/operating_systems/52adbe5b-2.png)
*Paging hardware with TLB*

**Hardware support:** the page table is in memory, pointed to by the **PTBR**; a **TLB** (associative cache) holds recent translations so that most references need only one memory access. EAT = h(t + m) + (1 − h)(t + 2m).

**Example:** page size 4 bytes, page 1 in frame 4. Logical address 5 = page 1, offset 1 → physical 4 × 4 + 1 = **17**.

**Advantages:** no external fragmentation; easy allocation (any free frame); supports sharing (shared code pages) and protection (valid–invalid and read/write bits per entry); basis for virtual memory.
**Disadvantages:** **internal fragmentation** in the last page (on average half a page per process); page-table memory overhead; extra memory access per reference (reduced by TLB).$a4eb061cf$, $aaf921a67$Include the logical-to-physical mapping diagram and the p/d split with a worked address; mention TLB, internal fragmentation and protection bits for full marks.$aaf921a67$, $af65c166f$[{"point": "Concept (pages, frames, page table)", "marks": 1}, {"point": "Diagram", "marks": 1}, {"point": "Address translation with example", "marks": 1.5}, {"point": "Hardware/TLB", "marks": 1}, {"point": "Advantages/disadvantages", "marks": 0.5}]$af65c166f$::jsonb, 5, $aeff40088$written$aeff40088$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1c85d638$209c1311-e6c5-4a68-aa16-3002d9c91f3a$a1c85d638$::uuid, $a565c7c87$**Given:** virtual space = 2<sup>32</sup> B, physical memory = 2<sup>18</sup> B, page size = 4096 = 2<sup>12</sup> B, virtual address = 11123456 (decimal).

```
Offset bits      = 12
Page-number bits = 32 - 12 = 20  (2^20 virtual pages)
Frames           = 2^18 / 2^12 = 2^6 = 64 frames (6-bit frame number)
Physical address = 18 bits

Page number = 11123456 div 4096 = 2715
Offset      = 11123456 mod 4096 = 2816
(check: 2715 x 4096 + 2816 = 11120640 + 2816 = 11123456)
In hex: 11123456 = 0xA9BB00 -> page 0xA9B (2715), offset 0xB00 (2816)
```

**How the system finds the physical location:**
1. The MMU splits the address into **page number 2715** and **offset 2816**.
2. It looks up page 2715 in the **TLB**; on a miss it reads entry 2715 of the process's **page table** (base address in the PTBR).
3. **If the valid bit is set**, the entry gives a frame number f (0–63). Physical address = **f × 4096 + 2816** (an 18-bit address: 6-bit frame + 12-bit offset). The TLB is updated.
4. **If the page is not in memory** (invalid bit), a **page fault** traps to the OS: it locates the page on disk, finds a free frame (or chooses a victim by page replacement, writing it back if dirty), reads the page in, updates the page table, and **restarts the instruction**; the translation then succeeds as in step 3.

> **Example:** if page 2715 is in frame 5, physical address = 5 × 4096 + 2816 = 23296.$a565c7c87$, $aec39b218$Compute page number and offset explicitly (2715, 2816), then describe TLB → page table → page fault handling; the frame number is unknown, so express the answer as f × 4096 + 2816.$aec39b218$, $a06f79d2a$[{"point": "Address split: page number and offset", "marks": 2}, {"point": "Translation via TLB/page table", "marks": 1.5}, {"point": "Page-fault handling if page absent", "marks": 1.5}]$a06f79d2a$::jsonb, 5, $a502b16fb$written$a502b16fb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5cdcbd34$55483e98-217b-4603-8dd5-d67fa37682b8$a5cdcbd34$::uuid, $a728bbb84$**Need = Max − Allocation:**

| Process | Allocation (A B C D) | Max (A B C D) | Need (A B C D) |
|---|---|---|---|
| P0 | 3 0 1 4 | 5 1 1 7 | 2 1 0 3 |
| P1 | 2 2 1 0 | 3 2 1 1 | 1 0 0 1 |
| P2 | 3 1 2 1 | 3 3 2 1 | 0 2 0 0 |
| P3 | 0 5 1 0 | 4 6 1 2 | 4 1 0 2 |
| P4 | 4 2 1 2 | 6 3 2 5 | 2 1 1 3 |

### (i) Available = (0, 3, 0, 1)
| Step | Process | Need ≤ Work? | Work after |
|---|---|---|---|
| — | — | — | (0,3,0,1) |
| 1 | P2 (0,2,0,0) | Yes | (3,4,2,2) |
| 2 | P1 (1,0,0,1) | Yes | (5,6,3,2) |
| 3 | P3 (4,1,0,2) | Yes | (5,11,4,2) |
| 4 | P0 (2,1,0,3) | **No** (D: 3 > 2) | — |
| 4 | P4 (2,1,1,3) | **No** (D: 3 > 2) | — |

P2, P1 and P3 can finish, but then Work = (5, 11, 4, 2) has only **2 units of D**, while P0 and P4 each still need **3**. Neither can finish, so the state is **UNSAFE**.

### (ii) Available = (1, 0, 0, 2)
| Step | Process | Need ≤ Work? | Work after |
|---|---|---|---|
| — | — | — | (1,0,0,2) |
| 1 | P1 (1,0,0,1) | Yes | (3,2,1,2) |
| 2 | P2 (0,2,0,0) | Yes | (6,3,3,3) |
| 3 | P3 (4,1,0,2) | Yes | (6,8,4,3) |
| 4 | P4 (2,1,1,3) | Yes | (10,10,5,5) |
| 5 | P0 (2,1,0,3) | Yes | (13,10,6,9) |

All processes finish, so the state is **SAFE**, with completion order **⟨P1, P2, P3, P4, P0⟩**.$a728bbb84$, $a2d1db327$Compute the Need matrix first; for an unsafe state, show exactly which resource (here D) blocks the remaining processes.$a2d1db327$, $a7b937f9a$[{"point": "Need matrix", "marks": 1}, {"point": "(i) trace and unsafe reason", "marks": 2}, {"point": "(ii) trace and safe sequence", "marks": 2}]$a7b937f9a$::jsonb, 5, $af57ceba9$written$af57ceba9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9887fbf0$934a514e-f6f7-4157-b6e2-09576a565230$a9887fbf0$::uuid, $ae9479fc2$### (i) Paged memory reference without TLB
The page table is in memory, so each reference needs **two memory accesses**: one to read the page-table entry and one to access the data.
```
Paged reference time = 200 ns + 200 ns = 400 ns
```

### (ii) With TLB (hit ratio 75%, TLB lookup time 0)
- **TLB hit (75%):** frame number from TLB, one memory access = 200 ns.
- **TLB miss (25%):** page table + data = 400 ns.
```
EMAT = 0.75 x 200 + 0.25 x 400
     = 150 + 100
     = 250 ns
```
**Effective memory reference time = 250 ns** (versus 400 ns without TLB: a 37.5% improvement).

General formula (TLB time t, memory time m, hit ratio h):

$$EMAT = h(t + m) + (1 - h)(t + 2m)$$$ae9479fc2$, $a2e497006$State that a TLB miss needs two memory accesses; include the TLB lookup time only if it is non-zero.$a2e497006$, $a99ade6f8$[{"point": "(i) 400 ns with reason", "marks": 2}, {"point": "(ii) EMAT formula and 250 ns", "marks": 3}]$a99ade6f8$::jsonb, 5, $a5c789e42$written$a5c789e42$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1a6ec3f6$37e41257-32f9-49f2-b2d8-2809ad476796$a1a6ec3f6$::uuid, $aa3e4ecb9$Reference string (20 references): 7, 2, 3, 1, 2, 5, 3, 4, 6, 7, 7, 1, 0, 5, 4, 6, 2, 3, 0, 1. Frames = 3.

### (i) LRU
| Ref | Frames after | Result |
|---|---|---|
| 7 | 7 | **Fault** |
| 2 | 7 2 | **Fault** |
| 3 | 7 2 3 | **Fault** |
| 1 | 1 2 3 | **Fault** |
| 2 | 1 2 3 | Hit |
| 5 | 1 2 5 | **Fault** |
| 3 | 3 2 5 | **Fault** |
| 4 | 3 4 5 | **Fault** |
| 6 | 3 4 6 | **Fault** |
| 7 | 7 4 6 | **Fault** |
| 7 | 7 4 6 | Hit |
| 1 | 7 1 6 | **Fault** |
| 0 | 7 1 0 | **Fault** |
| 5 | 5 1 0 | **Fault** |
| 4 | 5 4 0 | **Fault** |
| 6 | 5 4 6 | **Fault** |
| 2 | 2 4 6 | **Fault** |
| 3 | 2 3 6 | **Fault** |
| 0 | 2 3 0 | **Fault** |
| 1 | 1 3 0 | **Fault** |

**Page faults (LRU) = 18**

### (ii) FIFO
| Ref | Frames after | Result |
|---|---|---|
| 7 | 7 | **Fault** |
| 2 | 7 2 | **Fault** |
| 3 | 7 2 3 | **Fault** |
| 1 | 1 2 3 | **Fault** |
| 2 | 1 2 3 | Hit |
| 5 | 1 5 3 | **Fault** |
| 3 | 1 5 3 | Hit |
| 4 | 1 5 4 | **Fault** |
| 6 | 6 5 4 | **Fault** |
| 7 | 6 7 4 | **Fault** |
| 7 | 6 7 4 | Hit |
| 1 | 6 7 1 | **Fault** |
| 0 | 0 7 1 | **Fault** |
| 5 | 0 5 1 | **Fault** |
| 4 | 0 5 4 | **Fault** |
| 6 | 6 5 4 | **Fault** |
| 2 | 6 2 4 | **Fault** |
| 3 | 6 2 3 | **Fault** |
| 0 | 0 2 3 | **Fault** |
| 1 | 0 1 3 | **Fault** |

**Page faults (FIFO) = 17**

### (iii) Optimal
| Ref | Frames after | Result |
|---|---|---|
| 7 | 7 | **Fault** |
| 2 | 7 2 | **Fault** |
| 3 | 7 2 3 | **Fault** |
| 1 | 1 2 3 | **Fault** |
| 2 | 1 2 3 | Hit |
| 5 | 1 5 3 | **Fault** |
| 3 | 1 5 3 | Hit |
| 4 | 1 5 4 | **Fault** |
| 6 | 1 5 6 | **Fault** |
| 7 | 1 5 7 | **Fault** |
| 7 | 1 5 7 | Hit |
| 1 | 1 5 7 | Hit |
| 0 | 1 5 0 | **Fault** |
| 5 | 1 5 0 | Hit |
| 4 | 1 4 0 | **Fault** |
| 6 | 1 6 0 | **Fault** |
| 2 | 1 2 0 | **Fault** |
| 3 | 1 3 0 | **Fault** |
| 0 | 1 3 0 | Hit |
| 1 | 1 3 0 | Hit |

**Page faults (Optimal) = 13**

| Algorithm | LRU | FIFO | Optimal |
|---|---|---|---|
| Page faults | **18** | **17** | **13** |

Optimal gives the fewest faults, as it always must. LRU does slightly worse than FIFO for this particular string.$aa3e4ecb9$, $aa56f136a$Trace each algorithm reference by reference; Optimal is a lower bound, so if your Optimal count exceeds FIFO or LRU, recheck it.$aa56f136a$, $a43a9a944$[{"point": "LRU trace and count", "marks": 1.5}, {"point": "FIFO trace and count", "marks": 1.5}, {"point": "Optimal trace and count", "marks": 2}]$a43a9a944$::jsonb, 5, $a04dbb1cc$written$a04dbb1cc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aad809fdd$4e65b625-72e2-4046-99eb-e6907a530087$aad809fdd$::uuid, $a3d6455a6$**Given:** 32 pages × 1024 words per page, physical memory 16 frames (frame size = page size = 1024 words).

### (i) Logical address
```
Pages = 32   = 2^5  -> 5 bits page number
Words = 1024 = 2^10 -> 10 bits offset
Logical address = 5 + 10 = 15 bits
```

### (ii) Physical address
```
Frames = 16 = 2^4 -> 4 bits frame number
Offset          -> 10 bits
Physical address = 4 + 10 = 14 bits
```

### (iii) Mapping
The 15-bit logical address is split into **p (5 bits) | d (10 bits)**. p indexes the 32-entry page table, which gives a 4-bit frame number f; the physical address is **f (4 bits) | d (10 bits)**, i.e. f × 1024 + d. Since there are 32 pages but only 16 frames, **at most 16 pages can be in memory at once**; the other entries are marked invalid (demand paging).

![Example mapping of pages to frames](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736118/focus_fox/pyq_answers/operating_systems/4e65b625-1.png)
*Example mapping of pages to frames (pages 0–3 shown)*

> **Example:** if page 1 is in frame 7, logical address 1 × 1024 + 100 = 1124 maps to 7 × 1024 + 100 = **7268**.$a3d6455a6$, $aa873c1d2$Logical bits come from pages × page size; physical bits from frames × frame size. Show the p|d → f|d mapping with one worked address.$aa873c1d2$, $abd3018d9$[{"point": "(i) logical address bits", "marks": 1.5}, {"point": "(ii) physical address bits", "marks": 1.5}, {"point": "(iii) mapping explained with diagram/example", "marks": 2}]$abd3018d9$::jsonb, 5, $a4b4e87a5$written$a4b4e87a5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac992392f$02434fc9-2cde-4300-9ef2-144e63532908$ac992392f$::uuid, $a7b1e83d3$**Direction:** previous request 1805, current 2150, so the head is moving **towards higher cylinders**. Cylinders are taken as **0–4999** (5000 cylinders; "0 to 7999" in the paper is a misprint).

**SCAN:** serve requests upward, continue to the **last cylinder (4999)**, then reverse and serve the rest downward.

Order: 2150 → 2296 → 2800 → 3681 → 4965 → 4999 → 2069 → 1618 → 1523 → 1212 → 544 → 356

```
Upward:   4999 - 2150 = 2849
Downward: 4999 - 356  = 4643
Total     = 2849 + 4643 = 7492
```
**Total distance (SCAN) = 7492 cylinders.**

![SCAN head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736063/focus_fox/pyq_answers/operating_systems/02434fc9-1.png)
*SCAN head movement*

> **Note:** If the disk really ended at cylinder 7999, the arm would go up to 7999 and the total would be (7999 − 2150) + (7999 − 356) = **13492** cylinders.$a7b1e83d3$, $a9668b368$Find the direction from the previous request, and remember SCAN goes all the way to the last cylinder before reversing.$a9668b368$, null, 2.5, $a7a5bd5cf$written$a7a5bd5cf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a68cb4f35$7d00fe66-d299-4069-854d-6eca1dee52cb$a68cb4f35$::uuid, $afae21819$**Direction:** previous request 1805, current 2150, so the head is moving **upward** (towards higher cylinders).

**LOOK:** serve requests upward only as far as the **last request in that direction (4965)**, then reverse and serve the remaining requests downward, stopping at the lowest request (356).

Order: 2150 → 2296 → 2800 → 3681 → 4965 → 2069 → 1618 → 1523 → 1212 → 544 → 356

```
Upward:   4965 - 2150 = 2815
Downward: 4965 - 356  = 4609
Total     = 2815 + 4609 = 7424
```
**Total distance (LOOK) = 7424 cylinders.** (The disk size, 4999 or 7999, does not matter for LOOK.)

![LOOK head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736157/focus_fox/pyq_answers/operating_systems/7d00fe66-1.png)
*LOOK head movement*$afae21819$, $af54c2d3c$LOOK reverses at the last pending request, not at the disk end; get the initial direction from the previous request.$af54c2d3c$, null, 2.5, $a37a22958$written$a37a22958$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a70bf417e$c355ed02-37e1-42d0-8890-4d3a5802415f$a70bf417e$::uuid, $a96b8992c$**FCFS** serves the requests in the order they arrived, starting from cylinder 2150. (Direction and disk size do not matter for FCFS.)

Order: 2150 → 2069 → 1212 → 2296 → 2800 → 544 → 1618 → 356 → 1523 → 4965 → 3681

```
|2069-2150| + |1212-2069| + |2296-1212| + |2800-2296| + |544-2800|
+ |1618-544| + |356-1618| + |1523-356| + |4965-1523| + |3681-4965|
= 81 + 857 + 1084 + 504 + 2256 + 1074 + 1262 + 1167 + 3442 + 1284 = 13011
```
**Total distance (FCFS) = 13011 cylinders.**

![FCFS head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736227/focus_fox/pyq_answers/operating_systems/c355ed02-1.png)
*FCFS head movement*$a96b8992c$, $a77019229$List every seek distance in the sum so a single arithmetic slip does not cost all the marks.$a77019229$, null, 2.5, $a17bc3399$written$a17bc3399$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a505b8e5a$e83d8678-b7a7-42a6-9690-da79a27c88df$a505b8e5a$::uuid, $a38df8a3c$**SSTF** always moves to the pending request **closest** to the current head position.

| From | Nearest pending request | Distance |
|---|---|---|
| 2150 | 2069 | 81 |
| 2069 | 2296 (227) vs 1618 (451) | 227 |
| 2296 | 2800 | 504 |
| 2800 | 3681 (881) vs 1618 (1182) | 881 |
| 3681 | 4965 (1284) vs 1618 (2063) | 1284 |
| 4965 | 1618 | 3347 |
| 1618 | 1523 | 95 |
| 1523 | 1212 | 311 |
| 1212 | 544 | 668 |
| 544 | 356 | 188 |

Order: 2150 → 2069 → 2296 → 2800 → 3681 → 4965 → 1618 → 1523 → 1212 → 544 → 356

```
81 + 227 + 504 + 881 + 1284 + 3347 + 95 + 311 + 668 + 188 = 7586
```
**Total distance (SSTF) = 7586 cylinders.**

![SSTF head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736268/focus_fox/pyq_answers/operating_systems/e83d8678-1.png)
*SSTF head movement*$a38df8a3c$, $a9e5c01f3$Show the nearest-request comparison at each step, especially at 2069 and 3681 where two candidates are close.$a9e5c01f3$, null, 2.5, $a6c409c67$written$a6c409c67$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8280f73$cb71e66d-257b-44d3-b3c4-d05b64bfe6a4$ad8280f73$::uuid, $af5aca580$**Direction:** previous 1805 → current 2150, so the head moves **upward**.

**C-SCAN:** serve requests while moving up to the **last cylinder (4999)**, **return to cylinder 0**, and continue serving upward.

Order: 2150 → 2296 → 2800 → 3681 → 4965 → 4999 → 0 → 356 → 544 → 1212 → 1523 → 1618 → 2069

```
Up to end:   4999 - 2150 = 2849
Return:      4999 - 0    = 4999
0 to 2069:   2069 - 0    = 2069
Total        = 2849 + 4999 + 2069 = 9917
```
**Total distance (C-SCAN) = 9917 cylinders** (counting the return sweep 4999 → 0). If the return sweep is not counted (some texts treat it as a fast retrace), the distance is 2849 + 2069 = **4918**.

![C-SCAN head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736239/focus_fox/pyq_answers/operating_systems/cb71e66d-1.png)
*C-SCAN head movement*$af5aca580$, $a3eee4043$State clearly whether you count the return from 4999 to 0; most KIIT keys include it.$a3eee4043$, null, 2.5, $a7a4b02d8$written$a7a4b02d8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00a868e3$deb3050e-001c-4bc6-b6b8-562ccc043c39$a00a868e3$::uuid, $ae59343cc$**Direction:** previous 1805 → current 2150, so the head moves **upward**.

**C-LOOK:** serve requests moving up only as far as the **last request (4965)**, then **jump to the lowest pending request (356)** and continue upward.

Order: 2150 → 2296 → 2800 → 3681 → 4965 → 356 → 544 → 1212 → 1523 → 1618 → 2069

```
2150 -> 4965 : 4965 - 2150 = 2815
4965 -> 356  : 4965 - 356  = 4609  (return jump)
356  -> 2069 : 2069 - 356  = 1713
Total        = 2815 + 4609 + 1713 = 9137
```
**Total distance (C-LOOK) = 9137 cylinders** (including the return jump; without it, 4528).

![C-LOOK head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736263/focus_fox/pyq_answers/operating_systems/deb3050e-1.png)
*C-LOOK head movement*$ae59343cc$, $a133225db$C-LOOK reverses at the last request and jumps to the lowest request, not to cylinder 0.$a133225db$, null, 2.5, $a152625e7$written$a152625e7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afcddd7f1$25e06398-4cb7-4d7f-898b-1604b55a1830$afcddd7f1$::uuid, $adf221807$![Contiguous, linked and indexed allocation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736090/focus_fox/pyq_answers/operating_systems/25e06398-1.png)
*Contiguous, linked and indexed allocation*

### 1. Contiguous allocation
Each file occupies a set of **contiguous blocks** on the disk. The directory entry stores the **starting block** and the **length**.
- **Time:** excellent. Sequential access needs minimal head movement; **direct access** to block i is just start + i (one disk read).
- **Space:** poor. Suffers from **external fragmentation** (needs compaction), and the file size must be declared in advance, so space is often over-allocated (internal waste) or the file cannot grow.

### 2. Linked allocation
Each file is a **linked list of disk blocks** that may be anywhere on the disk. The directory stores pointers to the **first and last** blocks; each block holds a pointer to the next.
- **Time:** sequential access is fine, but **direct access is slow**: to reach block i, i blocks must be read. Blocks are scattered, so more seeks.
- **Space:** **no external fragmentation**; any free block can be used and files can grow freely. But each block loses some bytes to the **pointer** (e.g. 4 of 512 bytes = 0.78%); clustering reduces this.
- Reliability: one broken pointer loses the rest of the file. **FAT** keeps all links in a table at the start of the volume.

### Comparison (space and time)
| Aspect | Contiguous | Linked |
|---|---|---|
| Access time (sequential) | Fast, minimal seeks | Slower (scattered blocks) |
| Access time (direct/random) | O(1): start + i | O(i): follow i pointers |
| External fragmentation | Yes | No |
| Space overhead | None per block | Pointer in each block |
| File growth | Difficult | Easy |
| Size needed in advance | Yes | No |

> **Note:** **Indexed allocation** combines the advantages: direct access without external fragmentation, at the cost of an index block per file.$adf221807$, $aa250c4c2$Explain two methods with a diagram, then compare them explicitly on space (fragmentation, overhead) and time (sequential and direct access).$aa250c4c2$, $a04f77145$[{"point": "Method 1 explained", "marks": 1.5}, {"point": "Method 2 explained", "marks": 1.5}, {"point": "Space comparison", "marks": 1}, {"point": "Time comparison", "marks": 1}]$a04f77145$::jsonb, 5, $a36b2c5b6$written$a36b2c5b6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4305385e$d0caba24-818d-458e-8284-82a6c54684d5$a4305385e$::uuid, $a46fb38a6$**Free-space management** is how the file system keeps track of **free (unallocated) disk blocks**, so that it can allocate blocks to new or growing files and reclaim blocks of deleted files. The record is called the **free-space list**, though it need not be a list.

### 1. Bit vector (bitmap)
One bit per block: **1 = free, 0 = allocated** (or vice versa).
```
blocks 2,3,4,5,8,9 free -> 001111001100...
```
- **Pros:** simple; easy to find the first free block or **n consecutive free blocks** using bit operations.
- **Cons:** the bitmap must be in memory to be efficient; large for big disks (1 TB disk with 4 KB blocks needs 2<sup>28</sup> bits = 32 MB).

### 2. Linked list
All free blocks are linked together; a pointer to the **first free block** is kept in a special location (and cached in memory).
- **Pros:** no wasted space; only the head pointer is needed.
- **Cons:** traversing the list is slow (one disk read per block); hard to find contiguous blocks. (Usually only the first block is needed, so allocation is fast.)

### 3. Grouping
The first free block stores the addresses of **n free blocks**; the first n − 1 are actually free, and the last one contains the addresses of another n free blocks, and so on.
- **Pros:** addresses of many free blocks can be found quickly (one read gives n addresses).
- **Cons:** more complex to maintain.

### 4. Counting
Free blocks often occur in runs, so store **(address of first free block, count n of contiguous free blocks)** for each run.
- **Pros:** compact list when there are long runs; well suited to contiguous allocation and extents.
- **Cons:** not efficient if free space is highly fragmented (many runs of length 1).

### 5. Space maps (ZFS)
Divides space into metaslabs, each with a log of allocation/free activity, consolidated into an in-memory balanced tree.

| Method | Space overhead | Find free block | Find contiguous blocks |
|---|---|---|---|
| Bit vector | 1 bit/block | Fast (in memory) | Easy |
| Linked list | None | Fast (head) | Hard |
| Grouping | Small | Very fast (n at once) | Hard |
| Counting | Small if runs are long | Fast | Easy |$a46fb38a6$, $a1ef80e03$Cover at least bit vector, linked list, grouping and counting, each with a pro and a con; a bitmap example and size calculation impress examiners.$a1ef80e03$, $ae35eec42$[{"point": "Definition", "marks": 1}, {"point": "Bit vector with pros/cons", "marks": 1}, {"point": "Linked list with pros/cons", "marks": 1}, {"point": "Grouping and counting with pros/cons", "marks": 2}]$ae35eec42$::jsonb, 5, $afdd78ec1$written$afdd78ec1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a10a67aac$4b69cc00-2eff-4c95-916b-c00ede9945ee$a10a67aac$::uuid, $a5340bfc9$**Answer: (D) Independent of n.**

The number of CPUs limits how many processes can be in the **Running** state (at most n). The **Ready** state holds all processes that are waiting for a CPU, and there is no bound on it from the number of CPUs; it depends only on how many processes exist (memory, process-table size).$a5340bfc9$, $a373930c2$Contrast Running (at most n) with Ready (unbounded by n).$a373930c2$, null, 2, $a0280024c$written$a0280024c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0b2dc4dd$72de58b6-9186-4824-8caf-06b752442fe7$a0b2dc4dd$::uuid, $a15fa6d66$B = 2 initially. P1: `B = 1; B = 3 * B;` P2: `B = 3 + B;`

**If each statement is atomic**, P2's statement can run before, between, or after P1's two statements:
| Order | Values | Final B |
|---|---|---|
| P2, then P1 | B = 5, B = 1, B = 3 | **3** |
| P1 stmt 1, P2, P1 stmt 2 | B = 1, B = 4, B = 12 | **12** |
| P1, then P2 | B = 1, B = 3, B = 6 | **6** |

**At machine level** (each statement is load, compute, store, so they can interleave), two more values arise:
- P2 reads 2, P1 does B = 1 and reads 1, P2 stores 5, P1 stores 3: **3**; P1 reads 1, P2 reads 1, P1 stores 3, P2 stores 4: **4**.
- P2 reads 2, P1 completes (B = 3), P2 stores 5: **5**.
- P2 reads 2, P1 sets B = 1, P2 stores 5, P1 reads 5 and stores 15: **15**.

**Possible values: 3, 6, 12** (statement-level), and **3, 4, 5, 6, 12, 15** when load/store interleaving is considered (this is a race condition).$a15fa6d66$, $acf96baa6$Enumerate interleavings systematically and say what granularity you assume; the race-condition values (4, 5, 15) show deeper understanding.$acf96baa6$, null, 2, $a525bfcfb$written$a525bfcfb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3bc96fe8$e4c87130-220a-47a0-b209-2e09b4a6d9a1$a3bc96fe8$::uuid, $a2ce1a829$A **system call** is the **programming interface to the services provided by the operating system**. It is a request from a user program to the kernel to perform a privileged operation on its behalf; executing it causes a **trap** to kernel mode, the OS performs the service, and control returns to the program.

**Uses:** to access hardware and OS services that user programs cannot use directly in user mode, e.g.
- process control: `fork()`, `exec()`, `exit()`, `wait()`;
- file management: `open()`, `read()`, `write()`, `close()`;
- device management, information maintenance (`getpid()`, `time()`), communication (`pipe()`, `send()`), protection (`chmod()`).$a2ce1a829$, $aa0316bbd$Define it as the interface between a process and the OS, mention the switch to kernel mode, and give example calls by category.$aa0316bbd$, null, 2, $a79a2d0b9$written$a79a2d0b9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a16ffb9bc$bec13b2d-feb6-4281-8ed7-5a7919758ba8$a16ffb9bc$::uuid, $a6504c782$In Round Robin, a newly ready process may have to wait for **every other process** in the queue to use one full quantum before it gets the CPU.

```
Maximum response time = (n - 1) x q = (6 - 1) x 5 = 25 units
```
**Maximum response time = 25 time units** (ignoring context-switch overhead; with a switch time s, it is 5 × (5 + s)).$a6504c782$, $a3f4be4c9$Use (n − 1) × q; the process itself is not counted because response time ends when it first gets the CPU.$a3f4be4c9$, null, 2, $a44a63d6f$written$a44a63d6f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a688f85ed$76befe4e-5431-4603-96f2-6b5e8ea3c15f$a688f85ed$::uuid, $a447a0007$A **batch operating system** collects jobs with **similar requirements into batches** and runs them one after another **without user interaction**. Users prepare jobs (program, data, control cards) offline and submit them to an operator; the OS (resident monitor) automatically loads and runs each job in sequence, and output is returned later.

- **Advantages:** reduced set-up time, efficient for large repetitive jobs (payroll, billing).
- **Disadvantages:** no interaction, long turnaround time, CPU often idle during I/O (improved by spooling and multiprogramming).$a447a0007$, $a1d74af31$Key words: jobs grouped in batches, no user interaction, resident monitor.$a1d74af31$, null, 2, $ada4b645a$written$ada4b645a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab8d9c164$9ad953db-aab5-4aff-8f96-61b334bb4caa$ab8d9c164$::uuid, $a9ecdb509$The **Process Control Block (PCB)** is the kernel data structure that represents a process; it is the **repository of all information that varies from process to process**.

![Process control block](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736182/focus_fox/pyq_answers/operating_systems/9ad953db-1.png)
*Process control block*

**Contents:** process state, PID, program counter, CPU registers, CPU-scheduling information (priority, queue pointers), memory-management information (base/limit, page tables), accounting information and I/O status (open files, devices).

### Working procedure
1. **Creation:** when a process is created (`fork()`), the OS allocates a PCB, assigns a PID, fills in initial values (state = new) and links it into the job/ready queue.
2. **Scheduling:** PCBs of ready processes are kept in the **ready queue** (linked through the pointer field). The scheduler examines scheduling information in the PCBs to pick the next process.
3. **Context switch:** when an interrupt or system call occurs, the OS **saves the state** (PC, registers) of the running process **into its PCB**, then **reloads** the state of the next process **from its PCB**:
```
P0 running -> interrupt -> save state into PCB0 -> reload state from PCB1 -> P1 running
P1 running -> interrupt -> save state into PCB1 -> reload state from PCB0 -> P0 running
```
4. **Waiting for I/O:** the PCB moves to the device queue; state = waiting. On completion it returns to the ready queue.
5. **Accounting and protection:** CPU time and limits are updated in the PCB; memory info ensures the process can access only its own memory.
6. **Termination:** the OS releases resources listed in the PCB, passes the exit status to the parent, and finally deletes the PCB.

Thus the PCB lets a process be **stopped and resumed later exactly where it left off**.$a9ecdb509$, $a1a7f246f$Show the PCB fields and, above all, the save/reload sequence during a context switch; that is the "working" the examiner wants.$a1a7f246f$, $adbd431bb$[{"point": "PCB definition and fields", "marks": 1.5}, {"point": "Creation and queueing", "marks": 1}, {"point": "Context-switch save/restore", "marks": 2}, {"point": "Termination", "marks": 0.5}]$adbd431bb$::jsonb, 5, $ae1960867$written$ae1960867$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00d20360$610ce3b3-5a19-4889-9c34-34e5728bcd0b$a00d20360$::uuid, $a3f33aefb$**User-level threads (ULT)** are managed entirely by a **thread library in user space** (e.g. POSIX Pthreads as a library, early Java green threads); the kernel is not aware of them and sees only the process.

**Kernel-level threads (KLT)** are supported and managed **directly by the OS kernel** (e.g. Windows, Linux, Solaris threads); the kernel keeps a thread control block for each thread and schedules threads.

| Point | User-level threads | Kernel-level threads |
|---|---|---|
| Managed by | Thread library (user space) | OS kernel |
| Kernel awareness | Kernel sees only the process | Kernel knows each thread |
| Creation/switching | Very fast, no mode switch / system call | Slower: needs system calls and kernel mode |
| Blocking system call | **Blocks the whole process** (all threads) | Only the calling thread blocks; others run |
| Multiprocessor | Cannot run threads of one process on different CPUs | Threads can run **in parallel** on multiple CPUs |
| Scheduling | Application-specific scheduling possible | Kernel's scheduling policy |
| Portability | Runs on any OS | OS-specific |
| Model | Many-to-one | One-to-one (or many-to-many) |

**Mapping models:** many-to-one (many ULTs → one KLT), one-to-one (each ULT → one KLT, e.g. Linux, Windows), many-to-many (many ULTs multiplexed onto a smaller or equal number of KLTs). A **hybrid** (two-level) model combines the speed of ULTs with the parallelism of KLTs.$a3f33aefb$, $aafdf612a$Compare on management, speed, effect of a blocking call and multiprocessor parallelism; the blocking-call point is the one most often asked.$aafdf612a$, $aaec6d2dd$[{"point": "Definitions", "marks": 1.5}, {"point": "Comparison table", "marks": 2.5}, {"point": "Thread models", "marks": 1}]$aaec6d2dd$::jsonb, 5, $a2f526f08$written$a2f526f08$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abfe919ea$d502aa1c-c9d7-4ad4-a375-8bb1116179d3$abfe919ea$::uuid, $a1dc8b045$### States of a process
- **New:** the process is being created.
- **Ready:** waiting to be assigned to a CPU.
- **Running:** instructions are being executed.
- **Waiting (blocked):** waiting for some event (I/O completion, signal).
- **Terminated:** finished execution.

![Process state transition diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736258/focus_fox/pyq_answers/operating_systems/d502aa1c-1.png)
*Process state transition diagram*

**Transitions:** New → Ready (admitted); Ready → Running (scheduler dispatch); Running → Ready (interrupt / time slice over / preemption); Running → Waiting (I/O or event wait); Waiting → Ready (I/O or event completion); Running → Terminated (exit).

### Types of schedulers
| Scheduler | Role | Transition it controls | Frequency |
|---|---|---|---|
| **Long-term (job) scheduler** | Selects processes from the job pool on disk and loads them into memory; controls the **degree of multiprogramming** and the mix of I/O-bound and CPU-bound jobs. | New → Ready | Infrequent (seconds/minutes) |
| **Short-term (CPU) scheduler** | Selects one ready process and allocates the CPU (via the dispatcher). | Ready → Running | Very frequent (milliseconds), must be fast |
| **Medium-term scheduler** | **Swaps out** a process from memory (suspend) to reduce load and later **swaps it back in**. | Ready/Waiting ↔ Suspended | Occasional |

With swapping, two more states exist: **ready-suspended** and **blocked-suspended**.$a1dc8b045$, $ae26489ae$Label every arrow of the state diagram and say which scheduler drives which transition.$ae26489ae$, $aa551b9f7$[{"point": "States listed", "marks": 1}, {"point": "State diagram with transitions", "marks": 2}, {"point": "Three schedulers explained", "marks": 2}]$aa551b9f7$::jsonb, 5, $a3a98ffc1$written$a3a98ffc1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7522ae2$debfc070-43ac-43b7-a39c-a63623cbdeca$ad7522ae2$::uuid, $a387f4b75$### Producer–consumer (bounded-buffer) problem
A **producer** process generates items and puts them into a shared **buffer of fixed size**; a **consumer** removes and uses them. Requirements:
1. The producer must **wait if the buffer is full**.
2. The consumer must **wait if the buffer is empty**.
3. Buffer updates must be **mutually exclusive** (no race on the buffer index).

### Solution for a 50-element buffer, consuming the most recently produced item
"Most recently produced first" means the buffer works as a **stack (LIFO)** with a single index `top`.
```
#define N 50
item buffer[N];
int top = 0;                 // number of items; next free slot

semaphore mutex = 1;         // mutual exclusion on buffer/top
semaphore empty = N;         // free slots (50)
semaphore full  = 0;         // filled slots

Producer() {
    while (true) {
        item x = produce_item();
        wait(empty);             // wait for a free slot
        wait(mutex);
        buffer[top] = x;         // push
        top++;
        signal(mutex);
        signal(full);            // one more item
    }
}

Consumer() {
    while (true) {
        wait(full);              // wait for an item
        wait(mutex);
        top--;
        item x = buffer[top];    // pop: most recently produced item
        signal(mutex);
        signal(empty);           // one more free slot
        consume_item(x);
    }
}
```
**How the requirements are met:**
- (I) `empty` starts at **50**, so at most 50 items can be in the buffer; the 51st `wait(empty)` blocks the producer.
- (II) Both processes use the same index `top`: the consumer pops `buffer[top-1]`, the item pushed **last** (LIFO).
- `mutex` protects `top` and the buffer; `full` blocks the consumer on an empty buffer.

> **Common mistake:** calling `wait(mutex)` before `wait(empty)`/`wait(full)` can deadlock (a producer holding mutex sleeps on a full buffer while the consumer cannot enter).$a387f4b75$, $af9d87bd5$Use three semaphores (mutex, empty = 50, full = 0) and a stack index for LIFO; mention the wait-order deadlock pitfall.$af9d87bd5$, $a1846400e$[{"point": "Problem statement", "marks": 1}, {"point": "Semaphore initialisation (50 buffer)", "marks": 1}, {"point": "Producer code", "marks": 1}, {"point": "Consumer code with LIFO", "marks": 1.5}, {"point": "Explanation", "marks": 0.5}]$a1846400e$::jsonb, 5, $a38d14425$written$a38d14425$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab74da243$89c83567-609c-4384-a391-bf3fb0a3cc90$ab74da243$::uuid, $aa3d63be0$**Initial:** S0 = 1, S1 = 2. P1 needs **two** units of S0 to print '0' and then gives one unit to S1. P2 needs **one** unit of S1 to print '1' and then gives **two** units to S0.

### Two consecutive '1's? **Yes.**
S1 starts at **2**, so P2 can pass wait(S1) twice before P1 prints anything.

### Two consecutive '0's? **Yes.**
After P2 has run twice it has added 4 units to S0 (S0 = 1 + 4 = 5), enough for P1 to complete two iterations back to back.

| Step | Action | S0 | S1 | Output |
|---|---|---|---|---|
| 0 | start | 1 | 2 | |
| 1 | P2: wait(S1), print 1, signal(S0) twice | 3 | 1 | 1 |
| 2 | P2: wait(S1), print 1, signal(S0) twice | 5 | 0 | 1 1 |
| 3 | P1: wait(S0) twice, print 0, signal(S1) | 3 | 1 | 1 1 0 |
| 4 | P1: wait(S0) twice, print 0, signal(S1) | 1 | 2 | 1 1 0 0 |

Steps 1–2 give **"11"** and steps 3–4 give **"00"**, so both are possible.

> **Note:** If P1 grabs S0's single initial unit and then blocks, P2's two signals only allow one '0' per '1'; but other interleavings (as above) allow consecutive 0s. The total number of '0's can never exceed half the total S0 units supplied.$aa3d63be0$, $ada3e2f05$Answer each question with a concrete interleaving and a semaphore-value trace; a yes/no without a trace gets little credit.$ada3e2f05$, $a180388d9$[{"point": "Analysis of semaphore usage", "marks": 1}, {"point": "Consecutive 1s with trace", "marks": 2}, {"point": "Consecutive 0s with trace", "marks": 2}]$a180388d9$::jsonb, 5, $a9c7e662d$written$a9c7e662d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ec43f8a$0b13f470-81a4-4e8a-8f88-cebba5659154$a6ec43f8a$::uuid, $a55935460$### Role of an operating system
An OS is a program that acts as an **intermediary between the user and the computer hardware**.
- **Resource manager / allocator:** manages CPU, memory, storage and I/O devices and allocates them fairly and efficiently among programs and users.
- **Control program:** controls execution of user programs to prevent errors and improper use.
- **Extended machine / convenience:** hides hardware details and gives a simple interface (system calls, GUI/CLI).
- Provides services: process, memory, file, I/O management, protection and security.

### Types of OS and where they suit
| Type | Idea | Suitable scenario |
|---|---|---|
| **Batch OS** | Similar jobs grouped and run without interaction | Payroll, bank statements, large non-interactive jobs |
| **Multiprogramming OS** | Several jobs in memory; CPU switches when one waits for I/O | Maximising CPU utilisation in servers |
| **Time-sharing (multitasking) OS** | CPU time sliced among many interactive users | Interactive multi-user systems (UNIX terminals) |
| **Multiprocessor (parallel) OS** | Multiple CPUs share memory and bus | High-performance servers, scientific computing |
| **Distributed OS** | Independent networked computers appear as one system | Resource sharing across sites, cloud/cluster computing |
| **Network OS** | Machines share files/printers over a network but users know about remote machines | Office LANs, file servers |
| **Real-time OS** | Results must be produced within strict deadlines (hard/soft) | Air-bag control, robotics, medical devices, multimedia |
| **Embedded / mobile OS** | Small footprint, power-aware | Phones (Android, iOS), appliances, IoT |

> **Example:** an ATM network uses a distributed system; a pacemaker uses a hard real-time OS; a university server uses time sharing.$a55935460$, $a1acf454f$Give both views of the OS role (resource manager and extended machine), then match each OS type to a scenario in a table.$a1acf454f$, $a7c365b35$[{"point": "Role of OS", "marks": 2}, {"point": "Types of OS with suitable scenarios", "marks": 3}]$a7c365b35$::jsonb, 5, $a5c17634f$written$a5c17634f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a05451245$a0e9db34-b2a2-49f2-968c-e2eb0cfc2b9d$a05451245$::uuid, $a9fee80e5$### Multilevel feedback queue (MLFQ) algorithm
The ready queue is divided into several queues with **different priorities**, each with its own scheduling algorithm, and processes **move between queues** depending on their CPU behaviour.

![Multilevel feedback queue](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736185/focus_fox/pyq_answers/operating_systems/a0e9db34-1.png)
*Multilevel feedback queue*

1. A new process enters the **highest-priority queue** Q0 (RR, quantum 8).
2. If it does not finish its burst within the quantum, it is **demoted** to Q1 (RR, quantum 16), and then to Q2 (FCFS).
3. A lower queue runs only when all higher queues are empty; a new arrival in a higher queue **preempts** a lower-queue process.
4. **Aging:** a process that waits too long in a low queue is **promoted**.

Parameters: number of queues, algorithm for each queue, promotion rule, demotion rule, entry queue.

### How MLFQ provides the functionality of other algorithms
- **SJF:** short jobs (short CPU bursts) finish within the small quantum of the top queue and leave quickly, while long jobs sink to lower queues. So short jobs are served first **without knowing burst lengths in advance**, approximating SJF/SRTF.
- **Priority scheduling:** the queues themselves are priority levels; higher queues always run before lower ones, and aging adjusts priorities dynamically (avoiding the starvation problem of plain priority scheduling).
- **Round Robin:** within each of the upper queues, processes are scheduled **RR with a time quantum**, giving fair time sharing and good response time for interactive processes.
- **FCFS:** the lowest queue is FCFS for long CPU-bound jobs.

So MLFQ is the most general CPU-scheduling algorithm: it can be configured to behave like any of these.$a9fee80e5$, $af13f4e90$Explain demotion and aging, then map MLFQ features to SJF (short jobs finish early), priority (queue levels) and RR (quantum in each queue).$af13f4e90$, $a6abe9e86$[{"point": "MLFQ working with diagram", "marks": 2}, {"point": "SJF behaviour", "marks": 1}, {"point": "Priority behaviour", "marks": 1}, {"point": "RR behaviour", "marks": 1}]$a6abe9e86$::jsonb, 5, $aa69541b9$written$aa69541b9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad245f9a9$f5468c28-5678-4232-b201-256679237214$ad245f9a9$::uuid, $a3cbed58a$**Assumption (RR):** a process arriving at the end of a time slice joins the queue before the preempted process.

### (a) Round Robin, time slice = 2
Queue: t=2 [P2, P1] · t=8 [P1, P3] · t=10 [P3, P4, P5, P1] · ...

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736279/focus_fox/pyq_answers/operating_systems/f5468c28-1.png)
*RR Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 9 | 25 | 25 | 16 | 0 |
| P2 | 2 | 4 | 8 | 6 | 2 | 0 |
| P3 | 8 | 8 | 32 | 24 | 16 | 2 |
| P4 | 9 | 5 | 28 | 19 | 14 | 3 |
| P5 | 10 | 7 | 33 | 23 | 16 | 4 |

**Waiting times:** P1 = 16, P2 = 2, P3 = 16, P4 = 14, P5 = 16; average = 64/5 = **12.8**
**Sequence of completion:** P2 (8) → P1 (25) → P4 (28) → P3 (32) → P5 (33)

### (b) SRTF
- t = 2: P2 (4) preempts P1 (remaining 7); P2 runs 2–6.
- t = 6: P1 (7) resumes; at 8, 9, 10 the arrivals P3 (8), P4 (5), P5 (7) all have more remaining time than P1 (5, 4, 3), so P1 finishes at 13.
- Then P4 (5) 13–18, P5 (7) 18–25, P3 (8) 25–33.

![SRTF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736280/focus_fox/pyq_answers/operating_systems/f5468c28-2.png)
*SRTF Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 9 | 13 | 13 | 4 | 0 |
| P2 | 2 | 4 | 6 | 4 | 0 | 0 |
| P3 | 8 | 8 | 33 | 25 | 17 | 17 |
| P4 | 9 | 5 | 18 | 9 | 4 | 4 |
| P5 | 10 | 7 | 25 | 15 | 8 | 8 |

**Waiting times:** P1 = 4, P2 = 0, P3 = 17, P4 = 4, P5 = 8; average = 33/5 = **6.6**
**Sequence of completion:** P2 (6) → P1 (13) → P4 (18) → P5 (25) → P3 (33)$a3cbed58a$, $a73531fbb$Give per-process waiting times and the completion order for both algorithms, because the question asks for both explicitly.$a73531fbb$, $ad4a7fc8c$[{"point": "RR Gantt chart", "marks": 1.5}, {"point": "RR waiting times and order", "marks": 1}, {"point": "SRTF Gantt chart", "marks": 1.5}, {"point": "SRTF waiting times and order", "marks": 1}]$ad4a7fc8c$::jsonb, 5, $a51dceb62$written$a51dceb62$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af6ef404e$a5963052-5d90-4018-891e-2531c59998bd$af6ef404e$::uuid, $a04baabc4$A **distributed operating system** manages a collection of **independent computers** (each with its own CPU, memory and clock) connected by a **network**, and makes them appear to users as a **single coherent system**. Processes communicate by **message passing**, and users access remote files, printers and processors transparently.

**Advantages:** resource sharing, computation speed-up (load sharing), reliability (one site failing does not stop the system) and communication. Examples: Amoeba, cluster/cloud systems.$a04baabc4$, $a5ca8e039$Include "independent computers, own memory, network, single-system image" in your definition.$a5ca8e039$, null, 2, $a3dfbad5b$written$a3dfbad5b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a60908c4f$19cae1a6-5495-4589-a89e-8bd8c1e605cc$a60908c4f$::uuid, $a3b1d4c96$**SRTN (preemptive SJF):** at every arrival, run the process with the shortest remaining time (ties go to the process already running / earlier arrival).

- 0–1: idle (A arrives at 1).
- t = 1: A (3) starts.
- t = 2: B arrives (2); A has 2 left, a tie, so A continues.
- t = 3: C arrives (1); A has 1 left, a tie, so A continues and finishes at 4.
- t = 4: C (1), D (1), B (2) are ready; C (earlier arrival) runs 4–5, then D 5–6, then B 6–8.

![SRTN Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736072/focus_fox/pyq_answers/operating_systems/19cae1a6-1.png)
*SRTN Gantt chart*

```
D: arrival 4, start 5, completion 6, burst 1
Waiting time of D = (6 - 4) - 1 = 1 second
```
**Waiting time of D = 1 s.**$a3b1d4c96$, $a3c1bc50d$State your tie-breaking rule; with ties broken by arrival order, D waits only for C.$a3c1bc50d$, null, 2, $a81630ae1$written$a81630ae1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a174125b3$872270ff-adf4-4a56-b3f5-a80fbf4bc9a3$a174125b3$::uuid, $a5cbe550e$**Test-and-set (fetch-and-set)** atomically returns the old value of a memory word and sets it to true:
```
boolean test_and_set(boolean *target) {
    boolean rv = *target;
    *target = true;
    return rv;            // executed atomically by hardware
}
```
**Mutual exclusion using it** (shared `boolean lock = false;`):
```
do {
    while (test_and_set(&lock))
        ;                 // spin while lock was already true
    /* critical section */
    lock = false;
    /* remainder section */
} while (true);
```
The first process to call it gets `false` (and sets lock to true), so it enters; all others get `true` and spin until the lock is released. Because the instruction is **atomic**, two processes can never both see `false`.$a5cbe550e$, $ae855e661$Write the function with its atomicity note and the entry/exit code; mention that it does not guarantee bounded waiting by itself.$ae855e661$, null, 2, $ae1f26b68$written$ae1f26b68$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a877739ef$cf58f193-b8f3-4eee-9593-81e3352bd65a$a877739ef$::uuid, $aee8760bb$A running process is **preempted** (moved Running → Ready) when the OS takes the CPU away before the process finishes or blocks. Reasons:
1. Its **time quantum expires** (timer interrupt) in Round Robin / time-sharing.
2. A **higher-priority process arrives** or becomes ready (preemptive priority).
3. A process with a **shorter remaining time** arrives (SRTF).
4. An **interrupt** (e.g. I/O completion) makes the OS reschedule and choose another process.
5. The OS needs to **swap out** the process (medium-term scheduling) due to memory pressure.$aee8760bb$, $a4111b437$Timer expiry and higher-priority arrival are the two key reasons; list them first.$a4111b437$, null, 2, $ac0461978$written$ac0461978$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a75c7521c$bf168251-4515-4521-9db1-4afd5ec4ac3d$a75c7521c$::uuid, $a9f8f82dc$In paging, memory is allocated in whole pages, so internal fragmentation occurs only in the **last page** of a process. The process size is essentially random with respect to page boundaries, so the amount of data in the last page is **uniformly distributed between 1 byte and P bytes** (P = page size). The unused space in that page therefore ranges from about **0 to P − 1** bytes, with an **average of about P/2**.

> **Example:** page size 4 KB, process 10 KB: 3 pages are allocated, and the last page holds 2 KB, so 2 KB (= P/2) is wasted. Over many processes the average waste per process is P/2.

This is why smaller pages reduce internal fragmentation (but increase page-table size).$a9f8f82dc$, $a13c3fbcf$Argue that only the last page is partly empty and that its fill level is uniformly distributed, giving an expected waste of P/2.$a13c3fbcf$, null, 2, $a99cd30de$written$a99cd30de$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a93c1e76f$b9df48ef-33d3-48d8-95d5-7b8efbed5e3b$a93c1e76f$::uuid, $ae91e3c8a$**Optimal:** replace the page whose next use is farthest away. Frames = 3. Reference string: 1, 2, 3, 4, 1, 2, 3, 5, 1, 2, 3.

| Ref | 1 | 2 | 3 | 4 | 1 | 2 | 3 | 5 | 1 | 2 | 3 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 3 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F2 |  |  | 3 | 4 | 4 | 4 | 3 | 5 | 5 | 5 | 5 |
| F/H | **F** | **F** | **F** | **F** | H | H | **F** | **F** | H | H | **F** |

- At 4: next uses are 1 (5th), 2 (6th), 3 (7th), so replace 3.
- At 3 (7th ref): next uses are 1 (9th), 2 (10th), 4 (never), so replace 4.
- At 5: next uses 1 (9th), 2 (10th), 3 (11th), so replace 3.
- At 3 (11th ref): 1, 2, 5 have no future use, so replace any (here 1).

**Number of page faults = 7.**$ae91e3c8a$, $a6d373e68$Justify each replacement with the next-use positions; Optimal ties among never-used pages can be broken arbitrarily.$a6d373e68$, null, 2, $aedc1787c$written$aedc1787c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac84880f1$e1c2c2d7-1842-41d8-b6f4-0f6f937de608$ac84880f1$::uuid, $a8e824a46$**Increasing order of running time: First fit < Best fit = Worst fit** (first fit is fastest).

- **First fit** stops searching as soon as it finds the first hole that is large enough.
- **Best fit** and **worst fit** must search the **entire list of holes** (unless the list is kept sorted by size) to find the smallest or the largest adequate hole, so they take about the same, longer time.

(If a strict ordering is required: first fit < best fit ≤ worst fit, all three being O(n) in the worst case.)$a8e824a46$, $a315b6a72$Explain why first fit is fastest (early termination) and why the other two need a full scan.$a315b6a72$, null, 2, $a45595314$written$a45595314$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a770cb032$cae17ced-eccd-4ee0-862d-25d04a0a0b11$a770cb032$::uuid, $a593908ac$Two preemptive CPU-scheduling algorithms:
1. **Round Robin (RR):** the running process is preempted when its **time quantum expires**.
2. **Shortest Remaining Time First (SRTF / preemptive SJF):** the running process is preempted when a process with a **shorter remaining burst** arrives.

(Preemptive priority scheduling is another example: a newly arrived higher-priority process preempts the running one.)$a593908ac$, $a08855f03$Name the algorithm and state the event that causes preemption in each.$a08855f03$, null, 2, $a550e6b8a$written$a550e6b8a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a34b26e05$b385e26e-fa87-44eb-b799-8435da9cde5a$a34b26e05$::uuid, $a20d357ea$**Answer: (C) Scheduler process.**

A device (I/O completion interrupt), the timer (timer interrupt at the end of a time slice) and a power failure (non-maskable interrupt) are all **hardware interrupt sources**. The scheduler is a **kernel routine that runs after an interrupt or system call** has already stopped the running process; it does not itself interrupt a running process.$a20d357ea$, $a922690c8$Separate interrupt sources (hardware) from the scheduler, which only runs after an interrupt.$a922690c8$, null, 2, $a5f1bd91f$written$a5f1bd91f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaea5a4c7$51cdf356-2178-4489-aca0-51594f737596$aaea5a4c7$::uuid, $abc8a260a$The scheduler starts at time 0, so the CPU is **idle from 0 to 1**. Response time = first time on CPU − arrival; waiting time = turnaround − burst.

### (i) Round Robin, time slice = 4
- t = 1: A runs 1–5 (B and C arrive at 2 and 3 and join the queue).
- t = 5: queue [B, C, A]; B runs 5–8 and finishes (burst 3).
- t = 8: C runs 8–12 and finishes.
- t = 12: only A is left; it runs 12–20.

**Order of execution:** A → B → C → A (A completes last).

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736123/focus_fox/pyq_answers/operating_systems/51cdf356-1.png)
*RR Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| A | 1 | 12 | 20 | 19 | 7 | 0 |
| B | 2 | 3 | 8 | 6 | 3 | 3 |
| C | 3 | 4 | 12 | 9 | 5 | 5 |

Average response time = 8/3 = **2.67**, average waiting time = 15/3 = **5**.

### (ii) SJF (non-preemptive)
At t = 1 only A has arrived, so A runs to completion (1–13). Then B (3) is shorter than C (4): B 13–16, C 16–20.

**Order of execution:** A → B → C

![SJF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736124/focus_fox/pyq_answers/operating_systems/51cdf356-2.png)
*SJF Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| A | 1 | 12 | 13 | 12 | 0 | 0 |
| B | 2 | 3 | 16 | 14 | 11 | 11 |
| C | 3 | 4 | 20 | 17 | 13 | 13 |

Average response time = average waiting time = 24/3 = **8** (in non-preemptive scheduling the response time equals the waiting time).

> **Note:** RR gives better response and waiting times here because non-preemptive SJF is forced to start the long job A, which arrived alone.$abc8a260a$, $a7d6e9d56$Show the idle slot 0–1 and give response and waiting times per process for both algorithms; RT and WT coincide only for non-preemptive scheduling.$a7d6e9d56$, $ae5cb78ef$[{"point": "RR order and Gantt chart", "marks": 1.5}, {"point": "RR response and waiting times", "marks": 1}, {"point": "SJF order and Gantt chart", "marks": 1.5}, {"point": "SJF response and waiting times", "marks": 1}]$ae5cb78ef$::jsonb, 5, $a89858829$written$a89858829$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9d346e55$95da0486-bef0-4f30-81ab-ebcd4a2d4ae6$a9d346e55$::uuid, $a3615e800$**Scheduling queues** are lists (usually linked lists of PCBs) in which the OS keeps processes according to their state:
- **Job queue:** all processes in the system.
- **Ready queue:** processes in main memory that are ready and waiting for the CPU.
- **Device (I/O) queues:** processes waiting for a particular I/O device; one queue per device.

![Queueing diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736179/focus_fox/pyq_answers/operating_systems/95da0486-1.png)
*Queueing diagram*

### How the OS updates the queues with state transitions
| Transition | Queue update by the OS |
|---|---|
| New → Ready (admitted) | PCB created and **appended to the ready queue**. |
| Ready → Running (dispatch) | Scheduler **removes the PCB from the ready queue** and loads its context. |
| Running → Waiting (I/O request / wait event) | PCB **put into the device queue** (or the semaphore/event queue). |
| Waiting → Ready (I/O completes) | Interrupt handler **moves the PCB from the device queue to the ready queue**. |
| Running → Ready (time slice over, preemption) | Context saved; PCB **re-inserted into the ready queue** (tail for RR, by priority for priority scheduling). |
| Running → Terminated (exit) | PCB **removed from all queues**, resources released, PCB deleted after the parent collects the status. |
| fork() | Child's PCB is added to the ready queue; the parent may wait in a queue for the child. |

Each time a PCB moves, its **state field** is updated as well. The **long-term scheduler** controls entry into the ready queue, the **short-term scheduler** selects from it, and the **medium-term scheduler** can move processes out to a swapped (suspended) queue and back.$a3615e800$, $a96e5beaa$Pair each state transition with the exact queue operation (insert/remove/move PCB) and draw the queueing diagram.$a96e5beaa$, $aa04d2edb$[{"point": "Definition of queues", "marks": 1.5}, {"point": "Queueing diagram", "marks": 1}, {"point": "Queue updates per transition", "marks": 2.5}]$aa04d2edb$::jsonb, 5, $a4390a3ba$written$a4390a3ba$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a117fe26f$4b0ae202-3724-48e4-8612-692d955b2685$a117fe26f$::uuid, $ab49beeef$**No.** The construct satisfies **mutual exclusion** but **not progress** (it can deadlock), so it is not a valid solution.

### Mutual exclusion: satisfied
P1 enters only when `p2_flag == false`, and P2 only when `p1_flag == false`. Each sets its own flag **before** testing the other's. If both were in the critical section, each must have seen the other's flag false after setting its own true, which is impossible: whichever set its flag second would see the first one's flag already true. So at most one process is inside.

### Progress: violated (deadlock)
| Step | Action | p1_flag | p2_flag |
|---|---|---|---|
| 1 | P1: `p1_flag = true` | true | false |
| 2 | P2: `p2_flag = true` | true | true |
| 3 | P1: `while (p2_flag == true);` spins | true | true |
| 4 | P2: `while (p1_flag == true);` spins | true | true |

Both loop **forever**; neither enters the critical section although it is free. The decision of who enters is postponed indefinitely, so **progress fails** (livelock/deadlock).

### Bounded waiting
Once one process is inside, the other waits only until it sets its flag false, so a bound exists when they do get in; but because of the deadlock above, a requesting process may wait forever, so the solution fails overall.

**Fix:** add a `turn` variable as in **Peterson's algorithm**: `flag[i] = true; turn = j; while (flag[j] && turn == j);`, which breaks the tie.$ab49beeef$, $a357f73ed$Give the interleaving in which both flags are true and both spin; naming "progress violated" with this trace earns most of the marks.$a357f73ed$, $a04e51fe8$[{"point": "Mutual exclusion analysis", "marks": 1.5}, {"point": "Progress violation with trace", "marks": 2}, {"point": "Bounded waiting and conclusion", "marks": 1}, {"point": "Fix (Peterson)", "marks": 0.5}]$a04e51fe8$::jsonb, 5, $ab44a1a07$written$ab44a1a07$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad16de7a2$666dd933-f93a-44e8-825c-fc196450a595$ad16de7a2$::uuid, $a727ad93c$**Need = Max − Allocation:**

| Process | Allocation (X Y Z) | Max (X Y Z) | Need (X Y Z) |
|---|---|---|---|
| A | 0 0 1 | 8 4 3 | 8 4 2 |
| B | 3 2 0 | 6 2 0 | 3 0 0 |
| C | 2 1 1 | 3 3 3 | 1 2 2 |

Available = (3, 2, 2).

### (a) Safety check
| Step | Process | Need ≤ Work? | Work after (Work + Allocation) |
|---|---|---|---|
| — | — | — | (3, 2, 2) |
| 1 | A (8,4,2) | No | — |
| 1 | B (3,0,0) | Yes | (3,2,2) + (3,2,0) = (6,4,2) |
| 2 | C (1,2,2) | Yes | (6,4,2) + (2,1,1) = (8,5,3) |
| 3 | A (8,4,2) | Yes | (8,5,3) + (0,0,1) = (8,5,4) |

The state is **safe**; safe sequence **⟨B, C, A⟩**.

### (b) Request (2, 0, 0) by B
1. Request ≤ Need<sub>B</sub>: (2,0,0) ≤ (3,0,0) ✓
2. Request ≤ Available: (2,0,0) ≤ (3,2,2) ✓
3. Pretend to allocate:
```
Available     = (3,2,2) - (2,0,0) = (1,2,2)
Allocation_B  = (3,2,0) + (2,0,0) = (5,2,0)
Need_B        = (3,0,0) - (2,0,0) = (1,0,0)
```
4. Safety check on the new state:

| Step | Process | Need ≤ Work? | Work after |
|---|---|---|---|
| — | — | — | (1, 2, 2) |
| 1 | A (8,4,2) | No | — |
| 1 | B (1,0,0) | Yes | (1,2,2) + (5,2,0) = (6,4,2) |
| 2 | C (1,2,2) | Yes | (8,5,3) |
| 3 | A (8,4,2) | Yes | (8,5,4) |

The new state is safe (sequence **⟨B, C, A⟩**), so **the request is granted**.$a727ad93c$, $a7ffb6125$For a request, check Request ≤ Need and Request ≤ Available before the trial allocation, then run the safety algorithm on the modified state.$a7ffb6125$, $a6492c284$[{"point": "Need matrix", "marks": 1}, {"point": "(a) safety check and sequence", "marks": 1.5}, {"point": "(b) request checks and trial allocation", "marks": 1.5}, {"point": "(b) safety check and decision", "marks": 1}]$a6492c284$::jsonb, 5, $ab8e5d8fa$written$ab8e5d8fa$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a22e5dc79$7269c413-c899-492e-845e-0bb055ce6160$a22e5dc79$::uuid, $a40d6ce20$In a **real (physical) memory system** without virtual memory, a whole process must be in main memory. The main allocation techniques:

### 1. Single contiguous (single-user) allocation
Memory is split into the OS area and one user area holding one program.
- **Wastage:** all memory not used by the single program is wasted; CPU idles during I/O.

### 2. Fixed (static) partitioning
Memory is divided into a fixed number of partitions (equal or unequal sizes) at system start; each holds one process.
- **Wastage:** **internal fragmentation** (a 18 KB process in a 20 KB partition wastes 2 KB); the number of partitions limits multiprogramming; a process bigger than the largest partition cannot run.

### 3. Variable (dynamic) partitioning
Each process gets exactly the memory it needs; free memory forms **holes** allocated by **first fit, best fit or worst fit**.
- **Wastage:** **external fragmentation**: many small holes between processes. **50-percent rule:** with first fit, for N allocated blocks about 0.5N blocks are lost to fragmentation, i.e. **one-third of memory may be unusable**. Remedy: **compaction** (costly, needs dynamic relocation).

### 4. Paging (non-contiguous)
Process pages are placed in any free frames.
- **Wastage:** no external fragmentation; **internal fragmentation of half a page per process** on average, plus page-table space.

### 5. Segmentation (non-contiguous)
Variable-size segments, each contiguous.
- **Wastage:** external fragmentation (smaller than with whole-process partitions); segment-table overhead.

![Internal vs external fragmentation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736155/focus_fox/pyq_answers/operating_systems/7269c413-1.png)
*Internal vs external fragmentation*

| Technique | Internal fragmentation | External fragmentation | Other overhead |
|---|---|---|---|
| Single contiguous | — | — | Unused memory, no multiprogramming |
| Fixed partitions | **Yes** | Possible (unused partitions) | Limited degree of multiprogramming |
| Variable partitions | No | **Yes** (≈ 1/3 by 50% rule) | Compaction cost |
| Paging | **Yes** (≈ ½ page/process) | No | Page tables |
| Segmentation | No | **Yes** | Segment tables |$a40d6ce20$, $a6e56bde1$For each technique say which kind of fragmentation it suffers from and quantify it (50-percent rule, half a page per process).$a6e56bde1$, $a9d1ca1b9$[{"point": "Contiguous techniques explained", "marks": 2}, {"point": "Paging/segmentation", "marks": 1}, {"point": "Analysis of memory wastage", "marks": 2}]$a9d1ca1b9$::jsonb, 5, $af0564f8d$written$af0564f8d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a54405a29$9cf7f322-9349-4d2a-9512-3044530dae4e$a54405a29$::uuid, $a9564eb37$**Given:** 32 pages × 1024 words, memory of 32 frames (frame size = page size = 1024 words).

### (i) Logical address
```
Pages        = 32   = 2^5  -> 5 bits (page number)
Page size    = 1024 = 2^10 -> 10 bits (offset)
Logical address = 5 + 10 = 15 bits
```

### (ii) Physical address
```
Frames       = 32   = 2^5  -> 5 bits (frame number)
Frame size   = 1024 = 2^10 -> 10 bits (offset)
Physical address = 5 + 10 = 15 bits
```
| Address | Fields | Bits |
|---|---|---|
| Logical | page (5) + offset (10) | **15** |
| Physical | frame (5) + offset (10) | **15** |

Both are 15 bits because the number of frames equals the number of pages.$a9564eb37$, $a4a078fec$Logical bits = log2(pages × page size); physical bits = log2(frames × frame size); show both splits.$a4a078fec$, $a5463cee5$[{"point": "Logical address bits with working", "marks": 2.5}, {"point": "Physical address bits with working", "marks": 2.5}]$a5463cee5$::jsonb, 5, $ab649d893$written$ab649d893$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac1fee9ac$c4da75b6-62ab-42fc-9bed-4a28f4bef99b$ac1fee9ac$::uuid, $ae1148507$**Demand paging** loads a page only when it is referenced. It needs the following **hardware support**:

1. **Page table with a valid–invalid bit:** each entry has a bit marking whether the page is in memory (*v*) or not / illegal (*i*). The MMU checks this bit on every access; an access to an invalid page raises a **page-fault trap**. Entries may also carry **protection bits**, a **reference bit** (for LRU approximation) and a **dirty (modify) bit** (to avoid writing back clean pages).

2. **Secondary memory (swap space / backing store):** a high-speed disk area that holds the pages not in main memory.

3. **Instruction restart:** after the page fault is serviced, the CPU must be able to **restart the faulting instruction** exactly as if it had never been interrupted. This is hard for instructions that modify several locations (e.g. a block move that overlaps a page boundary). Solutions: access both ends of the blocks before modifying anything, or use temporary registers to hold overwritten values and undo them.

4. **MMU / address-translation hardware and TLB:** to translate addresses quickly and detect faults; the TLB caches valid translations.

![Page-fault handling using the hardware](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736231/focus_fox/pyq_answers/operating_systems/c4da75b6-1.png)
*Page-fault handling using the hardware*

**Sequence:** reference → valid bit checked → trap to OS if invalid → OS locates page on disk → loads it into a free frame → sets valid bit and frame number → restarts the instruction.

> **Note:** "Pure demand paging" starts a process with **no** pages in memory, so even the first instruction faults; locality of reference keeps the fault rate low afterwards.$ae1148507$, $a00cdea21$The three items examiners want are the valid–invalid bit, swap space and the ability to restart instructions; mention dirty/reference bits for extra credit.$a00cdea21$, $a3df0f57a$[{"point": "Valid-invalid bit/page table", "marks": 1.5}, {"point": "Secondary memory", "marks": 1}, {"point": "Instruction restart", "marks": 1.5}, {"point": "Diagram/sequence", "marks": 1}]$a3df0f57a$::jsonb, 5, $a9d63c086$written$a9d63c086$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab27b9ee3$f222e09a-e433-4f2a-8047-7265ad8b00e0$ab27b9ee3$::uuid, $a05eb1fba$A file is an abstract data type; the OS provides system calls for its basic operations. **CREATE** and **DELETE** are two of them.

### CREATE (e.g. `create()`, `open(name, O_CREAT)`)
Steps performed by the OS:
1. **Check** that a file with the same name does not already exist in the directory, and that the user has write permission on the directory.
2. **Find free space** in the file system for the file (using the free-space list, e.g. bitmap) if initial blocks are allocated.
3. **Allocate a file control block (FCB / i-node)** and fill in its attributes: name, owner, permissions, size = 0, creation time, block pointers.
4. **Make a new entry in the directory** that maps the file name to the FCB/i-node.
5. Usually the file is then opened and an entry is added to the **open-file table**, returning a file descriptor/handle.

### DELETE (e.g. `unlink()`, `remove()`)
Steps performed by the OS:
1. **Search the directory** for the named file; check that the user has permission to delete it.
2. If found, **release all its disk blocks** to the free-space list (so they can be reused).
3. **Free its FCB/i-node** (in UNIX, only when the **link count becomes 0** and no process still has it open).
4. **Erase (or mark free) the directory entry**.

> **Example:** `rm notes.txt` in UNIX removes the directory entry; when no other hard link remains, the i-node and its data blocks are freed.

Other basic file operations: open, close, read, write, reposition (seek), truncate.$a05eb1fba$, $aab338fa5$For each operation list the directory step, the space step and the FCB/i-node step in order; mention the link count for UNIX delete.$aab338fa5$, $a7f92f976$[{"point": "CREATE steps", "marks": 2.5}, {"point": "DELETE steps", "marks": 2.5}]$a7f92f976$::jsonb, 5, $ac307fa24$written$ac307fa24$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac3a6d8bb$e694a8ee-9d04-4972-a179-8b721178c8c6$ac3a6d8bb$::uuid, $ad89bd373$A **domain of protection** specifies a **set of objects and the operations (access rights) allowed on each**. Formally, a domain is a set of ordered pairs **⟨object-name, rights-set⟩**, e.g. D = {⟨file F, {read, write}⟩, ⟨printer, {print}⟩}. Every process executes **within one domain** at a time, and can access only what its domain allows (**need-to-know principle**). A domain can be a user, a process or a procedure; the association can be **static** or **dynamic** (domain switching).

> **Example:** in UNIX the domain is the user ID; executing a setuid program switches the domain temporarily. On dual-mode hardware, there are two domains: monitor (kernel) and user.

### Implementation using an access matrix
Rows = domains, columns = objects (including other domains); entry access(i, j) = rights of domain D<sub>i</sub> on object O<sub>j</sub>.

| Domain \ Object | F1 | F2 | F3 | Printer | D1 | D2 |
|---|---|---|---|---|---|---|
| D1 | read | | read | | | switch |
| D2 | | | | print | | |
| D3 | | read | execute | | | |
| D4 | read, write | | read, write | | switch | |

- A process in D<sub>i</sub> may perform operation op on O<sub>j</sub> only if op ∈ access(i, j).
- **switch** in column D<sub>j</sub> lets a process move from D<sub>i</sub> to D<sub>j</sub>.
- **copy (`*`)**, **owner** and **control** rights allow controlled changes to the matrix.

**Storing the (sparse) matrix:**
1. **Global table** of ⟨domain, object, rights⟩ triples.
2. **Access lists** per object (columns), e.g. file ACLs.
3. **Capability lists** per domain (rows).
4. **Lock–key** mechanism.$ad89bd373$, $a37ce723a$Define a domain as a set of ⟨object, rights⟩ pairs, then show a matrix with a switch right; mention ACLs and capability lists as implementations.$a37ce723a$, $a64ed2195$[{"point": "Definition of domain", "marks": 1.5}, {"point": "Access matrix with example", "marks": 2}, {"point": "Special rights and implementation", "marks": 1.5}]$a64ed2195$::jsonb, 5, $a877e36f1$written$a877e36f1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acd8f837a$4cc87d47-008b-4fe4-b82c-2303c29fe021$acd8f837a$::uuid, $a6f6f70c8$A **resource-allocation graph (RAG)** is a directed graph that describes the allocation state of a system and is used to **reason about and detect deadlocks**.

**Components:**
- Vertices of two types: **processes** P = {P1, ..., Pn} (circles) and **resource types** R = {R1, ..., Rm} (rectangles, one **dot per instance**).
- **Request edge** Pi → Rj: Pi has requested an instance of Rj and is waiting.
- **Assignment edge** Rj → Pi: an instance of Rj has been allocated to Pi (drawn from a dot).
- **Claim edge** Pi ⇢ Rj (dashed, used in avoidance): Pi may request Rj in the future.

![Resource-allocation graph and its wait-for graph](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736116/focus_fox/pyq_answers/operating_systems/4cc87d47-1.png)
*Resource-allocation graph and its wait-for graph*

**Deadlock rules:**
- **No cycle ⇒ no deadlock.**
- **Cycle and every resource has a single instance ⇒ deadlock.**
- **Cycle with multiple-instance resources ⇒ deadlock possible but not certain.**

> **Example:** P1 holds R2 and requests R1; P2 holds R1 and requests R2 → cycle P1 → R1 → P2 → R2 → P1 → deadlock (single instances).

**Uses:**
1. Deadlock **detection** (single instance: convert to a wait-for graph and look for a cycle).
2. Deadlock **avoidance** with the RAG algorithm: grant a request Pi → Rj only if converting it to an assignment edge does **not create a cycle** (including claim edges). Works only for single-instance resources; otherwise the Banker's algorithm is used.$a6f6f70c8$, $ae02a3718$Define all edge types, draw a small graph, and state the three cycle rules (single vs multiple instances) precisely.$ae02a3718$, $a41bcdbc2$[{"point": "Vertices and edges", "marks": 1.5}, {"point": "Diagram", "marks": 1}, {"point": "Cycle/deadlock rules", "marks": 1.5}, {"point": "Uses", "marks": 1}]$a41bcdbc2$::jsonb, 5, $aaa8ebb90$written$aaa8ebb90$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a84a0cf5b$42e5da9f-88aa-4ab5-9786-7c8f8f4c683b$a84a0cf5b$::uuid, $ae87f3984$**I/O management** is the part of the OS that controls I/O devices, hides their differences from the rest of the system, and makes I/O efficient.

### I/O hardware concepts
- Devices connect through **ports/buses** to **device controllers**; the CPU talks to controllers via registers (status, control, data-in, data-out), using **port I/O or memory-mapped I/O**.
- **Polling** (busy-waiting on a status bit), **interrupts** (device signals completion), and **DMA** (direct memory access: the controller transfers a whole block to memory and interrupts once, freeing the CPU).

### Kernel I/O subsystem
| Layer / service | Role |
|---|---|
| **Device drivers** | Device-specific code that presents a uniform interface (block, character, network devices). |
| **I/O scheduling** | Orders requests (e.g. disk scheduling: SSTF, SCAN) to improve throughput. |
| **Buffering** | Memory area holding data in transit, to cope with speed mismatch (e.g. double buffering) and transfer-size mismatch. |
| **Caching** | Keeps copies of frequently used data in fast memory. |
| **Spooling** | Holds output for a non-shareable device (printer) on disk so jobs do not interleave. |
| **Device reservation** | Exclusive allocation of devices. |
| **Error handling** | Retries, error codes, logging. |
| **I/O protection** | All I/O instructions are privileged; user programs must use system calls. |

### Application I/O interface
Blocking vs **non-blocking** and **asynchronous** I/O; block devices (`read`, `write`, `seek`), character streams (`get`, `put`), network sockets.

**Life of an I/O request:** system call → kernel I/O subsystem (check cache/buffer) → device driver → controller → interrupt on completion → interrupt handler → data returned to the process, which moves from waiting to ready.$ae87f3984$, $a6aa6061a$Cover controllers/DMA/interrupts, then the kernel I/O subsystem services (buffering, caching, spooling, scheduling, drivers) in a structured way.$a6aa6061a$, $a78cfde52$[{"point": "Hardware: controllers, polling, interrupts, DMA", "marks": 1.5}, {"point": "Kernel I/O subsystem services", "marks": 2.5}, {"point": "Request life cycle/interface", "marks": 1}]$a78cfde52$::jsonb, 5, $a88691c5e$written$a88691c5e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad85d7c4b$0546628f-83ae-492c-99ee-2f5021f6b8c8$ad85d7c4b$::uuid, $a0e88ea7d$**Creating a thread** allocates only a small **thread control block**: thread ID, **program counter, register set, stack** (and thread-local storage), plus a scheduling priority. It **shares** the parent process's code, data, heap, open files and address space.

**Creating a process** requires a full **PCB** and a **new address space**: memory for code, data, heap and stack, a page table, a copy (or copy-on-write mapping) of the parent's memory, open-file table entries, accounting information, and so on.

So thread creation uses far fewer resources and is much faster (e.g. tens of times faster) than process creation.$a0e88ea7d$, $a626aec78$Contrast "own stack and registers only" for threads with "whole new address space and PCB" for processes.$a626aec78$, null, 2, $ab515dc2e$written$ab515dc2e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8a4724cd$49523db0-6cc0-403f-a909-dd6b74709ca1$a8a4724cd$::uuid, $a5f56b9fe$**Throughput** is the **number of processes completed per unit time**. It measures how much work the system does.

```
Throughput = number of processes completed / total time
```
> **Example:** if 10 processes complete in 5 seconds, throughput = 2 processes/second. For long processes it may be 1 process/hour; for short transactions, many per second.

It is a scheduling criterion to be **maximised**.$a5f56b9fe$, $a6574603d$Give the formula and units and say it is to be maximised.$a6574603d$, null, 2, $ae58ba223$written$ae58ba223$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8e11be07$401665f6-5b94-48ca-9653-b6f3d760f358$a8e11be07$::uuid, $a4b51656d$In priority scheduling a low-priority process can wait indefinitely (**starvation**) if higher-priority processes keep arriving.

**Prevention: aging.** Gradually **increase the priority of processes that wait in the system for a long time**. For example, if priorities range from 127 (low) to 0 (high), raise a waiting process's priority by 1 every 15 minutes; a process of priority 127 would reach priority 0 in about 32 hours and then certainly run.

(Other options: combine priority with round robin within each level, or use multilevel feedback queues with promotion.)$a4b51656d$, $ad33fff1c$Name aging and give a numeric example of how the priority increases over time.$ad33fff1c$, null, 2, $a70f802b9$written$a70f802b9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0bc99ccf$e2a3fa93-1af0-4d26-9f88-22e12b8511f5$a0bc99ccf$::uuid, $a8ea02dae$**Necessity:** context switching lets the CPU be **shared among many processes** (multiprogramming and time sharing). When an interrupt, time-slice expiry or blocking system call occurs, the kernel **saves the state** of the current process in its PCB and **restores the state** of the next process, so each process can later resume exactly where it stopped.

**Why it is overhead:** during the switch the CPU does **no useful work for any user process**; it only saves/loads registers, updates PCBs and queues, switches memory maps and may flush the TLB and cache (causing later misses). The time depends on hardware support (e.g. multiple register sets) and is typically microseconds; frequent switching (very small time quantum) wastes a large fraction of CPU time.$a8ea02dae$, $a3ba0f8f4$State both: why it is needed (sharing the CPU, resuming processes) and why it is pure overhead (no useful work, cache/TLB effects).$a3ba0f8f4$, null, 2, $a6c541427$written$a6c541427$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0eafc487$41343133-aa95-4039-b46a-fb33a43e550d$a0eafc487$::uuid, $aa1531c8a$**True: I, II and IV.** **False: III.**

| Change | Possible? | Reason |
|---|---|---|
| I. Ready → Running | Yes | Dispatcher selects the process. |
| II. Running → Ready | Yes | Preemption (time slice expiry or higher-priority arrival); exists in preemptive scheduling. |
| III. Blocked → Running | **No** | A blocked process must first become **ready** when its event occurs; only the dispatcher moves a ready process to running. |
| IV. Blocked → Ready | Yes | I/O or event completes. |$aa1531c8a$, $afad35809$Remember there is no direct Blocked → Running arrow in the state diagram.$afad35809$, null, 2, $a09f8a2c7$written$a09f8a2c7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaedc1105$e05e2675-b4dc-466b-b0a6-4bcd63471efd$aaedc1105$::uuid, $a89a0087f$P1 must print the value **before** P0 increments it. Use a semaphore **S initialised to 0**:
```
semaphore S = 0;     int i = 10;

P0:                        P1:
begin                      begin
  wait(S);      // [A]       printf("%d", i);   // prints 10
  i++;                       signal(S);         // [B]
  printf("%d", i);         end
end
```
- If P0 runs first, `wait(S)` blocks it until P1 has printed 10 and signalled.
- So P1 always prints **10** first, then P0 increments i to 11 and prints **11**. Output: **10 11**.$a89a0087f$, $aff7e1362$A = wait(S), B = signal(S) with S = 0; justify for both possible starting orders.$aff7e1362$, null, 2, $af8ad4fcc$written$af8ad4fcc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2572c14e$915c188c-2c38-4247-9ddd-bea6806c5f88$a2572c14e$::uuid, $a169fd596$**Favours I/O-bound processes:** I/O-bound processes use the CPU only in **short bursts** and then block for I/O, so their **recent processor usage is small**. The scheduler therefore picks them first, giving them quick response and keeping I/O devices busy.

**No starvation of CPU-bound processes:** a CPU-bound process that has been waiting does **not** use the processor, so its "recent past" usage **decays** over time. Meanwhile, the processes that ran (including I/O-bound ones) accumulate usage. Eventually the waiting CPU-bound process has the **least recent usage** and is selected. Its priority rises automatically the longer it waits; this is a form of **aging** (as in UNIX decay-usage scheduling).$a169fd596$, $a37a57093$The key argument is that recent usage decays while a process waits, which acts like aging.$a37a57093$, null, 2, $a5eceb13a$written$a5eceb13a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a881000df$6ee0a28c-123e-404a-b05c-ea580191d1f9$a881000df$::uuid, $ad3cf1884$**Answer: (B) 2.**

- S0 = 1, so P0 prints the **first '0'** immediately (S0 → 0).
- P0 then needs S1 and S2. P1 does V(S0), V(S1); P2 does V(S0), V(S2). After both, P0 passes P(S1) and P(S2).
- S0 is **binary**: the two V(S0) operations (both done before P0 returns to P(S0), because P0's P(S2) needs P2's V(S2), which comes after P2's V(S0)) can only raise S0 to 1. So P0 prints the **second '0'**.
- On the next iteration, P0 blocks forever on P(S1), because P1 runs only once.

**Maximum number of '0's = 2.** (Even with counting semaphores it is 2, since S1 is signalled only once.)$ad3cf1884$, $abbaab595$Trace the semaphore values; the limiting factor is the single V(S1), not S0.$abbaab595$, null, 2, $ad8f3035a$written$ad8f3035a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ca5018f$df16b0cf-c492-4f31-8b31-75c684211837$a6ca5018f$::uuid, $ad70e290f$Deadlock can occur only if **every process holds some resources and waits for more**, with none free. Each process needs at most 2, so the worst case is every process holding **1** and waiting for 1 more.

```
Deadlock-free condition: N x (2 - 1) + 1 <= 10  ->  N <= 9
```
With N = 9: nine resources held (one each), one free, so some process gets its second resource, finishes and releases. With **N = 10**: all 10 resources can be held one per process and every process waits for a second: **deadlock**.

**Minimum N for possible deadlock = 10.**$ad70e290f$, $affc99c09$Use the rule Σ(max_i − 1) + 1 ≤ R for guaranteed deadlock freedom, then take the next value of N.$affc99c09$, null, 2, $ac314f016$written$ac314f016$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a060f4d3b$ca69c404-e10d-4a9e-819b-f560ffb8fb59$a060f4d3b$::uuid, $ad38a5fae$**Answer: (A) I only.**

| Statement | True? | Reason |
|---|---|---|
| I. Deadlock-free | **Yes** | When X = 0, the first process to execute test-and-set gets 0 and enters; someone always gets in. |
| II. Starvation-free | No | A process may keep losing the race to others; no queue or bound exists. |
| III. FIFO order | No | Entry order depends on who executes test-and-set first after the release, not arrival order. |
| IV. More than one in CS | No | test-and-set is atomic, so only one process can see 0. |$ad38a5fae$, $a451efb19$Test-and-set gives mutual exclusion and freedom from deadlock but not bounded waiting (starvation freedom).$a451efb19$, null, 2, $a6838c31d$written$a6838c31d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a85e0dc06$a790a0fa-bfcf-4530-9708-2afc461f548d$a85e0dc06$::uuid, $ada4da109$Response time (RT) = first start − arrival; waiting time (WT) = turnaround − burst. Smallest number = highest priority. In RR, a process arriving when a quantum ends joins the queue before the preempted process.

### (i) FCFS
Order: P1 (0–8) → P2 (8–14) → P3 (14–15) → P4 (15–24)

![FCFS Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736186/focus_fox/pyq_answers/operating_systems/a790a0fa-1.png)
*FCFS*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 8 | 4 | 8 | 8 | 0 | 0 |
| P2 | 1 | 6 | 1 | 14 | 13 | 7 | 7 |
| P3 | 3 | 1 | 2 | 15 | 12 | 11 | 11 |
| P4 | 6 | 9 | 2 | 24 | 18 | 9 | 9 |

Average RT = average WT = 27/4 = **6.75**

### (ii) Round Robin, quantum = 3 ms
Queue: t=3 [P2, P3, P1] · t=6 [P3, P1, P4, P2] · t=7 [P1, P4, P2] · t=10 [P4, P2, P1] · t=13 [P2, P1, P4] ...

Order: P1 → P2 → P3 → P1 → P4 → P2 → P1 → P4

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736187/focus_fox/pyq_answers/operating_systems/a790a0fa-2.png)
*RR, q = 3*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 8 | 4 | 18 | 18 | 10 | 0 |
| P2 | 1 | 6 | 1 | 16 | 15 | 9 | 2 |
| P3 | 3 | 1 | 2 | 7 | 4 | 3 | 3 |
| P4 | 6 | 9 | 2 | 24 | 18 | 9 | 4 |

Average RT = 9/4 = **2.25**, average WT = 31/4 = **7.75**

### (iii) Preemptive priority
- 0–1: P1 (priority 4) alone.
- t = 1: P2 (priority 1) preempts P1 and runs to 7 (P3 at 3 and P4 at 6 have priority 2 < P2's).
- t = 7: P3 and P4 both priority 2; P3 arrived first, runs 7–8; P4 runs 8–17.
- 17–24: P1 finishes.

![Preemptive priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736188/focus_fox/pyq_answers/operating_systems/a790a0fa-3.png)
*Preemptive priority*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 8 | 4 | 24 | 24 | 16 | 0 |
| P2 | 1 | 6 | 1 | 7 | 6 | 0 | 0 |
| P3 | 3 | 1 | 2 | 8 | 5 | 4 | 4 |
| P4 | 6 | 9 | 2 | 17 | 11 | 2 | 2 |

Average RT = 6/4 = **1.5**, average WT = 22/4 = **5.5**$ada4da109$, $aededcc06$Write the order of execution explicitly for each algorithm and distinguish response time (first run) from waiting time (total time in the ready queue).$aededcc06$, $a3fcfc440$[{"point": "FCFS order, RT, WT", "marks": 1.5}, {"point": "RR order, RT, WT", "marks": 2}, {"point": "Priority order, RT, WT", "marks": 1.5}]$a3fcfc440$::jsonb, 5, $ac2d1a1de$written$ac2d1a1de$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a06469057$6f858b2d-3d64-4504-9433-fce2a6a3517a$a06469057$::uuid, $ab394fb5d$A **semaphore** is an integer synchronisation variable accessed only through two atomic operations: `wait(S)` (decrement; block if no unit is available) and `signal(S)` (increment; wake a waiting process). Binary semaphores provide mutual exclusion; counting semaphores count available resources.

### Bounded buffer with the given criteria
- Buffer of N slots used as a **circular queue**.
- The **producer fills from the end**: it starts at the last slot (N − 1) and moves backwards, wrapping around to N − 1 after slot 0.
- The **consumer takes items FCFS**: it must remove items in the order they were produced, so it follows the producer in the same (backward, circular) direction.

```
#define N 10
item buffer[N];
int in  = N - 1;          // producer writes here (filling from the end)
int out = N - 1;          // consumer reads here (oldest item)

semaphore mutex = 1;      // mutual exclusion on buffer/indices
semaphore empty = N;      // number of empty slots
semaphore full  = 0;      // number of filled slots

Producer() {
    while (true) {
        item x = produce();
        wait(empty);
        wait(mutex);
        buffer[in] = x;
        in = (in - 1 + N) % N;     // move towards the front, wrap circularly
        signal(mutex);
        signal(full);
    }
}

Consumer() {
    while (true) {
        wait(full);
        wait(mutex);
        item x = buffer[out];       // oldest item first (FCFS)
        out = (out - 1 + N) % N;    // same direction as producer, circular
        signal(mutex);
        signal(empty);
        consume(x);
    }
}
```

**How the criteria are satisfied:**
- **Fill from the end:** `in` starts at N − 1 and is decremented.
- **FCFS:** `out` starts where the producer started and moves in the same direction, so the consumer always takes the **oldest** item (a FIFO queue).
- **Circular:** `(index − 1 + N) % N` wraps from slot 0 back to slot N − 1, so slots are filled and released in a circle.
- **Synchronisation:** `empty` blocks the producer when all N slots are full; `full` blocks the consumer when the buffer is empty; `mutex` prevents simultaneous updates.$ab394fb5d$, $af1981066$Define the semaphore first, then show the three semaphores (mutex, empty, full) and the modified index arithmetic that fills from the end and wraps around.$af1981066$, $a48852c87$[{"point": "Semaphore definition", "marks": 1}, {"point": "Semaphore initialisation", "marks": 1}, {"point": "Producer (fill from end, circular)", "marks": 1.5}, {"point": "Consumer (FCFS, circular)", "marks": 1.5}]$a48852c87$::jsonb, 5, $a3659f825$written$a3659f825$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4cd27cba$93f342ec-4641-40a0-9c08-81c08a4b2227$a4cd27cba$::uuid, $ad20e854f$In the **five-state model** a process is always in one of: **New, Ready, Running, Waiting (Blocked), Terminated**.

![Five-state process model](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736172/focus_fox/pyq_answers/operating_systems/93f342ec-1.png)
*Five-state process model*

| State | Meaning |
|---|---|
| New | The process is being created (PCB being set up). |
| Ready | In main memory, waiting to be assigned the CPU. |
| Running | Its instructions are being executed on the CPU. |
| Waiting | Waiting for an event (I/O completion, signal, semaphore). |
| Terminated | Finished execution; resources being released. |

**Transitions:**
1. **New → Ready (admit):** the long-term scheduler admits the process into memory.
2. **Ready → Running (dispatch):** the short-term scheduler selects it; the dispatcher loads its context.
3. **Running → Ready (interrupt / timeout):** its time quantum expires or a higher-priority process arrives (preemptive scheduling only).
4. **Running → Waiting (event wait):** it requests I/O or waits for an event, e.g. `wait()` on a semaphore.
5. **Waiting → Ready (event occurs):** the I/O completes or the event is signalled; it does **not** go directly to Running.
6. **Running → Terminated (exit):** the process completes or is killed.

Only one process per CPU can be Running at a time; many can be Ready or Waiting.$ad20e854f$, $a11bce2c9$Draw all five states with labelled arrows; stress that a waiting process goes to Ready, not directly to Running.$a11bce2c9$, $aacce4c00$[{"point": "Five states defined", "marks": 1.5}, {"point": "Diagram", "marks": 1.5}, {"point": "Transitions explained", "marks": 2}]$aacce4c00$::jsonb, 5, $aaa92430e$written$aaa92430e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acfcb9118$fcf56d6a-4b34-48fb-8197-280db752a5a1$acfcb9118$::uuid, $a5ab1f19f$**Required output:** 00 22 11 00 22 11 ... so the processes must run **P0 → P1 → P2 → P0 → ...** in strict rotation, each printing its two characters without interruption by the others.

With S0 = 1, S1 = 0, S2 = 0:
```
P0:                    P1:                    P2:
do {                   do {                   do {
    wait(S0);              wait(S1);              wait(S2);
    printf("0");           printf("2");           printf("1");
    printf("0");           printf("2");           printf("1");
    signal(S1);            signal(S2);            signal(S0);
} while (1);           } while (1);           } while (1);
```

**Justification:**
1. Initially only S0 = 1, so only **P0** can proceed; P1 and P2 block on S1 and S2 (both 0). P0 prints **00** and signals S1.
2. Now only S1 = 1, so only **P1** proceeds and prints **22**, then signals S2. P0 is blocked on S0 = 0 in its next iteration.
3. Only S2 = 1, so **P2** prints **11** and signals S0.
4. S0 = 1 again, so P0 runs, and the cycle repeats.

At any moment **exactly one semaphore is 1**, so exactly one process can be printing; its two `printf`s cannot be interleaved with any other output. The output is therefore **002211002211...** forever.$a5ab1f19f$, $a26bd2bc2$Use a chain of semaphores (S0 → S1 → S2 → S0) and argue that at most one semaphore is 1 at any time.$a26bd2bc2$, $a202171f3$[{"point": "Correct placement of wait()", "marks": 1.5}, {"point": "Correct placement of signal()", "marks": 1.5}, {"point": "Justification/trace", "marks": 2}]$a202171f3$::jsonb, 5, $a2b82c87d$written$a2b82c87d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2e1760cc$314b517d-5940-4f52-8727-9fe48c0bd796$a2e1760cc$::uuid, $a2789abf9$Each process: CPU burst → I/O burst (own device, so I/O can overlap) → CPU burst. SRTF picks the ready process with the **shortest remaining CPU burst**; ties go to the process already running / that arrived first.

| Time | Event | Decision |
|---|---|---|
| 0 | A arrives (CPU 1) | A runs 0–1, then does I/O 1–5 |
| 1–2 | Nothing ready | CPU **idle** |
| 2 | B arrives (CPU 3) | B runs |
| 3 | C arrives (CPU 1); B has 2 left | C (1) preempts B; C runs 3–4, then I/O 4–7 |
| 4 | B (2 left) | B runs 4–6, then I/O 6–9 |
| 5 | A returns (CPU 4); B has 1 left | B continues |
| 6 | A only ready | A runs |
| 7 | C returns (CPU 1); A has 3 left | C preempts; C runs 7–8, **C completes at 8** |
| 8 | A (3 left) | A runs |
| 9 | B returns (CPU 1); A has 2 left | B preempts; B runs 9–10, **B completes at 10** |
| 10 | A (2 left) | A runs 10–12, **A completes at 12** |

![SRTF CPU schedule](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736096/focus_fox/pyq_answers/operating_systems/314b517d-1.png)
*SRTF CPU schedule*

**Completion times:** A = **12**, B = **10**, C = **8**.

**Waiting time** (time spent in the ready queue) = turnaround − CPU time − I/O time:

| Process | Arrival | Completion | Turnaround | CPU + I/O | Waiting time |
|---|---|---|---|---|---|
| A | 0 | 12 | 12 | 1 + 4 + 4 = 9 | **3** (5–6, 7–8, 9–10) |
| B | 2 | 10 | 8 | 3 + 3 + 1 = 7 | **1** (3–4) |
| C | 3 | 8 | 5 | 1 + 3 + 1 = 5 | **0** |$a2789abf9$, $a7e54a627$Track the I/O completion times as new arrivals into the ready queue; waiting time excludes both CPU and I/O time.$a7e54a627$, $ac8e63a2c$[{"point": "Correct schedule/Gantt chart", "marks": 2}, {"point": "Completion times", "marks": 1.5}, {"point": "Waiting times", "marks": 1.5}]$ac8e63a2c$::jsonb, 5, $a315c8ac3$written$a315c8ac3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a769571f8$ff0ffa9f-4392-460d-b9e9-643d6a56fca6$a769571f8$::uuid, $abea0aa84$"The consumer always retrieves the **oldest** item" means the buffer is a **FIFO circular queue**: the producer inserts at `in`, the consumer removes from `out`, both advancing in the same direction.

```
#define N 10
item buffer[N];
int in = 0, out = 0;

semaphore mutex = 1;   // mutual exclusion on the buffer
semaphore empty = 10;  // free slots
semaphore full  = 0;   // filled slots

void producer() {
    while (true) {
        item x = produce_item();
        wait(empty);              // block if the buffer is full
        wait(mutex);
        buffer[in] = x;
        in = (in + 1) % N;
        signal(mutex);
        signal(full);
    }
}

void consumer() {
    while (true) {
        wait(full);               // block if the buffer is empty
        wait(mutex);
        item x = buffer[out];     // oldest item
        out = (out + 1) % N;
        signal(mutex);
        signal(empty);
        consume_item(x);
    }
}
```

**Correctness:**
- **Bounded buffer:** `empty` starts at 10, so at most 10 items are stored; the 11th `wait(empty)` blocks.
- **No underflow:** `full` starts at 0, so the consumer waits until an item exists.
- **Mutual exclusion:** `mutex` protects `buffer`, `in` and `out`.
- **Oldest first:** items are inserted at `in` and removed from `out` in the same circular order, so removal order = insertion order (FIFO).

> **Common mistake:** swapping `wait(empty)` and `wait(mutex)` can deadlock: the producer would hold mutex while sleeping on a full buffer.$abea0aa84$, $a512e4412$Use the circular-queue form with separate in/out indices to guarantee FIFO, and justify each semaphore initial value.$a512e4412$, $a453ff911$[{"point": "Shared data and semaphore initialisation", "marks": 1}, {"point": "Producer", "marks": 1.5}, {"point": "Consumer (oldest item)", "marks": 1.5}, {"point": "Justification", "marks": 1}]$a453ff911$::jsonb, 5, $a7efa232a$written$a7efa232a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a99e67f9f$de73ef03-9559-4fd5-84c9-276083154021$a99e67f9f$::uuid, $a0ce44af4$### Life cycle of a process

![Process state diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736261/focus_fox/pyq_answers/operating_systems/de73ef03-1.png)
*Process state diagram*

A process is **created** (New), **admitted** to the ready queue (Ready), **dispatched** to the CPU (Running), may be **preempted** back to Ready or **block** for I/O (Waiting) and return to Ready when the event completes, and finally **exits** (Terminated).

### Steps in a context switch
A context switch happens when the CPU moves from process P0 to process P1 (timer interrupt, I/O request, system call, higher-priority arrival):
1. An **interrupt/trap** transfers control to the kernel (mode switch to kernel mode).
2. **Save the context of P0** in its PCB: program counter, CPU registers, stack pointer, processor status word, memory-management information.
3. **Update P0's PCB state** (Running → Ready or Waiting) and move the PCB to the appropriate queue.
4. **Scheduler selects** the next process P1 from the ready queue.
5. **Update P1's PCB** (state → Running); switch memory-management context (page-table base register; flush the TLB if no ASIDs).
6. **Restore P1's context** from its PCB into the registers.
7. **Return to user mode** and jump to P1's saved program counter.

```
P0 executing -> interrupt -> save state into PCB0 -> [scheduler]
             -> reload state from PCB1 -> P1 executing
```
The time for steps 1–7 is **pure overhead** (no user work is done), typically a few microseconds, and depends on hardware support.$a0ce44af4$, $a53a0c818$Draw the five-state diagram and list the context-switch steps in order: save to PCB, update queues, select, restore from PCB, resume.$a53a0c818$, $a9236986d$[{"point": "State diagram", "marks": 2}, {"point": "Life-cycle explanation", "marks": 1}, {"point": "Context-switch steps", "marks": 2}]$a9236986d$::jsonb, 5, $af70fb48c$written$af70fb48c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43cf7692$34182f75-f871-4cb0-b7c6-e85b3bdde1aa$a43cf7692$::uuid, $a2ae27b49$`wait(S)` is `while (S <= 0); S--;` and `signal(S)` is `S++`. If they are **not atomic**, the test and the update can be interleaved between processes, and the semaphore value can become wrong.

### Case 1: two `wait()` operations interleave
Mutex semaphore S = 1; P0 and P1 both want the critical section.

| Step | P0 | P1 | S |
|---|---|---|---|
| 1 | tests `S <= 0`: false (S = 1) | | 1 |
| 2 | | tests `S <= 0`: false (S = 1) | 1 |
| 3 | `S--` | | 0 |
| 4 | | `S--` | −1 |
| 5 | enters critical section | enters critical section | |

Both passed the test before either decremented, so **both are in the critical section: mutual exclusion is violated**.

### Case 2: `S--` itself is not atomic
`S--` compiles to `reg = S; reg = reg − 1; S = reg`. With S = 1, two processes can both load 1, both store 0, and both enter; or, combined with a concurrent `signal()` (`S++`), an update can be **lost** so S ends with a value that lets extra processes in later.

| Step | P0 (signal) | P1 (wait, S--) | S |
|---|---|---|---|
| 1 | reg0 = S (0) | | 0 |
| 2 | | reg1 = S (0) ... | 0 |
| 3 | S = reg0 + 1 | | 1 |
| 4 | | S = reg1 − 1 | −1 |

The signal is lost; the semaphore no longer counts correctly.

**Conclusion:** wait() and signal() must execute **atomically** (disable interrupts on a uniprocessor, or use test_and_set / compare_and_swap spinlocks on a multiprocessor).$a2ae27b49$, $ae09224eb$Give a concrete interleaving table where both processes pass the test before either decrements; that single trace earns most marks.$ae09224eb$, $a9d37dd46$[{"point": "Definition of wait/signal", "marks": 1}, {"point": "Interleaving showing both enter", "marks": 2.5}, {"point": "Second case or explanation", "marks": 1}, {"point": "Conclusion/how to make atomic", "marks": 0.5}]$a9d37dd46$::jsonb, 5, $af3ecd841$written$af3ecd841$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a873932f5$0a33db4e-bc87-407d-8e15-870697ad962c$a873932f5$::uuid, $afef6359d$FCFS order (by arrival): P1 (0) → P2 (1) → P3 (2) → P4 (2) → P5 (4). Total useful CPU time = 3 + 5 + 1 + 4 + 5 = **18 units**. A context switch occurs between consecutive processes (4 switches; none is needed before the first process). Every process has arrived before the CPU becomes free, so there is no idle time.

### (i) Context switch = 1 unit

![FCFS with context switches](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736064/focus_fox/pyq_answers/operating_systems/0a33db4e-1.png)
*FCFS with context switches*

```
Total time  = 18 + 4 x 1 = 22
Utilisation = 18 / 22 = 0.8182 = 81.82%
```

### (ii) Context switch = 2 units
```
P1 0-3, CS 3-5, P2 5-10, CS 10-12, P3 12-13, CS 13-15, P4 15-19, CS 19-21, P5 21-26
Total time  = 18 + 4 x 2 = 26
Utilisation = 18 / 26 = 0.6923 = 69.23%
```

**CPU utilisation: 81.82% with 1-unit switches and 69.23% with 2-unit switches.** Longer context-switch time wastes more CPU time.

> **Note:** If a context switch is also counted before the first process (to load P1), the values become 18/23 = 78.26% and 18/28 = 64.29%.$afef6359d$, $a30420e2a$Count the number of context switches (n − 1 for FCFS without idle time) and divide useful time by total time; state whether you include an initial switch.$a30420e2a$, $aa2482193$[{"point": "Schedule with context switches", "marks": 1.5}, {"point": "(i) utilisation", "marks": 1.5}, {"point": "(ii) utilisation", "marks": 1.5}, {"point": "Assumption stated", "marks": 0.5}]$aa2482193$::jsonb, 5, $ab2468a57$written$ab2468a57$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f047532$808ba1cd-c6c5-4fe9-9222-fa4c43c221c7$a1f047532$::uuid, $abfc136ab$**Assumption:** a process arriving at the instant a quantum ends is queued before the preempted process.

**Ready-queue trace:**
- t = 0: P1 runs 0–3 (P3 arrives at 1, P2 at 3). Queue at 3: [P3, P2, P1].
- P3 runs 3–5 and finishes. P2 runs 5–8. P1 runs 8–9 and finishes.
- t = 9: P4 arrives; queue [P2, P4]. P2 9–12, P4 12–15, P2 15–18, P4 18–21, ... alternating.
- P4 finishes at 37 (13 = 3+3+3+3+1), P2 finishes at 38.

![RR Gantt chart, q = 3](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736159/focus_fox/pyq_answers/operating_systems/808ba1cd-1.png)
*RR Gantt chart, q = 3 (consecutive slices of the same process merged)*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 4 | 9 | 9 | 5 | 0 |
| P2 | 3 | 19 | 38 | 35 | 16 | 2 |
| P3 | 1 | 2 | 5 | 4 | 2 | 2 |
| P4 | 9 | 13 | 37 | 28 | 15 | 3 |

```
Average turnaround time = (9 + 35 + 4 + 28) / 4 = 76 / 4 = 19
```
**Average turnaround time = 19 units** (average waiting time = 38/4 = 9.5).$abfc136ab$, $a3d85c26f$Write the queue at every quantum boundary; TAT = completion − arrival for each process.$a3d85c26f$, $a26323dd0$[{"point": "Gantt chart", "marks": 2.5}, {"point": "Completion and turnaround times", "marks": 1.5}, {"point": "Average TAT", "marks": 1}]$a26323dd0$::jsonb, 5, $a7bb437ce$written$a7bb437ce$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a11c8977a$1f8a4e27-6575-44cb-98bd-f66c9a72c901$a11c8977a$::uuid, $a64112b7d$| Point | Batch OS | Multiprogramming OS | Time-sharing OS |
|---|---|---|---|
| Idea | Similar jobs grouped into batches and run one after another | Several jobs kept in memory; CPU switches to another job when the current one waits for I/O | CPU time divided into small slices shared among many interactive users |
| User interaction | None | None / little | **Interactive**: each user has a terminal |
| Jobs in memory | One at a time | Many | Many |
| CPU switching | Only when a job ends | When the running job **blocks** (I/O) | On **timer interrupt** (time quantum) and on I/O |
| Main objective | Reduce set-up time | **Maximise CPU utilisation** | **Minimise response time** |
| Example | Payroll processing, early IBM systems | IBM OS/360 | UNIX, Multics |

Time sharing is a logical extension of multiprogramming: multiprogramming keeps the CPU busy, and time sharing additionally switches so fast that each user feels they have the computer to themselves.$a64112b7d$, $af4b5b5be$Compare on interaction, when the CPU switches, and the main goal; note that time sharing extends multiprogramming.$af4b5b5be$, $a28f3d29b$[{"point": "Batch OS", "marks": 1}, {"point": "Multiprogramming OS", "marks": 1}, {"point": "Time-sharing OS and differences", "marks": 1}]$a28f3d29b$::jsonb, 3, $ae69edf6c$written$ae69edf6c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0a5cb493$da8dd770-226b-4a32-9669-7556531a8df4$a0a5cb493$::uuid, $a8064f77f$### Necessary conditions for deadlock (Coffman conditions)
A deadlock can arise only if **all four** hold simultaneously:
1. **Mutual exclusion:** at least one resource is non-sharable; only one process can use it at a time.
2. **Hold and wait:** a process holds at least one resource while waiting for others held by other processes.
3. **No preemption:** a resource can be released only voluntarily by the process holding it.
4. **Circular wait:** there is a set {P0, P1, ..., Pn} with P0 waiting for P1's resource, P1 for P2's, ..., Pn for P0's.

### Deadlock prevention: ensure at least one condition can never hold
| Condition | How to deny it | Drawback |
|---|---|---|
| Mutual exclusion | Make resources sharable (read-only files); spool printers | Some resources are inherently non-sharable |
| Hold and wait | Request **all resources at once** before starting, or request only when holding none | Low resource utilisation; starvation |
| No preemption | If a request cannot be granted, the process **releases all held resources** (or the OS preempts resources from waiting processes) | Works only for resources whose state can be saved (CPU, memory) |
| Circular wait | Impose a **total ordering** on resource types; request in increasing order only (e.g. F(tape) = 1, F(disk) = 5, F(printer) = 12) | Programmers must follow the order |

Breaking circular wait by resource ordering is the most practical method.

Other OS strategies: **avoidance** (Banker's algorithm keeps the system in a safe state), **detection and recovery** (wait-for graph / detection algorithm, then abort processes or preempt resources), or **ignoring** the problem (ostrich approach used by most OSes).$a8064f77f$, $addee3747$List all four Coffman conditions, then for each give a prevention rule with its drawback; resource ordering for circular wait is a must.$addee3747$, $a2d3c2a94$[{"point": "Four conditions", "marks": 2}, {"point": "Prevention for each condition", "marks": 2.5}, {"point": "Other strategies", "marks": 0.5}]$a2d3c2a94$::jsonb, 5, $aebcbcea4$written$aebcbcea4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7dfad125$259d1454-5887-4e5c-bc78-c1cf0871be55$a7dfad125$::uuid, $aa294581f$**Answer: (D) II and IV.**

**Non-preemptive SJF** and **FCFS** never take the CPU away from a running process; the CPU changes hands only when a process **terminates or blocks voluntarily**, so no preemptive (forced) context switch occurs. **Round Robin** switches at every quantum expiry and any **preemptive** policy switches on preemption.$aa294581f$, $a55ca3539$Identify the non-preemptive policies; they switch only when a process finishes or blocks.$a55ca3539$, null, 2, $a22d47aea$written$a22d47aea$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a69bc52a4$7edea28f-cd72-4e78-b67d-fd2e8d167244$a69bc52a4$::uuid, $adb81870e$**Answer: (C) 31, 8.**

The loop runs while i < j: (i, j) = (1, 7), (2, 6), (3, 5); at (4, 4) it stops. So **3 forks** in the loop:
```
After loop: 2^3 = 8 processes  -> "Welcome" printed 8 times
Then fork(); fork();  -> 8 x 2^2 = 32 processes in total
Child processes = 32 - 1 = 31
```$adb81870e$, $a7977b3d4$Count loop iterations first; n forks give 2^n processes and 2^n − 1 children; printf runs once per process existing at that point.$a7977b3d4$, null, 2, $ad858dd65$written$ad858dd65$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad50f76b5$a4ba4954-4139-4f10-9442-58cac6944c6d$ad50f76b5$::uuid, $ae0c6ef19$**Answer: (C) 7, 4.**

```
fork();  fork();        -> 2^2 = 4 processes
printf("Welcome");      -> printed 4 times
fork();                 -> 4 x 2 = 8 processes in total
Child processes = 8 - 1 = 7
```$ae0c6ef19$, $acedfcca1$Only processes that exist when printf runs print; forks after it add children but no output.$acedfcca1$, null, 2, $afe9f3d75$written$afe9f3d75$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4e39248$dda50395-051d-41e4-9e57-2a3afd85f7af$ae4e39248$::uuid, $a89b7f2d5$**Answer: (B) I and III.**

- **I. True:** in SRTF, a long process can starve if shorter processes keep arriving.
- **II. False:** preemptive algorithms such as preemptive priority and SRTF can cause starvation.
- **III. True:** RR gives each process a turn within (n − 1) × q, so its response time is better than FCFS, where a short job may wait behind a long one (convoy effect).$a89b7f2d5$, $af8f866eb$Judge each statement with a one-line reason; II is false because preemption alone does not prevent starvation.$af8f866eb$, null, 2, $ad96fcb9d$written$ad96fcb9d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a635e7bf8$af56e613-08a8-4cc4-b9f3-f3a8bd09194d$a635e7bf8$::uuid, $a945032a1$**Thrashing** is a condition in which a process (or the whole system) spends **more time paging than executing**. It occurs when processes do not have enough frames for their **working sets** (the pages actively in use): every fault replaces a page that is needed again soon, causing another fault.

**Cycle that causes it:** CPU utilisation drops (processes wait on paging) → the OS raises the degree of multiprogramming → each process gets even fewer frames → more faults → utilisation falls further.

```
CPU utilisation
   ^        ____
   |      /     \
   |    /        \   <- thrashing
   |  /           \
   +----------------->  degree of multiprogramming
```

### Detection
- **CPU utilisation is low while the paging device (disk) is very busy** and the page-fault queue is long.
- **Page-fault frequency (PFF)** of processes exceeds an upper threshold.
- Working-set monitoring: the sum of working-set sizes D = Σ WSS<sub>i</sub> exceeds the total number of frames m.

### Recovery / control
1. **Reduce the degree of multiprogramming:** suspend (swap out) one or more processes and give their frames to the others.
2. **Working-set model:** allocate each process enough frames for its working set (window Δ); if D > m, suspend a process.
3. **PFF control:** if a process's fault rate is above the upper bound, give it more frames; if below the lower bound, take frames away; if no free frames are available, suspend a process.
4. Use **local replacement** so a thrashing process cannot steal frames from others (limits the spread, does not cure it).
5. Long-term: add more physical memory.$a945032a1$, $a27903c2f$Define thrashing, then give a detection signal (low CPU use with high paging/PFF) and remedies (working set, PFF, reduce multiprogramming).$a27903c2f$, $a71dcd801$[{"point": "Definition and cause", "marks": 1.5}, {"point": "Detection", "marks": 1.5}, {"point": "Recovery/prevention techniques", "marks": 2}]$a71dcd801$::jsonb, 5, $a107a28d7$written$a107a28d7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2932d7c7$aff15cef-7170-4e83-95e5-da5488b4ada2$a2932d7c7$::uuid, $ad57237b4$A **Translation Look-aside Buffer (TLB)** is a small, fast, **associative (content-addressable) hardware cache** in the MMU that stores **recently used page-table entries**. Since the page table lives in main memory, every reference would otherwise need two memory accesses; the TLB removes the page-table access for most references.

**Contents of each TLB entry:**
| Field | Purpose |
|---|---|
| **Page number (key/tag)** | Compared in parallel with the page number of the address. |
| **Frame number (value)** | Physical frame that holds the page. |
| **Valid bit** | Entry is in use. |
| **Protection bits** | Read/write/execute permissions checked on access. |
| **ASID (address-space identifier)** | Identifies the process, so the TLB need not be flushed on every context switch. |
| Dirty / reference bits (some designs) | Help page replacement. |

![Paging hardware with TLB](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736202/focus_fox/pyq_answers/operating_systems/aff15cef-1.png)
*Paging hardware with TLB*

**Operation:**
1. The CPU generates (p, d). The page number p is presented to **all TLB entries at once**.
2. **TLB hit:** the frame number f is output immediately; physical address = (f, d).
3. **TLB miss:** the page table in memory is accessed to get f; the (p, f) pair is loaded into the TLB, replacing an entry (LRU, random, round robin). Some entries can be **wired down** (e.g. kernel pages).

**Performance:** hit ratio h, TLB search ε, memory access m:
$$EAT = h(\varepsilon + m) + (1 - h)(\varepsilon + 2m)$$
> **Example:** h = 0.8, ε = 20 ns, m = 100 ns: EAT = 0.8 × 120 + 0.2 × 220 = 140 ns (vs 200 ns without TLB).$ad57237b4$, $a2de1f388$Show the TLB in the paging-hardware diagram, list entry fields (page no., frame no., valid, protection, ASID) and give the EAT formula.$a2de1f388$, $aaa5b406c$[{"point": "Definition and purpose", "marks": 1}, {"point": "Entry contents", "marks": 1.5}, {"point": "Diagram and hit/miss operation", "marks": 2}, {"point": "EAT", "marks": 0.5}]$aaa5b406c$::jsonb, 5, $a8a38afe3$written$a8a38afe3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7ced2841$b7c45fbf-c11b-40e6-a17b-1a2d28d14d48$a7ced2841$::uuid, $a22745c72$![Internal vs external fragmentation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736215/focus_fox/pyq_answers/operating_systems/b7c45fbf-1.png)
*Internal vs external fragmentation*

**Internal fragmentation:** unused memory **inside** an allocated region, because the region given is larger than the request (allocation in fixed-size units). Example: a 18 KB process in a 20 KB partition wastes 2 KB.

**External fragmentation:** free memory exists **outside** allocated regions, enough in total for a request, but broken into small **non-contiguous holes**, so the request cannot be satisfied. Example: holes of 30 KB and 20 KB cannot hold a 40 KB process.

| Internal | External |
|---|---|
| Waste inside allocated blocks | Waste between allocated blocks |
| Caused by fixed-size allocation units | Caused by variable-size allocation and deallocation |
| Cured by smaller units | Cured by compaction or non-contiguous allocation (paging) |

### (i) Base/limit registers with static (fixed) partitioning
**Internal fragmentation** is the main issue: each process occupies a whole fixed partition, and the unused part of the partition cannot be given to anyone else. (Some partitions may also be left unused if no waiting process fits, but the dominant waste is internal.)

### (ii) Base/limit registers with dynamic partitioning
**External fragmentation** is the main issue: each process gets exactly the memory it requests (no internal waste), but as processes come and go, free memory is broken into scattered holes. Compaction (possible because base registers allow relocation) can fix it at a cost.$a22745c72$, $ae348b5e3$Define both with an example, then match static partitioning → internal and dynamic partitioning → external.$ae348b5e3$, $afb878ac3$[{"point": "Definitions/differences", "marks": 2}, {"point": "(i) static partitioning: internal", "marks": 1.5}, {"point": "(ii) dynamic partitioning: external", "marks": 1.5}]$afb878ac3$::jsonb, 5, $a020136d1$written$a020136d1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad344db53$61cc20fe-dc06-417a-9bea-0b5bc74cdd78$ad344db53$::uuid, $ae49a6385$**Given:** page size = 512 B = 2<sup>9</sup> → 9-bit offset. Virtual space 64 KB = 2<sup>16</sup> → 128 pages; physical space 4 KB → 8 frames.

Page table: 0→0, 3→1, 7→2, 4→3, 10→4, 12→5, 30→6, 31→7 (all other pages are not in memory).

```
page   = virtual address div 512
offset = virtual address mod 512
physical address = frame x 512 + offset
```

| Virtual address | Page = VA div 512 | Offset = VA mod 512 | In page table? | Result |
|---|---|---|---|---|
| 24 | 0 | 24 | Yes → frame 0 | 0 × 512 + 24 = **24** |
| 3784 | 7 (7 × 512 = 3584) | 200 | Yes → frame 2 | 2 × 512 + 200 = **1224** |
| 10250 | 20 (20 × 512 = 10240) | 10 | **No** | **Page fault** |
| 30780 | 60 (60 × 512 = 30720) | 60 | **No** | **Page fault** |

### (i) Page faults
Virtual addresses **10250** (page 20) and **30780** (page 60) generate page faults.

### (ii) Main-memory addresses
- 24 → **24**
- 3784 → **1224**$ae49a6385$, $a43c959ce$Divide by the page size to get page and offset, look up the frame, and compute frame × 512 + offset; any page missing from the table is a fault.$a43c959ce$, $a5e06d022$[{"point": "Page/offset computation", "marks": 2}, {"point": "(i) faulting addresses", "marks": 1.5}, {"point": "(ii) physical addresses", "marks": 1.5}]$a5e06d022$::jsonb, 5, $a4b8f09e2$written$a4b8f09e2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3f0430bd$8db016e1-062a-4748-a7b7-c49ec62a31ae$a3f0430bd$::uuid, $a9e4393db$Reference string: 1, 2, 3, 2, 4, 1, 3, 2, 4, 1. Frames = 3, initially empty.

### LRU
| Ref | 1 | 2 | 3 | 2 | 4 | 1 | 3 | 2 | 4 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 4 | 4 | 4 | 2 | 2 | 2 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 3 | 3 | 3 | 1 |
| F2 |  |  | 3 | 3 | 3 | 1 | 1 | 1 | 4 | 4 |
| F/H | **F** | **F** | **F** | H | **F** | **F** | **F** | **F** | **F** | **F** |

**LRU = 9 faults**

### FIFO
| Ref | 1 | 2 | 3 | 2 | 4 | 1 | 3 | 2 | 4 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 4 | 4 | 4 | 4 | 4 | 4 |
| F1 |  | 2 | 2 | 2 | 2 | 1 | 1 | 1 | 1 | 1 |
| F2 |  |  | 3 | 3 | 3 | 3 | 3 | 2 | 2 | 2 |
| F/H | **F** | **F** | **F** | H | **F** | **F** | H | **F** | H | H |

**FIFO = 6 faults**

### Optimal
| Ref | 1 | 2 | 3 | 2 | 4 | 1 | 3 | 2 | 4 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F1 |  | 2 | 2 | 2 | 4 | 4 | 4 | 4 | 4 | 4 |
| F2 |  |  | 3 | 3 | 3 | 3 | 3 | 2 | 2 | 2 |
| F/H | **F** | **F** | **F** | H | **F** | H | H | **F** | H | H |

**OPTIMAL = 5 faults**

### Order (increasing page faults)
**OPTIMAL (5) < FIFO (6) < LRU (9)**

> **Note:** LRU is usually better than FIFO, but for this string LRU keeps evicting exactly the page needed next, so it does worst.$a9e4393db$, $a4b978922$Trace all three algorithms with frame tables; check that Optimal has the fewest faults before writing the order.$a4b978922$, $a0be12776$[{"point": "LRU trace and count", "marks": 1.5}, {"point": "FIFO trace and count", "marks": 1.5}, {"point": "Optimal trace and count", "marks": 1.5}, {"point": "Correct ordering", "marks": 0.5}]$a0be12776$::jsonb, 5, $a68102823$written$a68102823$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7d9a3e8b$9af537d3-6baf-477f-976f-313cbd343dc7$a7d9a3e8b$::uuid, $a12b206a3$Free list (start: size): **100: 50, 200: 150, 450: 600, 1200: 400**. Requests in order: 25, 100, 250, 200, 100, 150. Each request takes the lower part of the chosen hole; the rest stays free.

### (i) First fit
| Request | Hole used | Allocated at | Free list after |
|---|---|---|---|
| 25 | 100:50 | 100 | 125:25, 200:150, 450:600, 1200:400 |
| 100 | 200:150 | 200 | 125:25, 300:50, 450:600, 1200:400 |
| 250 | 450:600 | 450 | 125:25, 300:50, 700:350, 1200:400 |
| 200 | 700:350 | 700 | 125:25, 300:50, 900:150, 1200:400 |
| 100 | 900:150 | 900 | 125:25, 300:50, 1000:50, 1200:400 |
| 150 | 1200:400 | 1200 | 125:25, 300:50, 1000:50, 1350:250 |

**Final list: 125:25, 300:50, 1000:50, 1350:250**

### (ii) Best fit
| Request | Hole used | Allocated at | Free list after |
|---|---|---|---|
| 25 | 100:50 | 100 | 125:25, 200:150, 450:600, 1200:400 |
| 100 | 200:150 | 200 | 125:25, 300:50, 450:600, 1200:400 |
| 250 | 1200:400 | 1200 | 125:25, 300:50, 450:600, 1450:150 |
| 200 | 450:600 | 450 | 125:25, 300:50, 650:400, 1450:150 |
| 100 | 1450:150 | 1450 | 125:25, 300:50, 650:400, 1550:50 |
| 150 | 650:400 | 650 | 125:25, 300:50, 800:250, 1550:50 |

**Final list: 125:25, 300:50, 800:250, 1550:50**

### (iii) Worst fit
| Request | Hole used | Allocated at | Free list after |
|---|---|---|---|
| 25 | 450:600 | 450 | 100:50, 200:150, 475:575, 1200:400 |
| 100 | 475:575 | 475 | 100:50, 200:150, 575:475, 1200:400 |
| 250 | 575:475 | 575 | 100:50, 200:150, 825:225, 1200:400 |
| 200 | 1200:400 | 1200 | 100:50, 200:150, 825:225, 1400:200 |
| 100 | 825:225 | 825 | 100:50, 200:150, 925:125, 1400:200 |
| 150 | 1400:200 | 1400 | 100:50, 200:150, 925:125, 1550:50 |

**Final list: 100:50, 200:150, 925:125, 1550:50**

### External fragmentation
All six requests are satisfied by every algorithm, so no request fails. In each case **375 words** remain free, but split into four non-contiguous holes:
- First fit: largest hole 250, so a request of, say, 300 would fail although 375 words are free: **external fragmentation**.
- Best fit: largest hole 250, same situation; it also leaves small slivers (25, 50).
- Worst fit: largest hole 150, so it is the most fragmented here (any request > 150 fails).$a12b206a3$, $ad2b9cb4e$Keep the free list (start, size) after every request; then state whether any request failed and what the leftover holes imply for fragmentation.$ad2b9cb4e$, $ad413330f$[{"point": "First fit", "marks": 1.5}, {"point": "Best fit", "marks": 1.5}, {"point": "Worst fit", "marks": 1.5}, {"point": "External fragmentation comment", "marks": 0.5}]$ad413330f$::jsonb, 5, $a0a90dc10$written$a0a90dc10$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d57ddb0$3a1c94e8-d860-42f6-971e-17b365b731ef$a6d57ddb0$::uuid, $ad5c65790$### Polling (programmed I/O / busy waiting)
The CPU **repeatedly reads the device's status register** (busy bit) until the device is ready, then transfers the data.
```
while (device.busy) ;      // busy-wait
write data; set command-ready; ...
```

### Interrupt-driven I/O
The CPU issues the I/O command and **continues with other work**. When the device finishes, the controller raises an **interrupt**; the CPU saves state, runs the **interrupt handler** (found via the interrupt vector), then resumes.

| Point | Polling | Interrupt-driven |
|---|---|---|
| CPU during I/O | Busy-waits checking status | Free to run other processes |
| Overhead per event | Few instructions per check (read, test, branch) | Interrupt latency + context save/restore |
| Efficiency for slow devices | Wastes many CPU cycles | Efficient |
| Response to very fast devices | Very fast, no interrupt cost | Interrupt overhead may dominate |
| Complexity | Simple | Needs interrupt controller, handlers, priorities |

### When to favour each
- **Polling** is better when the device is **very fast** or the wait is expected to be **very short** (e.g. a high-speed network card under heavy load, a controller that is ready within a few cycles), when events are frequent and predictable, or in simple embedded systems without interrupt support. Here the cost of an interrupt would exceed a few status checks.
- **Interrupts** are better for **slow or unpredictable devices** (keyboard, mouse, disk, printer) where the CPU would otherwise waste a long time busy-waiting, and in multiprogrammed systems where the CPU can run other processes.
- Hybrid: some systems switch from interrupts to polling under heavy load (e.g. Linux NAPI for networking).$ad5c65790$, $ae17592aa$Contrast CPU usage during the wait and per-event overhead, then give one concrete situation for each technique.$ae17592aa$, $a5765f29d$[{"point": "Polling explained", "marks": 1}, {"point": "Interrupt-driven I/O explained", "marks": 1}, {"point": "Comparison", "marks": 1.5}, {"point": "When to favour each", "marks": 1.5}]$a5765f29d$::jsonb, 5, $a29d48bf3$written$a29d48bf3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a703096e3$937f0f11-de08-46d9-8763-2402af3354e4$a703096e3$::uuid, $a4fdfa604$![Combined (UNIX) i-node scheme](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736170/focus_fox/pyq_answers/operating_systems/937f0f11-1.png)
*Combined (UNIX) i-node scheme*

In the **combined scheme**, the i-node holds (for example) 12 direct pointers, plus one single, one double and one triple indirect pointer. With 4 KB blocks and 4-byte pointers (1024 pointers per block):
```
Direct          : 12 blocks                = 48 KB
Single indirect : 1024 blocks              = 4 MB
Double indirect : 1024^2 blocks            = 4 GB
Triple indirect : 1024^3 blocks            = 4 TB
Total           ~ 4 TB (dominated by triple indirect)
```
A scheme using **only triple indirect blocks** gives almost the same maximum size (about 4 TB). So why not use only triple indirect?

### Reason: access time (number of disk reads per data block)
| Pointer type | Extra index-block reads before the data block | Disk reads to get one data block |
|---|---|---|
| Direct | 0 | 1 |
| Single indirect | 1 | 2 |
| Double indirect | 2 | 3 |
| Triple indirect | 3 | **4** |

- **Most files are small.** With direct pointers, a small file (≤ 48 KB here) is read with **one disk access per block**, with no index blocks at all.
- With triple indirect only, **every** block of **every** file, even a 1-byte file, needs **three extra index-block reads**: up to 4× slower access.
- **Space overhead:** a tiny file would need **three index blocks** (12 KB) to store one data block (4 KB); the combined scheme needs none.
- Medium files use single/double indirection with fewer extra reads; only the rare huge files pay for triple indirection.

So the combined scheme gives **fast access and low overhead for the common case (small files)** while still allowing **very large files**: the best of both.$a4fdfa604$, $af5552f5c$Argue from the number of disk accesses per data block (1 for direct vs 4 for triple indirect) and from the fact that most files are small.$af5552f5c$, $adbbc9c55$[{"point": "Description of combined scheme with diagram", "marks": 1.5}, {"point": "Max size comparison", "marks": 1}, {"point": "Access-time argument", "marks": 1.5}, {"point": "Space overhead / small files argument", "marks": 1}]$adbbc9c55$::jsonb, 5, $a850327b1$written$a850327b1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a513011e7$d0aa35c6-5db8-4222-9a35-e6ab8af010a9$a513011e7$::uuid, $a681315b0$**Given:** tracks 0–199, head at **143**. Requests: 86, 147, 91, 177, 94, 150, 102, 175, 130.

### (i) FCFS
Order: 143 → 86 → 147 → 91 → 177 → 94 → 150 → 102 → 175 → 130
```
57 + 61 + 56 + 86 + 83 + 56 + 48 + 73 + 45 = 565
```
**Total head movement (FCFS) = 565 tracks**

![FCFS head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736249/focus_fox/pyq_answers/operating_systems/d0aa35c6-1.png)
*FCFS head movement*

### (ii) SSTF
From 143 the nearest is 147 (4), then 150 (3); from 150, 130 (20) is nearer than 175 (25); then downward 102, 94, 91, 86; finally 175, 177.

Order: 143 → 147 → 150 → 130 → 102 → 94 → 91 → 86 → 175 → 177
```
4 + 3 + 20 + 28 + 8 + 3 + 5 + 89 + 2 = 162
```
**Total head movement (SSTF) = 162 tracks**

![SSTF head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736251/focus_fox/pyq_answers/operating_systems/d0aa35c6-2.png)
*SSTF head movement*

### Pros and cons
| Algorithm | Pros | Cons |
|---|---|---|
| FCFS | Simple; **fair**; no starvation | Large total seek (wild swings, here 565); poor throughput |
| SSTF | Much lower seek time and higher throughput (here 162) | May cause **starvation** of far requests; not optimal; overhead of finding the nearest request |$a681315b0$, $ae87cca77$Show the nearest-request choice at the 150 step (130 vs 175), and list fairness vs starvation as the key pro/con.$ae87cca77$, $ac4bd579b$[{"point": "FCFS order and total", "marks": 1.5}, {"point": "SSTF order and total", "marks": 2}, {"point": "Pros and cons", "marks": 1.5}]$ac4bd579b$::jsonb, 5, $a521f87d5$written$a521f87d5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae74b36da$16b54723-c899-4c6a-86a1-94a98b3e344c$ae74b36da$::uuid, $ab4328c3d$A **buffer** is a memory area that stores data **while it is being transferred** between two devices or between a device and an application. **Buffering** is a service of the kernel I/O subsystem.

### Why buffering is required
1. **Speed mismatch** between producer and consumer of data. Example: a modem receives data slowly; it is accumulated in a buffer and written to disk in one fast operation. **Double buffering**: while one buffer is being filled by the device, the other is written to disk, decoupling the two.
2. **Data-transfer size mismatch:** e.g. network packets are fragmented on sending and reassembled in buffers on receipt.
3. **Copy semantics:** when an application calls `write()`, the kernel copies the data to a kernel buffer, so later changes by the application do not affect the data being written.

**Types:** single buffering, double buffering, circular buffering.

### Case where buffering is an advantage
**Writing a file to disk:** the application's `write()` returns as soon as data is copied to a kernel buffer; the disk write happens later in large blocks. The process continues immediately, and many small writes are combined into fewer disk operations (higher throughput). Similarly, reading ahead into buffers speeds up sequential reads.

### Case where buffering is a disadvantage
- **Extra copying and memory:** data is copied user → kernel buffer → device, which costs CPU time and memory; for very large transfers (e.g. multimedia streaming, databases that manage their own cache) this double copy and double caching wastes resources.
- **Reliability / consistency:** data acknowledged as "written" may still sit in a volatile buffer; if the system crashes before it is flushed, the data is **lost** (e.g. a bank transaction). Such applications use synchronous/unbuffered writes (`fsync`, `O_DIRECT`).
- **Latency for interactive I/O:** buffering terminal output line-by-line can delay prompts until a newline is sent.$ab4328c3d$, $aed5e7d11$Give the three reasons (speed mismatch, size mismatch, copy semantics) and one concrete advantage and one disadvantage case.$aed5e7d11$, $a74ba86e8$[{"point": "Definition", "marks": 1}, {"point": "Reasons for buffering", "marks": 2}, {"point": "Advantage case", "marks": 1}, {"point": "Disadvantage case", "marks": 1}]$a74ba86e8$::jsonb, 5, $ac85eb364$written$ac85eb364$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6b65437b$eff5046a-13ab-4b97-ae52-656e2b2e4441$a6b65437b$::uuid, $a65d9b419$An **access matrix** is the abstract **model of protection** that specifies which **domains** (users, processes) may perform which **operations** on which **objects** (files, devices, memory segments, other domains).

### The model
- **Rows** = protection domains D<sub>1</sub> ... D<sub>n</sub>; **columns** = objects O<sub>1</sub> ... O<sub>m</sub>.
- **Entry access(i, j)** = the set of rights (read, write, execute, print, ...) that a process executing in D<sub>i</sub> has on O<sub>j</sub>.
- **Rule:** a process in D<sub>i</sub> may perform operation *op* on O<sub>j</sub> **only if op ∈ access(i, j)**; otherwise a protection violation is raised.

| Domain \ Object | F1 | F2 | F3 | Laser printer | D1 | D2 |
|---|---|---|---|---|---|---|
| D1 | read | | read | | | switch |
| D2 | | | | print | | |
| D3 | | read | execute | | | |
| D4 | read, write | | read, write | | switch | |

### Controlled changes to the matrix (dynamic protection)
- **switch:** domains are also objects; `switch` ∈ access(i, j) lets a process move from D<sub>i</sub> to D<sub>j</sub>.
- **copy** (written `R*`): a right marked with `*` can be copied to other domains in the same column (transfer or limited copy variants).
- **owner:** the owner of O<sub>j</sub> can add/remove any right in column j.
- **control:** applies to domain objects; lets D<sub>i</sub> remove rights from row j.

### Implementation
1. **Global table** of ⟨domain, object, rights-set⟩ triples (large, no grouping).
2. **Access list** for each object (a column, empty entries dropped), e.g. file ACLs.
3. **Capability list** for each domain (a row); capabilities are protected tickets.
4. **Lock–key** mechanism: objects have locks, domains have keys.

**Advantage:** the access matrix separates **mechanism** (the OS checks each access against the matrix) from **policy** (users/administrators decide the entries).$a65d9b419$, $a57594e89$Draw a matrix with a switch column, explain the special rights (copy, owner, control) and list the four implementations.$a57594e89$, $a220a5ee0$[{"point": "Definition: domains, objects, rights", "marks": 1.5}, {"point": "Example matrix and access rule", "marks": 1.5}, {"point": "Special rights", "marks": 1}, {"point": "Implementation", "marks": 1}]$a220a5ee0$::jsonb, 5, $a65fc5e6a$written$a65fc5e6a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9616938e$3818efa7-6394-49a1-8ee6-c166ef8fa806$a9616938e$::uuid, $a89ab9322$**Answer: (C) II, III and IV only.**

| Statement | True? | Reason |
|---|---|---|
| I. FCFS is better in average waiting time | No | SJF is optimal; FCFS suffers the convoy effect. |
| II. Priority scheduling may cause starvation | Yes | Low-priority processes may wait indefinitely (fixed by aging). |
| III. RR better than FCFS in response time | Yes | Every process runs within (n − 1)q. |
| IV. SJF causes starvation | Yes | Long jobs can be postponed indefinitely by short ones. |$a89ab9322$, $adb258409$Check each statement separately with a one-line reason.$adb258409$, null, 2, $a219fe841$written$a219fe841$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b95c180$8cf946ef-3098-4ad5-94b2-7cdfc939ca95$a1b95c180$::uuid, $ab4d60097$**Answer: (C) The algorithm is equivalent to largest-remaining-time-first.**

Priority is directly proportional to the **remaining burst time**, so the process with the **largest remaining time** always has the highest priority. Since priorities are re-evaluated at every execution step, the scheduler keeps choosing the process with the longest remaining time: that is **Longest Remaining Time First (LRTF)**. All processes reach the end together, in a round-robin-like interleaving only once their remaining times become equal.

> **Note:** If priority were proportional to **waiting time** (the GATE variant), the answer would be round robin.$ab4d60097$, $aafb5e3d3$Map "priority ∝ remaining time" directly to the algorithm that picks the largest remaining time.$aafb5e3d3$, null, 2, $ae3fd0271$written$ae3fd0271$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a507bb073$b13b1b1b-2d3c-4872-9f8c-6cf1509265ee$a507bb073$::uuid, $a4fbd6237$**Answer: (A) FCFS: P1, P2, P3; RR: P1, P2, P3.**

**FCFS:** P1 0–5, P2 5–9, P3 9–12, so P1 → P2 → P3.

**RR (q = 2):**
```
P1 0-2, P1 2-4   (no one else has arrived at t = 2)
t = 4: queue [P2 (arrived 3), P3 (arrived 4), P1]
P2 4-6, P3 6-8, P1 8-9 (P1 done at 9)
P2 9-11 (P2 done at 11), P3 11-12 (P3 done at 12)
```
Completion order in RR: **P1 (9), P2 (11), P3 (12)**.$a4fbd6237$, $a0d188e8f$Draw a quick Gantt chart for RR with the ready queue; completion order is read off the finishing times.$a0d188e8f$, null, 2, $a633ac665$written$a633ac665$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9e8adb3b$f694cea8-efb8-4c18-9025-039fab16c100$a9e8adb3b$::uuid, $aafa11e0e$**Answer: (B) 6 units.**

SRTF with ties broken in favour of the **higher process id**:
- t = 0: P1 (6) runs.
- t = 1: P2 (3) arrives; P1 has 5 left, so P2 preempts.
- t = 2: P3 (2) arrives; P2 has 2 left: a tie, so **P3** (higher id) runs 2–4.
- P2 runs 4–6, then P1 runs 6–11.

| Process | Arrival | Completion | Turnaround |
|---|---|---|---|
| P1 | 0 | 11 | 11 |
| P2 | 1 | 6 | 5 |
| P3 | 2 | 4 | 2 |

Average turnaround time = (11 + 5 + 2)/3 = 18/3 = **6 units**.$aafa11e0e$, $ab5dd2e9f$Apply the stated tie-break rule at t = 2; that step decides the answer.$ab5dd2e9f$, null, 2, $a4140fceb$written$a4140fceb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a856b593f$27b042d4-d928-4f7c-8abc-b5281df60aed$a856b593f$::uuid, $add69b473$**Answer: (B) 6.**

B = 3. P1 runs two statements (`C = B − 1`, then `B = 2 * C`); P2 runs one (`B = 2 * B`). Taking each statement as atomic, P2 can run before, between or after P1's statements:

| Order | Computation | Final B |
|---|---|---|
| P2, P1, P1 | B = 6, C = 5, B = 10 | **10** |
| P1 (C = 2), P2 (B = 6), P1 (B = 4) | C = 2, B = 6, B = 4 | **4** |
| P1, P1, P2 | C = 2, B = 4, B = 8 | **8** |

Smallest = 4, largest = 10, difference = **6**. (Even at load/store level, where 6 also appears, the extremes stay 4 and 10.)$add69b473$, $ad3d03b54$Enumerate the three positions of P2's statement relative to P1's two statements.$ad3d03b54$, null, 2, $a1a8dbd4a$written$a1a8dbd4a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4d9f17d0$5bf5dbeb-3e41-45b0-a7ce-f42ecb1fad4e$a4d9f17d0$::uuid, $a210efb93$**Answer: (B) 2.**

B = 5. Positions of P2's statement relative to P1's two statements (each statement atomic):

| Order | Computation | Final B |
|---|---|---|
| P2, P1, P1 | B = 10, C = 9, B = 18 | **18** |
| P1 (C = 4), P2 (B = 10), P1 (B = 8) | | **8** |
| P1, P1, P2 | C = 4, B = 8, B = 16 | **16** |

Possible values {8, 16, 18}: GCD(8, 16, 18) = **2**. (If load/store interleaving is also considered, 10 is possible; the GCD is still 2.)$a210efb93$, $ab6c1a8cb$List all final values first; every value is even, and 18 is not divisible by 4, so the GCD is 2.$ab6c1a8cb$, null, 2, $a3bd27da7$written$a3bd27da7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a732cefe9$74b9d527-a2e7-4440-a1bf-ed8a3bc74edb$a732cefe9$::uuid, $af69061c5$**Answer: (C) 42.**

B = 5, each statement atomic:
- P2 first: B = 10 → C = 9 → B = **18**
- P2 between: C = 4 → B = 10 → B = 2 × 4 = **8**
- P2 last: C = 4 → B = 8 → B = **16**

Sum of all possible values = 18 + 8 + 16 = **42**.

> **Note:** If the statements are broken into load/store steps, P2 could also produce 10 (it reads 5, P1 finishes, P2 writes 10), giving a sum of 52 (option D). The expected answer treats each statement as atomic.$af69061c5$, $afb773843$Enumerate the three interleavings at statement level and add the distinct results.$afb773843$, null, 2, $a3b189466$written$a3b189466$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abc5ca547$d2e41a38-33ef-432d-a2a7-d933fa4e0197$abc5ca547$::uuid, $aeb529886$**Answer: (B) 22.**

B = 3, each statement atomic:
- P2 first: B = 6 → C = 5 → B = **10**
- P2 between: C = 2 → B = 6 → B = 2 × 2 = **4**
- P2 last: C = 2 → B = 4 → B = **8**

Sum of possible values = 10 + 4 + 8 = **22**.

> **Note:** At load/store granularity the extra value 6 is also possible (sum 28, option D); the intended answer assumes atomic statements.$aeb529886$, $a61576d4f$Enumerate the three statement-level interleavings and sum the distinct values.$a61576d4f$, null, 2, $acca50fc3$written$acca50fc3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a073f46b9$054e9db4-a047-49b7-98ec-1ab9bbe80239$a073f46b9$::uuid, $a65573d14$**Answer: (A) Deadlock will not occur.**

Draw the RAG / check availability:
- R4 has 3 instances and **none is held**, so P3's request for R4 is granted immediately.
- P3 finishes and releases **R3** → P2's request for R3 is granted; P2 finishes and releases R1 and R2.
- P1 then gets **R1** and finishes.

Safe completion order **P3 → P2 → P1**; there is no cycle that cannot be broken. (C) is false (R4 is free) and (D) is false (both R2 instances are allotted, to P1 and P2).$a65573d14$, $a045a1562$Look for a process whose request can be met right now (P3 needs free R4) and continue the chain.$a045a1562$, null, 2, $aeac44ab0$written$aeac44ab0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6f086e2b$474e671e-5620-44ce-aff0-50603d19ca2f$a6f086e2b$::uuid, $ae8bc6d82$**Answer: (C) 4.**

Worst case: each process holds 1 printer and waits for its 2nd. Deadlock is impossible if, even then, one printer is left over:
```
n x (2 - 1) + 1 <= 5   ->   n <= 4
```
With n = 4: 4 printers held, 1 free, so one process completes and releases its printers. With n = 5, all 5 printers can be held one each and every process waits: deadlock.$ae8bc6d82$, $aea26d223$Use n(max − 1) + 1 ≤ total resources.$aea26d223$, null, 2, $afd22cfe3$written$afd22cfe3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a45128afb$70bf9e66-f38a-47b0-b431-dc1260505002$a45128afb$::uuid, $ab4747217$**Answer: (A) 7.**

Let the initial value be S. After 22 P and 14 V operations, the net value would be S − 22 + 14 = S − 8. A P operation **must remain blocked** if this is negative:
```
S - 8 < 0  ->  S < 8  ->  largest S = 7
```
With S = 8 or more, an ordering exists in which no P stays blocked.$ab4747217$, $a0ff35fd5$Net change = V − P; at least one P blocks if the initial value is less than P − V.$a0ff35fd5$, null, 2, $ab84bccf8$written$ab84bccf8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab8ca6576$b68647d3-b013-430e-87d1-039ade17c39d$ab8ca6576$::uuid, $aa822383c$**Answer: (D) 14.**

Worst case: each process holds one less than its peak and waits:
```
(4 - 1) + (5 - 1) + (7 - 1) = 3 + 4 + 6 = 13 resources held, all waiting
```
One more resource lets one process reach its peak, finish and release everything:
```
m = 13 + 1 = 14
```$aa822383c$, $a3b57d69d$Sum (peak − 1) over all processes, then add 1.$a3b57d69d$, null, 2, $a6e0fa599$written$a6e0fa599$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa5b71cbd$0f14cfec-07f7-46ff-a5ef-70a0e8f3453c$aa5b71cbd$::uuid, $a084fff65$**Answer: (A) 8.**
```
Page size 4 KB = 2^12 -> offset = 12 bits
Physical address 28 bits -> frame number = 28 - 12 = 16 bits
PTE = 24 bits -> bits left for protection etc. = 24 - 16 = 8 bits
```$a084fff65$, $aede2203a$Frame-number bits = physical-address bits − offset bits; the rest of the PTE is free for control bits.$aede2203a$, null, 2, $af36c079e$written$af36c079e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acabda708$32fc78f1-82c5-4001-935a-c4d2a30f1664$acabda708$::uuid, $aa79bc8a6$**Answer: (B) 5 MB.**
```
Entries = 2^32 / 2^12 = 2^20
Entry size = 40 bits = 5 bytes
Page table = 2^20 x 5 B = 5 MB
```$aa79bc8a6$, $a0bce13bc$Number of entries = virtual address space / page size; convert the PTE size to bytes.$a0bce13bc$, null, 2, $ac7555278$written$ac7555278$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa33ada57$45ab3e10-bb08-4b06-a4ec-315ed174fa8e$aa33ada57$::uuid, $aebf58134$**Answer: (B) 5.**

Frames 0–7 are filled in order by the first 8 distinct pages: 4 (f0), 3 (f1), 25 (f2), 8 (f3), 19 (f4), 6 (f5), then 25 and 8 hit, 16 (f6), 35 (f7).

| Ref | Victim (LRU) | Frame |
|---|---|---|
| 45 | 4 | f0 |
| 22 | 3 | f1 |
| 8 | hit | |
| 3 | 19 (last used at ref 5) | f4 |
| 16, 25 | hits | |
| **7** | **6** (last used at ref 6) | **f5** |

When 7 arrives, last-use times are 45 (11), 22 (12), 25 (16), 8 (13), 3 (14), **6 (6)**, 16 (15), 35 (10). Page 6 is least recently used, so **page 7 goes into frame 5**.$aebf58134$, $a833b9b54$Keep the frame number of each page fixed and track last-use times; the victim's frame is the answer.$a833b9b54$, null, 2, $abeb6f2bc$written$abeb6f2bc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f144dda$c0ce5577-090b-4d53-b6e8-bfc5aa835429$a5f144dda$::uuid, $a948cb9b1$**Answer: (C) 8 MB.**
```
Pages   = 2^32 / 2^11 (2 KB) = 2^21
PTE     = 4 bytes
Table   = 2^21 x 4 B = 2^23 B = 8 MB
```$a948cb9b1$, $a542bd0ce$Entries × entry size; 2 KB = 2^11, so 21 bits of page number.$a542bd0ce$, null, 2, $af31aa160$written$af31aa160$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a412d4ba0$55e1386f-b3cc-4ca1-8f2b-3612cf569c35$a412d4ba0$::uuid, $a3264ba68$**Answer: (A)** The new hole created by best fit is never greater than the hole created by first fit.

Best fit chooses the **smallest hole that is big enough**, so the leftover (hole − process) is the **minimum possible** among all holes. Any other algorithm (first fit, next fit) picks some adequate hole whose leftover can only be equal or larger.
- (C) is false: next fit may pick a smaller or larger hole than first fit.
- (D) is false: worst fit leaves the **largest** leftover, never smaller than first fit's.

> **Note:** By the same argument (B) is also true; if one option must be chosen, (A) is the standard answer.$a3264ba68$, $aff2d1672$Best fit minimises the leftover; worst fit maximises it. Every option can be checked against these two facts.$aff2d1672$, null, 2, $ab087624c$written$ab087624c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a220429e9$82d4354f-e466-41bd-8ff4-3db04f7cf452$a220429e9$::uuid, $a05ff9b2a$**Answer: (B)** The new hole created by best fit is never greater than the hole created by first fit.

- Best fit picks the hole that leaves the **smallest** leftover, so its new hole ≤ first fit's new hole. "Never greater" is exactly right.
- (A) "always less" is false: first fit may happen to pick the same hole, giving an **equal** leftover.
- (C) worst fit ≥ first fit is also logically true (worst fit leaves the largest leftover).

> **Note:** Both (B) and (C) are valid statements; (B) is the expected answer.$a05ff9b2a$, $a5978c5fc$Watch the words "always less" versus "never greater": equality is possible.$a5978c5fc$, null, 2, $aad209716$written$aad209716$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8dfaa6b0$b20f284e-c0b0-4bda-8886-ff7e111679e0$a8dfaa6b0$::uuid, $ae420c12b$**Answer: (D) All of the above.**

- (A) "Best fit creates a greater hole than first fit": **not correct**; best fit's leftover is the minimum, so it is never greater.
- (B) "Worst fit always creates a greater hole than first fit": **not correct**; if first fit happens to select the largest hole, both leftovers are **equal**.
- (C) "First fit always creates the smallest hole": **not correct**; best fit creates the smallest.

All three statements are incorrect.$ae420c12b$, $abcdce3bc$Use: best fit gives the minimum leftover, worst fit the maximum, first fit anything in between (possibly equal).$abcdce3bc$, null, 2, $a9ad2270e$written$a9ad2270e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac936c263$61290810-2077-4696-91ef-5b3f6fee803f$ac936c263$::uuid, $a6e4e3d1d$**Answer: (C) 876 ms.**

FCFS from cylinder 20: 10, 22, 20, 2, 40, 6, 38.
```
|20-10| + |10-22| + |22-20| + |20-2| + |2-40| + |40-6| + |6-38|
= 10 + 12 + 2 + 18 + 38 + 34 + 32 = 146 cylinders

Seek time = 146 x 6 ms = 876 ms
```$a6e4e3d1d$, $ad56a979c$Sum the cylinder distances first, then multiply by the per-cylinder seek time.$ad56a979c$, null, 2, $a7918804a$written$a7918804a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4824ab9$84d5ca9c-49ce-4878-a59e-cf96593f43f3$ab4824ab9$::uuid, $a1576a295$```
Pointers per block = 512 / 4 = 128

Direct          = 8           blocks
Single indirect = 128         blocks
Double indirect = 128^2       = 16,384 blocks
Total           = 16,520 blocks

Max file size = 16,520 x 512 B = 8,458,240 B ≈ 8 MB
```
The maximum file size is **about 8 MB**. It is limited by the pointer structure, not by the 200 GB disk, so (D) is wrong. None of the listed values (16, 20, 32 MB) matches the calculation, so the correct choice is "none of these" (≈ 8 MB).

> **Note:** The options suggest the paper intended different figures (e.g. a larger block size); with the data as printed the answer is about 8 MB.$a1576a295$, $acdbee7ed$Compute pointers per block, then (direct + n + n²) × block size; the disk size is irrelevant.$acdbee7ed$, null, 2, $a699f17b5$written$a699f17b5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac89ca6a5$a414f883-2cef-4b68-a7d4-4cfae285a4f8$ac89ca6a5$::uuid, $ad345f7ae$**Answer: (A)** "An ISR is invoked on completion of I/O in synchronous I/O but not in asynchronous I/O" is **NOT true**.

In both synchronous and asynchronous I/O, the device raises an interrupt when the I/O completes and an **ISR runs** (so D is true). The difference is only what the process does meanwhile: in **synchronous** I/O the process blocks and is woken by the ISR (B true); in **asynchronous** I/O the process continues and is notified later (C true).$ad345f7ae$, $aa1d7ea91$Remember the ISR runs in both cases; only the behaviour of the calling process differs.$aa1d7ea91$, null, 2, $a455a5c6c$written$a455a5c6c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a36520b62$d6b13f55-c7d7-42a9-aaf2-2134d9f92d0c$a36520b62$::uuid, $a96c24167$**Answer: (A) Program-controlled I/O.**

In **programmed (program-controlled) I/O**, also called **polling**, the CPU repeatedly reads the device's **status flag/register** until the device is ready, then transfers the data itself. Memory-mapped and I/O-mapped refer to **how device registers are addressed**, not to how readiness is detected.$a96c24167$, $a36325db9$Polling = program-controlled I/O; memory-mapped vs I/O-mapped is an addressing choice.$a36325db9$, null, 2, $ac677f22a$written$ac677f22a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad3603bb4$32275ceb-6f06-4539-b29a-e6eb105bebf0$ad3603bb4$::uuid, $af22c75f9$**Context switching** is the act of **saving the state (context) of the currently running process and restoring the saved state of another process**, so the CPU can be switched from one process to another. The context is kept in the process's **PCB**: program counter, CPU registers, process state, memory-management information.

![Context switch from process to process](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736098/focus_fox/pyq_answers/operating_systems/32275ceb-1.png)
*Context switch from process to process*

P0 and P1 are **idle** while the OS is saving and reloading state; this interval is the context-switch time.

### Overheads involved
1. **Saving and restoring registers:** all general registers, PC, stack pointer, status word; more registers (e.g. floating point, vector) mean more time.
2. **Kernel execution:** mode switch user → kernel → user, running the scheduler, updating PCBs and queues.
3. **Memory-management switch:** load the new page-table base register; **flush the TLB** (unless ASIDs are used), so the new process initially suffers TLB misses.
4. **Cache and pipeline effects:** the cache holds the old process's data, so the new process suffers cache misses ("cold cache"); the CPU pipeline is drained.
5. **No useful work:** during the switch no user process runs, so it is **pure overhead**, typically a few microseconds; with a very small time quantum the overhead becomes a large fraction of CPU time.

> **Example:** quantum = 10 ms and switch = 0.1 ms → about 1% overhead; quantum = 1 ms → about 9% overhead.

**Reducing the overhead:** hardware with multiple register sets (just change a pointer), ASID-tagged TLBs, threads instead of processes (no address-space change), and a reasonable time quantum.$af22c75f9$, $a38ac207a$Draw the P0/OS/P1 sequence with "save state into PCB" and "reload state from PCB", then list the concrete overheads (registers, TLB flush, cache misses, scheduler run).$a38ac207a$, $a60cc97e2$[{"point": "Definition", "marks": 1}, {"point": "Sequence diagram", "marks": 1.5}, {"point": "Overheads explained", "marks": 2}, {"point": "Example/reduction", "marks": 0.5}]$a60cc97e2$::jsonb, 5, $a791c5307$written$a791c5307$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a53f19073$45f7ac81-3156-415c-b5ee-aba9a255fcad$a53f19073$::uuid, $a99e6923a$A **process** is a program in execution with its own address space and resources. A **thread** is the basic unit of CPU utilisation **within a process**: a single sequential flow of control with its own thread ID, program counter, register set and stack.

![Single-threaded and multithreaded processes](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736113/focus_fox/pyq_answers/operating_systems/45f7ac81-1.png)
*Single-threaded and multithreaded processes*

| Point | Process | Thread |
|---|---|---|
| Definition | Program in execution (heavyweight) | Unit of execution inside a process (lightweight) |
| Address space | Own, separate | Shared with the other threads of the process |
| Resources (code, data, files) | Own | Shared |
| Private state | PCB, memory, files, registers, stack | Only PC, registers, stack (TCB) |
| Creation / context switch | Slow, costly | Fast, cheap |
| Communication | Needs IPC (pipes, shared memory, messages) | Directly through shared variables |
| Protection | Isolated: one process cannot corrupt another | No isolation: one thread can corrupt another's data |
| Failure | Crash affects only that process | A crashing thread can bring down the whole process |

### Relationship between threads and processes
- A **process is the container** of resources (address space, files) and **threads are the units scheduled** on the CPU.
- Every process has **at least one thread** (the main thread); a multithreaded process has several threads sharing its resources.
- Threads cannot exist outside a process; when the process terminates, all its threads terminate.
- User threads of a process are mapped to kernel threads by the **many-to-one, one-to-one or many-to-many** model.$a99e6923a$, $a203a8d59$Use a table covering address space, resources, cost and communication, then state "a process contains one or more threads".$a203a8d59$, $a7e7a83a6$[{"point": "Differences", "marks": 3}, {"point": "Relationship", "marks": 1.5}, {"point": "Diagram", "marks": 0.5}]$a7e7a83a6$::jsonb, 5, $abf8f4272$written$abf8f4272$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ee383f9$db469c96-9f53-492b-bcaa-f937751050ae$a8ee383f9$::uuid, $a2d33db40$**Non-preemptive scheduling:** once a process gets the CPU, it keeps it until it **terminates or blocks** (switches to waiting) voluntarily. Scheduling decisions happen only at these two points. Examples: FCFS, SJF, non-preemptive priority.

**Preemptive scheduling:** the OS can **take the CPU away** from a running process, e.g. when its time quantum expires or a higher-priority / shorter process arrives. Decisions also happen on Running → Ready and Waiting → Ready transitions. Examples: Round Robin, SRTF, preemptive priority.

| Point | Preemptive | Non-preemptive |
|---|---|---|
| CPU released | By force (interrupt) or voluntarily | Only voluntarily (exit or I/O wait) |
| Response time | Good; suits interactive/time-sharing and real-time systems | Can be poor |
| Overhead | More context switches | Fewer context switches |
| Starvation | Possible for low-priority processes (fix: aging) | Possible for processes stuck behind long jobs |
| Shared data | Needs synchronisation (race conditions) | Simpler |
| Hardware | Needs a timer | No special hardware |

### Issue with non-preemptive scheduling
- A **long CPU-bound process can monopolise the CPU**: all other processes, even short or urgent ones, must wait (the **convoy effect** in FCFS). Average waiting time and response time become large.
- A process stuck in an **infinite loop** (or one that never blocks) can freeze the whole system.
- It is unsuitable for **time-sharing and real-time systems**, where response time and deadlines matter.

> **Example:** P1 (burst 24), P2 (3), P3 (3) arriving together under FCFS: average waiting time = (0 + 24 + 27)/3 = 17, whereas preemptive RR or SRTF gives much lower waiting for P2 and P3.$a2d33db40$, $a860edcf0$Define both, compare in a table, and name the convoy effect / CPU monopolisation as the issue with non-preemptive scheduling.$a860edcf0$, $a50c1fcc9$[{"point": "Definitions", "marks": 2}, {"point": "Comparison", "marks": 1.5}, {"point": "Issue with non-preemptive scheduling", "marks": 1.5}]$a50c1fcc9$::jsonb, 5, $ad27d558e$written$ad27d558e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a14999475$22b98ad7-0da5-4988-8308-0b836f066574$a14999475$::uuid, $a4cad5a12$> **Note:** N depends on the roll number. The solution is shown for a roll number ending in 0 or 5: **N = (0 % 5) + 2 = 2**, so P2 has burst 2 and P4 arrives at 2. Repeat the same steps with your own N.

| Process | Arrival | Burst |
|---|---|---|
| P1 | 0 | 3 |
| P2 | 1 | 2 |
| P3 | 4 | 4 |
| P4 | 2 | 2 |

### (a) SRTF
- t = 1: P2 (2) arrives; P1 has 2 left: tie, so P1 continues.
- t = 2: P4 (2) arrives; P1 has 1 left, so P1 continues and finishes at 3.
- t = 3: P2 and P4 both have 2; P2 arrived first: P2 3–5, then P4 5–7 (P3 with 4 arrived at 4), then P3 7–11.

**Sequence:** P1 → P2 → P4 → P3

![SRTF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736087/focus_fox/pyq_answers/operating_systems/22b98ad7-1.png)
*SRTF Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 3 | 3 | 3 | 0 | 0 |
| P2 | 1 | 2 | 5 | 4 | 2 | 2 |
| P3 | 4 | 4 | 11 | 7 | 3 | 3 |
| P4 | 2 | 2 | 7 | 5 | 3 | 3 |

**Average TAT = 19/4 = 4.75**, **average WT = 8/4 = 2**

### (b) Round Robin, q = 2
Queue: t=2 [P2, P4, P1] · t=4 [P4, P1, P3] · t=6 [P1, P3] · t=7 [P3]

**Sequence:** P1 → P2 → P4 → P1 → P3

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736088/focus_fox/pyq_answers/operating_systems/22b98ad7-2.png)
*RR Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 3 | 7 | 7 | 4 | 0 |
| P2 | 1 | 2 | 4 | 3 | 1 | 1 |
| P3 | 4 | 4 | 11 | 7 | 3 | 3 |
| P4 | 2 | 2 | 6 | 4 | 2 | 2 |

**Average TAT = 21/4 = 5.25**, **average WT = 10/4 = 2.5**$a4cad5a12$, $ac37e543c$Write down your N first, then build the table; state tie-breaking (earlier arrival first) for SRTF and the queue order for RR.$ac37e543c$, $ae92d8621$[{"point": "SRTF Gantt chart and sequence", "marks": 1.5}, {"point": "SRTF averages", "marks": 1}, {"point": "RR Gantt chart and sequence", "marks": 1.5}, {"point": "RR averages", "marks": 1}]$ae92d8621$::jsonb, 5, $a1d55cab5$written$a1d55cab5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9935779b$ac9be1b3-8764-49e1-8123-92d20f5f3ee3$a9935779b$::uuid, $ad692e3bc$> **Note:** N depends on the roll number. Shown for a roll number ending in 0 or 5: **N = (0 % 5) + 3 = 3**, so P3's burst = 3. All processes arrive at time 0 in the order P2, P1, P4, P3, P5 (ties are broken by this order). For priority, a **smaller number = higher priority** is assumed.

### (i) SJF (non-preemptive)
Order by burst: P5 (1), P4 (2), P2 (3), P3 (3; P2 is ahead in arrival order), P1 (5).

![SJF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736192/focus_fox/pyq_answers/operating_systems/ac9be1b3-1.png)
*SJF Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P2 | 0 | 3 | 4 | 6 | 6 | 3 | 3 |
| P1 | 0 | 5 | 5 | 14 | 14 | 9 | 9 |
| P4 | 0 | 2 | 1 | 3 | 3 | 1 | 1 |
| P3 | 0 | 3 | 3 | 9 | 9 | 6 | 6 |
| P5 | 0 | 1 | 2 | 1 | 1 | 0 | 0 |

**Average waiting time = (0 + 1 + 3 + 6 + 9)/5 = 19/5 = 3.8**

### (ii) Priority (non-preemptive)
Order by priority: P4 (1), P5 (2), P3 (3), P2 (4), P1 (5).

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736193/focus_fox/pyq_answers/operating_systems/ac9be1b3-2.png)
*Priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P2 | 0 | 3 | 4 | 9 | 9 | 6 | 6 |
| P1 | 0 | 5 | 5 | 14 | 14 | 9 | 9 |
| P4 | 0 | 2 | 1 | 2 | 2 | 0 | 0 |
| P3 | 0 | 3 | 3 | 6 | 6 | 3 | 3 |
| P5 | 0 | 1 | 2 | 3 | 3 | 2 | 2 |

**Average waiting time = (0 + 2 + 3 + 6 + 9)/5 = 20/5 = 4**

SJF gives the lower average waiting time, as expected.$ad692e3bc$, $aa233061a$State your N and the priority convention, then compute WT = start time for each process (all arrive at 0).$aa233061a$, $a9733fe59$[{"point": "SJF Gantt chart", "marks": 1.5}, {"point": "SJF average WT", "marks": 1}, {"point": "Priority Gantt chart", "marks": 1.5}, {"point": "Priority average WT", "marks": 1}]$a9733fe59$::jsonb, 5, $a82472abd$written$a82472abd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a371cf292$cf512596-040d-4d77-8a4d-d0a71a1ee1b0$a371cf292$::uuid, $a3b5275b0$All processes arrive at time 0 in the order P1–P5. Bursts 10, 6, 2, 4, 8; priorities 3, 5, 2, 1, 4 (**5 = highest**). Since all arrive together, TAT = completion time and WT = TAT − burst.

### (i) Round Robin, q = 2
P3 finishes in its first slice (6), P4 in its second (16), P2 at 22, P5 at 28, P1 at 30.

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736246/focus_fox/pyq_answers/operating_systems/cf512596-1.png)
*RR Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 10 | 3 | 30 | 30 | 20 | 0 |
| P2 | 0 | 6 | 5 | 22 | 22 | 16 | 2 |
| P3 | 0 | 2 | 2 | 6 | 6 | 4 | 4 |
| P4 | 0 | 4 | 1 | 16 | 16 | 12 | 6 |
| P5 | 0 | 8 | 4 | 28 | 28 | 20 | 8 |

**Average TAT = 102/5 = 20.4**, **average WT = 72/5 = 14.4**

### (ii) Priority (non-preemptive)
Order: P2 (5) → P5 (4) → P1 (3) → P3 (2) → P4 (1).

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736248/focus_fox/pyq_answers/operating_systems/cf512596-2.png)
*Priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 10 | 3 | 24 | 24 | 14 | 14 |
| P2 | 0 | 6 | 5 | 6 | 6 | 0 | 0 |
| P3 | 0 | 2 | 2 | 26 | 26 | 24 | 24 |
| P4 | 0 | 4 | 1 | 30 | 30 | 26 | 26 |
| P5 | 0 | 8 | 4 | 14 | 14 | 6 | 6 |

**Average TAT = 100/5 = 20**, **average WT = 70/5 = 14**

### Minimal average waiting time
**Priority scheduling** gives the smaller average waiting time here (**14** vs **14.4** for RR). (SJF would do better still: 2, 4, 6, 8, 10 order gives an average of 8.)$a3b5275b0$, $acbc0a9ff$Note that 5 is the highest priority (reverse of the usual convention); for RR, list which process finishes in which round.$acbc0a9ff$, $aa4616e20$[{"point": "RR Gantt chart", "marks": 1.5}, {"point": "RR TAT/WT", "marks": 1}, {"point": "Priority Gantt chart", "marks": 1}, {"point": "Priority TAT/WT", "marks": 1}, {"point": "Conclusion", "marks": 0.5}]$aa4616e20$::jsonb, 5, $af1856082$written$af1856082$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a21710025$6bb0e87f-041b-4d7e-ae2e-76ce215e0414$a21710025$::uuid, $a1d76b92f$There are four general strategies for handling deadlocks:

### 1. Deadlock prevention
Design the system so that **at least one of the four necessary conditions can never hold**:
- **Mutual exclusion:** use sharable resources where possible (read-only files).
- **Hold and wait:** request all resources at once, or only when holding none.
- **No preemption:** if a request cannot be granted, release (or preempt) the resources held.
- **Circular wait:** impose a total ordering on resource types and request in increasing order.
*Cost:* low resource utilisation and possible starvation.

### 2. Deadlock avoidance
The OS uses **advance information** (maximum claim of each process) and grants a request only if the system stays in a **safe state**.
- Single-instance resources: **resource-allocation-graph algorithm** (claim edges, no cycle).
- Multiple instances: **Banker's algorithm** (safety algorithm + resource-request algorithm).
*Cost:* maximum needs must be known; run-time overhead.

### 3. Deadlock detection and recovery
Allow deadlocks to occur, **detect** them periodically (wait-for graph cycle for single instances, detection algorithm with Available/Allocation/Request for multiple instances), then **recover**:
- **Process termination:** abort all deadlocked processes, or one at a time until the cycle is broken.
- **Resource preemption:** select a victim (minimum cost), roll it back, avoid starvation (count rollbacks).

### 4. Ignore the problem (ostrich algorithm)
Pretend deadlocks never occur; used by most general-purpose OSes (UNIX, Windows) because deadlocks are rare and the other methods are expensive. The administrator restarts the system or kills processes manually.$a1d76b92f$, $aa77f162d$Name all four strategies with one mechanism and one cost each; Banker's algorithm and resource ordering are the expected examples.$aa77f162d$, $a6924399e$[{"point": "Prevention", "marks": 1.5}, {"point": "Avoidance", "marks": 1.5}, {"point": "Detection and recovery", "marks": 1.5}, {"point": "Ignoring", "marks": 0.5}]$a6924399e$::jsonb, 5, $a9ece4df3$written$a9ece4df3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aebddde5b$6e526a3f-ecce-49e1-b1eb-897794fb5569$aebddde5b$::uuid, $a054a0f17$A **race condition** is a situation where **several processes (or threads) access and manipulate shared data concurrently, and the final result depends on the particular order in which the accesses take place**. It arises when the updates are not atomic and there is no synchronisation.

### Example: producer–consumer counter
Shared `int counter = 5;` Producer executes `counter++`, consumer executes `counter--`. In machine language:
```
counter++  :  register1 = counter        counter--  :  register2 = counter
              register1 = register1 + 1                register2 = register2 - 1
              counter   = register1                    counter   = register2
```
One possible interleaving:

| Step | Process | Instruction | Result |
|---|---|---|---|
| T0 | Producer | register1 = counter | register1 = 5 |
| T1 | Producer | register1 = register1 + 1 | register1 = 6 |
| T2 | Consumer | register2 = counter | register2 = 5 |
| T3 | Consumer | register2 = register2 − 1 | register2 = 4 |
| T4 | Producer | counter = register1 | counter = 6 |
| T5 | Consumer | counter = register2 | **counter = 4** |

The correct value is **5** (one increment and one decrement), but we get **4** (or 6 if T4 and T5 are swapped). The result depends on the order of execution.

> **Another example:** two bank-account deposits of Rs 100 each on a balance of Rs 1000 that both read 1000 and both write 1100: one deposit is lost.

### Prevention
Make the code that accesses the shared data a **critical section** and ensure **mutual exclusion** (mutex locks, semaphores, monitors, atomic instructions), so only one process manipulates the data at a time.$a054a0f17$, $a3d1c4535$Show the three-instruction expansion of counter++/counter-- and an interleaving table giving a wrong result; then name mutual exclusion as the cure.$a3d1c4535$, $a3e86d199$[{"point": "Definition", "marks": 1.5}, {"point": "Example with interleaving", "marks": 2.5}, {"point": "How to prevent", "marks": 1}]$a3e86d199$::jsonb, 5, $a4133260a$written$a4133260a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9c5f945c$7cb976ce-7bea-46d3-8c55-273207c18198$a9c5f945c$::uuid, $a72876801$A **semaphore** is an integer variable accessed only through two atomic operations, `wait()` (P) and `signal()` (V). As a **blocking** primitive, a process that cannot proceed is **suspended** instead of busy-waiting.

### Data structure
```
typedef struct {
    int value;               // number of available units (if >= 0)
    struct process *list;    // queue of processes blocked on this semaphore
} semaphore;
```

### wait() and signal()
```
void wait(semaphore *S) {
    S->value--;
    if (S->value < 0) {
        add this process to S->list;
        block();             // suspend the caller: Running -> Waiting
    }
}

void signal(semaphore *S) {
    S->value++;
    if (S->value <= 0) {
        remove a process P from S->list;
        wakeup(P);           // P: Waiting -> Ready
    }
}
```

### How it works
- **Positive value:** number of resources/permits still available; `wait()` simply takes one.
- **Value ≤ 0 after `wait()`:** no permit is free, so the caller is queued and **blocked** (no CPU wasted).
- **Negative value:** its magnitude = **number of processes waiting**.
- `signal()` returns a permit; if someone is waiting, **one waiting process is woken** and moved to the ready queue. A FIFO list gives bounded waiting.
- `block()` and `wakeup()` are basic system calls provided by the OS.
- `wait()` and `signal()` themselves must be **atomic** (disable interrupts on a uniprocessor; spinlocks on multiprocessors).

### Usage
```
semaphore mutex = 1;           // mutual exclusion
wait(&mutex);
    /* critical section */
signal(&mutex);
```
> **Example:** with `value = 1`, P1 calls wait → 0, enters. P2 calls wait → −1, blocks. P1 calls signal → 0, wakes P2, which then enters.$a72876801$, $a84f7536e$Write the struct with a waiting list and both operations using block()/wakeup(); explain what a negative value means.$a84f7536e$, $ac45da15b$[{"point": "Semaphore structure", "marks": 1}, {"point": "wait() with block", "marks": 1.5}, {"point": "signal() with wakeup", "marks": 1.5}, {"point": "Explanation/atomicity", "marks": 1}]$ac45da15b$::jsonb, 5, $adb2c5807$written$adb2c5807$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a202529dc$363dd58e-b050-4a02-aa25-3054c78a852c$a202529dc$::uuid, $a036dde94$This is the **sleeping-barber problem** (doctor = barber, patients = customers).

### Shared data
```
#define n  /* number of waiting-room chairs */
semaphore patients = 0;   // number of patients waiting; doctor sleeps on it
semaphore doctor   = 0;   // doctor ready to check a patient
semaphore mutex    = 1;   // protects 'waiting'
int waiting = 0;          // patients sitting in chairs
```

### doctor()
```
void doctor() {
    while (true) {
        wait(patients);        // sleep if no patient
        wait(mutex);
        waiting = waiting - 1; // take one patient from the waiting room
        signal(doctor);        // call the patient in
        signal(mutex);
        check_patient();       // examine (outside the critical section)
    }
}
```

### patient()
```
void patient() {
    wait(mutex);
    if (waiting < n) {             // a chair is free
        waiting = waiting + 1;
        signal(patients);          // wake the doctor if asleep
        signal(mutex);
        wait(doctor);              // wait until the doctor is ready
        get_checked();
    } else {
        signal(mutex);             // all chairs full: leave the clinic
        leave();
    }
}
```

### How the requirements are met
- **Doctor sleeps when no patient:** `wait(patients)` blocks while `patients = 0`.
- **Patient wakes the doctor:** `signal(patients)` from an arriving patient unblocks the sleeping doctor.
- **Doctor busy, chairs free:** the patient increments `waiting` and blocks on `doctor` until called.
- **All chairs occupied:** `waiting == n`, so the patient leaves.
- **One patient at a time** is checked: the doctor signals `doctor` once per patient.
- `mutex` makes the check-and-update of `waiting` atomic, preventing races between arriving patients and the doctor.$a036dde94$, $ab3be7c41$Use three semaphores (patients, doctor, mutex) and a waiting counter; show the "leave if chairs full" branch and release mutex on both paths.$ab3be7c41$, $abd4de4f2$[{"point": "Shared variables/semaphores", "marks": 1}, {"point": "doctor() procedure", "marks": 1.5}, {"point": "patient() procedure", "marks": 1.5}, {"point": "Explanation", "marks": 1}]$abd4de4f2$::jsonb, 5, $ac59ed6c3$written$ac59ed6c3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a006fefea$43cd1700-af07-4777-a835-9b358d0331e1$a006fefea$::uuid, $a64008746$This is the **sleeping teaching-assistant problem**, a variant of the sleeping barber with **5 chairs**.

### Shared data
```
#define CHAIRS 5
semaphore students = 0;   // students waiting for help; TA naps on this
semaphore ta       = 0;   // TA ready to help the next student
semaphore mutex    = 1;   // protects 'waiting'
int waiting = 0;          // students sitting on the chairs
```

### TA()
```
void TA() {
    while (true) {
        wait(students);          // nap until a student arrives (throat clearing wakes TA)
        wait(mutex);
        waiting = waiting - 1;   // one student leaves the chair
        signal(ta);              // invite the student into the chamber
        signal(mutex);
        help_student();          // only 1 student in the chamber
    }
}
```

### Student()
```
void Student() {
    while (true) {
        program();                    // work on the assignment
        wait(mutex);
        if (waiting < CHAIRS) {       // a chair is free
            waiting = waiting + 1;
            signal(students);         // wakes the TA if napping
            signal(mutex);
            wait(ta);                 // wait to be invited
            get_help();
        } else {
            signal(mutex);            // no chair: come back later
        }
    }
}
```

### Correctness
- **TA naps** when there are no students: blocked on `students`.
- **Student finds the TA sleeping:** `signal(students)` wakes the TA (the throat clearing); the TA immediately signals `ta` and helps him.
- **TA busy:** the student sits (waiting++) and blocks on `ta` until invited.
- **No chair free (5 waiting):** the student returns to programming and tries later.
- The chamber holds only the TA and **one student**, since the TA signals `ta` once per help session.
- `mutex` protects the shared counter `waiting`, so two arriving students cannot take the same chair.$a64008746$, $a927fbe57$Map the story to semaphores: TA naps on students, students wait on ta, mutex guards the chair count; handle the "no chair" case.$a927fbe57$, $a84f09319$[{"point": "Shared variables/semaphores", "marks": 1}, {"point": "TA() procedure", "marks": 1.5}, {"point": "Student() procedure", "marks": 1.5}, {"point": "Explanation", "marks": 1}]$a84f09319$::jsonb, 5, $a6ef8a2dd$written$a6ef8a2dd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4642598$4b5307f8-0864-4655-9d4e-f34004d27a56$ae4642598$::uuid, $a29521b2f$> **Note:** N = (last digit of roll number % 2) + 4, so N = 4 (even digit) or 5 (odd digit). Both cases are checked below.

**Available = Total − ΣAllocation:**
```
Total      = (10, 8, 9, 8)
Allocated  = (1+0+2+3+4, 0+2+4+0+2, 2+1+5+0+1, 2+2+0+0+3) = (10, 8, 9, 7)
Available  = (0, 0, 0, 1)
```

**Need = Max − Allocation** (N = 4; values in brackets for N = 5):

| Process | Allocation | Max | Need |
|---|---|---|---|
| P1 | 1 0 2 2 | 3 2 5 2 | 2 2 3 0 |
| P2 | 0 2 1 2 | 3 N 1 2 | 3 2 0 0 (3 3 0 0) |
| P3 | 2 4 5 0 | 2 7 7 N−1 | 0 3 2 3 (0 3 2 4) |
| P4 | 3 0 0 0 | 5 5 0 7 | 2 5 0 7 |
| P5 | 4 2 1 3 | 6 2 1 4 | 2 0 0 1 |

**Safety algorithm:** Work = (0, 0, 0, 1).
- P1 needs R1, R2, R3: no. P2 needs R1: no. P3 needs R2, R3: no. P4 needs R1, R2: no. P5 needs 2 of R1: no.

**No process can finish**, for N = 4 or N = 5. There is **no safe sequence**, so the system is **NOT in a safe state** (it is unsafe; deadlock may occur).

> **Note:** If the figures 10, 8, 9, 8 were meant as the **Available** vector rather than the totals, every Need fits: the order **⟨P1, P2, P3, P4, P5⟩** would complete and the state would be safe. With the question as worded (total instances), the state is unsafe.$a29521b2f$, $ac305b86a$Compute Available from the totals before running the algorithm; here it is (0, 0, 0, 1), which already shows that no need can be met.$ac305b86a$, $a45637c11$[{"point": "Available computation", "marks": 1}, {"point": "Need matrix", "marks": 1.5}, {"point": "Safety algorithm", "marks": 1.5}, {"point": "Conclusion", "marks": 1}]$a45637c11$::jsonb, 5, $a13934d10$written$a13934d10$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad09cf85d$09069170-6cd0-4c1f-8f3e-5bb504e9e3dc$ad09cf85d$::uuid, $ae8109164$Five kinds of resources managed by a modern OS:
1. **CPU (processor time):** scheduled among processes/threads.
2. **Main memory:** allocated to processes (paging, virtual memory).
3. **Secondary storage / files:** disk space, file systems, directories.
4. **I/O devices:** keyboard, display, printers, network interfaces (via drivers).
5. **Network and communication resources:** sockets, bandwidth, IPC channels.

(Others: timers/clocks, semaphores and locks, power/battery.)$ae8109164$, $af06074ef$List five distinct hardware/software resources with a few words on how each is managed.$af06074ef$, null, 2, $aafdacd7e$written$aafdacd7e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac7dcdab4$2738474d-b7f2-4436-9da2-a7c925be1617$ac7dcdab4$::uuid, $a84b513cb$**Threads of a process share:** the **code (text) section, data section (global variables), heap**, open files, signals and other OS resources, i.e. the whole **address space** of the process.

**Each thread has its own registers and stack because** each thread is an **independent flow of execution**:
- **Registers (including the program counter):** each thread is at a different point in the code with different intermediate values; these must be saved and restored on each thread switch.
- **Stack:** each thread calls its own sequence of functions; its **local variables, parameters and return addresses** must not be overwritten by other threads.$a84b513cb$, $a43f24b93$Shared = code, data, heap, files; private = PC, registers, stack, with the reason "independent execution".$a43f24b93$, null, 2, $ad5fea8e9$written$ad5fea8e9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af644b4bd$f06fa6fb-fa45-4de8-b1c5-1ab2af043fc7$af644b4bd$::uuid, $a96dfdbab$| Kernel type | Description | Advantage |
|---|---|---|
| **Monolithic kernel** | All OS services (scheduling, memory, file system, drivers) run in kernel mode in one address space (e.g. Linux, traditional UNIX). | **High performance**: services call each other directly with little overhead. |
| **Microkernel** | Only minimal functions (IPC, basic scheduling, low-level memory) run in the kernel; other services run as user-level servers (e.g. Mach, QNX, MINIX 3). | **Reliability, security and extensibility**: a failing service does not crash the kernel; new services are added without changing the kernel. |

(Hybrid kernels such as Windows NT and macOS XNU combine both.)$a96dfdbab$, $ad5466179$Name monolithic and microkernel and give one distinct advantage each (speed vs reliability).$ad5466179$, null, 2, $a59c0822c$written$a59c0822c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8c860687$87aba4e0-624e-4e95-9c5d-f0093f5e3ff2$a8c860687$::uuid, $af8d4af74$> **Note:** X and Y depend on the roll number. Shown for a roll number such as 20 (20 % 5 = 0, 20 % 4 = 0): **X = 3, Y = 2**, so **Available = (3, 3, 2, 1)**. Repeat with your own values.

**Need = Max − Allocation:**

| Process | Allocation | Max | Need |
|---|---|---|---|
| P0 | 2 0 0 1 | 4 2 1 2 | 2 2 1 1 |
| P1 | 3 1 2 1 | 5 2 5 2 | 2 1 3 1 |
| P2 | 2 1 0 3 | 2 3 1 6 | 0 2 1 3 |
| P3 | 1 3 1 2 | 1 4 2 4 | 0 1 1 2 |
| P4 | 1 4 3 2 | 3 6 6 5 | 2 2 3 3 |

### Safe state
| Step | Process | Need ≤ Work? | Work after (+ Allocation) |
|---|---|---|---|
| — | — | — | (3, 3, 2, 1) |
| 1 | P0 (2,2,1,1) | Yes | (5, 3, 2, 2) |
| 2 | P1 (2,1,3,1) | No (C) | — |
| 2 | P2 (0,2,1,3) | No (D) | — |
| 2 | P3 (0,1,1,2) | Yes | (6, 6, 3, 4) |
| 3 | P4 (2,2,3,3) | Yes | (7, 10, 6, 6) |
| 4 | P1 (2,1,3,1) | Yes | (10, 11, 8, 7) |
| 5 | P2 (0,2,1,3) | Yes | (12, 12, 8, 10) |

The system is **safe**; the processes may complete in the order **⟨P0, P3, P4, P1, P2⟩**.

### Request (1, 1, 0, 0) from P1
1. Request ≤ Need<sub>P1</sub>: (1,1,0,0) ≤ (2,1,3,1) ✓
2. Request ≤ Available: (1,1,0,0) ≤ (3,3,2,1) ✓
3. Pretend to allocate: Available = (2, 2, 2, 1), Allocation<sub>P1</sub> = (4, 2, 2, 1), Need<sub>P1</sub> = (1, 0, 3, 1).
4. Safety check: P0 (2,2,1,1) ≤ (2,2,2,1) ✓ → (4,2,2,2); P3 → (5,5,3,4); P4 → (6,9,6,6); P1 (1,0,3,1) → (10,11,8,7); P2 → (12,12,8,10).

The new state is safe (**⟨P0, P3, P4, P1, P2⟩**), so **the request can be granted immediately**.$af8d4af74$, $a1e1a40ed$Write X and Y for your roll number first; then Need matrix, safety sequence, and the three-step request check.$a1e1a40ed$, $a20155f5c$[{"point": "Need matrix", "marks": 1}, {"point": "Safety sequence", "marks": 2}, {"point": "Request check and decision", "marks": 2}]$a20155f5c$::jsonb, 5, $ad6d5e4ef$written$ad6d5e4ef$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad2a7a601$a696ac49-aacc-4b9d-ad00-2d3d424e92c2$ad2a7a601$::uuid, $a2c0f3bed$> **Note:** X and Y depend on the roll number. Shown for a roll number such as 56 (56 % 7 = 0, 56 % 8 = 0): **X = 3, Y = 3**, so **Available = (3, 3, 2, 1)**. Repeat with your own values.

**Need = Max − Allocation:**

| Process | Allocation | Max | Need |
|---|---|---|---|
| P0 | 2 0 0 1 | 4 2 1 2 | 2 2 1 1 |
| P1 | 3 1 2 1 | 5 2 5 2 | 2 1 3 1 |
| P2 | 2 1 0 3 | 2 3 1 6 | 0 2 1 3 |
| P3 | 1 3 1 2 | 1 4 2 4 | 0 1 1 2 |
| P4 | 1 4 3 2 | 3 6 6 5 | 2 2 3 3 |

### Safe state
| Step | Process | Need ≤ Work? | Work after (+ Allocation) |
|---|---|---|---|
| — | — | — | (3, 3, 2, 1) |
| 1 | P0 (2,2,1,1) | Yes | (5, 3, 2, 2) |
| 2 | P1 (2,1,3,1) | No (C) | — |
| 2 | P2 (0,2,1,3) | No (D) | — |
| 2 | P3 (0,1,1,2) | Yes | (6, 6, 3, 4) |
| 3 | P4 (2,2,3,3) | Yes | (7, 10, 6, 6) |
| 4 | P1 (2,1,3,1) | Yes | (10, 11, 8, 7) |
| 5 | P2 (0,2,1,3) | Yes | (12, 12, 8, 10) |

The system is **safe**; the processes may complete in the order **⟨P0, P3, P4, P1, P2⟩**.

### Request (1, 1, 0, 0) from P1
1. Request ≤ Need<sub>P1</sub>: (1,1,0,0) ≤ (2,1,3,1) ✓
2. Request ≤ Available: (1,1,0,0) ≤ (3,3,2,1) ✓
3. Pretend to allocate: Available = (2, 2, 2, 1), Allocation<sub>P1</sub> = (4, 2, 2, 1), Need<sub>P1</sub> = (1, 0, 3, 1).
4. Safety check: P0 (2,2,1,1) ≤ (2,2,2,1) ✓ → (4,2,2,2); P3 → (5,5,3,4); P4 → (6,9,6,6); P1 (1,0,3,1) → (10,11,8,7); P2 → (12,12,8,10).

The new state is safe (**⟨P0, P3, P4, P1, P2⟩**), so **the request can be granted immediately**.$a2c0f3bed$, $adb2b7f2b$Write X and Y for your roll number first; then Need matrix, safety sequence, and the three-step request check.$adb2b7f2b$, $a660ddd61$[{"point": "Need matrix", "marks": 1}, {"point": "Safety sequence", "marks": 2}, {"point": "Request check and decision", "marks": 2}]$a660ddd61$::jsonb, 5, $adf7d0aac$written$adf7d0aac$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0fb0f90c$ff59b29d-c3a3-43bb-a1c4-b7d3c6ee691a$a0fb0f90c$::uuid, $ae74fc09f$**Given:** 4 identical resources, 3 processes, each needs **at most 2**.

**Proof (by contradiction / pigeonhole):**
1. Suppose the system is deadlocked. Then every process is blocked waiting for a resource, and **no resource is free** (otherwise a waiting request could be granted).
2. A process that is waiting must hold **fewer than its maximum**, i.e. at most **1** resource (since its maximum is 2).
3. So the 3 deadlocked processes hold at most 3 × 1 = **3 resources**.
4. But there are **4** resources and none is free, so they must all be held: 4 ≤ 3 is a **contradiction**.

Hence deadlock cannot occur.

**Constructive view:** in the worst case each process holds 1 resource (3 held), leaving **1 free**. Any process requesting its second resource gets it, reaches its maximum (2), finishes and releases 2 resources, which lets the others finish.

**General condition:** with m resources and n processes of maximum need max<sub>i</sub>, the system is deadlock-free if
$$\sum_{i=1}^{n} (max_i - 1) + 1 \le m$$
Here (2 − 1) × 3 + 1 = 4 ≤ 4 ✓.$ae74fc09f$, $a1cb64143$Argue that a deadlocked process holds at most max − 1 resources, so total held ≤ 3 < 4; quote the general Σ(max − 1) + 1 ≤ m rule.$a1cb64143$, $a720e98ec$[{"point": "Worst-case allocation argument", "marks": 2}, {"point": "Contradiction / free resource argument", "marks": 2}, {"point": "General condition", "marks": 1}]$a720e98ec$::jsonb, 5, $a87c700b7$written$a87c700b7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af019f4f8$392dbeb5-7ece-4e18-8186-11b6c3f5b0f2$af019f4f8$::uuid, $a934246da$### (1) TLB miss with no page fault: **possible**
The page **is in main memory** (valid in the page table) but its translation is **not cached in the TLB**, e.g. the page has not been used recently, or the TLB was flushed on a context switch. The MMU walks the page table, finds the frame, and loads the entry into the TLB.

### (2) TLB miss and page fault: **possible**
The page is **not in the TLB and not in memory** (invalid bit in the page table), e.g. the first reference to a page under demand paging, or a page that was swapped out. The TLB miss leads to a page-table lookup, which finds the page invalid → page-fault trap → OS loads the page from disk, updates the page table (and TLB), restarts the instruction.

### (3) TLB hit and no page fault: **possible**
The normal fast case: the page was referenced recently, so its translation is in the TLB, and the page is in memory. The frame number comes straight from the TLB.

### (4) TLB hit and page fault: **not possible (normally)**
The TLB holds only translations of pages that are **resident in memory**. Whenever the OS evicts a page from memory, it **invalidates the corresponding TLB entry** (TLB shootdown on multiprocessors). So a TLB hit always means the page is in memory, and a page fault cannot follow.
(The only exception would be a buggy OS that fails to invalidate stale entries; it would then silently access the wrong frame rather than fault.)

| Case | TLB | Page table | Possible? |
|---|---|---|---|
| 1 | Miss | Valid | Yes |
| 2 | Miss | Invalid | Yes |
| 3 | Hit | Valid | Yes |
| 4 | Hit | Invalid | **No** |$a934246da$, $a5fa04bfe$Give a concrete scenario for cases 1–3 and explain that the OS invalidates TLB entries on eviction, making case 4 impossible.$a5fa04bfe$, $a1438301f$[{"point": "Case 1", "marks": 1}, {"point": "Case 2", "marks": 1.5}, {"point": "Case 3", "marks": 1}, {"point": "Case 4 (impossible) with reason", "marks": 1.5}]$a1438301f$::jsonb, 5, $a584600df$written$a584600df$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a98410b19$a6fa44d0-485d-4346-90f1-5e4e585968a3$a98410b19$::uuid, $a322622b1$> **Note:** A and B depend on the roll number. Shown for roll number 45: A = (45 % 7) + 1 = **4**, B = (45 % 8) + 1 = **6**, which gives the standard textbook string:
> 1, 2, 3, 4, 2, 1, 5, 6, 2, 1, 2, 3, 7, 6, 3, 2, 1, 2, 3, 6. Use the same method with your own A and B.

### Results
| Frames | LRU | FIFO | Optimal |
|---|---|---|---|
| 1 | 20 | 20 | 20 |
| 2 | 18 | 18 | 15 |
| 3 | 15 | 16 | 11 |
| 7 | 7 | 7 | 7 |

**How the counts arise:**
- **1 frame:** every reference that differs from the previous one faults; no two consecutive references are equal, so all **20** references fault for every algorithm.
- **7 frames:** there are only **7 distinct pages** (1, 2, 3, 4, 5, 6, 7), so only the 7 compulsory faults occur, for every algorithm.
- **2 and 3 frames:** traced below for 3 frames (F = fault, H = hit).

**LRU, 3 frames (15 faults):**

| Ref | 1 | 2 | 3 | 4 | 2 | 1 | 5 | 6 | 2 | 1 | 2 | 3 | 7 | 6 | 3 | 2 | 1 | 2 | 3 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 4 | 4 | 4 | 5 | 5 | 5 | 1 | 1 | 1 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 2 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 2 | 6 | 6 | 6 | 6 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| F2 |  |  | 3 | 3 | 3 | 1 | 1 | 1 | 2 | 2 | 2 | 2 | 2 | 6 | 6 | 6 | 1 | 1 | 1 | 6 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | H | **F** | **F** | H | H | **F** |

**FIFO, 3 frames (16 faults):**

| Ref | 1 | 2 | 3 | 4 | 2 | 1 | 5 | 6 | 2 | 1 | 2 | 3 | 7 | 6 | 3 | 2 | 1 | 2 | 3 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 4 | 4 | 4 | 4 | 6 | 6 | 6 | 6 | 3 | 3 | 3 | 3 | 2 | 2 | 2 | 2 | 6 |
| F1 |  | 2 | 2 | 2 | 2 | 1 | 1 | 1 | 2 | 2 | 2 | 2 | 7 | 7 | 7 | 7 | 1 | 1 | 1 | 1 |
| F2 |  |  | 3 | 3 | 3 | 3 | 5 | 5 | 5 | 1 | 1 | 1 | 1 | 6 | 6 | 6 | 6 | 6 | 3 | 3 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | H | **F** | **F** | H | **F** | **F** |

**Optimal, 3 frames (11 faults):**

| Ref | 1 | 2 | 3 | 4 | 2 | 1 | 5 | 6 | 2 | 1 | 2 | 3 | 7 | 6 | 3 | 2 | 1 | 2 | 3 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 6 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 2 |
| F2 |  |  | 3 | 4 | 4 | 4 | 5 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 1 | 1 | 1 | 1 |
| F/H | **F** | **F** | **F** | **F** | H | H | **F** | **F** | H | H | H | **F** | **F** | H | H | **F** | **F** | H | H | **F** |

With 2 frames, the same method gives LRU = 18, FIFO = 18, Optimal = 15.$a322622b1$, $a7a9dacba$Note the shortcuts: with 1 frame every change of page faults, and with frames ≥ distinct pages only compulsory faults occur. Trace 2 and 3 frames carefully.$a7a9dacba$, $a38fc2c24$[{"point": "LRU counts", "marks": 1.5}, {"point": "FIFO counts", "marks": 1.5}, {"point": "Optimal counts", "marks": 1.5}, {"point": "Working shown", "marks": 0.5}]$a38fc2c24$::jsonb, 5, $a89a73d8b$written$a89a73d8b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c11d195$e9c50881-1b3d-41e6-9a5e-cc082695cc3f$a0c11d195$::uuid, $a6c2f1aa4$> **Note:** A and B depend on the roll number. Shown for roll number 22: A = (22 % 7) + 1 = **2**, B = (22 % 8) + 1 = **7**, which gives the standard textbook string:
> 1, 2, 3, 4, 2, 1, 5, 6, 2, 1, 2, 3, 7, 6, 3, 2, 1, 2, 3, 6. Use the same method with your own A and B.

### Results
| Frames | LRU | FIFO | Optimal |
|---|---|---|---|
| 1 | 20 | 20 | 20 |
| 2 | 18 | 18 | 15 |
| 3 | 15 | 16 | 11 |
| 7 | 7 | 7 | 7 |

**How the counts arise:**
- **1 frame:** every reference that differs from the previous one faults; no two consecutive references are equal, so all **20** references fault for every algorithm.
- **7 frames:** there are only **7 distinct pages** (1, 2, 3, 4, 5, 6, 7), so only the 7 compulsory faults occur, for every algorithm.
- **2 and 3 frames:** traced below for 3 frames (F = fault, H = hit).

**LRU, 3 frames (15 faults):**

| Ref | 1 | 2 | 3 | 4 | 2 | 1 | 5 | 6 | 2 | 1 | 2 | 3 | 7 | 6 | 3 | 2 | 1 | 2 | 3 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 4 | 4 | 4 | 5 | 5 | 5 | 1 | 1 | 1 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 2 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 2 | 6 | 6 | 6 | 6 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| F2 |  |  | 3 | 3 | 3 | 1 | 1 | 1 | 2 | 2 | 2 | 2 | 2 | 6 | 6 | 6 | 1 | 1 | 1 | 6 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | H | **F** | **F** | H | H | **F** |

**FIFO, 3 frames (16 faults):**

| Ref | 1 | 2 | 3 | 4 | 2 | 1 | 5 | 6 | 2 | 1 | 2 | 3 | 7 | 6 | 3 | 2 | 1 | 2 | 3 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 4 | 4 | 4 | 4 | 6 | 6 | 6 | 6 | 3 | 3 | 3 | 3 | 2 | 2 | 2 | 2 | 6 |
| F1 |  | 2 | 2 | 2 | 2 | 1 | 1 | 1 | 2 | 2 | 2 | 2 | 7 | 7 | 7 | 7 | 1 | 1 | 1 | 1 |
| F2 |  |  | 3 | 3 | 3 | 3 | 5 | 5 | 5 | 1 | 1 | 1 | 1 | 6 | 6 | 6 | 6 | 6 | 3 | 3 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | **F** | **F** | H | **F** | **F** | **F** | H | **F** | **F** | H | **F** | **F** |

**Optimal, 3 frames (11 faults):**

| Ref | 1 | 2 | 3 | 4 | 2 | 1 | 5 | 6 | 2 | 1 | 2 | 3 | 7 | 6 | 3 | 2 | 1 | 2 | 3 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 6 |
| F1 |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 2 |
| F2 |  |  | 3 | 4 | 4 | 4 | 5 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 1 | 1 | 1 | 1 |
| F/H | **F** | **F** | **F** | **F** | H | H | **F** | **F** | H | H | H | **F** | **F** | H | H | **F** | **F** | H | H | **F** |

With 2 frames, the same method gives LRU = 18, FIFO = 18, Optimal = 15.$a6c2f1aa4$, $a09678846$Note the shortcuts: with 1 frame every change of page faults, and with frames ≥ distinct pages only compulsory faults occur. Trace 2 and 3 frames carefully.$a09678846$, $a52ee18bd$[{"point": "LRU counts", "marks": 1.5}, {"point": "FIFO counts", "marks": 1.5}, {"point": "Optimal counts", "marks": 1.5}, {"point": "Working shown", "marks": 0.5}]$a52ee18bd$::jsonb, 5, $aa88c010c$written$aa88c010c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abb589830$1117bb78-c254-436a-8e6e-323446163e03$abb589830$::uuid, $a8da4f020$The **low-level scheduler** is the **short-term (CPU) scheduler**. Its job is to **select one process from the ready queue and allocate the CPU to it** (via the dispatcher, which performs the context switch, switches to user mode and jumps to the right instruction).

It runs **very frequently** (e.g. every 10–100 ms, at every interrupt or block), so it must be very fast. It decides which ready process runs next using an algorithm such as FCFS, SJF, priority or round robin.$a8da4f020$, $a399feb4f$Identify it as the CPU (short-term) scheduler: Ready → Running, very frequent, must be fast.$a399feb4f$, null, 2, $a8b5051db$written$a8b5051db$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8d67a0af$7a1666ee-9f03-451f-8fd5-c16e04632d0c$a8d67a0af$::uuid, $a831f3613$The **high-level scheduler** is the **long-term (job) scheduler**. Its job is to **select jobs from the job pool on disk and load them into main memory** for execution (New → Ready).

- It controls the **degree of multiprogramming** (how many processes are in memory).
- It should choose a good **mix of I/O-bound and CPU-bound** processes so both the CPU and devices stay busy.
- It runs **infrequently** (seconds or minutes) and is minimal or absent in time-sharing systems.$a831f3613$, $a3603bb87$Key words: job pool to memory, degree of multiprogramming, process mix, infrequent.$a3603bb87$, null, 2, $a677ee57e$written$a677ee57e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3e2adc87$eea6d02b-8127-4d09-b931-84e80f13d900$a3e2adc87$::uuid, $a4284c135$**Response time** is the time from arrival until a process **first gets the CPU**.
- **Round robin** gives every ready process a turn within at most **(n − 1) × q** time units, so every process, long or short, starts quickly.
- **SJF** runs the shortest job **to completion** first. A **long job** (or one arriving when many short jobs are queued) may wait a very long time before it even starts, and can even starve; also, under non-preemptive SJF a newly arrived job must wait for the current job to finish.

So RR's preemption and time slicing give a **bounded and short response time** for all processes, which is why it is used for interactive/time-sharing systems, even though SJF gives a better **average waiting time**.$a4284c135$, $a6eee6216$Use the (n − 1)q bound for RR and the "long jobs wait for all shorter ones" argument for SJF.$a6eee6216$, null, 2, $a136a452b$written$a136a452b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9f474957$f596e2d5-6d1b-452b-b799-b7bcbd919b79$a9f474957$::uuid, $af0fdc972$The **medium-level (medium-term) scheduler** performs **swapping**: it **removes (swaps out) a process from main memory** to secondary storage, reducing the degree of multiprogramming, and later **swaps it back in** to continue where it left off.

It is used when memory is over-committed or to **improve the process mix** (e.g. remove a CPU-bound process when there are too many). Swapped-out processes are in the **suspended** (ready-suspend / blocked-suspend) states.$af0fdc972$, $a7984a804$Key words: swapping out and in, reduces degree of multiprogramming, suspended states.$a7984a804$, null, 2, $a5f3a0578$written$a5f3a0578$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5ccc3939$4575a6e8-2b55-4a02-a630-5c0af134904c$a5ccc3939$::uuid, $a406734e5$**Mutual exclusion** is the requirement that **if one process is executing in its critical section** (the code that accesses shared data/resources), **no other process may be executing in its critical section at the same time**.

It prevents **race conditions** (inconsistent results from concurrent updates of shared data). It is the first of the three requirements of a critical-section solution (with progress and bounded waiting) and is enforced using locks, semaphores, monitors or atomic hardware instructions.

> **Example:** while process P1 updates a shared bank balance inside its critical section, P2 must wait before reading or updating it.$a406734e5$, $aabe0897c$Give the textbook definition and link it to race conditions; one example sentence completes the answer.$aabe0897c$, null, 2, $ab544ea9a$written$ab544ea9a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d6d111b$9d6b0274-e53e-4582-a4b6-70776f4df833$a5d6d111b$::uuid, $a0dcb8cc8$**Progress:** if **no process is executing in its critical section** and some processes wish to enter, then **only those processes that are not executing in their remainder sections** can take part in deciding which will enter next, and this **selection cannot be postponed indefinitely**.

In other words: a free critical section must be given to some requesting process **without unnecessary delay**, and a process that is not interested (in its remainder section) must not block others.

> **Example of violation:** strict alternation with `turn`: if it is P0's turn but P0 is in its remainder section, P1 cannot enter even though the critical section is free.$a0dcb8cc8$, $a558adc56$Mention both parts: only non-remainder processes decide, and the decision cannot be postponed indefinitely.$a558adc56$, null, 2, $aa8b4387b$written$aa8b4387b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaa2775b5$de8891e5-dffa-445f-91a1-c83b940834a4$aaa2775b5$::uuid, $a78c291d7$**Bounded waiting:** there exists a **bound (limit) on the number of times other processes are allowed to enter their critical sections** after a process has made a request to enter its critical section and **before that request is granted**.

It guarantees **no starvation**: every process that wants to enter will get in after a finite number of entries by others.

> **Example:** in Peterson's solution a waiting process waits for at most **one** entry of the other process.$a78c291d7$, $a4b684681$Stress "after a process has made a request and before it is granted"; bounded waiting is the anti-starvation condition.$a4b684681$, null, 2, $abd075c65$written$abd075c65$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a773eed48$06ec5f1f-3b61-4671-9719-9a8623a42ef8$a773eed48$::uuid, $adb7fb72c$Page size = 1 KB = **1024 bytes**.
```
Page number = address div 1024 = 650000 div 1024 = 634
Offset      = address mod 1024 = 650000 - 634 x 1024
            = 650000 - 649216 = 784
```
**Page number = 634, offset = 784.**

(Check: 634 × 1024 + 784 = 650000.)$adb7fb72c$, $a13c4ce72$Use integer division for the page number and the remainder for the offset; add a one-line check.$a13c4ce72$, null, 2, $a2040a4cf$written$a2040a4cf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abe23d5ec$311e2ebc-cf46-4558-be7e-59b70cdc308e$abe23d5ec$::uuid, $acbda8da0$Page size = 1 KB = **1024 bytes**.
```
Page number = address div 1024 = 42095 div 1024 = 41
Offset      = address mod 1024 = 42095 - 41 x 1024
            = 42095 - 41984 = 111
```
**Page number = 41, offset = 111.**

(Check: 41 × 1024 + 111 = 42095.)$acbda8da0$, $adf47bd4c$Use integer division for the page number and the remainder for the offset; add a one-line check.$adf47bd4c$, null, 2, $a89e6d550$written$a89e6d550$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acc790d01$61ee9132-84f8-4a06-9ca8-7ce7c3484b00$acc790d01$::uuid, $a2d9efa4f$Page size = 1 KB = **1024 bytes**.
```
Page number = address div 1024 = 215201 div 1024 = 210
Offset      = address mod 1024 = 215201 - 210 x 1024
            = 215201 - 215040 = 161
```
**Page number = 210, offset = 161.**

(Check: 210 × 1024 + 161 = 215201.)$a2d9efa4f$, $a2a1bb1f7$Use integer division for the page number and the remainder for the offset; add a one-line check.$a2a1bb1f7$, null, 2, $ad589bc06$written$ad589bc06$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09fd6c62$65bae22a-322a-4ece-83df-87355622b485$a09fd6c62$::uuid, $ab67ddb65$Page size = 1 KB = **1024 bytes**.
```
Page number = address div 1024 = 3085 div 1024 = 3
Offset      = address mod 1024 = 3085 - 3 x 1024
            = 3085 - 3072 = 13
```
**Page number = 3, offset = 13.**

(Check: 3 × 1024 + 13 = 3085.)$ab67ddb65$, $a0a530d0a$Use integer division for the page number and the remainder for the offset; add a one-line check.$a0a530d0a$, null, 2, $ad1d8854c$written$ad1d8854c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac43bfb78$0cbfd6e7-0e65-47ca-b5cf-83d8216271ea$ac43bfb78$::uuid, $a928b9652$```
Pages      = 256 = 2^8       -> 8 bits (page number)
Page size  = 8 KB = 2^13  -> 13 bits (offset)
Frames     = 64 = 2^6        -> 6 bits (frame number)
```
### (a) Logical address
8 (page number) + 13 (offset) = **21 bits** (logical space = 256 × 8 KB = 2<sup>21</sup> bytes)

### (b) Physical address
6 (frame number) + 13 (offset) = **19 bits** (physical memory = 64 × 8 KB = 2<sup>19</sup> bytes)$a928b9652$, $a1b82053d$Express every quantity as a power of two; the offset width is the same in both addresses because frame size = page size.$a1b82053d$, $a4ddbbad2$[{"point": "Offset bits from page size", "marks": 1}, {"point": "(a) logical address bits", "marks": 1}, {"point": "(b) physical address bits", "marks": 1}]$a4ddbbad2$::jsonb, 3, $ad35a069b$written$ad35a069b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae85fd53b$19b79058-0e3a-457c-9ab0-acb98646bccd$ae85fd53b$::uuid, $a8c99e0a2$```
Pages      = 512 = 2^9       -> 9 bits (page number)
Page size  = 4 KB = 2^12  -> 12 bits (offset)
Frames     = 64 = 2^6        -> 6 bits (frame number)
```
### (a) Logical address
9 (page number) + 12 (offset) = **21 bits** (logical space = 512 × 4 KB = 2<sup>21</sup> bytes)

### (b) Physical address
6 (frame number) + 12 (offset) = **18 bits** (physical memory = 64 × 4 KB = 2<sup>18</sup> bytes)$a8c99e0a2$, $ae433492c$Express every quantity as a power of two; the offset width is the same in both addresses because frame size = page size.$ae433492c$, $a934e9805$[{"point": "Offset bits from page size", "marks": 1}, {"point": "(a) logical address bits", "marks": 1}, {"point": "(b) physical address bits", "marks": 1}]$a934e9805$::jsonb, 3, $adb5e48df$written$adb5e48df$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a260cd094$5d402845-8f47-441f-a65c-b8ebe5f8aed7$a260cd094$::uuid, $a65dc6f67$```
Pages      = 256 = 2^8       -> 8 bits (page number)
Page size  = 4 KB = 2^12  -> 12 bits (offset)
Frames     = 64 = 2^6        -> 6 bits (frame number)
```
### (a) Logical address
8 (page number) + 12 (offset) = **20 bits** (logical space = 256 × 4 KB = 2<sup>20</sup> bytes)

### (b) Physical address
6 (frame number) + 12 (offset) = **18 bits** (physical memory = 64 × 4 KB = 2<sup>18</sup> bytes)$a65dc6f67$, $aad8c8ec4$Express every quantity as a power of two; the offset width is the same in both addresses because frame size = page size.$aad8c8ec4$, $a247e9e6e$[{"point": "Offset bits from page size", "marks": 1}, {"point": "(a) logical address bits", "marks": 1}, {"point": "(b) physical address bits", "marks": 1}]$a247e9e6e$::jsonb, 3, $a63109bc9$written$a63109bc9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6fc383b9$c14a5441-ee8e-41e1-a20f-ce1b81406230$a6fc383b9$::uuid, $a2bc4c119$```
Pages      = 1024 = 2^10       -> 10 bits (page number)
Page size  = 4 KB = 2^12  -> 12 bits (offset)
Frames     = 64 = 2^6        -> 6 bits (frame number)
```
### (a) Logical address
10 (page number) + 12 (offset) = **22 bits** (logical space = 1024 × 4 KB = 2<sup>22</sup> bytes)

### (b) Physical address
6 (frame number) + 12 (offset) = **18 bits** (physical memory = 64 × 4 KB = 2<sup>18</sup> bytes)$a2bc4c119$, $a4cdce479$Express every quantity as a power of two; the offset width is the same in both addresses because frame size = page size.$a4cdce479$, $a465a8ef1$[{"point": "Offset bits from page size", "marks": 1}, {"point": "(a) logical address bits", "marks": 1}, {"point": "(b) physical address bits", "marks": 1}]$a465a8ef1$::jsonb, 3, $a576a80a4$written$a576a80a4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d79cf1f$11d3dbb6-8996-4725-8aa8-18ffcb302f61$a5d79cf1f$::uuid, $a9d6757e6$The **dispatcher** is the module that **gives control of the CPU to the process selected by the short-term scheduler**. Its job:
1. **Switching context** (save the old process, load the new one).
2. **Switching to user mode.**
3. **Jumping to the proper location** (saved program counter) in the user program to restart it.

The time it takes is the **dispatch latency**; it should be as small as possible because the dispatcher runs at every process switch.

**Use of PCBs in a context switch (P0 → P1):**
1. An interrupt or system call stops P0 and enters the kernel.
2. The dispatcher **saves P0's state** (PC, registers, stack pointer, status) **into PCB0** and marks P0 ready/waiting.
3. It **reloads P1's state from PCB1**: registers, PC, memory-management info (page-table base register).
4. It marks P1 running, switches to user mode and jumps to P1's saved PC.
```
P0 running -> interrupt -> save state into PCB0 -> reload state from PCB1 -> P1 running
```$a9d6757e6$, $ac184aa6c$List the three dispatcher jobs and show save-into-PCB0 / reload-from-PCB1; mention dispatch latency.$ac184aa6c$, $a8aa42707$[{"point": "Dispatcher role (three jobs)", "marks": 1.5}, {"point": "PCB save/restore in context switch", "marks": 1.5}]$a8aa42707$::jsonb, 3, $a9da5bbdb$written$a9da5bbdb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4dafa41c$2407aa16-7a7c-4902-874f-0779eaa1920f$a4dafa41c$::uuid, $a7438d5f3$When a process makes a **system call** (e.g. `read()`):
1. The call executes a **trap** instruction; the CPU switches from **user mode to kernel mode** and jumps to the system-call handler.
2. The kernel **saves the process's context** (PC, registers) so it can return later; this state is kept in the process's **PCB / kernel stack**.
3. The kernel performs the service.
   - If the call can complete immediately (e.g. `getpid()`), the kernel **restores the saved state** and returns to the same process: only a **mode switch**, no switch to another process.
   - If the call must **wait** (e.g. disk I/O), the kernel sets the state in the **PCB to waiting**, places the PCB on the device queue, and the scheduler picks another process: a full **context switch** (save into this PCB, load the next process's PCB).
4. When the I/O completes (interrupt), the PCB is moved back to the ready queue; later the dispatcher restores the state from the PCB and the process continues **after the system call** with the result.$a7438d5f3$, $a5db54aca$Distinguish the mode switch (always) from a full context switch (only if the call blocks), and show where the PCB is used.$a5db54aca$, $ab606466e$[{"point": "Trap and mode switch", "marks": 1}, {"point": "PCB save/restore", "marks": 1}, {"point": "Blocking call leading to context switch", "marks": 1}]$ab606466e$::jsonb, 3, $a0e7440ae$written$a0e7440ae$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4022c2ed$9d646e7a-5d49-485e-97f7-5796a24d43ba$a4022c2ed$::uuid, $a8c01a603$A **context switch** is the process of **switching the CPU from one process (or thread) to another** by **saving the state (context) of the current process in its PCB and loading the saved state of the next process from its PCB**.

The context includes the program counter, CPU registers, process state and memory-management information. It is triggered by an interrupt, a time-slice expiry, or a blocking system call. Context-switch time is **pure overhead** (no useful work is done), typically a few microseconds.$a8c01a603$, $ac46ab052$Use the words "save state into PCB" and "load state of new process"; mention it is overhead.$ac46ab052$, null, 2, $a4eba8438$written$a4eba8438$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a102339c4$e85c363f-4e85-4b8c-99bc-b2ac8bf5fff7$a102339c4$::uuid, $a503483f0$The **Process Control Block (PCB)** is the kernel data structure that **represents a process** and stores all the information needed to manage it, so that the process can be **stopped and later resumed exactly where it left off**.

It holds: process state, PID, program counter, CPU registers, CPU-scheduling information (priority, queue pointers), memory-management information (page tables, base/limit), accounting information and I/O status (open files, devices). The OS uses PCBs to **schedule** processes (PCBs form the ready and device queues) and to perform **context switches**.$a503483f0$, $ac3df800b$State the purpose (represent the process, save/restore its context) and list the main fields.$ac3df800b$, null, 2, $a97192139$written$a97192139$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac5b06cb7$2b34ccb5-9ac4-40d7-85c1-7db0b6f783f5$ac5b06cb7$::uuid, $a35a89a3b$> **Note:** A and B depend on the roll number. Shown for roll number 10: A = (10 % 7) + 1 = **4**, B = (10 % 8) + 1 = **3**. Use the same steps with your own A and B.

| Process | Arrival | Burst |
|---|---|---|
| P0 | 2 | 4 |
| P1 | 1 | 2 |
| P2 | 3 | 1 |
| P3 | 3 | 3 |

**SRTF trace:**
- 0–1: idle.
- t = 1: P1 (2) starts.
- t = 2: P0 (4) arrives; P1 has 1 left, continues; P1 finishes at 3.
- t = 3: P2 (1), P3 (3), P0 (4) ready → P2 runs 3–4.
- t = 4: P3 (3) < P0 (4) → P3 runs 4–7; then P0 7–11.

![SRTF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736091/focus_fox/pyq_answers/operating_systems/2b34ccb5-1.png)
*SRTF Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P0 | 2 | 4 | 11 | 9 | 5 | 5 |
| P1 | 1 | 2 | 3 | 2 | 0 | 0 |
| P2 | 3 | 1 | 4 | 1 | 0 | 0 |
| P3 | 3 | 3 | 7 | 4 | 1 | 1 |

**Order of completion:** P1 (3) → P2 (4) → P3 (7) → P0 (11)
**Average waiting time = (5 + 0 + 0 + 1)/4 = 6/4 = 1.5**$a35a89a3b$, $aafbf9e25$Substitute A and B first and state them; then trace SRTF at every arrival and report both the completion order and the average waiting time.$aafbf9e25$, $a444992aa$[{"point": "Correct substitution and trace", "marks": 1.5}, {"point": "Gantt chart", "marks": 1.5}, {"point": "Completion order", "marks": 1}, {"point": "Average waiting time", "marks": 1}]$a444992aa$::jsonb, 5, $a2d5d6e7f$written$a2d5d6e7f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c7a7129$9d450284-a2c6-42f8-a364-60413f6dcfd2$a0c7a7129$::uuid, $adefda64c$> **Note:** A and B depend on the roll number. Shown for roll number 10: A = (10 % 7) + 1 = **4** (P1's priority), B = (10 % 8) + 1 = **3** (P2's burst). Lower number = higher priority.

| Process | Priority | Arrival | Burst |
|---|---|---|---|
| P0 | 3 | 0 | 5 |
| P1 | 4 | 1 | 3 |
| P2 | 1 | 2 | 3 |
| P3 | 0 | 3 | 2 |

**Trace:**
- 0–2: P0 (priority 3) runs; P1 (priority 4) at t = 1 does not preempt.
- t = 2: P2 (priority 1) preempts P0 (3 units left).
- t = 3: P3 (priority 0) preempts P2 (2 left); P3 runs 3–5.
- 5–7: P2 finishes; 7–10: P0 finishes; 10–13: P1.

![Preemptive priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736183/focus_fox/pyq_answers/operating_systems/9d450284-1.png)
*Preemptive priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P0 | 0 | 5 | 3 | 10 | 10 | 5 | 0 |
| P1 | 1 | 3 | 4 | 13 | 12 | 9 | 9 |
| P2 | 2 | 3 | 1 | 7 | 5 | 2 | 0 |
| P3 | 3 | 2 | 0 | 5 | 2 | 0 | 0 |

**Order of completion:** P3 (5) → P2 (7) → P0 (10) → P1 (13)
**Average waiting time = (5 + 9 + 2 + 0)/4 = 16/4 = 4**$adefda64c$, $a939645a1$Substitute A and B, then check for preemption at every arrival; report the completion order and average WT.$a939645a1$, $a01451b5b$[{"point": "Correct substitution and trace", "marks": 1.5}, {"point": "Gantt chart", "marks": 1.5}, {"point": "Completion order", "marks": 1}, {"point": "Average waiting time", "marks": 1}]$a01451b5b$::jsonb, 5, $a59dc678b$written$a59dc678b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abebb23e7$cba15bd9-a8bc-43bc-aca9-367e69c6465f$abebb23e7$::uuid, $a3f81d28d$> **Note:** A and B depend on the roll number. Shown for roll number 10: A = (10 % 7) + 1 = **4** (P0's priority), B = (10 % 8) + 1 = **3** (P3's arrival). Lower number = higher priority.

| Process | Priority | Arrival | Burst |
|---|---|---|---|
| P0 | 4 | 0 | 5 |
| P1 | 2 | 1 | 3 |
| P2 | 1 | 2 | 2 |
| P3 | 0 | 3 | 2 |

**Trace:** each new arrival has a higher priority than the running process, so it preempts it:
- 0–1 P0 → t = 1 P1 preempts → t = 2 P2 preempts → t = 3 P3 preempts, runs 3–5.
- Then P2 finishes (5–6), P1 (6–8), P0 (8–12).

![Preemptive priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736240/focus_fox/pyq_answers/operating_systems/cba15bd9-1.png)
*Preemptive priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P0 | 0 | 5 | 4 | 12 | 12 | 7 | 0 |
| P1 | 1 | 3 | 2 | 8 | 7 | 4 | 0 |
| P2 | 2 | 2 | 1 | 6 | 4 | 2 | 0 |
| P3 | 3 | 2 | 0 | 5 | 2 | 0 | 0 |

**Order of completion:** P3 (5) → P2 (6) → P1 (8) → P0 (12)
**Average waiting time = (7 + 4 + 2 + 0)/4 = 13/4 = 3.25**$a3f81d28d$, $a0960327b$Substitute A and B, then check for preemption at every arrival; report the completion order and average WT.$a0960327b$, $aa1508d4e$[{"point": "Correct substitution and trace", "marks": 1.5}, {"point": "Gantt chart", "marks": 1.5}, {"point": "Completion order", "marks": 1}, {"point": "Average waiting time", "marks": 1}]$aa1508d4e$::jsonb, 5, $a3105237b$written$a3105237b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04b8e7cc$1465c47e-7070-49b6-b5a4-f2d92e0d038a$a04b8e7cc$::uuid, $a27b1cb46$**Constraint:** processes with unique numbers may use the file simultaneously as long as the **sum of the numbers of all current users is less than n**. A process whose number would push the sum to n or more must wait until enough users leave.

```
monitor FileAccess {
    int sum = 0;              // sum of numbers of processes using the file
    condition ok;             // processes waiting for the sum to drop

    void start_access(int id) {
        while (sum + id >= n)     // would violate the constraint
            ok.wait();
        sum = sum + id;
    }

    void end_access(int id) {
        sum = sum - id;
        ok.broadcast();           // wake all waiters; each re-checks its own condition
    }

    initialization_code() { sum = 0; }
}

/* process with unique number id */
FileAccess.start_access(id);
    ... access the file ...
FileAccess.end_access(id);
```

**Explanation:**
- The monitor guarantees **mutual exclusion on `sum`**; only one process executes a monitor procedure at a time.
- A process enters only if `sum + id < n`; otherwise it waits on condition `ok`.
- When a process finishes, `sum` decreases, and **all** waiting processes are woken (`broadcast`, i.e. signal-all), because a smaller `sum` may now admit **several** waiters, or a waiter with a small id but not one with a large id. Each woken process **re-checks** its condition in the `while` loop (signal-and-continue semantics).

> **Note:** If only `signal()` is available, use a loop in `end_access` that signals once per waiting process (keeping a count), or signal one waiter that then signals the next after it enters. A process with id ≥ n can never enter.$a27b1cb46$, $a33f83d2d$Keep the running sum inside the monitor, wait in a while loop on sum + id ≥ n, and broadcast on exit so every waiter re-checks.$a33f83d2d$, $a6beb40b3$[{"point": "Monitor variables and condition", "marks": 1}, {"point": "start_access with wait condition", "marks": 1.5}, {"point": "end_access with signal/broadcast", "marks": 1.5}, {"point": "Explanation", "marks": 1}]$a6beb40b3$::jsonb, 5, $aff6fa7f6$written$aff6fa7f6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a481247ca$7e7d0e21-1e9c-4de3-85ce-de6beee47b1e$a481247ca$::uuid, $a9f8d2d9a$Modern hardware provides **atomic instructions** that test and modify a word (or swap two values) as one **uninterruptible** unit. They can be used to build simple locks for critical sections.

### test_and_set
```
boolean test_and_set(boolean *target) {
    boolean rv = *target;     // remember old value
    *target = true;           // set to true
    return rv;                // all done atomically
}

// shared: boolean lock = false;
do {
    while (test_and_set(&lock))
        ;                     // spin while the lock was already held
    /* critical section */
    lock = false;             // release
    /* remainder section */
} while (true);
```
The first process to execute `test_and_set` on a free lock gets `false` and enters, leaving lock = true; others get `true` and keep spinning until the holder sets `lock = false`.

### compare_and_swap (CAS)
```
int compare_and_swap(int *value, int expected, int new_value) {
    int temp = *value;
    if (*value == expected)
        *value = new_value;
    return temp;              // executed atomically
}

// shared: int lock = 0;
do {
    while (compare_and_swap(&lock, 0, 1) != 0)
        ;                     // spin until lock was 0 and we set it to 1
    /* critical section */
    lock = 0;
    /* remainder section */
} while (true);
```
Only the process that finds `lock == 0` changes it to 1 and enters.

### Properties
- Both give **mutual exclusion** and **progress**, but the simple forms do **not** guarantee **bounded waiting**. Bounded waiting is achieved by adding a `waiting[n]` array: on exit, the process scans for the next waiting process j and hands over the lock (`waiting[j] = false`) instead of releasing it.
- They are **spinlocks** (busy waiting): good for short critical sections on multiprocessors.
- CAS is also used for **lock-free** data structures and atomic variables (e.g. `increment(&count)`).$a9f8d2d9a$, $a5230707e$Write both instructions with their atomicity note and the entry/exit protocol; mention that bounded waiting needs the extra waiting[] array.$a5230707e$, $aea2c3c61$[{"point": "test_and_set definition and lock", "marks": 2}, {"point": "compare_and_swap definition and lock", "marks": 2}, {"point": "Properties (bounded waiting, spinning)", "marks": 1}]$aea2c3c61$::jsonb, 5, $a00c5a6a8$written$a00c5a6a8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afaab8afe$949ba1c1-7acd-4f30-bed5-96b834c5dd5d$afaab8afe$::uuid, $a775b4898$Use a **counting semaphore initialised to N**, the maximum number of simultaneous connections. Each unit of the semaphore represents one free connection slot.

```
semaphore connections = N;      // free connection slots

void handle_client(socket s) {
    /* ... serve the request ... */
    close(s);
    signal(connections);        // release a slot
}

void server() {
    while (true) {
        wait(connections);      // blocks when N connections are open
        socket s = accept();    // accept only when a slot is free
        create_thread(handle_client, s);
    }
}
```

**How it works:**
1. Initially `connections = N`.
2. Before accepting a new connection the server does `wait(connections)`; each accepted connection decrements the count.
3. After N connections the value is **0**, so the next `wait()` **blocks**: the server accepts no new connection (incoming requests wait in the listen backlog).
4. When a client's session ends, the handler closes the socket and calls `signal(connections)`; the value becomes 1 and the blocked server is woken to accept exactly one more connection.

So **at most N connections** are open at any time. If the count is checked in each worker thread instead, `wait(connections)` is called by the thread before handling and `signal` after closing.

> **Note:** A non-blocking `try_wait` could be used to reject extra clients immediately ("server busy") instead of making them wait.$a775b4898$, $a43bfe988$Initialise a counting semaphore to N, wait before accept, signal after close; explain what happens at the (N + 1)th connection.$a43bfe988$, $a4f2b879a$[{"point": "Counting semaphore initialised to N", "marks": 1.5}, {"point": "wait before accept / signal on release", "marks": 2}, {"point": "Explanation", "marks": 1.5}]$a4f2b879a$::jsonb, 5, $ae74b928d$written$ae74b928d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09e72191$a58c4909-0117-4fb8-b331-41a633892b9b$a09e72191$::uuid, $a49a2d26d$In a **peer-to-peer (P2P)** system all nodes are peers: each can act as both **client and server**. Advantages over client–server:
1. **No single point of failure / bottleneck:** there is no central server that can crash or be overloaded.
2. **Scalability:** every new peer adds resources (storage, bandwidth, CPU) as well as demand.
3. **Lower cost:** no dedicated, expensive server is needed.
4. **Resource sharing and load distribution:** content can be fetched from many peers in parallel (e.g. BitTorrent).$a49a2d26d$, $a24939dab$Focus on no central bottleneck, scalability and cost.$a24939dab$, null, 2, $a382c5e1d$written$a382c5e1d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a458b3178$b8198dbe-5524-4f11-865a-a548a7a00e7f$a458b3178$::uuid, $aacfece9a$| Interrupt | Trap (exception / software interrupt) |
|---|---|
| Generated by **hardware devices** (I/O completion, timer, keyboard). | Generated by **software**: an error (divide by zero, invalid memory access, page fault) or a deliberate request (system call). |
| **Asynchronous:** can occur at any time, unrelated to the current instruction. | **Synchronous:** caused by the instruction currently executing. |
| Signals that an external event needs attention. | Requests an OS service or reports an error in the running program. |

Both transfer control to the OS through the interrupt vector and switch to kernel mode.$aacfece9a$, $aa15b97f3$Contrast source (hardware vs software) and timing (asynchronous vs synchronous).$aa15b97f3$, null, 2, $a53ae3a7b$written$a53ae3a7b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9c7d876$9d526f3d-e5dc-4e41-9420-5b498084da9a$ae9c7d876$::uuid, $a55f7cb4d$| System calls | System programs (system utilities) |
|---|---|
| The **programming interface** to OS services; a request to the kernel that traps into kernel mode. | **Programs** shipped with the OS that provide a convenient environment for program development and execution. |
| Invoked from within a program (via APIs), e.g. `fork()`, `open()`, `read()`. | Run by users, e.g. file managers, compilers, editors, shell, `ls`, `cp`. |
| Run in kernel mode. | Run in user mode and themselves **use system calls**. |
| Categories: process control, file/device management, information, communication, protection. | Categories: file management, status information, file modification, language support, program loading, communication, background services. |$a55f7cb4d$, $af3005067$System calls are the kernel interface; system programs are user-level utilities built on top of system calls.$af3005067$, null, 2, $a7c26fd62$written$a7c26fd62$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a77290219$a972215d-7488-432d-866e-56b71b75c0e2$a77290219$::uuid, $a049cee51$Programmers use an **API** (e.g. POSIX, Win32, Java API, provided by libraries such as libc) rather than invoking system calls directly because:
1. **Portability:** a program written to an API compiles and runs on any system supporting that API, even if the underlying system-call numbers and conventions differ.
2. **Ease of use:** API functions are simpler and better documented; system calls are low-level (register setup, trap instruction, system-call numbers) and often written in assembly.
3. **Abstraction/stability:** the kernel's system calls can change without breaking programs, as long as the API stays the same.
4. **Extra functionality:** one API call (e.g. `printf()`) may do buffering and formatting and then invoke one or more system calls (`write()`).

The **system-call interface** in the run-time library maps each API call to the corresponding system call in the kernel.$a049cee51$, $a407bd178$Portability and ease of use are the two key reasons; mention that an API call may invoke system calls internally.$a407bd178$, null, 2.5, $a90267d2b$written$a90267d2b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aef2534e2$3c9ba07d-3efd-403a-a99e-fa9de4da8697$aef2534e2$::uuid, $ae214a047$### (i) Time-sharing systems
- The CPU is **multiplexed among many interactive users** by giving each a short **time slice** (CPU scheduling, usually RR).
- Switching is so fast that **each user feels they have a dedicated computer**; **short response time** (< 1 s) is the goal.
- Need: CPU scheduling, memory management/virtual memory, file system, protection, synchronisation and job control.

### (ii) Multiprocessor (parallel / tightly coupled) systems
- **Two or more CPUs** in one computer **sharing the bus, clock, memory and devices**.
- Benefits: **increased throughput**, **economy of scale** (shared peripherals), **increased reliability** (graceful degradation / fault tolerance).
- Types: **symmetric (SMP)**, where all CPUs are peers, and **asymmetric**, where a master CPU assigns work.

### (iii) Distributed systems
- A collection of **independent, loosely coupled computers**, each with its **own memory and clock**, connected by a **network** and communicating by **message passing**.
- Appear to users as a **single system** (transparency).
- Benefits: **resource sharing**, **computation speed-up** (load sharing), **reliability** (one site failure does not stop others), **communication**.$ae214a047$, $a15a7ad0f$For each system give its defining structure and two or three key properties/benefits.$a15a7ad0f$, null, 2.5, $ab42b9355$written$ab42b9355$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5cf1855b$c3ccd204-4a1e-4ba6-a998-16711cd9e2d5$a5cf1855b$::uuid, $a4abbd46d$| Symmetric multiprocessing (SMP) | Asymmetric multiprocessing (AMP) |
|---|---|
| **All processors are peers**; each runs its own copy of the OS (or the shared kernel) and performs all tasks, including OS functions and user processes. | A **master–slave** relationship: one **master** processor runs the OS and controls the system; the **slave** processors run only user tasks assigned by the master (or have predefined tasks). |
| Processes/threads can be scheduled on any CPU; load balancing across CPUs. | The master schedules and allocates work to the slaves. |
| More complex OS (synchronisation of shared kernel data, cache coherence). | Simpler OS design. |
| No single point of failure: if one CPU fails, others continue. | The master is a **bottleneck** and a single point of failure. |
| Used by virtually all modern OSes (Windows, Linux, macOS). | Used in older or special-purpose systems. |$a4abbd46d$, $a785133c5$Peers (SMP) vs master–slave (AMP) is the core difference; add one consequence such as bottleneck or complexity.$a785133c5$, null, 2.5, $a5fcd2230$written$a5fcd2230$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a619e62e7$ecd1252f-0ff7-4d5b-b569-8ab4e0b157f1$a619e62e7$::uuid, $af4007c7a$The OS is responsible for the following **process-management activities**:
1. **Creating and deleting** both user and system processes (e.g. `fork()`, `exit()`), allocating and reclaiming their resources.
2. **Suspending and resuming** processes (e.g. swapping out, stopping and continuing a job).
3. Providing mechanisms for **process synchronisation** (locks, semaphores, monitors) so cooperating processes can share data safely.
4. Providing mechanisms for **process communication** (shared memory, message passing, pipes).
5. Providing mechanisms for **deadlock handling** (prevention, avoidance, detection and recovery).

Besides these, the OS **schedules processes and threads on the CPUs** (CPU scheduling).$af4007c7a$, $ab9d321bd$List exactly the five textbook activities: create/delete, suspend/resume, synchronisation, communication, deadlock handling.$ab9d321bd$, null, 2.5, $acbe6b6b1$written$acbe6b6b1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa51784a5$14407036-5ebf-46ab-8be5-a5fd36313651$aa51784a5$::uuid, $a12188dfa$A system call often needs parameters (e.g. file name, buffer address, byte count). Three methods are used to pass them to the OS:

1. **In registers:** parameters are placed in CPU registers before the trap. Fastest and simplest, but limited by the number of registers.
   > Example: Linux x86-64 passes the arguments of `read(fd, buf, count)` in registers.
2. **In a block (table) in memory:** parameters are stored in a block of memory and the **address of the block is passed in a register**. Used when there are more parameters than registers (Linux and Solaris use a combination of 1 and 2).
3. **On the stack:** the program **pushes** parameters onto the stack and the OS **pops** them off.

```
user program:  X = address of parameter block
               load X into register; system call 13
OS:            use parameters from table X; run code for system call 13
```
Methods 2 and 3 do not limit the number or length of parameters.$a12188dfa$, $a164222a8$Name registers, memory block (address in register) and stack, with one advantage/limitation each.$a164222a8$, null, 2.5, $a8d2314c8$written$a8d2314c8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af0ca51a5$e5e63ea9-8b98-4bac-9f25-13595c346064$af0ca51a5$::uuid, $afb2b208c$An **interrupt** is a signal from hardware (or a trap from software) that makes the CPU suspend the current program and execute an OS routine.

![Interrupt handling](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736265/focus_fox/pyq_answers/operating_systems/e5e63ea9-1.png)
*Interrupt handling*

**Procedure:**
1. A device controller raises a signal on the **interrupt-request line** (e.g. I/O finished).
2. The CPU **completes the current instruction** and checks for pending interrupts.
3. It **saves the state** of the interrupted program (program counter, status register, other registers) and switches to **kernel mode**.
4. Using the interrupt number, it indexes the **interrupt vector** (table of addresses of interrupt service routines) and jumps to the proper **ISR**. Lower-priority interrupts may be masked meanwhile.
5. The **ISR** services the device (e.g. moves data, wakes the waiting process).
6. The saved state is **restored** and a return-from-interrupt instruction **resumes** the interrupted program (or the scheduler may pick another process).$afb2b208c$, $a88b33574$Draw the steps as a line/flow diagram: save state → vector → ISR → restore → resume.$a88b33574$, null, 2.5, $a9ef6e8f4$written$a9ef6e8f4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aea450949$024a0c02-310b-4de1-82c1-4a84455ea0d4$aea450949$::uuid, $a97b525ae$| Point | DMA (Direct Memory Access) | Cache memory |
|---|---|---|
| What it is | A **controller** that transfers blocks of data **between an I/O device and main memory** without CPU involvement | A small, **fast memory** between the CPU and main memory holding copies of frequently used data/instructions |
| Purpose | Free the CPU from byte-by-byte I/O transfers; one interrupt per **block** instead of per byte | Reduce average **memory access time** using locality of reference |
| Works between | Device ↔ main memory | CPU ↔ main memory |
| CPU involvement | CPU only sets up the transfer and handles the completion interrupt | Managed by hardware, transparent to software |
| Issue | **Cycle stealing** on the memory bus | **Cache coherence** (also with DMA writes to memory) |$a97b525ae$, $a361baf1f$Contrast purpose (I/O transfer offload vs faster memory access) and where each sits.$a361baf1f$, null, 2.5, $a54f06fdd$written$a54f06fdd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43e1bf91$98d075eb-f714-4541-b21e-10e465f4fd2e$a43e1bf91$::uuid, $aaac2db56$**Mechanism** determines **how** something is done; **policy** determines **what** will be done.
> Example: the **timer** is a mechanism to protect the CPU; deciding **how long** the timer is set for a particular user is a policy. A priority scheduler is a mechanism; which processes get high priority is a policy.

**Why separate them:**
- **Flexibility:** policies change over time and from place to place. If they are separated, a policy change only requires **redefining parameters**, not rewriting the mechanism.
- A general mechanism can support **many policies** (e.g. one scheduling mechanism used for batch, interactive or real-time priorities).
- Simplifies design, testing and maintenance; leads to cleaner, modular kernels (microkernels push policy into user-level servers).$aaac2db56$, $abbdcd778$Define both with the timer example, then give flexibility as the main reason.$abbdcd778$, null, 2.5, $a9e23358e$written$a9e23358e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2ed15d6e$50e9bb8b-c3c3-4501-9e15-7f28fbeb9ae7$a2ed15d6e$::uuid, $a8458c377$In the **layered approach** the OS is divided into layers 0 (hardware) to N (user interface); each layer uses only the services of the **layer directly below** it.

**Advantages:**
1. **Simplicity of construction:** each layer is built using only lower-level operations, so the design is clear and modular.
2. **Easy debugging and verification:** the first layer is debugged without considering the rest; once it is correct, the next layer is debugged, and so on. An error found is in the layer being tested.
3. **Information hiding / abstraction:** each layer hides its data structures and implementation from higher layers; a layer can be **modified or replaced** without affecting others as long as its interface stays the same.
4. **Maintainability and portability.**

(Drawbacks: careful definition of layers is difficult, and requests pass through many layers, reducing performance.)$a8458c377$, $a65ccc0d5$Simplicity of construction and layer-by-layer debugging are the two key advantages.$a65ccc0d5$, null, 2.5, $a5af23dfc$written$a5af23dfc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab334a0d8$134cbc47-09db-43a1-b745-e122c55ffba7$ab334a0d8$::uuid, $a48ee5823$### User goals
The OS should be:
- **convenient** to use;
- **easy to learn** and use;
- **reliable**;
- **safe** (secure);
- **fast** (good response).

### System goals (designers'/implementers' view)
The OS should be:
- **easy to design, implement and maintain**;
- **flexible** (easy to extend and adapt);
- **reliable** and **error-free**;
- **efficient** in the use of resources.

These goals are vague and sometimes conflicting, so there is no single best design; requirements depend on the type of system (batch, time-shared, real-time, embedded).$a48ee5823$, $a4ef9a414$Separate the two lists clearly; examiners expect about four items in each.$a4ef9a414$, null, 2.5, $afb69b0e1$written$afb69b0e1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a78b7a71c$2fc8bfb7-16ed-4b5d-a608-e98141e1c2f5$a78b7a71c$::uuid, $a515ce977$The **modular approach** (loadable kernel modules, e.g. Linux, Solaris) has a small core kernel plus **dynamically loadable modules** (scheduling classes, file systems, device drivers, system calls) that communicate through well-defined interfaces.

**Advantages over the layered structure:**
- Any module can **call any other module** directly; it is not restricted to the layer below, so it avoids the overhead of passing through many layers and the difficulty of ordering layers.
- Still keeps the clean interfaces and information hiding of layering.

**Advantages over the microkernel:**
- Modules run **inside the kernel**, so they **do not need message passing** to communicate: much lower overhead and better performance.
- The core kernel is still small, and modules provide extensibility like microkernel servers.

**General benefits:** functionality can be **added or removed at run time** (no recompiling or rebooting), easier maintenance, and only needed components occupy memory.$a515ce977$, $a7715a9db$Compare to each: vs layered (any module can call any other), vs microkernel (no message passing overhead).$a7715a9db$, null, 2.5, $ac4ab3914$written$ac4ab3914$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad889c927$17c1ab22-328d-4c9b-9f15-c74dd1fb8952$ad889c927$::uuid, $abce49c63$**Medium-term scheduling** is the removal of processes from main memory (and from active contention for the CPU) to secondary storage, and their later reintroduction. This scheme is called **swapping**: a process is **swapped out** and later **swapped in** to continue where it left off.

![Medium-term scheduling (swapping)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736071/focus_fox/pyq_answers/operating_systems/17c1ab22-1.png)
*Medium-term scheduling (swapping)*

**Why it is used:**
- To **reduce the degree of multiprogramming** when memory is over-committed (e.g. to stop thrashing).
- To **improve the process mix** (balance I/O-bound and CPU-bound processes).
- To free memory for a higher-priority process.

Swapped-out processes are in the **suspended** states (ready-suspend, blocked-suspend). The medium-term scheduler is common in time-sharing systems.$abce49c63$, $a9271b418$Use the word "swapping", draw swap-out/swap-in around the ready queue, and give the reasons.$a9271b418$, null, 2.5, $ae4754f69$written$ae4754f69$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af4db95ef$8c10a066-1a1f-49f9-ab14-7def9d0b542c$af4db95ef$::uuid, $ab6b114f8$A **process** is a **program in execution**. It is an active entity with a program counter, registers, stack, data section, heap and text (code) section, represented in the OS by a PCB.

![Process state diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736162/focus_fox/pyq_answers/operating_systems/8c10a066-1.png)
*Process state diagram*

- **New:** being created.
- **Ready:** waiting to be assigned a processor.
- **Running:** instructions being executed.
- **Waiting:** waiting for an event (I/O completion, signal).
- **Terminated:** finished execution.

**Transitions:** admitted (New → Ready), scheduler dispatch (Ready → Running), interrupt/time-out (Running → Ready), I/O or event wait (Running → Waiting), I/O or event completion (Waiting → Ready), exit (Running → Terminated).$ab6b114f8$, $af5b60cad$Define a process, then draw the five states and label every transition.$af5b60cad$, null, 2.5, $ac673aa9a$written$ac673aa9a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04d7856c$968da5a6-54ad-4c00-b26f-62d280f9d163$a04d7856c$::uuid, $afd95597d$The **Process Control Block (PCB)** represents a process in the OS.

![PCB](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736180/focus_fox/pyq_answers/operating_systems/968da5a6-1.png)
*PCB*

**Contents:**
- **Process state** (new, ready, running, waiting, terminated) and **PID**.
- **Program counter:** address of the next instruction.
- **CPU registers:** saved on interrupts so the process can continue correctly.
- **CPU-scheduling information:** priority, pointers to scheduling queues.
- **Memory-management information:** base/limit registers, page or segment tables.
- **Accounting information:** CPU time used, time limits, account numbers.
- **I/O status information:** allocated devices, list of open files.

**Importance:** the PCB is the **repository of everything that varies from process to process**. It makes **context switching** possible (state saved into and restored from the PCB), lets the scheduler keep processes in **queues** (linked PCBs), and lets the OS track resources so they can be released on termination.$afd95597d$, $a0648898a$List the PCB fields and explain why each is needed, especially PC and registers for context switching.$a0648898a$, null, 2.5, $a705001bb$written$a705001bb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a878d9ef9$c784e88f-6b91-462e-b913-919219af6ca7$a878d9ef9$::uuid, $a9af4aa16$**IPC (inter-process communication)** is the mechanism that lets **cooperating processes exchange data and synchronise**. The two models are **shared memory** and **message passing** (`send(message)`, `receive(message)`).

![Shared memory vs message passing](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736234/focus_fox/pyq_answers/operating_systems/c784e88f-1.png)
*Shared memory vs message passing*

**Logical implementation of message passing** (design choices for the communication link):
1. **Direct or indirect communication**
   - *Direct:* processes name each other: `send(P, msg)`, `receive(Q, msg)`. One link per pair.
   - *Indirect:* messages go through **mailboxes (ports)**: `send(A, msg)`, `receive(A, msg)`; a link may be shared by many processes. Example: POSIX message queues, Mach ports.
2. **Synchronous or asynchronous communication**
   - *Blocking send/receive* (synchronous): the sender waits until the message is received; the receiver waits until a message is available. Both blocking gives a **rendezvous**.
   - *Non-blocking* (asynchronous): the sender continues immediately; the receiver gets a message or null.
3. **Automatic or explicit buffering** (queue capacity)
   - *Zero capacity:* sender must block until the receiver takes the message.
   - *Bounded capacity:* sender blocks only when the queue of n messages is full.
   - *Unbounded capacity:* sender never blocks.

> **Example:** pipes in UNIX (`ls | wc`) and sockets for client–server communication are message-passing IPC.$a9af4aa16$, $a09037ff2$Define IPC, then cover the three design issues: naming (direct/indirect), synchronisation (blocking/non-blocking) and buffering (zero/bounded/unbounded).$a09037ff2$, null, 2.5, $a666f4ebc$written$a666f4ebc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8db59f47$1aeb027e-1141-48d8-a270-494a7bb589a0$a8db59f47$::uuid, $a429bd39e$**Answer: (c) Waiting → Ready.**

When the I/O or event a process is waiting for completes, it moves to the **Ready** queue. Ready → Waiting is impossible (only a running process can request I/O), Waiting → Running is impossible (it must go through Ready), and Ready → Ready is not a state transition.$a429bd39e$, $abdcacc68$A waiting process always returns to Ready, never directly to Running.$abdcacc68$, null, 1, $af6caa206$written$af6caa206$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1436f7a9$e38e1e59-3be5-4eb7-95e0-55a21b33016e$a1436f7a9$::uuid, $a5515e378$**Answer: (d)** "Application of semaphore can never result in timing error" is **incorrect**.

Wrong use of semaphores (e.g. `signal()` before `wait()`, two `wait()` calls, or a missing `signal()`) causes **timing errors**: violated mutual exclusion or deadlock. That is why monitors were introduced. Options (a), (b) and (c) are correct statements.$a5515e378$, $a2f3f9524$Recall that misuse of wait/signal causes timing errors; this motivates monitors.$a2f3f9524$, null, 1, $a5d5d022a$written$a5d5d022a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a672be2c4$13a5298a-ef20-4cef-b10b-fe99d5ee8dfd$a672be2c4$::uuid, $aa3d423d1$**Answer: (e) None of the above** (average waiting time = **4 ms**).

Preemptive SJF (SRTF):
- 0–1: P0 runs (8 left).
- t = 1: P1 (4) < P0 (8): P1 runs 1–5 (at t = 4, P2 (7) arrives; P1 has 1 left, continues).
- t = 5: P2 (7) < P0 (8): P2 runs 5–12; then P0 12–20.

```
WT(P0) = 20 - 0 - 9 = 11
WT(P1) = 5 - 1 - 4  = 0
WT(P2) = 12 - 4 - 7 = 1
Average = (11 + 0 + 1) / 3 = 4 ms
```$aa3d423d1$, $a89406fce$Use WT = completion − arrival − burst; check whether any option matches before choosing "none".$a89406fce$, null, 1, $ae5670298$written$ae5670298$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a939e32cc$60490cde-e59f-4e73-b3ad-47e11ae20cc0$a939e32cc$::uuid, $a0db4dd44$**Answer: (c)** A cycle in the RAG **may or may not** mean deadlock.

With **multiple instances** per resource, a cycle is a **necessary but not sufficient** condition: a process outside the cycle may release an instance and break it. (With single instances, a cycle guarantees deadlock; with no cycle there is definitely no deadlock.)$a0db4dd44$, $aaa343f8f$Cycle ⇒ deadlock only for single-instance resources.$aaa343f8f$, null, 1, $ad640a083$written$ad640a083$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab3d21480$f646b35d-9271-4878-9899-ec31c013c46e$ab3d21480$::uuid, $a8f0a45ad$**Answer: (d) Compaction, paging, segmentation.**

- **Compaction** shuffles memory contents to merge all free holes into one block.
- **Paging** allows a process's memory to be non-contiguous, eliminating external fragmentation.
- **Segmentation** (especially combined with paging) also permits non-contiguous allocation of segments, reducing it.$a8f0a45ad$, $acf88ba3d$Both compaction and non-contiguous allocation (paging, segmentation) address external fragmentation.$acf88ba3d$, null, 1, $a4956c455$written$a4956c455$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae55ace7f$9801dc32-b394-4527-a9ab-d3bb5645c6e7$ae55ace7f$::uuid, $acc984166$**Answer: (b) Running → Waiting.**

In non-preemptive scheduling, the CPU is released only **voluntarily**: when the process **blocks** (Running → Waiting) or **terminates**. Running → Ready happens only under preemption.$acc984166$, $ac03b0ed8$Non-preemptive scheduling decisions occur only on Running → Waiting and on termination.$ac03b0ed8$, null, 1, $a51e9b9ed$written$a51e9b9ed$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a738d52f7$4af5c8c0-72d4-4a5a-be9c-aba160134531$a738d52f7$::uuid, $ace5959c5$**Answer: (c) Save the state of the interrupted process and reload the state of the new process.**

On an interrupt the OS must **save the context** (PC, registers) of the running process in its PCB before running the interrupt handler, and then load the context of the process that will run next (which may be the same process, as in (d)). An interrupt is never simply ignored.$ace5959c5$, $abfc971df$The essential operation is saving and restoring the context through the PCB.$abfc971df$, null, 1, $aa6d0b47d$written$aa6d0b47d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aed712b8b$b1753899-c262-4f6b-b190-0cda5aa9d939$aed712b8b$::uuid, $aa21d1c35$| Point | Batch OS | Multiprogramming OS | Time-sharing OS | Distributed OS |
|---|---|---|---|---|
| Basic idea | Similar jobs grouped and run one after another | Several jobs in memory; CPU switches when one waits for I/O | CPU time sliced among many interactive users | Many independent networked computers appear as one system |
| User interaction | None | None / little | **Interactive** | Interactive, transparent remote access |
| CPU switching | When a job ends | When the running job **blocks** | On **timer** (quantum) and on blocking | Each node schedules its own CPUs; work may migrate |
| Main goal | Reduce set-up time | **Maximise CPU utilisation** | **Minimise response time** | **Resource sharing**, speed-up, reliability |
| Hardware | Single CPU | Single CPU | Single CPU (or more) | Multiple machines, each with its own memory and clock |
| Communication | — | — | — | Message passing over a network |
| Example | Early IBM 1401 payroll jobs | IBM OS/360 | UNIX, Multics | Amoeba, cluster/cloud systems |

**Batch:** the operator batches jobs with similar needs; no interaction; the CPU sits idle during I/O.
**Multiprogramming:** keeps several jobs in memory so the CPU always has work; needs job scheduling, memory management and CPU scheduling.
**Time sharing:** logical extension of multiprogramming with very frequent switching, so each user gets the illusion of a dedicated machine; needs virtual memory, file system, protection.
**Distributed:** loosely coupled processors connected by a network; offers resource sharing, computation speed-up (load sharing), reliability and communication.$aa21d1c35$, $aee9c943c$Use a comparison table with the same rows for all four types (interaction, when the CPU switches, goal, example).$aee9c943c$, $a8cfc557b$[{"point": "Batch", "marks": 1}, {"point": "Multiprogramming", "marks": 1.5}, {"point": "Time sharing", "marks": 1.5}, {"point": "Distributed", "marks": 1}]$a8cfc557b$::jsonb, 5, $affe71206$written$affe71206$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aedda60df$b2cb9f07-33e5-4c78-a379-70d07b59d931$aedda60df$::uuid, $aeaf93d68$> **Note:** N depends on the roll number. Solved for the example in the question, roll no. 180854, so **N = 4**: C arrives at 4, D has priority 4. Higher number = higher priority.

| Process | Burst | Arrival | Priority |
|---|---|---|---|
| A | 4 | 0 | 2 |
| B | 3 | 3 | 3 |
| C | 6 | 4 | 6 |
| D | 5 | 5 | 4 |
| E | 1 | 15 | 4 |

### Priority (non-preemptive)
- 0–4: A (only process).
- t = 4: B (3), C (6) ready → C (highest) runs 4–10.
- t = 10: B (3), D (4) → D runs 10–15.
- t = 15: B (3), E (4) → E runs 15–16, then B 16–19.

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736207/focus_fox/pyq_answers/operating_systems/b2cb9f07-1.png)
*Priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| A | 0 | 4 | 2 | 4 | 4 | 0 | 0 |
| B | 3 | 3 | 3 | 19 | 16 | 13 | 13 |
| C | 4 | 6 | 6 | 10 | 6 | 0 | 0 |
| D | 5 | 5 | 4 | 15 | 10 | 5 | 5 |
| E | 15 | 1 | 4 | 16 | 1 | 0 | 0 |

(i) **Average WT = (0 + 13 + 0 + 5 + 0)/5 = 18/5 = 3.6 ms**
(ii) TAT: A = 4, B = 16, C = 6, D = 10, E = 1
(iii) **Order of completion:** A → C → D → E → B

### Round Robin (q = 2)
Queue: t=4 [B, C] · t=6 [C, D, B] · t=8 [D, B, C] · t=10 [B, C, D] · t=11 [C, D] · t=13 [D, C] · t=15 [C, E, D] ...

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736208/focus_fox/pyq_answers/operating_systems/b2cb9f07-2.png)
*RR Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| A | 0 | 4 | 2 | 4 | 4 | 0 | 0 |
| B | 3 | 3 | 3 | 11 | 8 | 5 | 1 |
| C | 4 | 6 | 6 | 17 | 13 | 7 | 2 |
| D | 5 | 5 | 4 | 19 | 14 | 9 | 3 |
| E | 15 | 1 | 4 | 18 | 3 | 2 | 2 |

(i) **Average WT = (0 + 5 + 7 + 9 + 2)/5 = 23/5 = 4.6 ms**
(ii) TAT: A = 4, B = 8, C = 13, D = 14, E = 3
(iii) **Order of completion:** A → B → C → E → D$aeaf93d68$, $adfb7d112$Write your N and the priority convention (higher digit = higher priority) first; then give all three items asked for each algorithm.$adfb7d112$, $a3376c45b$[{"point": "Priority schedule", "marks": 1.5}, {"point": "Priority WT/TAT/order", "marks": 1}, {"point": "RR schedule", "marks": 1.5}, {"point": "RR WT/TAT/order", "marks": 1}]$a3376c45b$::jsonb, 5, $af81678a4$written$af81678a4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac5921e39$cc4e00da-de2b-45e4-80e6-aa9c57102b65$ac5921e39$::uuid, $aa34420a2$### Starvation
**Starvation (indefinite blocking)** occurs when a process that is ready to run **waits indefinitely** because other processes are always preferred over it. It is typical of **priority scheduling** and **SJF/SRTF**: a steady stream of higher-priority (or shorter) processes can prevent a low-priority (or long) process from ever getting the CPU. It can also occur with resources (a process repeatedly chosen as a deadlock victim, or unfair semaphore queues).

> **Example:** in 1973 when the IBM 7094 at MIT was shut down, a low-priority process submitted in 1967 was found still waiting.

### Prevention
- **Aging:** gradually **increase the priority** of processes that wait a long time (e.g. +1 every 15 minutes), so every process eventually reaches the highest priority.
- Use **fair algorithms** (Round Robin, FCFS queues) or multilevel feedback queues with promotion.
- **FIFO queues** on semaphores and locks give bounded waiting.
- In deadlock recovery, include the **number of rollbacks** in the victim-selection cost so the same process is not always chosen.

### Cascading termination
Some operating systems **do not allow a child process to exist if its parent has terminated**. When a parent terminates (normally or abnormally), **all its children, and their children, are also terminated** by the OS. This is **cascading termination**, initiated by the operating system.
> **Example:** in such a system, killing a shell process terminates every program started from that shell. (In UNIX/Linux, orphans are instead re-parented to `init`/`systemd`.)$aa34420a2$, $a1a88e9ec$Answer all three parts: starvation definition, aging as the prevention, and cascading termination as the OS killing all descendants of a terminated parent.$a1a88e9ec$, $aae324a9c$[{"point": "Starvation definition", "marks": 1.5}, {"point": "Prevention (aging etc.)", "marks": 1.5}, {"point": "Cascading termination", "marks": 2}]$aae324a9c$::jsonb, 5, $a247e19ee$written$a247e19ee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac3b87829$67c9ba47-e723-4af0-9173-0ab5cc468df0$ac3b87829$::uuid, $af66710b5$> **Note:** N = roll number mod 100 differs per student. Solved for **N = 53** (e.g. roll number ending in 53, the standard textbook start). Use the same method with your own N.

**FCFS** serves requests strictly in queue order: 98, 183, 37, 122, 14, 124, 65, 67.

Order: 53 → 98 → 183 → 37 → 122 → 14 → 124 → 65 → 67

```
|98-53| + |183-98| + |37-183| + |122-37| + |14-122| + |124-14| + |65-124| + |67-65|
= 45 + 85 + 146 + 85 + 108 + 110 + 59 + 2 = 640
```
**Total head movement = 640 cylinders.**

![FCFS head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736152/focus_fox/pyq_answers/operating_systems/67c9ba47-1.png)
*FCFS head movement*

**General formula:** total = |98 − N| + 85 + 146 + 85 + 108 + 110 + 59 + 2 = **|98 − N| + 595**. For N = 53 this gives 45 + 595 = 640.$af66710b5$, $a5c957dea$Write your N, then sum every seek distance; only the first term depends on N.$a5c957dea$, $a54ece292$[{"point": "Correct order", "marks": 1}, {"point": "Seek distances", "marks": 2.5}, {"point": "Total", "marks": 1.5}]$a54ece292$::jsonb, 5, $ae970fe49$written$ae970fe49$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a45cd586b$a064ff33-c975-46d7-b479-617f95207a73$a45cd586b$::uuid, $ad1a035ef$### Why SJF and SRTF cannot be applied directly
SJF/SRTF need the **length of the next CPU burst** of every process to choose the shortest one. In a real system the OS **cannot know the future CPU burst** in advance:
- for **short-term (CPU) scheduling** there is no way to know how long the next burst will be;
- user estimates are unreliable (users may under-estimate to get priority);
- SJF/SRTF can also cause **starvation** of long processes.

So SJF is optimal in theory (minimum average waiting time) but not implementable exactly.

### Solution: predict the next burst (exponential averaging)
The next CPU burst is predicted from the measured lengths of previous bursts:

$$\tau_{n+1} = \alpha \, t_n + (1 - \alpha)\, \tau_n, \quad 0 \le \alpha \le 1$$

- t<sub>n</sub> = actual length of the n<sup>th</sup> CPU burst (recent history);
- τ<sub>n</sub> = previous prediction (past history);
- α controls the weight: α = 0 ignores recent history; α = 1 uses only the last burst; commonly **α = 1/2**.

> **Example:** τ<sub>0</sub> = 10, α = 1/2, actual bursts 6, 4, 6: τ<sub>1</sub> = 0.5 × 6 + 0.5 × 10 = 8; τ<sub>2</sub> = 0.5 × 4 + 0.5 × 8 = 6; τ<sub>3</sub> = 0.5 × 6 + 0.5 × 6 = 6.

The scheduler then picks the process with the **shortest predicted burst** (approximate SJF/SRTF). Starvation is handled with **aging**; in batch (long-term) scheduling the user-supplied **time limit** can be used as the estimate. Multilevel feedback queues approximate SJF without explicit prediction.$ad1a035ef$, $ab055c8be$Give the reason (future burst unknown) and the exponential-averaging formula with a short numerical example.$ab055c8be$, $ae78afd57$[{"point": "Why SJF/SRTF are impractical", "marks": 2}, {"point": "Exponential averaging formula", "marks": 2}, {"point": "Example/other remedies", "marks": 1}]$ae78afd57$::jsonb, 5, $a197f53c0$written$a197f53c0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac2002694$d8a47b92-e24d-468c-ae95-b52d203ebbd5$ac2002694$::uuid, $a00ab7e56$> **Note:** X = roll no. % 7 depends on the student. Worked in full for **X = 0**; the table at the end gives every possible X. The difference is **3 in every case**.

Reference string (X = 0): 7, 0, 1, 2, 0, 3, 0, 4, 2, 3, 0, 3, 2, 1, 2, 0, 1, **0**, 0, 1 — 3 frames, initially empty (F = fault).

### Optimal (OPT)
Replace the page whose next use is farthest in the future.

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 1 | 2 | 0 | 1 | 0 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 4 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | H | **F** | H | H | **F** | H | H | H | H | H | H |

OPT page faults = **8**

### LRU
Replace the page that has not been used for the longest time.

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 1 | 2 | 0 | 1 | 0 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 4 | 4 | 4 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 | 3 | 3 | 3 | 3 | 3 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 3 | 3 | 3 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | **F** | **F** | **F** | H | H | **F** | H | **F** | H | H | H | H |

LRU page faults = **11**

**Difference = 11 − 8 = 3** (LRU causes 3 more faults than OPT).

### All possible values of X
| X | OPT faults | LRU faults | LRU − OPT |
|---|---|---|---|
| 0 | 8 | 11 | 3 |
| 1 | 8 | 11 | 3 |
| 2 | 8 | 11 | 3 |
| 3 | 9 | 12 | 3 |
| 4 | 9 | 12 | 3 |
| 5 | 9 | 12 | 3 |
| 6 | 9 | 12 | 3 |

For X = 0, 1, 2 the 18th reference is a page already in memory under both algorithms. For X = 3–6 it causes one extra fault in each. Either way **the difference is 3**.$a00ab7e56$, $abdcf9068$Show the frame contents after every reference and mark the faults. OPT must never fault more than LRU, which is a quick sanity check.$abdcf9068$, $a65d1ec7f$[{"point": "OPT trace and fault count", "marks": 1}, {"point": "LRU trace and fault count", "marks": 1}, {"point": "Difference", "marks": 1}]$a65d1ec7f$::jsonb, 3, $a972e51bd$written$a972e51bd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a029eeafe$cbd4a6d6-eb6b-4e6a-8de5-86b354bd0b09$a029eeafe$::uuid, $a11f6d71b$- Page size = 4 KB = 2<sup>12</sup> bytes, so the **offset is 12 bits**.
- Virtual address = 56 bits, so the page number has 56 − 12 = **44 bits**.
- A conventional (single-level) page table has one entry per virtual page:

**Number of entries = 2<sup>56</sup> / 2<sup>12</sup> = 2<sup>44</sup> ≈ 1.76 × 10<sup>13</sup> entries.**

(Physical memory = 2<sup>32</sup> / 2<sup>12</sup> = 2<sup>20</sup> frames, so each entry needs a 20-bit frame number plus control bits. With 4-byte entries the table would take 2<sup>46</sup> bytes = 64 TB. This is why multilevel, hashed or inverted page tables are used.)$a11f6d71b$, $a300e8fea$The number of entries depends only on the virtual address size and page size; the physical address size gives only the entry width.$a300e8fea$, null, 2, $a011e4706$written$a011e4706$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7d615957$93aa93fa-6baf-400f-995b-4b6c6000c5a7$a7d615957$::uuid, $a6484d84a$**Constraints**
1. At most 10 persons inside the office.
2. At most 3 persons at the counters.
3. The 3 at the counters may not all be the same gender, so **at most 2 males and at most 2 females** can be at the counters at once.

**Semaphores**
```
semaphore inside  = 10;  // room capacity
semaphore counter = 3;   // three ticket counters
semaphore maleSlot   = 2;  // at most 2 males booking
semaphore femaleSlot = 2;  // at most 2 females booking
```

**Male**
```
void male() {
    wait(inside);        // enter office (blocks if 10 inside)
    wait(maleSlot);      // at most 2 males at the counters
    wait(counter);       // get a free counter
        book_ticket();
    signal(counter);
    signal(maleSlot);
    signal(inside);      // leave office
}
```

**Female**
```
void female() {
    wait(inside);
    wait(femaleSlot);    // at most 2 females at the counters
    wait(counter);
        book_ticket();
    signal(counter);
    signal(femaleSlot);
    signal(inside);
}
```

**Why it is correct**
- `inside` admits at most 10 persons. The 11th blocks until someone leaves.
- `counter` lets at most 3 book at a time.
- `maleSlot` and `femaleSlot` cap each gender at 2. With 3 people booking, the only mixes possible are 2M + 1F or 1M + 2F; 3M or 3F cannot happen.
- **No deadlock:** every process takes the semaphores in the same order (inside → gender slot → counter). A person holding `counter` waits for nothing else, so the counters are always released.
- **Progress:** if 2 males are booking and the third counter is free, a waiting female (her `femaleSlot` is free) gets it.$a6484d84a$, $a5148a3b3$Gender caps of 2 together with a counter semaphore of 3 enforce "not all same gender" without any busy-waiting. Always state the semaphore initial values and argue deadlock freedom.$a5148a3b3$, $a09f93818$[{"point": "Semaphores with correct initial values", "marks": 1}, {"point": "Male process", "marks": 1.5}, {"point": "Female process", "marks": 1.5}, {"point": "Correctness / deadlock-freedom argument", "marks": 1}]$a09f93818$::jsonb, 5, $ad17f2388$written$ad17f2388$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab64f23c3$c86dedcb-b594-4ca9-be3f-fd76a9e3b793$ab64f23c3$::uuid, $ae7202234$| Process | Thread |
|---|---|
| A program in execution; the unit of **resource ownership**. | A unit of **CPU execution** within a process (lightweight process). |
| Has its own address space (code, data, heap), open files and PCB. | Shares the code, data and open files of its process; has only its own PC, registers and stack (TCB). |
| Creation, termination and context switch are **expensive**. | Creation and switching are **cheap**. |
| Processes are isolated; they communicate by IPC. | Threads of one process communicate directly through shared memory. |
| A crash usually affects only that process. | A faulty thread can crash the whole process. |

![Single- vs multithreaded process](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736236/focus_fox/pyq_answers/operating_systems/c86dedcb-1.png)
*Single- vs multithreaded process*$ae7202234$, $afbee3b4a$Key point: threads share the address space and resources; each has its own stack, registers and PC.$afbee3b4a$, null, 2, $a01002131$written$a01002131$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afc86c9f7$1f4b8821-0517-4d7f-b769-2cec85f82eae$afc86c9f7$::uuid, $ae30b8ba9$**True, in the sense that it adjusts (regulates) the degree of multiprogramming.**

The **degree of multiprogramming** is the number of processes in main memory. The **medium-term scheduler** (swapper) **swaps out** partially executed processes to disk when memory is over-committed or thrashing occurs. This **reduces** the degree. Later it **swaps them back in** and raises it again. So it keeps the degree at a level the system can sustain.

![Medium-term scheduling](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736086/focus_fox/pyq_answers/operating_systems/1f4b8821-1.png)
*Medium-term scheduling*

Note: the **long-term (job) scheduler** is the one that primarily **controls** the degree, by deciding which new jobs are admitted. The medium-term scheduler fine-tunes it at run time.$ae30b8ba9$, $ad8697ef7$Examiners accept "true" when the swap-in/swap-out mechanism is explained. Mention that the long-term scheduler sets the degree and the medium-term scheduler adjusts it.$ad8697ef7$, null, 2, $a62482da3$written$a62482da3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adb733553$126bbb7b-a9ce-43af-827a-eaab990277ed$adb733553$::uuid, $a600e4e4a$| Multiprogramming | Multiprocessing |
|---|---|
| **Several programs are kept in memory** and share a **single CPU**. | The system has **two or more CPUs** (processors). |
| The CPU switches to another job when the current one waits (e.g. for I/O). | Several processes run **simultaneously**, one on each CPU. |
| **Concurrency** (interleaved execution) only, not true parallelism. | **True parallelism**. |
| Goal: keep the CPU busy (maximise CPU utilisation). | Goals: higher throughput, reliability and fault tolerance. |
| Less expensive, simpler hardware. | More expensive hardware; needs SMP/AMP support. |$a600e4e4a$, $a71f31758$One CPU with many programs vs many CPUs is the core distinction.$a71f31758$, null, 2, $a66ac6fa8$written$a66ac6fa8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3d76cf2c$83d6ec7d-72dd-4abd-a897-ed1f02210af5$a3d76cf2c$::uuid, $aaa9da86b$- **Concurrency:** several tasks are **in progress** at the same time; they make progress by **interleaving** on the CPU(s). This is possible even on a single core (time-slicing). It is about *dealing with* many things at once (structure).
- **Parallelism:** several tasks literally **execute at the same instant** on different cores/processors. It needs a multiprocessor or multicore system. It is about *doing* many things at once (execution).

On a **multiprocessor system** both appear. Threads are concurrent and, if there are at least as many cores as runnable threads, can run in parallel. A concurrent program on one core is **not** parallel, but every parallel execution is concurrent.

Example: 4 threads on 2 cores give 2 threads running in parallel at any moment, with all 4 progressing concurrently.$aaa9da86b$, $a6d5f2549$Use the "interleaved vs simultaneous" wording and give a single-core vs multicore example.$a6d5f2549$, null, 2, $acf6efaa5$written$acf6efaa5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad284ea4c$d11cba09-69dc-478b-9008-af6068d842dd$ad284ea4c$::uuid, $a40637d15$**Answer: (I) only one process can be active at a time within the monitor.**

A monitor guarantees **mutual exclusion**: its procedures are executed by at most one process at a time. Others calling a monitor procedure wait in the **entry queue**, and processes blocked on condition variables wait in **condition queues**. These queues can hold many processes, so (III) is false. (II) is false because more than one active process is never allowed.$a40637d15$, $acf1c6a03$Remember: a monitor = mutual exclusion on its procedures + condition variables for waiting.$acf1c6a03$, null, 2, $a66461f33$written$a66461f33$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a88e2027b$572da837-4dc3-485d-bb51-8c5f52675562$a88e2027b$::uuid, $a017d9bb2$**Yes, it is possible.**

- **Response time** = time of first CPU allocation − arrival time.
- **Waiting time** = total time spent in the ready queue = TAT − burst.

They are equal when a process, **once it gets the CPU, is never preempted** and runs to completion. Then all its waiting happens before its first run.

This can happen under a preemptive algorithm, for example:
- **SRTF** when no process with a shorter remaining time arrives during any run (e.g. all processes arrive at time 0);
- **RR** with a time quantum ≥ the largest burst (it degenerates to FCFS);
- **preemptive priority** when every later arrival has lower priority than the running process.

Example: P1 (AT 0, BT 2), P2 (AT 0, BT 4) under SRTF: P1 runs 0–2, P2 runs 2–6. RT = WT gives P1 = 0 and P2 = 2.$a017d9bb2$, $ad418dab3$Define both terms first and then give the condition "no preemption after the first run" with a small example.$ad418dab3$, null, 2, $a68517709$written$a68517709$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad780e786$fd11b0ff-6541-44e2-8656-5ca735a9947d$ad780e786$::uuid, $a850abe45$**Assumptions:** 1 = highest priority. A waiting process's priority number drops by 1 after every 2 consecutive units in the ready queue (minimum 1); the counter restarts when it gets the CPU. A boosted priority is kept. The running process is preempted only by a **strictly** higher priority. Ties go to the earlier arrival.

| Process | Burst | Arrival | Priority |
|---|---|---|---|
| P1 | 2 | 7 | 5 |
| P2 | 6 | 0 | 7 |
| P3 | 3 | 4 | 5 |
| P4 | 5 | 5 | 4 |
| P5 | 4 | 8 | 3 |

**Trace** (priorities at the decision instant)
- t = 0: only P2 (7) runs. t = 4: P3 (5) arrives → preempts P2.
- t = 5: P4 (4) arrives → preempts P3. P2 aged 7 → 6 at t = 6.
- t = 7: P1 (5) arrives; P3 aged 5 → 4 (equal to P4, no preemption).
- t = 8: P5 (3) arrives → preempts P4. P2 → 5.
- t = 9–10: P1 → 4, P3 → 3, P2 → 4, P4 → 3 (equal to P5, no preemption).
- t = 11: P3 has aged to **2** → preempts P5 (3); runs 11–13 and finishes.
- t = 13: P4 (2), P1 (2), P5 (2), P2 (3) → P4 (earliest arrival) runs 13–15 and finishes.
- t = 15: P1 (1), P5 (1), P2 (2) → P1 runs 15–17 and finishes.
- t = 17: P2 (1), P5 (1) → P2 runs 17–19, then P5 19–20.

![Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736290/focus_fox/pyq_answers/operating_systems/fd11b0ff-1.png)
*Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 7 | 2 | 5 | 17 | 10 | 8 | 8 |
| P2 | 0 | 6 | 7 | 19 | 19 | 13 | 0 |
| P3 | 4 | 3 | 5 | 13 | 9 | 6 | 0 |
| P4 | 5 | 5 | 4 | 15 | 10 | 5 | 0 |
| P5 | 8 | 4 | 3 | 20 | 12 | 8 | 0 |

- **Average waiting time = (8 + 13 + 6 + 5 + 8)/5 = 40/5 = 8 units**
- **Average response time = (8 + 0 + 0 + 0 + 0)/5 = 8/5 = 1.6 units**
- **Average turnaround time = (10 + 19 + 9 + 10 + 12)/5 = 60/5 = 12 units**$a850abe45$, $afc8ba374$Write the priority of every waiting process at each 2-unit step. Most mistakes come from forgetting that aging also lets a waiting process preempt the running one.$afc8ba374$, $a6a6c7802$[{"point": "Correct aging trace", "marks": 2}, {"point": "Gantt chart", "marks": 1}, {"point": "WT, RT, TAT table", "marks": 1}, {"point": "Averages", "marks": 1}]$a6a6c7802$::jsonb, 5, $a91934c0b$written$a91934c0b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af59071bd$a63c37d2-e4e5-422c-9566-52c512ddeb37$af59071bd$::uuid, $ae8547e76$| Aspect | Layered approach | Modular approach | Microkernel |
|---|---|---|---|
| Structure | OS split into **layers** 0 (hardware) … N (user interface); each layer uses only the services of the layer below. | Kernel has a **core** plus **loadable kernel modules** (file systems, drivers, scheduling classes) linked at boot or run time. | **Minimal kernel** (IPC, basic scheduling, low-level memory management); other services run as **user-level servers**. |
| Communication | Calls to the lower layer only. | Any module can call any other directly through defined interfaces (in kernel). | **Message passing** through the kernel. |
| Advantages | Simple to build, debug and verify, layer by layer. | Flexible, efficient (no message passing), extensible at run time. | Easy to extend and port; more secure and reliable (a crashed server does not crash the kernel). |
| Disadvantages | Hard to define layers; every call crosses many layers, so it is **slow**. | A buggy module can crash the whole kernel. | **Performance overhead** from user-to-kernel messages and context switches. |
| Examples | THE OS, early MULTICS-like designs | Linux, Solaris | Mach, QNX, MINIX 3 (macOS uses a hybrid) |$ae8547e76$, $ad947118b$Compare all three on structure, communication, pros/cons and an example. The table format scores well.$ad947118b$, $a8fb28551$[{"point": "Layered", "marks": 1}, {"point": "Modular", "marks": 0.5}, {"point": "Microkernel", "marks": 1}]$a8fb28551$::jsonb, 2.5, $a02c69fe6$written$a02c69fe6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aae01357c$2fed0552-7639-444c-973b-8a261813fbb2$aae01357c$::uuid, $a317d36ce$This is the **sleeping-barber problem** with one dentist (barber), one treatment chair and **5 waiting chairs**.

**Shared data**
```
#define CHAIRS 5
int waiting = 0;            // patients sitting outside
semaphore patients = 0;     // number of waiting patients (dentist sleeps on it)
semaphore dentist  = 0;     // dentist ready to treat
semaphore mutex    = 1;     // protects 'waiting'
```

**Dentist**
```
void dentist_proc() {
    while (true) {
        wait(patients);     // (a) sleep if there is no patient
        wait(mutex);
        waiting = waiting - 1;   // call one patient inside
        signal(dentist);    // dentist is ready for him
        signal(mutex);
        treat_patient();
    }
}
```

**Patient**
```
void patient_proc() {
    wait(mutex);
    if (waiting < CHAIRS) {      // a chair is free
        waiting = waiting + 1;
        signal(patients);        // wake the dentist if asleep
        signal(mutex);
        wait(dentist);           // wait until the dentist calls
        get_treatment();
    } else {
        signal(mutex);           // (c) all 5 chairs full
        leave_clinic();
    }
}
```

**How the conditions are met**
- **(a)** The dentist comes first, finds `patients = 0` and blocks on `wait(patients)`, i.e. waits for a patient.
- **(b)** When the clinic is empty, an arriving patient increments `waiting` and signals `patients`. The dentist wakes at once, decrements `waiting` and signals `dentist`, so the patient goes straight inside without waiting.
- **(c)** If the dentist is busy, a patient sits outside when `waiting < 5` and blocks on `dentist`. Otherwise he **leaves**.
- `mutex` makes the test-and-update of `waiting` atomic, so two patients cannot take the same last chair.$a317d36ce$, $a34acffbe$Recognise it as the sleeping-barber problem. The three semaphores and the "leave if waiting == CHAIRS" branch must all appear.$a34acffbe$, $a6a48faa2$[{"point": "Semaphores and shared variables with initial values", "marks": 1}, {"point": "Dentist code", "marks": 1.5}, {"point": "Patient code with leave branch", "marks": 1.5}, {"point": "Explanation of (a), (b), (c)", "marks": 1}]$a6a48faa2$::jsonb, 5, $ab645b9f3$written$ab645b9f3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aebc9c116$61aa445e-b098-492d-a798-99ece1df978f$aebc9c116$::uuid, $a6d2e07cd$| System programs | Application programs |
|---|---|
| Provide a **convenient environment for program development and execution**; they sit between the OS and applications. | Solve **user-specific problems** (business, entertainment, education). |
| Closely tied to the OS and hardware; often need privileged services. | Run on top of the OS and system programs; use system calls through libraries. |
| Usually supplied **with the OS**. | Installed by users as needed. |
| Examples: file managers, compilers, assemblers, linkers/loaders, editors, command interpreter (shell), status information tools, communication utilities, background services (daemons). | Examples: web browsers, word processors, spreadsheets, games, media players, database clients. |
| Users can rarely do without them. | The system runs without any given application. |

Categories of system programs: file management, status information, file modification, programming-language support, program loading and execution, communications, background services.$a6d2e07cd$, $a32c7d597$Give definitions and at least three examples on each side; listing the textbook categories of system programs earns extra credit.$a32c7d597$, null, 2.5, $af08cbd91$written$af08cbd91$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0b0cdcd4$bb44799e-67e5-4f7e-bd17-6dcb2d12f048$a0b0cdcd4$::uuid, $a72517328$### (i) x with binary semaphore s = 1
`wait(s)` and `signal(s)` with s = 1 allow **only one** INCR inside the critical section at a time. So `x = x + 1` (load, add, store) is never interleaved and every increment takes effect.

5 threads each add 1: **x = 10 + 5 = 15**. **Minimum = maximum = 15.**

### (ii) y with counting semaphore mutex = 2
Now **two** DECR threads can be inside the critical section together. `y = y − 1` is really three steps (`R = y; R = R − 1; y = R`), so a **lost update** is possible.

- **Minimum:** no interleaving inside the CS. All 3 decrements count: **y = 5 − 3 = 2**.
- **Maximum:** make 2 of the 3 updates get lost:
  1. P1 reads y = 5; P2 reads y = 5 (both inside, mutex = 0).
  2. P1 writes 4, signals; P3 enters, reads 4, writes 3, signals.
  3. P2 (still holding the stale value 5) writes **4**.

  Final **y = 4**. It cannot be 5, because the last write is always (value read) − 1 ≤ 4.

| Variable | Minimum | Maximum |
|---|---|---|
| x | 15 | 15 |
| y | 2 | 4 |$a72517328$, $a6cf98e6b$Break y = y − 1 into load/decrement/store and show the interleaving that gives the maximum; mutex = 2 is not mutual exclusion.$a6cf98e6b$, $afb340cfe$[{"point": "x min = max = 15 with reason", "marks": 2}, {"point": "y minimum 2", "marks": 1}, {"point": "y maximum 4 with interleaving", "marks": 2}]$afb340cfe$::jsonb, 5, $a8b1ca337$written$a8b1ca337$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6f5982d5$5bbd30b3-2764-4013-8cf4-5e0be2acca8f$a6f5982d5$::uuid, $ad290a471$**Process–thread relationship**
A process is the unit of resource ownership (address space, open files, signals). A thread is the unit of dispatching **inside** a process. Every process has at least one thread. All threads of a process share its code, data and files, but each has its own thread ID, PC, register set and stack.

![Process with one vs many threads](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736142/focus_fox/pyq_answers/operating_systems/5bbd30b3-1.png)
*Process with one vs many threads*

**Multithreading models** (mapping user threads to kernel threads):

![Multithreading models](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736143/focus_fox/pyq_answers/operating_systems/5bbd30b3-2.png)
*Multithreading models*

1. **Many-to-one:** many user threads map to one kernel thread. Thread management is in user space and fast. One blocking call blocks the whole process, and there is no parallelism on multicore. Example: Solaris Green Threads, early GNU Portable Threads.
2. **One-to-one:** each user thread gets its own kernel thread. This gives more concurrency and true parallelism; a blocking call blocks only that thread. Creating a kernel thread per user thread is costly, so the number of threads may be limited. Example: Linux, Windows.
3. **Many-to-many:** many user threads are multiplexed onto a smaller or equal number of kernel threads. This combines the advantages: many threads, parallelism, and no blocking of the whole process. It is complex to implement. The **two-level model** is a variant that also allows a one-to-one binding.$ad290a471$, $a006f804f$Draw the three mapping diagrams and give one advantage and one drawback of each.$a006f804f$, $a9abd0e59$[{"point": "Process–thread relationship", "marks": 1}, {"point": "Three models with diagram and pros/cons", "marks": 1.5}]$a9abd0e59$::jsonb, 2.5, $a462772a1$written$a462772a1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1f61acd9$1414a980-37cd-4b28-bf0f-9d13a0e0807d$a1f61acd9$::uuid, $a0dcef29f$**Tracing the forks**
- **fork 1** (outer `if`): the parent P gets a PID (> 0, true); the child **C1** gets 0 and goes to the `else`, printing **"3 "**.
- In P, **fork 2** runs inside `if (!fork())`:
  - P gets a PID, so `!PID` is false → `else` → P prints **"2 "**.
  - The child **C2** gets 0, so `!0` is true. It runs **fork 3**, creating **C3**. Both C2 and C3 print **"1 "**.
- Every process then executes `printf("4 ")`.

![Process tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736066/focus_fox/pyq_answers/operating_systems/1414a980-1.png)
*Process tree*

**Total: 4 processes.** Output: "1 " ×2, "2 " ×1, "3 " ×1, "4 " ×4 (8 tokens). Each process prints its own digit before its "4". The interleaving between processes depends on scheduling. One possible output:

**2 4 3 4 1 4 1 4**$a0dcef29f$, $a22ae6f3f$State how many times each value prints and that the order is nondeterministic. Draw the tree with the fork that creates each child.$a22ae6f3f$, $a097adb01$[{"point": "Correct trace of fork return values", "marks": 1}, {"point": "Process tree", "marks": 0.5}, {"point": "Correct output with counts", "marks": 1}]$a097adb01$::jsonb, 2.5, $aa650cd59$written$aa650cd59$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a62e603af$1afd7e8a-e570-4de5-b9f0-4807e19b5cb8$a62e603af$::uuid, $a9dc0e189$`printf()` is a **C library function** that runs in **user mode**. It formats the string into a buffer and then calls the **`write()` system call** to output it.

**(i) User mode → kernel (privileged) mode**
1. The library wrapper for `write` puts the **system-call number** and the arguments (fd = 1, buffer address, length) in registers.
2. It executes a **trap instruction** (`syscall` / `int 0x80` / `svc`).
3. The hardware **saves the user context** (PC, flags/PSW, stack pointer) and switches to the kernel stack.
4. It **sets the mode bit to 0 (kernel)** and jumps through the **trap/interrupt vector** to the system-call handler.
5. The handler validates the arguments, indexes the **system-call table** with the number and runs `sys_write`. This calls the terminal/console **device driver**, which outputs the characters.

**(ii) Kernel mode → user mode**
1. The kernel puts the **return value** (bytes written or an error code) in a register.
2. It executes a **return-from-trap** instruction (`sysret` / `iret` / `eret`). This restores the saved PC and registers and **sets the mode bit back to 1 (user)**.
3. Execution resumes in the library wrapper just after the trap; `printf` returns to the program. (The scheduler may run another process first if the call blocked.)

Mode bit: **0 = kernel, 1 = user**. Only the trap can raise privilege, and only the privileged return instruction lowers it.$a9dc0e189$, $a8806638a$Mention printf → write() system call → trap → mode bit change → system-call table → return-from-trap. Examiners look for the mode bit.$a8806638a$, $a17480167$[{"point": "User → kernel steps (trap, mode bit, vector)", "marks": 1.25}, {"point": "Kernel → user steps (return-from-trap)", "marks": 1.25}]$a17480167$::jsonb, 2.5, $a763dc653$written$a763dc653$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a148a85d8$49607b83-3c0f-4dfa-a0b7-1290508eea51$a148a85d8$::uuid, $a94afd7c7$Label the calls: `if (f1 && !f2) { if (f3 || f4) { f5; } }` (f = fork).

**Trace**
- **f1:** the parent P gets > 0 (true) and evaluates f2. The child **C1** gets 0, so `&&` short-circuits to false and C1 goes straight to printf.
- **f2:** P gets > 0, so `!f2` is false and P skips the block. The child **C2** gets 0, so `!0` is true and C2 enters the block.
- In C2, **f3:** C2 gets > 0, so `||` short-circuits to true and C2 runs **f5**, creating **C4**. The child **C3** gets 0 and evaluates **f4**:
  - C3 gets > 0 (true) and runs **f5**, creating **C6**;
  - the child **C5** gets 0, so the condition is false and C5 skips f5.

![Process tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736115/focus_fox/pyq_answers/operating_systems/49607b83-1.png)
*Process tree (fN = fork call that created the child; every node prints "2 ")*

**Total processes = 7** (P, C1, C2, C3, C4, C5, C6). Every process reaches `printf("2 ")` once, so the output is:

**2 2 2 2 2 2 2** (seven 2s; the order of the processes varies, but all tokens are identical)$a94afd7c7$, $a6dc90d73$Apply short-circuit evaluation of && and || carefully at every fork, then count the leaves and internal nodes of the tree.$a6dc90d73$, $ab8da0519$[{"point": "Short-circuit trace", "marks": 1}, {"point": "Process tree", "marks": 0.5}, {"point": "7 processes, output", "marks": 1}]$ab8da0519$::jsonb, 2.5, $a7bb818e6$written$a7bb818e6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a82661c$4cccbcda-368b-4fc4-b498-080eccaa451d$a9a82661c$::uuid, $abae3f5b7$**(1) CPU utilisation vs response time**
High utilisation favours few context switches and long CPU bursts (e.g. FCFS, large quanta). Good response time needs **frequent context switching** (small quantum) so interactive processes get the CPU quickly. Each switch is pure overhead in which no user work is done, so improving response time **lowers CPU utilisation**.

**(2) Average turnaround time vs maximum waiting time**
Average turnaround time is minimised by **SJF/SRTF**, which always runs the shortest jobs first. Long jobs can then wait indefinitely (**starvation**), so the **maximum waiting time becomes very large**. Bounding the maximum wait (FCFS, RR, aging) runs some long jobs before short ones and **raises the average turnaround time**.

**(3) I/O device utilisation vs CPU utilisation**
To keep I/O devices busy, the scheduler must give priority to **I/O-bound** processes so they issue their next I/O quickly. Meanwhile CPU-bound processes wait and the CPU may idle. Favouring **CPU-bound** processes keeps the CPU busy but leaves devices idle (the **convoy effect** in FCFS). Maximising both needs a careful **mix** of I/O-bound and CPU-bound processes, which is hard to achieve simultaneously.$abae3f5b7$, $a380d24b1$For each pair, name the policy that helps one criterion and explain why it hurts the other (context-switch overhead, starvation, convoy effect).$a380d24b1$, $a477b0061$[{"point": "CPU utilisation vs response time", "marks": 1}, {"point": "Avg TAT vs max WT", "marks": 0.75}, {"point": "I/O vs CPU utilisation", "marks": 0.75}]$a477b0061$::jsonb, 2.5, $a5d1e1dc4$written$a5d1e1dc4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adbec0034$95d28688-a800-4f17-bc12-52ec9e2574df$adbec0034$::uuid, $a0bf9070c$> **Note:** N depends on the roll number. Solved for the example roll no. 180854, so **N = 4**: C has priority 4 and D arrives at 4. A **lower number = higher priority** is assumed.

| Process | Burst | Arrival | Priority |
|---|---|---|---|
| A | 10 | 0 | 3 |
| B | 17 | 5 | 2 |
| C | 5 | 9 | 4 |
| D | 2 | 4 | 1 |
| E | 9 | 7 | 6 |

### Priority (preemptive)
- 0–4: A. At t = 4, D (priority 1) arrives and preempts A; D runs 4–6.
- t = 6: A (3), B (2) → B runs 6–23. E (6) at 7 and C (4) at 9 do not preempt.
- t = 23: A (3) runs 23–29, then C (4) 29–34, then E (6) 34–43.

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736175/focus_fox/pyq_answers/operating_systems/95d28688-1.png)
*Priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| A | 0 | 10 | 3 | 29 | 29 | 19 | 0 |
| B | 5 | 17 | 2 | 23 | 18 | 1 | 1 |
| C | 9 | 5 | 4 | 34 | 25 | 20 | 20 |
| D | 4 | 2 | 1 | 6 | 2 | 0 | 0 |
| E | 7 | 9 | 6 | 43 | 36 | 27 | 27 |

(a) **Average WT = (19 + 1 + 20 + 0 + 27)/5 = 67/5 = 13.4 ms**
(b) TAT: A = 29, B = 18, C = 25, D = 2, E = 36 (average 22 ms)
(c) **Order of completion:** D → B → A → C → E

### Round Robin (q = 3 ms)
- 0–6: A runs alone (two quanta; queue empty at t = 3). At t = 6 the queue is [D, B, A].
- D 6–8 (done) → B 8–11 → A 11–14 → E 14–17 → C 17–20 → B 20–23 → A 23–24 (done) → E 24–27 → C 27–29 (done) → B 29–32 → E 32–35 (done) → B 35–43 (done).

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736177/focus_fox/pyq_answers/operating_systems/95d28688-2.png)
*RR Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| A | 0 | 10 | 3 | 24 | 24 | 14 | 0 |
| B | 5 | 17 | 2 | 43 | 38 | 21 | 3 |
| C | 9 | 5 | 4 | 29 | 20 | 15 | 8 |
| D | 4 | 2 | 1 | 8 | 4 | 2 | 2 |
| E | 7 | 9 | 6 | 35 | 28 | 19 | 7 |

(a) **Average WT = (14 + 21 + 15 + 2 + 19)/5 = 71/5 = 14.2 ms**
(b) TAT: A = 24, B = 38, C = 20, D = 4, E = 28 (average 22.8 ms)
(c) **Order of completion:** D → A → C → E → B$a0bf9070c$, $a70f0adda$Write the ready queue at each quantum boundary for RR; a new arrival joins the queue before the preempted process. State the priority convention you use.$a70f0adda$, $a655d1b69$[{"point": "Priority Gantt chart", "marks": 1}, {"point": "Priority WT/TAT/order", "marks": 1.5}, {"point": "RR Gantt chart", "marks": 1}, {"point": "RR WT/TAT/order", "marks": 1.5}]$a655d1b69$::jsonb, 5, $a3ab01c6a$written$a3ab01c6a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab837cd49$6564159e-53e7-42a2-bc3b-0606fb83b8b3$ab837cd49$::uuid, $afe7b34be$SJF needs the **length of the next CPU burst**, which cannot be known in advance. The scheduler therefore **predicts** it from the process's past bursts using an **exponential average**:

**τ<sub>n+1</sub> = α · t<sub>n</sub> + (1 − α) · τ<sub>n</sub>**, with 0 ≤ α ≤ 1

- t<sub>n</sub> = actual length of the n-th (most recent) burst;
- τ<sub>n</sub> = previous prediction (the past history);
- τ<sub>0</sub> = an initial guess (a constant or the system average);
- α weights recent vs past behaviour: α = 0 means τ<sub>n+1</sub> = τ<sub>n</sub> (history only); α = 1 means τ<sub>n+1</sub> = t<sub>n</sub> (last burst only). Usually α = 1/2.

Expanding gives τ<sub>n+1</sub> = αt<sub>n</sub> + (1−α)αt<sub>n−1</sub> + … + (1−α)<sup>n+1</sup>τ<sub>0</sub>, so older bursts carry exponentially less weight.

**Example:** τ<sub>0</sub> = 10, α = 0.5, actual bursts 6, 4, 6, 4:
τ<sub>1</sub> = 0.5·6 + 0.5·10 = 8; τ<sub>2</sub> = 0.5·4 + 0.5·8 = 6; τ<sub>3</sub> = 0.5·6 + 0.5·6 = 6; τ<sub>4</sub> = 0.5·4 + 0.5·6 = 5.

The process with the **smallest predicted burst** is scheduled next.$afe7b34be$, $a77ac8984$Write the formula, explain every symbol and the effect of α, and show at least two steps of a numerical example.$a77ac8984$, $aec4cad5c$[{"point": "Formula with symbols", "marks": 1.5}, {"point": "Role of α / worked example", "marks": 1}]$aec4cad5c$::jsonb, 2.5, $ac904c439$written$ac904c439$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4a46de0$61fc05ad-5a50-4f9d-8a4f-dbce0dbef4fd$ae4a46de0$::uuid, $a68910c4a$> **Note:** N = (last digit of roll no. % 5) + 3 depends on the roll number. Solved for **N = 3** (e.g. last digit 0 or 5); P3's burst = 3. All processes are assumed to arrive at t = 0, and priority 1 is the highest.

### (i) SJF (non-preemptive)
Bursts: P5 = 1, P4 = 2, P2 = 3, P3 = 3, P1 = 5 (the tie P2/P3 goes to the lower index).

![SJF Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736148/focus_fox/pyq_answers/operating_systems/61fc05ad-1.png)
*SJF Gantt chart*

WT: P5 = 0, P4 = 1, P2 = 3, P3 = 6, P1 = 9.
**Average WT = (0 + 1 + 3 + 6 + 9)/5 = 19/5 = 3.8**

### (ii) Priority (non-preemptive)
Order by priority: P4 (1), P5 (2), P3 (3), P2 (4), P1 (5).

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736149/focus_fox/pyq_answers/operating_systems/61fc05ad-2.png)
*Priority Gantt chart*

WT: P4 = 0, P5 = 2, P3 = 3, P2 = 6, P1 = 9.
**Average WT = (0 + 2 + 3 + 6 + 9)/5 = 20/5 = 4**

For other N (3 to 7) only P3's position changes. For example, N = 7 gives SJF order P5, P4, P2, P1, P3 with average WT = (0 + 1 + 3 + 6 + 11)/5 = 4.2, and priority average WT = (0 + 2 + 3 + 10 + 13)/5 = 5.6.$a68910c4a$, $a2d1ade06$Draw both Gantt charts with time marks; waiting time = start time when all arrive at 0.$a2d1ade06$, $af5dec20f$[{"point": "SJF Gantt and avg WT", "marks": 1.25}, {"point": "Priority Gantt and avg WT", "marks": 1.25}]$af5dec20f$::jsonb, 2.5, $a5faae6dd$written$a5faae6dd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a60370183$cfc01e86-84ad-44a2-9124-66504a85c6e0$a60370183$::uuid, $a9df8a2a5$**Yes.** Threads of the same process share one address space. A switch between them saves and restores only the **thread context** (PC, registers, stack pointer). There is **no change of page tables / memory map**, so no TLB flush, and caches stay warm. A switch to a thread of another process must also change the address space (load new page-table base, flush the TLB, lose cache locality), so it is more expensive.$a9df8a2a5$, $ab913eb05$The key word is "address space": same process means no memory-map switch and no TLB flush.$ab913eb05$, null, 1, $a0d0da38f$written$a0d0da38f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaab9f856$adba0f30-c82d-496a-bbb9-65d6babcdef8$aaab9f856$::uuid, $aecdd0177$| Serial processing | Batch processing |
|---|---|
| No OS (1940s–50s): users accessed the machine **directly**, one at a time, through a sign-up sheet. | A **resident monitor** runs jobs one after another automatically. |
| Each user loaded the compiler, program and data manually (setup time per job). | Similar jobs are **batched** by the operator, reducing setup time. |
| Wastes CPU time during setup and scheduling slots. | No user interaction during execution; the CPU still idles during I/O. |$aecdd0177$, $a03c760fe$Serial = manual, one user at a time, no OS; batch = monitor plus job batching.$a03c760fe$, null, 1, $aba874d10$written$aba874d10$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8f72e153$c116fc6e-b064-4c13-a811-ac381c5d443b$a8f72e153$::uuid, $afe1cb980$Each **WAIT (P)** decrements S by 1 and each **SIGNAL (V)** increments it by 1:

**S = 10 − 6 + 4 = 8**

(No process blocks, because S never goes below 0 with 6 waits on an initial value of 10.)$afe1cb980$, $aa3d744e5$Count waits as −1 and signals as +1 from the initial value.$aa3d744e5$, null, 1, $a966ab7d5$written$a966ab7d5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a650ea797$c039e2a9-e953-4f94-9948-045e93e687db$a650ea797$::uuid, $a8a4907a5$The process runs in slices of 3, 3, 3, 3, 2 (5 slices, 14 units). Each time the quantum expires the timer interrupts. The scheduler finds **no other process** in the ready queue, so it **re-dispatches the same process**, and no process state is saved/restored for a different process.

**Number of context switches = 0.**

(If every quantum expiry is counted as a "switch", there are 4 timer interruptions: after 3, 6, 9 and 12 units.)$a8a4907a5$, $a8a5d75bb$A context switch means changing from one process to another. With a single process there is none.$a8a5d75bb$, null, 1, $ab85152cb$written$ab85152cb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae3487226$64a54a1d-775e-49d9-9075-8ab5298bd210$ae3487226$::uuid, $abae3c4a5$Context switching due to **preemption** does not occur in **non-preemptive** policies, where a process keeps the CPU until it finishes (or blocks):
1. **FCFS** (First-Come, First-Served)
2. **Non-preemptive SJF** (also non-preemptive priority)

A switch still happens only when a process completes and the next one is dispatched.$abae3c4a5$, $a86b0c838$Name non-preemptive algorithms; RR, SRTF and preemptive priority switch on preemption.$a86b0c838$, null, 1, $a3aa12913$written$a3aa12913$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1ba283de$1e29bbb0-c92d-44fc-89ac-d51a6037fa68$a1ba283de$::uuid, $aca326b45$The loop runs for i = 1, 2, 3, 4, so **fork() is called 4 times** in sequence. Each call doubles the number of processes: 1 → 2 → 4 → 8 → 16.

Total processes = 2<sup>4</sup> = 16, including the original parent.

**Child processes created = 2<sup>4</sup> − 1 = 15.**$aca326b45$, $ae638c50a$n sequential forks give 2^n processes and 2^n − 1 children; count the loop iterations carefully (i < 5 from 1 means 4).$ae638c50a$, null, 1, $ac246ae01$written$ac246ae01$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a643d1ef7$8c363287-0c50-48b0-88b3-161292bfbae1$a643d1ef7$::uuid, $a9d0d9fc9$Work arriving per minute = 10 processes × 3 s = 30 s of CPU service.

**CPU utilisation = 30 s / 60 s = 0.5 = 50%.** The CPU is busy about half of the time (arrival rate λ = 1/6 per s, service time 3 s, so ρ = λ × S = 0.5).$a9d0d9fc9$, $aba83e0eb$Utilisation = arrival rate × service time; keep the units consistent (per minute vs seconds).$aba83e0eb$, null, 1, $ae46f97f0$written$ae46f97f0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa05165ba$ca22dcdf-24d5-44f3-a2dc-d45497112a86$aa05165ba$::uuid, $a12e3defd$With 8 offset bits, logical address 0x00**F3** splits into:
- **segment number** = 0x00 (segment 0),
- **offset** = **0xF3** (243).

Physical address = segment base + offset, so

**Segment base = 0xFF15 − 0xF3 = 0xFE22.**

Check: 0xFE22 + 0xF3 = 0xFF15.$a12e3defd$, $a77a6e31c$The low 8 bits (2 hex digits) form the offset; subtract it from the physical address to get the base.$a77a6e31c$, null, 1, $abeca5689$written$abeca5689$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac1060298$61e19682-0b67-47c6-9f9d-88058fd2a516$ac1060298$::uuid, $a9f131ef7$Each P() decrements and each V() increments the semaphore:

7 − 20 + X = 5, so **X = 18**.$a9f131ef7$, $afb780f62$Set up initial − P + V = final.$afb780f62$, null, 1, $aff6c2a70$written$aff6c2a70$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5598d24f$c41d4d7e-a31a-40e4-895f-d36a377d7bd2$a5598d24f$::uuid, $a2b2eda80$An **acyclic-graph directory** lets a file or subdirectory appear in **more than one directory** (through links) while forbidding cycles.

![Acyclic-graph directory](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736229/focus_fox/pyq_answers/operating_systems/c41d4d7e-1.png)
*Acyclic-graph directory*

**Advantages**
- **Sharing:** users/projects can share files and subdirectories without copying; a change is seen by all.
- **Saves space** and avoids inconsistency between copies.
- **No cycles**, so searching and traversal terminate, and reference counts can decide deletion.$a2b2eda80$, $ad2612e7e$The key word is sharing without duplication; mention that no cycles keeps traversal simple.$ad2612e7e$, null, 1, $a39f63377$written$a39f63377$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a52bfef63$d1dc28b6-4897-4f17-bc6d-4893b1a4281c$a52bfef63$::uuid, $a049d8585$**False.** When the event a blocked process waits for (e.g. I/O completion) occurs, it moves **waiting → ready**. Only the **dispatcher** moves a process from **ready → running** when the scheduler selects it. The CPU may be busy with another process, so there is no direct waiting → running transition in the process state diagram.$a049d8585$, $ac290600a$Recall the five-state diagram: waiting goes only to ready.$ac290600a$, null, 1, $ae3b2a3b5$written$ae3b2a3b5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0428928b$de6f952d-e689-4859-8516-6b5833c854ca$a0428928b$::uuid, $ab6ac0e5f$Deadlock-free condition: total resources ≥ N × (max − 1) + 1, i.e. even if every process holds (2 − 1) = 1 resource, one resource remains for someone to finish.

N × 1 + 1 ≤ 6, so N ≤ 5 is **safe**.

**For N ≥ 6 the system can deadlock:** with 6 processes each holding 1 resource, none is left, and all wait forever for their second resource.$ab6ac0e5f$, $a9eb48896$Use the formula R ≥ N(m − 1) + 1 and state the boundary value clearly.$a9eb48896$, null, 1, $acbab4814$written$acbab4814$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a01339b2f$ce55606e-b872-47ba-9275-2d5b1ea4ac82$a01339b2f$::uuid, $a4306f224$The **long-term scheduler** decides which jobs are **admitted** into memory and so sets the degree of multiprogramming. Once admitted, it cannot undo a bad mix. The **medium-term scheduler** complements it: it **swaps out** partially executed processes when memory is over-committed or thrashing occurs, and swaps them back later. This dynamically **reduces or restores** the degree of multiprogramming and improves the CPU-bound/I-O-bound mix.$a4306f224$, $ae6cd823d$Long-term admits; medium-term corrects at run time by swapping.$ae6cd823d$, null, 1, $a4e3f9445$written$a4e3f9445$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0ff1502b$0ebb726b-aa80-4ed0-81c2-3be3f4cb746d$a0ff1502b$::uuid, $a558ef646$**Normally, no.** Deadlock needs **circular wait** among a set of processes, each holding a resource and waiting for one held by **another** process. With one process there is no other process to wait for.

Exception (implementation-dependent): a single process can **self-deadlock**, e.g. calling `wait()` twice on a non-recursive mutex/semaphore it already holds. It then blocks forever, but this is a programming error rather than a classic deadlock.$a558ef646$, $a7550a859$State the four conditions argument (circular wait needs ≥ 2 processes) and mention self-deadlock as an exception.$a7550a859$, null, 1, $a4aaf856e$written$a4aaf856e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b74ed28$c76019f6-227f-4e9f-9f66-dc863769c529$a4b74ed28$::uuid, $a11a2a603$**True.** Interactive users need a **short response time**. RR gives every ready process the CPU for one small **time quantum** in turn, so with n processes and quantum q, each waits at most **(n − 1) × q** before running again. No process can monopolise the CPU and none starves, so every user sees a quick response (the illusion of a dedicated machine). The quantum must be large compared with the context-switch time to keep the overhead low.$a11a2a603$, $a5a1e8208$Give the bounded wait (n − 1)q and the fairness/no-starvation argument.$a5a1e8208$, null, 1, $aa0a9eab6$written$aa0a9eab6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a742770a8$d543c9c8-9821-4b11-863d-b655b632b010$a742770a8$::uuid, $a30467475$| Device controller | Device driver |
|---|---|
| **Hardware** (electronic circuit) attached to the bus that operates a device. | **Software** (part of the OS kernel) that talks to the controller. |
| Has local buffer and registers (status, control, data); moves data between device and buffer. | Understands the controller's registers; gives the rest of the OS a uniform interface. |
| One per device type (e.g. SATA disk controller). | One per controller type; written by the device maker. |$a30467475$, $a6ecdc29f$Hardware vs software is the core point; say how they interact (driver programs controller registers).$a6ecdc29f$, null, 1, $a1d493604$written$a1d493604$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a4e4f4a$95386c22-5070-4669-b1e5-cf70bed576db$a9a4e4f4a$::uuid, $ae2bcbb25$Number of addressable locations = 2<sup>22</sup> = 4 M.
Each location holds 2 bytes.

**Memory size = 2<sup>22</sup> × 2 B = 2<sup>23</sup> B = 8 MB.**$ae2bcbb25$, $a3f38cdc1$Multiply the number of addresses by the size of each addressable unit.$a3f38cdc1$, null, 1, $a6b863976$written$a6b863976$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a06af17a1$e60e87fd-1b31-4ee5-bbc9-83403913232c$a06af17a1$::uuid, $af105a29a$**Justified (mostly true).** Running shorter processes first (SJF) is **provably optimal for average waiting time**: moving a short job before a long one reduces the short job's wait more than it increases the long job's. Example: bursts 10 and 2. Order 2, 10 gives average WT = (0 + 2)/2 = 1; order 10, 2 gives (0 + 10)/2 = 5. It also improves throughput and response for short interactive jobs. **Drawbacks:** burst lengths must be predicted, and long processes may **starve** (fixed by aging).$af105a29a$, $a3c0bdce8$Give the optimality argument with a small numeric example and mention starvation.$a3c0bdce8$, null, 1, $a28a0a154$written$a28a0a154$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa72aa144$e5016cfa-239e-4149-beb8-789b7bef2202$aa72aa144$::uuid, $a973ef4fb$### Types of operating systems
1. **Batch OS:** jobs with similar needs are grouped and run one after another by a resident monitor, with no user interaction. Example: early IBM systems.
2. **Multiprogramming OS:** several jobs are kept in memory. When one waits for I/O, the CPU switches to another, so CPU utilisation increases.
3. **Time-sharing (multitasking) OS:** the CPU switches rapidly among users/tasks using time slices, so each user gets interactive response. Example: Unix, Linux.
4. **Multiprocessor (parallel) OS:** two or more CPUs share memory and the clock (SMP/AMP), for throughput and reliability.
5. **Distributed OS:** loosely coupled computers on a network appear as one system; resource sharing, load sharing, reliability.
6. **Real-time OS:** guarantees responses within deadlines; **hard** RTOS (missile control, pacemaker) vs **soft** RTOS (multimedia).
7. **Network, mobile and embedded OS:** e.g. Windows Server, Android/iOS, firmware in appliances.

### Multitasking vs multiprogramming
| Multiprogramming | Multitasking (time sharing) |
|---|---|
| Goal: **maximise CPU utilisation**. | Goal: **minimise response time** for interactive users. |
| Switches to another job **only when the running job waits** (I/O) or finishes; non-preemptive. | Switches on **time-slice expiry** too (timer interrupt); preemptive. |
| No user interaction needed while jobs run. | Interactive; many users/tasks appear to run simultaneously. |
| Needs job scheduling and memory management. | Additionally needs CPU scheduling with timers, virtual memory, protection. |
| Example: early batch multiprogrammed systems. | Example: Unix, Windows, Linux desktops. |

Multitasking is a **logical extension of multiprogramming**: every multitasking OS is multiprogrammed, but not vice versa.$a973ef4fb$, $a72d89291$List at least five OS types with one-line descriptions, then use a table for the multitasking/multiprogramming difference, stressing time slices and response time.$a72d89291$, $a7a19e91d$[{"point": "Types of OS with description", "marks": 2.5}, {"point": "Multitasking vs multiprogramming", "marks": 2.5}]$a7a19e91d$::jsonb, 5, $a1bf9ee54$written$a1bf9ee54$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac9360a67$527e132a-56db-4d29-9d54-0156bced2ca5$ac9360a67$::uuid, $a5b17567b$All processes are assumed to arrive at t = 0.

**Phase 1: one round of RR (q = 5) in priority order** C (1), B (2), D (3), A (4), E (5):

| Process | Runs | Remaining after |
|---|---|---|
| C | 0–5 | 9 − 5 = 4 |
| B | 5–10 | 18 − 5 = 13 |
| D | 10–15 | 10 − 5 = 5 |
| A | 15–20 | 22 − 5 = 17 |
| E | 20–24 | 0 (finishes) |

**Phase 2: new priorities by remaining burst** (shortest = highest): C (4), D (5), B (13), A (17). Each runs to completion.

![Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736127/focus_fox/pyq_answers/operating_systems/527e132a-1.png)
*Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| A | 0 | 22 | 4 | 63 | 63 | 41 | 15 |
| B | 0 | 18 | 2 | 46 | 46 | 28 | 5 |
| C | 0 | 9 | 1 | 28 | 28 | 19 | 0 |
| D | 0 | 10 | 3 | 33 | 33 | 23 | 10 |
| E | 0 | 4 | 5 | 24 | 24 | 20 | 20 |

**Waiting time** (= completion − burst, all arrive at 0): A = 41, B = 28, C = 19, D = 23, E = 20. Average = 131/5 = **26.2**.

**Context switches:** the dispatch order is C, B, D, A, E, C, D, B, A (9 dispatches). There are **8 context switches** between processes (9 if the initial dispatch of C is also counted).$a5b17567b$, $abd9cca1d$Show the remaining bursts after phase 1 and the re-ordered queue; state whether the first dispatch is counted as a context switch.$abd9cca1d$, $ae3eda247$[{"point": "Phase 1 RR in priority order", "marks": 1.5}, {"point": "Phase 2 order by remaining time", "marks": 1}, {"point": "Gantt chart", "marks": 1}, {"point": "Waiting times and context switches", "marks": 1.5}]$ae3eda247$::jsonb, 5, $ac6143439$written$ac6143439$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a672680b0$67d41137-b403-49c3-b997-2ebed77971f6$a672680b0$::uuid, $a4644626f$Each update `D = D + k` is really three steps: **read D into a register, add, write back**. Without synchronisation the steps of P1 (+20), P2 (−50) and C (+10) can interleave, and an update can be **lost** when a process writes back a value computed from a stale read.

**Serial (correct) result:** 100 + 20 − 50 + 10 = 80.

### Minimum value = 50
P2 reads D = 100 first and computes 50. P1 and C run completely (D becomes 130). P2 then writes **50**, overwriting both increments.
```
P2: R2 = D (100); R2 = R2 - 50 (50)
P1: D = 100 + 20 = 120
C : D = 120 + 10 = 130
P2: D = R2 = 50
```

### Maximum value = 130
The decrement must be lost while both increments survive:
```
P2: R2 = D (100)          C: Rc = D (100)
P2: D = 50                C: D = Rc + 10 = 110   (P2's update lost)
P1: R1 = D (110); D = 130
```

| Case | Final D |
|---|---|
| Minimum | **50** |
| Serial / correct | 80 |
| Maximum | **130** |

Other interleavings give values such as 60, 70, 110 or 120. Protecting the update with a mutex/semaphore always gives 80.$a4644626f$, $ae6cf3c9f$Split each statement into load/modify/store and show one interleaving each for the minimum and the maximum.$ae6cf3c9f$, $ad809d03e$[{"point": "Race condition explanation", "marks": 1}, {"point": "Minimum 50 with interleaving", "marks": 2}, {"point": "Maximum 130 with interleaving", "marks": 2}]$ad809d03e$::jsonb, 5, $afb6096f3$written$afb6096f3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a06769e67$438675ab-adff-4f12-a7e8-c8c7abd00e67$a06769e67$::uuid, $abe5c1edd$> **Note:** AA depends on the roll number. Solved for the example roll 20205124, so **AA = 4 + 2 = 6**: P2 arrives at 6 ms.

| Process | Arrival | Burst |
|---|---|---|
| P1 | 0 | 6 |
| P2 | 6 | 4 |
| P3 | 3 | 8 |

- t = 0: only P1 → runs 0–6 (non-preemptive; P3 arrives at 3 and waits).
- t = 6: P3 (8) and P2 (4) are ready → shortest P2 runs 6–10.
- t = 10: P3 runs 10–18.

![Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736110/focus_fox/pyq_answers/operating_systems/438675ab-1.png)
*Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 6 | 6 | 6 | 0 | 0 |
| P2 | 6 | 4 | 10 | 4 | 0 | 0 |
| P3 | 3 | 8 | 18 | 15 | 7 | 7 |

Response time = first run − arrival: P1 = 0, P2 = 6 − 6 = 0, P3 = 10 − 3 = 7.

**Average response time = (0 + 0 + 7)/3 = 7/3 ≈ 2.33 ms**

**General result:** for AA ≤ 6, the order is P1, P2, P3 and the average RT = (13 − AA)/3. For AA = 7 to 11, only P3 is ready at t = 6, so the order is P1, P3, P2 and the average RT = (17 − AA)/3 (e.g. AA = 8 gives 3 ms).$abe5c1edd$, $aadfead39$Check which processes have arrived at each decision point; in non-preemptive SJF the response time equals the waiting time.$aadfead39$, $a315fd262$[{"point": "Gantt chart", "marks": 2}, {"point": "Response time of each process", "marks": 2}, {"point": "Average", "marks": 1}]$a315fd262$::jsonb, 5, $af00d7c7b$written$af00d7c7b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1e51bfd7$50d8b4d7-47b0-4a23-b9f2-b1d74468f1e8$a1e51bfd7$::uuid, $a357cab05$### Scheduling criteria
| Criterion | Meaning | Goal |
|---|---|---|
| **CPU utilisation** | % of time the CPU is busy | Maximise |
| **Throughput** | Processes completed per unit time | Maximise |
| **Turnaround time** | Completion − arrival | Minimise |
| **Waiting time** | Time spent in the ready queue | Minimise |
| **Response time** | First run − arrival (time to first response) | Minimise |
| **Fairness** | No process starves | Ensure |

### Evaluation of algorithms
| Algorithm | Utilisation / throughput | Avg waiting & turnaround | Response time | Starvation | Remarks |
|---|---|---|---|---|---|
| **FCFS** | Good utilisation; low throughput with long jobs | Often high (**convoy effect**) | Poor | No | Simple, non-preemptive |
| **SJF / SRTF** | High throughput | **Optimal (minimum)** average WT | Good for short jobs | **Yes** for long jobs | Needs burst prediction |
| **Priority** | Depends on priorities | Good for high-priority jobs | Good for high-priority | **Yes** (fix: aging) | Flexible |
| **Round Robin** | Slight loss due to context switches | Higher than SJF | **Best**; bounded by (n − 1)q | No | Ideal for time sharing; q choice is critical |
| **Multilevel (feedback) queue** | High | Approximates SJF | Good for interactive | Possible (MLQ); avoided in MLFQ by aging | Most general, complex to tune |

**Conclusion:** no algorithm optimises every criterion. SJF minimises average waiting time, RR minimises response time, and FCFS is simplest. Real systems use multilevel feedback queues to balance them.$a357cab05$, $ac296a7e4$Define each criterion with its goal (max/min), then evaluate each algorithm against those same criteria. A table scores well.$ac296a7e4$, $a96b5ba44$[{"point": "Criteria defined with goals", "marks": 2}, {"point": "Evaluation of algorithms", "marks": 3}]$a96b5ba44$::jsonb, 5, $a030015b9$written$a030015b9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad2a03027$e7b83682-f03b-482a-bf47-6dbe7b9bf171$ad2a03027$::uuid, $a3b53fc1d$**Fixed partitions** (one process per partition): 4 KB, 8 KB, 20 KB, 2 KB. **Best fit** puts a process in the **smallest free partition that is large enough**. Processes are served in FCFS order; a process that does not fit waits.

**t = 0**
- P1 (2) → 2 KB partition (ends at 4)
- P2 (14) → 20 KB (ends at 10)
- P3 (3) → 4 KB (ends at 2)
- P4 (6) → 8 KB (ends at 8)
- P5 (6), P6 (10), P7 (7) wait; no free partition fits.

**Events**
- t = 2: P3 leaves the 4 KB partition. P5 (6) does not fit, so the queue stays blocked.
- t = 4: P1 leaves the 2 KB partition; nothing fits.
- t = 8: P4 leaves 8 KB → **P5** (6) takes it, runs 8–12.
- t = 10: P2 leaves 20 KB → **P6** (10) takes it, runs 10–11.
- t = 11: P6 leaves 20 KB. **P7** (7) needs ≥ 7 KB. The 8 KB partition is busy until 12, so the best free fit is 20 KB. P7 runs 11–19.

| Process | Partition | Start | Finish |
|---|---|---|---|
| P1 | 2 KB | 0 | 4 |
| P2 | 20 KB | 0 | 10 |
| P3 | 4 KB | 0 | 2 |
| P4 | 8 KB | 0 | 8 |
| P5 | 8 KB | 8 | 12 |
| P6 | 20 KB | 10 | 11 |
| P7 | 20 KB | 11 | 19 |

**P7 completes at t = 19 ms.**

(If best fit is interpreted as "wait for the 8 KB partition", P7 would start at 12 and finish at **20 ms**.)$a3b53fc1d$, $a4b706a3f$Track partition occupancy over time; show every allocation and release event.$a4b706a3f$, $a8f4e5bdc$[{"point": "Initial best-fit allocation", "marks": 1.5}, {"point": "Event-by-event tracking", "marks": 2.5}, {"point": "P7 completion time", "marks": 1}]$a8f4e5bdc$::jsonb, 5, $a71c3e23f$written$a71c3e23f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a078a8407$1b1bb0b0-4694-438d-b288-adf54e83e438$a078a8407$::uuid, $a1f1e8a3b$### Round Robin (q = 15)
Ready-queue evolution (a new arrival joins before the preempted process):
- 0–15 P → queue [Q, R, P]
- 15–30 Q → [R, P, Q]
- 30–40 R (done) → S arrives at 40 → [P, Q, S]
- 40–55 P; T arrives at 55 → [Q, S, T, P]
- 55–60 Q (done), 60–75 S, 75–90 T, 90–105 P, 105–115 S (done), 115–130 T, 130–140 P (done), 140–175 T (done)

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736076/focus_fox/pyq_answers/operating_systems/1b1bb0b0-1.png)
*RR Gantt chart*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P | 0 | 55 | 140 | 140 | 85 | 0 |
| Q | 10 | 20 | 60 | 50 | 30 | 5 |
| R | 10 | 10 | 40 | 30 | 20 | 20 |
| S | 40 | 25 | 115 | 75 | 50 | 20 |
| T | 55 | 65 | 175 | 120 | 55 | 20 |

**Average WT = (85 + 30 + 20 + 50 + 55)/5 = 240/5 = 48**
**Average TAT = (140 + 50 + 30 + 75 + 120)/5 = 415/5 = 83**

### Preemptive priority (lowest number = highest)
- 0–10 P (4). At 10, R (2) and Q (3) arrive → R runs 10–20, then Q 20–40.
- 40–55 P (S, also priority 4, arrived later and waits). At 55, T (1) preempts → T 55–120.
- 120–150 P finishes, then S 150–175.

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736078/focus_fox/pyq_answers/operating_systems/1b1bb0b0-2.png)
*Priority Gantt chart*

**Sequence of execution:** P → R → Q → P → T → P → S

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P | 0 | 55 | 4 | 150 | 150 | 95 | 0 |
| Q | 10 | 20 | 3 | 40 | 30 | 10 | 10 |
| R | 10 | 10 | 2 | 20 | 10 | 0 | 0 |
| S | 40 | 25 | 4 | 175 | 135 | 110 | 110 |
| T | 55 | 65 | 1 | 120 | 65 | 0 | 0 |

**Waiting times:** P = 95, Q = 10, R = 0, S = 110, T = 0 (average = 215/5 = 43; average TAT = 78).$a1f1e8a3b$, $ab9071189$For RR write the queue at every quantum expiry; for priority break the P/S tie by arrival time.$ab9071189$, $afc8d5416$[{"point": "RR Gantt chart", "marks": 1}, {"point": "RR average WT and TAT", "marks": 1.5}, {"point": "Priority sequence/Gantt chart", "marks": 1.5}, {"point": "Priority waiting times", "marks": 1}]$afc8d5416$::jsonb, 5, $a78719027$written$a78719027$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02c935dd$ba2b006d-f2ff-4c36-8939-05afb1c4e800$a02c935dd$::uuid, $a388d28d3$### (i) Thrashing
**Thrashing** happens when a process (or the whole system) spends **more time paging than executing**. It occurs when processes do not have enough frames to hold their **working set**: every reference faults and evicts a page that is needed again immediately.

**How it develops**
1. CPU utilisation drops because processes wait on page faults.
2. The scheduler sees low utilisation and **raises the degree of multiprogramming** by admitting more processes.
3. The new processes take frames from others, so there are even more faults; the paging device queue grows and **utilisation collapses**.

![Thrashing](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736217/focus_fox/pyq_answers/operating_systems/ba2b006d-1.png)
*CPU utilisation vs degree of multiprogramming*

**Causes:** too high a degree of multiprogramming, global replacement, too few frames, poor locality.

**Prevention / control**
- **Working-set model:** give each process enough frames for its working set WS(Δ). If the total demand D = Σ WSS<sub>i</sub> exceeds the available frames m, **suspend (swap out)** a process.
- **Page-fault-frequency (PFF):** set upper and lower bounds on the fault rate. Above the upper bound, give the process more frames; below the lower bound, take frames away. If none are free, suspend a process.
- Use **local replacement** so one thrashing process cannot steal frames from others.
- Add more physical memory and write programs with good locality.

(Option (ii), the inverted page table, has one entry per physical frame holding ⟨pid, page⟩. It saves memory but needs a search, usually a hash table.)$a388d28d3$, $a6ca8e3bc$Explain the vicious cycle (low utilisation → more processes → more faults), draw the utilisation curve, and give the working-set and PFF remedies.$a6ca8e3bc$, $a5de572ae$[{"point": "Definition and cause", "marks": 1.5}, {"point": "Graph / vicious cycle", "marks": 1.5}, {"point": "Prevention techniques", "marks": 2}]$a5de572ae$::jsonb, 5, $a2023632e$written$a2023632e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8b2d7a72$8c7c43a7-b855-4ade-b9e7-6d1922e15f01$a8b2d7a72$::uuid, $abaac0da4$The **bounded-buffer (producer–consumer) problem**: a **producer** puts items into a shared buffer of **n** slots and a **consumer** removes them. Constraints:
1. The producer must wait if the buffer is **full**.
2. The consumer must wait if the buffer is **empty**.
3. Buffer access must be **mutually exclusive** (no race on `in`, `out`, count).

**Example:** a printer spooler. Applications (producers) put print jobs into a fixed-size spool queue, and the printer daemon (consumer) takes them out. A keyboard buffer works the same way.

![Bounded buffer](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736164/focus_fox/pyq_answers/operating_systems/8c7c43a7-1.png)
*Bounded buffer*

**Semaphore solution**
```
semaphore mutex = 1;   // mutual exclusion on the buffer
semaphore empty = n;   // number of empty slots
semaphore full  = 0;   // number of filled slots

Producer:                      Consumer:
while (true) {                 while (true) {
   item = produce();              wait(full);
   wait(empty);                   wait(mutex);
   wait(mutex);                     item = buffer[out];
     buffer[in] = item;             out = (out + 1) % n;
     in = (in + 1) % n;           signal(mutex);
   signal(mutex);                 signal(empty);
   signal(full);                  consume(item);
}                              }
```

**Why it works**
- `empty` blocks the producer when all n slots are full; `full` blocks the consumer when there is nothing to take.
- `mutex` ensures only one process changes the buffer and the indices at a time.
- **Order matters:** if the producer did `wait(mutex)` before `wait(empty)` on a full buffer, it would block while holding the mutex and the consumer could never enter. That is a **deadlock**.$abaac0da4$, $a38884766$Give the three semaphores with initial values, the producer/consumer code and one real example; explain why wait(empty) must come before wait(mutex).$a38884766$, $a2885650f$[{"point": "Problem statement and example", "marks": 1}, {"point": "Semaphores with initial values", "marks": 1}, {"point": "Producer and consumer code", "marks": 2}, {"point": "Explanation (ordering / correctness)", "marks": 1}]$a2885650f$::jsonb, 5, $a7f17049c$written$a7f17049c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa7f15540$be89f807-2d48-48ff-91aa-558ddf84e208$aa7f15540$::uuid, $ae8e7c585$**Available** = Total − Σ Allocation = (3, 14, 12, 12) − (2, 9, 10, 12) = **(1, 5, 2, 0)**.

### (I) Need = Max − Allocation
| Process | Allocation (E F G H) | Max (E F G H) | Need (E F G H) |
|---|---|---|---|
| P1 | 0 0 1 2 | 0 0 1 2 | **0 0 0 0** |
| P2 | 1 0 0 0 | 1 7 5 0 | **0 7 5 0** |
| P3 | 1 3 5 4 | 2 3 5 6 | **1 0 0 2** |
| P4 | 0 6 3 2 | 0 6 5 2 | **0 0 2 0** |
| P5 | 0 0 1 4 | 0 6 5 6 | **0 6 4 2** |

### (II) Safety algorithm
Work = (1, 5, 2, 0).

| Process chosen | Need ≤ Work | Work after it finishes (+ Allocation) |
|---|---|---|
| P1 | 0 0 0 0 | 1 5 3 2 |
| P3 | 1 0 0 2 | 2 8 8 6 |
| P4 | 0 0 2 0 | 2 14 11 8 |
| P5 | 0 6 4 2 | 2 14 12 12 |
| P2 | 0 7 5 0 | 3 14 12 12 |

All processes can finish. **The system is in a SAFE state**; safe sequence **⟨P1, P3, P4, P5, P2⟩**.

### Request from P4 for (0, 4, 2, 0)
Step 1 of the request algorithm: is Request ≤ Need<sub>P4</sub>?
(0, 4, 2, 0) ≤ (0, 0, 2, 0)? **No:** F requested 4 > need 0.

P4 is asking for more than its declared maximum claim. This is an **error condition**, so **the request cannot be granted** (immediately or later), even though Available (1, 5, 2, 0) would cover it.$ae8e7c585$, $a40d3c11b$Always check Request ≤ Need before Request ≤ Available; many students skip it and wrongly grant this request.$a40d3c11b$, $ac721d079$[{"point": "Need matrix", "marks": 1}, {"point": "Available computed", "marks": 0.5}, {"point": "Safety sequence with work vectors", "marks": 2}, {"point": "Request decision with reason", "marks": 1.5}]$ac721d079$::jsonb, 5, $a6a3f6051$written$a6a3f6051$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b043df1$fee6a00f-7bf2-413e-a0aa-0dd601b1af97$a9b043df1$::uuid, $a58dc4859$**Need = Max − Allocation**

| Process | Allocation (E F G) | Max (E F G) | Need (E F G) |
|---|---|---|---|
| P0 | 1 0 1 | 4 3 1 | 3 3 0 |
| P1 | 1 1 2 | 2 1 4 | 1 0 2 |
| P2 | 1 0 3 | 1 3 3 | 0 3 0 |
| P3 | 2 0 0 | 5 4 1 | 3 4 1 |

**Safety algorithm**, Work = Available = (3, 3, 0):

| Step | Check Need ≤ Work | Result | Work = Work + Allocation |
|---|---|---|---|
| 1 | P0: (3,3,0) ≤ (3,3,0) | yes | (4, 3, 1) |
| 2 | P1: (1,0,2) ≤ (4,3,1)? G: 2 > 1 | no, skip | — |
| 3 | P2: (0,3,0) ≤ (4,3,1) | yes | (5, 3, 4) |
| 4 | P1: (1,0,2) ≤ (5,3,4) | yes | (6, 4, 6) |
| 5 | P3: (3,4,1) ≤ (6,4,6) | yes | (8, 4, 6) |

All processes finish (final Work = total resources (8, 4, 6)), so **the system is not deadlocked; it is in a safe state**.

**Safe sequence: ⟨P0, P2, P1, P3⟩**$a58dc4859$, $a944a06d2$Show the Need matrix and the Work vector after every step; skipping P1 at step 2 shows you actually checked.$a944a06d2$, $aca8fda4f$[{"point": "Need matrix", "marks": 1.5}, {"point": "Safety algorithm steps", "marks": 2.5}, {"point": "Conclusion and safe sequence", "marks": 1}]$aca8fda4f$::jsonb, 5, $a54e3d011$written$a54e3d011$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a18a37504$e11f27eb-aac1-4361-b288-bc960ec75350$a18a37504$::uuid, $aba24631d$Once the **detection algorithm** finds a deadlock, the system must break it. There are two approaches.

### 1. Process termination
- **Abort all deadlocked processes:** breaks the cycle at once, but is expensive. All partial computation is lost and must be redone.
- **Abort one process at a time** until the cycle disappears. Run the detection algorithm again after each abort. This has lower loss but higher overhead.

**Choosing the victim** (minimum cost), based on:
- the process priority;
- how long it has computed and how long it still needs;
- the resources it holds and how many more it needs;
- how many processes must be terminated;
- interactive or batch.

Aborting can leave data inconsistent (e.g. a half-updated file), so cleanup is needed.

### 2. Resource preemption
Take resources away from some processes and give them to others until the deadlock is broken. Three issues:
1. **Selecting a victim:** choose which resources and processes to preempt to minimise cost (number of resources held, time used).
2. **Rollback:** the preempted process cannot continue normally. Roll it back to a **safe state (checkpoint)** and restart it from there. Total rollback means abort and restart.
3. **Starvation:** the same process must not always be picked as the victim. Include the **number of rollbacks** in the cost factor.

### Other options
- **Operator intervention:** inform the operator to resolve it manually.
- **Checkpoint/restart** used together with preemption.$aba24631d$, $ac6b46cc6$Cover both termination (all vs one at a time, victim criteria) and preemption (victim, rollback, starvation).$ac6b46cc6$, $a372a3274$[{"point": "Process termination with victim criteria", "marks": 2.5}, {"point": "Resource preemption: victim, rollback, starvation", "marks": 2.5}]$a372a3274$::jsonb, 5, $ab86b2e85$written$ab86b2e85$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aea505845$15cb43c1-8b87-4f41-8f84-9ba3d284c09e$aea505845$::uuid, $a7eb00427$Head at 53; the previous request was at 25, so the arm is **moving towards higher cylinders**.

### SSTF (X)
Always serve the closest pending request:
53 → 65 → 67 → 37 → 14 → 98 → 122 → 124 → 183
(At 67, 37 is 30 away and 98 is 31 away, so 37 goes first.)

![SSTF head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736067/focus_fox/pyq_answers/operating_systems/15cb43c1-1.png)
*SSTF head movement*

X = 12 + 2 + 30 + 23 + 84 + 24 + 2 + 59 = 236 cylinders

### C-SCAN (Y)
Move up serving requests to the end (199), jump back to 0, then continue upward:
53 → 65 → 67 → 98 → 122 → 124 → 183 → 199 → 0 → 14 → 37

![C-SCAN head movement](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736069/focus_fox/pyq_answers/operating_systems/15cb43c1-2.png)
*C-SCAN head movement*

Y = (199 − 53) + (199 − 0) + (37 − 0) = 146 + 199 + 37 = 382 cylinders

### Answer
**X + Y = 236 + 382 = 618 cylinders**

(If the return sweep 199 → 0 is not counted as head movement, Y = 183 and X + Y = 419.)$a7eb00427$, $a9c83a645$Use the previous request to fix the direction, and state whether you count the C-SCAN return jump.$a9c83a645$, $adee85a8a$[{"point": "SSTF order and X", "marks": 2}, {"point": "C-SCAN order and Y", "marks": 2}, {"point": "X + Y", "marks": 1}]$adee85a8a$::jsonb, 5, $ac9d51415$written$ac9d51415$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7ca91661$f8fef0e7-0693-4eee-a9dc-92a5ea8daa5b$a7ca91661$::uuid, $a4854b08f$`close(fd)` releases the link between a process and an open file. Three in-kernel data structures are involved:

![Open-file data structures](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736286/focus_fox/pyq_answers/operating_systems/f8fef0e7-1.png)
*Open-file data structures*

1. **Per-process open-file table** (file-descriptor table in the PCB): fd → pointer to a system-wide entry.
2. **System-wide open-file table:** one entry per open; holds the current **file offset**, access mode, **open count** and a pointer to the inode.
3. **In-memory inode (vnode / FCB) table:** the file's metadata (size, block pointers, timestamps) with a **reference count**.

### Steps of close(fd)
1. The process traps into the kernel with the descriptor `fd`.
2. The kernel **validates fd**: it must be within range and in use in the process's per-process table; otherwise it returns an error (EBADF).
3. It gets the pointer to the system-wide entry and **clears the per-process slot**, so fd becomes free for reuse.
4. It **decrements the open count** of the system-wide entry (entries may be shared after `fork()` or `dup()`).
5. If the count becomes **0**:
   - flush any buffered data and release locks held by the process on the file;
   - free the system-wide entry;
   - **decrement the inode reference count**.
6. If the inode count becomes **0**:
   - write the updated inode (size, timestamps) back to disk if modified;
   - release the in-memory inode;
   - if the link count is also 0 (file was deleted while open), free the file's data blocks and inode.
7. Return 0 (success) to the process.$a4854b08f$, $a24c2cf4a$Name the three tables and explain the reference counts; examiners look for "entry removed only when the count reaches zero".$a24c2cf4a$, $a58374f37$[{"point": "Data structures (three tables)", "marks": 2}, {"point": "Steps of close with count handling", "marks": 3}]$a58374f37$::jsonb, 5, $add675165$written$add675165$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aac5cccad$a8b672be-60ab-4873-8076-55cb9c485f69$aac5cccad$::uuid, $aa699d3fb$### (a) Address bits for 16 GB, 4-byte addressable
Number of addressable units = 16 GB / 4 B = 2<sup>34</sup> / 2<sup>2</sup> = 2<sup>32</sup>.

**Address bits = 32.**

### (b) Page-table size
- Virtual address space = 2<sup>32</sup> bytes; page size = 4 KB = 2<sup>12</sup> bytes.
- **Number of pages (page-table entries)** = 2<sup>32</sup> / 2<sup>12</sup> = **2<sup>20</sup>** (about 1 million).
- Physical memory = 64 MB = 2<sup>26</sup> bytes, so the number of frames = 2<sup>26</sup> / 2<sup>12</sup> = 2<sup>14</sup>. A frame number needs **14 bits**.
- Each entry = 14-bit frame number + valid/protection/dirty bits, about 16 bits = **2 bytes** (or 4 bytes word-aligned).

**Page-table size ≈ 2<sup>20</sup> × 2 B = 2 MB** (≈ **4 MB** if each entry is rounded to 4 bytes).$aa699d3fb$, $a734666f3$Separate the two parts; the number of entries depends on the virtual space, and the entry size on the physical memory.$a734666f3$, $a564f043a$[{"point": "Address bits = 32", "marks": 2}, {"point": "Number of entries 2^20", "marks": 1.5}, {"point": "Entry size and table size", "marks": 1.5}]$a564f043a$::jsonb, 5, $a9ffda41f$written$a9ffda41f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4f48344$541bb015-5c8e-47d4-94fe-02a9831894d0$ab4f48344$::uuid, $a67ca5cd7$### Role of an inode
In UNIX every file (and directory) is described by an **inode (index node)**. It stores **all the metadata of the file except its name**. A directory entry maps a name to an inode number, and the inode locates the file's data blocks. Hard links share one inode.

### Structure of a UNIX inode
**Metadata fields**
- File type (regular, directory, device, link) and **permission bits** (rwx for owner/group/others)
- **Owner UID** and **group GID**
- File **size** in bytes
- **Timestamps:** last access, last modification, inode change
- **Link count** (number of directory entries pointing to it)
- Number of blocks allocated

**Block pointers** (15 in classic UNIX/ext2):
- **12 direct pointers** point straight to data blocks (fast access for small files).
- **1 single indirect** pointer → a block of pointers to data blocks.
- **1 double indirect** → a block of pointers to single-indirect blocks.
- **1 triple indirect** → one more level.

![UNIX inode](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736132/focus_fox/pyq_answers/operating_systems/541bb015-1.png)
*UNIX inode*

**Example:** with 4 KB blocks and 4-byte pointers (1024 pointers per block), the maximum file size is
12 × 4 KB + 1024 × 4 KB + 1024<sup>2</sup> × 4 KB + 1024<sup>3</sup> × 4 KB ≈ **4 TB**.

This combined scheme gives quick access to small files and still supports very large files.$a67ca5cd7$, $a26ac3adf$List the metadata fields, draw the direct/single/double/triple indirect pointers, and note that the file name is not in the inode.$a26ac3adf$, $a7ea14b88$[{"point": "Role of inode", "marks": 1}, {"point": "Metadata fields", "marks": 1.5}, {"point": "Block pointer structure with diagram", "marks": 2.5}]$a7ea14b88$::jsonb, 5, $a3bf4da95$written$a3bf4da95$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ada3e667e$42fc9613-8370-4a27-b732-f4300dc4f87e$ada3e667e$::uuid, $a36a456f7$```
P1: while (S1 == S2);   // busy wait
    critical section
    S1 = S2;            // make them equal
P2: while (S1 != S2);
    critical section
    S2 = not(S1);       // make them different
```
**Observation:** P1 can enter only when **S1 ≠ S2**, and P2 only when **S1 = S2**. On exit, P1 makes S1 = S2 (handing over to P2), and P2 makes S1 ≠ S2 (handing over to P1). The pair (S1, S2) behaves like a single **turn variable**: this is **strict alternation**.

### 1. Mutual exclusion: **satisfied**
S1 == S2 and S1 != S2 cannot both be true. The only variables written are changed by the process leaving its critical section. So at any instant at most one process finds its entry condition true, and both can never be inside together.

### 2. Progress: **not satisfied**
Entry is decided by the **turn**, not by interest. Suppose S1 ≠ S2 (P1's turn) but P1 does not want to enter, while P2 does. P2 spins on `while (S1 != S2)` forever, even though the critical section is free. A process in its remainder section is blocking another. Likewise P1 cannot enter twice in a row.

### 3. Bounded waiting: **satisfied**
After a process leaves, the turn passes to the other. A waiting process therefore gets in after at most **one** entry by the other process (bound = 1).

| Requirement | Satisfied? |
|---|---|
| Mutual exclusion | Yes |
| Progress | **No** |
| Bounded waiting | Yes |$a36a456f7$, $a3e3c2ee6$Recognise strict alternation; the classic answer is ME and bounded waiting satisfied, progress violated, with a scenario for progress.$a3e3c2ee6$, $a440eee78$[{"point": "Mutual exclusion with reason", "marks": 2}, {"point": "Progress violated with scenario", "marks": 2}, {"point": "Bounded waiting", "marks": 1}]$a440eee78$::jsonb, 5, $ad53acc55$written$ad53acc55$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac97d7141$4fac2c7c-d60a-436f-bdf6-7a48a21872a3$ac97d7141$::uuid, $ae27250ac$**Context switching** is the act of **saving the state (context) of the running process** and **loading the saved state of another process**, so that the CPU switches from one process to another. The context is stored in the process's **PCB**: PC, CPU registers, stack pointer, process state, memory-management info (page-table base) and accounting info. The switch time is **pure overhead**, since no useful work is done.

![Context switch between P0 and P1](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736120/focus_fox/pyq_answers/operating_systems/4fac2c7c-1.png)
*Context switch between P0 and P1*

### Steps (P0 → P1)
1. P0 is running in user mode. An **interrupt or system call** occurs and the CPU traps to the kernel.
2. The kernel **saves P0's context** (PC, registers, SP, PSW) into **PCB<sub>0</sub>**.
3. It updates P0's state (running → ready or waiting) and moves PCB<sub>0</sub> to the proper queue.
4. The **scheduler** selects the next process, P1, from the ready queue.
5. Memory-management structures are switched: the page-table base register is loaded and the TLB is flushed or retagged.
6. The kernel **reloads P1's context** from **PCB<sub>1</sub>** and sets P1's state to running.
7. The **dispatcher** switches to user mode and jumps to P1's saved PC. P1 resumes; P0 stays idle until it is selected again.

### Triggers of a context switch
- **Timer interrupt:** the time quantum expires (preemptive/RR scheduling).
- **Blocking system call or I/O request:** the process waits for I/O, a semaphore or sleep.
- **Higher-priority process becomes ready** (preemption on arrival or I/O completion).
- **Process termination** (exit) or the process voluntarily yields.
- **Interrupts/exceptions** such as a page fault (the process waits for the page).$ae27250ac$, $af6a6f54c$Draw the classic P0/OS/P1 diagram (save PCB0, reload PCB1) and list at least three triggers.$af6a6f54c$, $ae8e6b1f3$[{"point": "Definition and PCB contents", "marks": 1}, {"point": "Diagram", "marks": 1.5}, {"point": "Steps", "marks": 1.5}, {"point": "Triggers", "marks": 1}]$ae8e6b1f3$::jsonb, 5, $a13cec76f$written$a13cec76f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acc0a6be2$965ea276-453e-489b-a6b5-700cbeb5bd32$acc0a6be2$::uuid, $a00cea3d0$**Long-term scheduler (job scheduler):** selects jobs from the job pool on disk and **loads them into memory** (new → ready). It **controls the degree of multiprogramming** and aims for a good mix of I/O-bound and CPU-bound jobs.

| Long-term scheduler | Short-term scheduler (CPU scheduler) |
|---|---|
| Chooses which processes are **admitted** to memory | Chooses which ready process gets the **CPU** next |
| Runs **infrequently** (seconds/minutes) | Runs **very frequently** (every few ms) |
| Can be slow | Must be very fast |
| Controls degree of multiprogramming | Controls CPU allocation |
| May be absent in time-sharing systems | Present in every system |$a00cea3d0$, $a1fd802bf$Mention degree of multiprogramming and the frequency/speed contrast.$a1fd802bf$, null, 2, $a5d8f36a7$written$a5d8f36a7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a86570937$f8398f1e-9e81-44f2-99e0-98011520a495$a86570937$::uuid, $ad86ebc93$**Correct statements: (ii) and (iii).**

- (i) **False:** switching between **user-level** threads is faster. It is done by a library in user space without a kernel trap; kernel-thread switches need kernel involvement.
- (ii) **True:** in the many-to-one model the kernel sees only one thread, so a blocking system call by one user thread blocks the whole process.
- (iii) **True:** user threads are managed by a user library. The kernel is unaware of them and sees only the process.

So (iv) "all of the above" is wrong.$ad86ebc93$, $a0ccf7a3b$Remember: user threads are fast and kernel-unaware, but block together.$a0ccf7a3b$, null, 2, $ab86f8a5d$written$ab86f8a5d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac610d384$852ccf1a-e2a6-4f5f-b7e2-08ea0f0a7fd0$ac610d384$::uuid, $ae67c2bbc$| Multiprogramming OS | Multiprocessing OS |
|---|---|
| Several programs in memory share **one CPU**. | Uses **two or more CPUs** in one system. |
| CPU switches to another program when the current one waits for I/O (interleaved, **concurrent** execution). | Processes run **simultaneously** on different CPUs (**parallel** execution). |
| Goal: maximise CPU utilisation. | Goals: throughput, reliability (fault tolerance), economy of scale. |
| Cheaper, simpler hardware. | Needs SMP/AMP support, synchronisation and cache coherence. |$ae67c2bbc$, $affdcf1f5$Single CPU interleaving vs multiple CPUs in parallel is the core distinction.$affdcf1f5$, null, 2, $aba9d9246$written$aba9d9246$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a22c34d9e$aa0264b8-755b-47c1-8a83-c11ea8b7d9f7$a22c34d9e$::uuid, $a2b26fa24$Arrival rate = 40 processes / 2 min = **20 processes per minute**.
CPU time needed per minute = 20 × 2 s = 40 s.

CPU utilisation = 40 s / 60 s = 2/3 ≈ 66.7%.

**CPU idle rate = 1 − 2/3 = 1/3 ≈ 33.3%** (the CPU is idle about 20 s every minute).$a2b26fa24$, $a2b0ab56a$Convert both quantities to the same time unit before dividing.$a2b0ab56a$, null, 2, $a73493088$written$a73493088$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3c325a1e$640bb99a-5c3c-48c8-bd1f-7d97d7f8b3d5$a3c325a1e$::uuid, $ac9b0a08f$Each process needs 1 s = 10 slices of 0.1 s. They run in rotation P1, P2, P3, P1, ...

After 9 full rounds (2.7 s), each has 0.1 s left. In the 10th round:
- P1 finishes at **2.8 s**
- P2 finishes at **2.9 s**
- P3 finishes at **3.0 s**

**Average completion time = (2.8 + 2.9 + 3.0)/3 = 8.7/3 = 2.9 s**

(Compare FCFS: (1 + 2 + 3)/3 = 2 s. RR worsens the average turnaround for equal-length jobs.)$ac9b0a08f$, $a90f0aa4f$Find when the last slice of each process runs; all three finish in the final round.$a90f0aa4f$, null, 2, $a8368ab79$written$a8368ab79$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a34a628d0$a0a70e6b-1216-45d0-9192-2d404ce5d7f0$a34a628d0$::uuid, $a24094a97$**True: (i), (ii) and (iv).**

- (i) Running → ready: **true** under preemption (timer interrupt or a higher-priority arrival).
- (ii) Ready → running: **true** when the dispatcher selects it.
- (iii) Blocked → running: **false**. After its event completes, a blocked process must first go to ready.
- (iv) Blocked → ready: **true** on I/O or event completion.$a24094a97$, $a183e9864$The only illegal transition among these is waiting → running.$a183e9864$, null, 2, $ad6b903da$written$ad6b903da$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac961e507$aa2f1c97-d0cd-4353-b849-7ef80c8f2348$ac961e507$::uuid, $a4b5904ca$**Answer: (iii) It is saved and updated with the current state of the process.**

During a context switch the kernel stores the outgoing process's PC, registers, state and other context into its PCB, which stays in kernel memory. It then loads the incoming process's context from its PCB. The PCB is neither copied to disk (i), swapped out (ii) nor deleted (iv). It is deleted only when the process terminates.$a4b5904ca$, $a7eafbb34$The PCB is the save area for the process context; it lives in kernel memory.$a7eafbb34$, null, 2, $a4b2cd7c3$written$a4b2cd7c3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afbbe5fd1$417b0bab-a929-4b0e-a615-bbba4fa3f4e4$afbbe5fd1$::uuid, $a4eba1b39$Each process does Read(X); X++; Store(X), which is not atomic.

- **Maximum = 8:** the processes run one after another (or at least never overlap between read and store): 5 → 6 → 7 → 8.
- **Minimum = 6:** all three read X = 5 before anyone stores. Each computes 6 and stores 6, so two updates are lost.

**Minimum = 6, maximum = 8.**$a4eba1b39$, $abe2ed480$Show the interleaving for the minimum (all read before any store).$abe2ed480$, null, 2, $a32c264eb$written$a32c264eb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1399b947$8e7b4bc8-6b0e-4110-909f-edd63b231273$a1399b947$::uuid, $afd0ad637$A process's data segment holds **global and static variables**. It is split into two parts:

### 1. Initialized data segment (.data)
- Holds globals/statics **given an explicit initial value** in the program, e.g. `int count = 10; static char msg[] = "hi";`
- The initial values **must be stored in the executable file**, because they cannot be computed at load time. The loader copies this section from disk into memory.
- Read-write. Constant data may be placed in a read-only part (.rodata).

### 2. Uninitialized data segment (.bss: Block Started by Symbol)
- Holds globals/statics **without an explicit initializer** (or initialized to 0), e.g. `int table[100000]; static int flag;`
- The executable stores **only its size**, not the contents. At load time the OS allocates the memory and **fills it with zeros** (e.g. demand-zero pages).

### Why the division is needed
- **Smaller executable files:** a large zero array (e.g. 400 KB) needs no space on disk; only its size is recorded. A single data segment would have to store all those zeros.
- **Faster loading:** .bss pages need not be read from disk. They are created as zero-filled pages on first access (demand paging), saving I/O.
- **Correct semantics:** C guarantees that uninitialised globals are 0, which the OS provides by zero-filling .bss.
- **Memory efficiency/sharing:** .data pages can be mapped copy-on-write from the file, and .bss is anonymous memory.

**Layout (low to high address):** text | initialized data | uninitialized data (bss) | heap → … ← stack$afd0ad637$, $ae1a2235f$Give a C example of each, and stress that .bss occupies no space in the executable and is zero-filled at load time.$ae1a2235f$, $adcc76695$[{"point": "Initialized data segment", "marks": 0.75}, {"point": "Uninitialized (bss) segment", "marks": 0.75}, {"point": "Need for division / usability", "marks": 1}]$adcc76695$::jsonb, 2.5, $af814ddb3$written$af814ddb3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8c2af620$b1f21452-3898-4d28-9d34-f880cb771b35$a8c2af620$::uuid, $a255b50cb$| Process | Arrival | Burst | Priority |
|---|---|---|---|
| A | 0 | 5 | 3 |
| B | 2 | 4 (2 ms, then 6 ms wait, then 2 ms) | 7 |
| C | 5 | 8 | 2 |
| D | 10 | 6 | 6 |

Waiting time = time in the **ready queue** = completion − arrival − burst − (B's 6 ms of blocking).

### (i) Round Robin (q = 3)
- 0–3 A (B arrives at 2) → queue [B, A]
- 3–5 B runs 2 ms and **blocks until 11** → queue [A, C] (C arrives at 5)
- 5–7 A (finishes) → 7–10 C → D arrives at 10, queue [D, C]
- 10–13 D (B returns at 11) → queue [C, B, D]
- 13–16 C → 16–18 B (finishes) → 18–21 D (finishes) → 21–23 C (finishes)

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736204/focus_fox/pyq_answers/operating_systems/b1f21452-1.png)
*RR Gantt chart*

| Process | Completion | Waiting time |
|---|---|---|
| A | 7 | 7 − 0 − 5 = **2** |
| B | 18 | 18 − 2 − 4 − 6 = **6** |
| C | 23 | 23 − 5 − 8 = **10** |
| D | 21 | 21 − 10 − 6 = **5** |

Average WT = 23/4 = **5.75 ms**

### (ii) Non-preemptive priority (higher number = higher priority)
- 0–5 A (only process at 0; runs to completion).
- t = 5: B (7) and C (2) ready → B runs 5–7, then **blocks until 13**.
- t = 7: only C ready → C runs 7–15 (non-preemptive; D arrives at 10 and B returns at 13).
- t = 15: B (7) and D (6) → B 15–17, then D 17–23.

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736205/focus_fox/pyq_answers/operating_systems/b1f21452-2.png)
*Priority Gantt chart*

| Process | Completion | Waiting time |
|---|---|---|
| A | 5 | **0** |
| B | 17 | 17 − 2 − 4 − 6 = **5** |
| C | 15 | 15 − 5 − 8 = **2** |
| D | 23 | 23 − 10 − 6 = **7** |

Average WT = 14/4 = **3.5 ms**$a255b50cb$, $a220c7f3e$Treat B's 6 ms of blocking as time outside the ready queue; when B returns it joins the queue like a new arrival.$a220c7f3e$, $afd383a66$[{"point": "RR Gantt chart with blocking", "marks": 1.5}, {"point": "RR waiting times", "marks": 1}, {"point": "Priority Gantt chart", "marks": 1.5}, {"point": "Priority waiting times", "marks": 1}]$afd383a66$::jsonb, 5, $ac2f5fb8a$written$ac2f5fb8a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2611aa9c$f7b716ae-e6ae-4bb6-bd79-3684ff9e7454$a2611aa9c$::uuid, $aeedee36b$| Feature | Multiprogramming | Multitasking | Multiprocessing | Multithreading |
|---|---|---|---|---|
| Idea | Many **programs** in memory share one CPU | Many **tasks/users** share the CPU by **time slices** | **Many CPUs** in one system | Many **threads** inside one process |
| CPU switch happens | When the running job waits (I/O) or ends | On time-slice expiry (timer) and on waits | Each CPU runs its own process | Between threads of the same process (or in parallel on multicore) |
| Execution | Concurrent (interleaved) | Concurrent, interactive | **Truly parallel** | Concurrent, or parallel on multiple cores |
| Main goal | Maximise CPU utilisation | Minimise response time (interactivity) | Throughput, reliability | Responsiveness, resource sharing, economy |
| Hardware | One CPU | One CPU (or more) | Two or more CPUs | Any; benefits from multicore |
| Example | Early batch-multiprogrammed systems | Unix time-sharing, desktop OS | SMP servers | Web browser: one thread renders while another downloads |

**Relationship:** multitasking is an extension of multiprogramming (time sharing). Multiprocessing adds hardware parallelism. Multithreading applies multitasking *within* a process, with threads sharing code, data and files.$aeedee36b$, $ab1484008$Use one comparison table with the same rows for all four terms, and include an example for each.$ab1484008$, $aef11f72c$[{"point": "Multiprogramming", "marks": 0.5}, {"point": "Multitasking", "marks": 0.75}, {"point": "Multiprocessing", "marks": 0.5}, {"point": "Multithreading", "marks": 0.75}]$aef11f72c$::jsonb, 2.5, $a355588ba$written$a355588ba$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8213f754$1b21c2db-1541-4b0e-a3c3-39171fce9b73$a8213f754$::uuid, $a7a1621b1$With **s = 2**, two processes can be inside the critical section at the same time. Read–modify–write sequences can then overlap, and updates can be **lost**. To **maximise** x, make **both decrements (−2) lost** and keep both increments.

**Interleaving giving the maximum** (x = 0 initially):

| Step | Action | x | Inside CS |
|---|---|---|---|
| 1 | W: wait(s), reads x = 0 | 0 | W |
| 2 | Y: wait(s), reads x = 0 | 0 | W, Y |
| 3 | Y: writes 0 − 2 = −2, signal(s) | −2 | W |
| 4 | Z: wait(s), reads x = −2 | −2 | W, Z |
| 5 | W: writes 0 + 1 = **1**, signal(s) | 1 | Z |
| 6 | X: wait(s), reads x = **1** | 1 | Z, X |
| 7 | Z: writes −2 − 2 = −4, signal(s) | −4 | X |
| 8 | X: writes 1 + 1 = **2**, signal(s) | **2** | — |

Y's write is overwritten by W, and Z's write is overwritten by X. Never more than 2 processes are inside, so the semaphore allows this.

**Maximum possible value of x = 2.**

It cannot exceed 2: only W and X increase x, by 1 each, so no value above 0 + 1 + 1 = 2 can ever be written. (For comparison, the minimum is −4 and the correct serial result is −2.)$a7a1621b1$, $a05203756$Show a step-by-step interleaving that respects s = 2 and argue the upper bound (only two +1 operations exist).$a05203756$, $a97d041da$[{"point": "Explain s = 2 allows two in CS (race)", "marks": 0.5}, {"point": "Valid interleaving", "marks": 1.5}, {"point": "Max = 2 with bound argument", "marks": 0.5}]$a97d041da$::jsonb, 2.5, $a4f06e8ec$written$a4f06e8ec$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa706f41e$ae9d952a-f18f-4359-820b-3c11a7eb5918$aa706f41e$::uuid, $a16d718ae$**Process synchronization** coordinates cooperating processes that share data, so that concurrent access does not produce a **race condition**. It ensures **mutual exclusion** in critical sections and the correct **ordering** of events (e.g. consume only after produce). It uses tools such as semaphores, mutex locks and monitors.

### Bounded-buffer problem (buffer size = 5)
A **producer** puts items into a shared circular buffer of **5 slots** and a **consumer** takes them out.
- The producer must wait when all 5 slots are full.
- The consumer must wait when the buffer is empty.
- Only one of them may update the buffer/indices at a time.

![Bounded buffer of size 5](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736200/focus_fox/pyq_answers/operating_systems/ae9d952a-1.png)
*Bounded buffer of size 5*

**Semaphores**
```
#define N 5
item buffer[N]; int in = 0, out = 0;
semaphore mutex = 1;   // mutual exclusion
semaphore empty = N;   // free slots   (initially 5)
semaphore full  = 0;   // filled slots (initially 0)
```
**Producer**
```
while (true) {
    item = produce_item();
    wait(empty);              // block if 5 items already
    wait(mutex);
    buffer[in] = item;
    in = (in + 1) % N;
    signal(mutex);
    signal(full);             // one more item
}
```
**Consumer**
```
while (true) {
    wait(full);               // block if buffer empty
    wait(mutex);
    item = buffer[out];
    out = (out + 1) % N;
    signal(mutex);
    signal(empty);            // one more free slot
    consume_item(item);
}
```
**Working:** after the producer has made 5 items without any consumption, empty = 0 and full = 5, so the 6th `wait(empty)` blocks until the consumer frees a slot. At all times **empty + full = 5** (outside the critical sections). Calling `wait(mutex)` before `wait(empty)` could deadlock, so the order matters.$a16d718ae$, $a9d683b9c$Define synchronization, then give the three semaphores with initial values 1, 5, 0 and the producer/consumer code.$a9d683b9c$, $a9ff8b05a$[{"point": "Definition of process synchronization", "marks": 1}, {"point": "Problem statement with size 5", "marks": 1}, {"point": "Semaphore code for producer and consumer", "marks": 2}, {"point": "Explanation of working", "marks": 1}]$a9ff8b05a$::jsonb, 5, $a1fb3d2bb$written$a1fb3d2bb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a799a3b59$d5d366e4-796e-4234-809a-64d5c16020b4$a799a3b59$::uuid, $a4cecd423$### Hardware lock vs software lock
| Hardware lock | Software lock |
|---|---|
| Uses **special atomic machine instructions** (or interrupt disabling) provided by the hardware. | Uses only ordinary **load/store** instructions and shared variables in an algorithm. |
| The test and the set happen as one **indivisible** operation. | Correctness depends on careful ordering of reads/writes; it may fail on modern CPUs that reorder memory. |
| Simple, works for any number of processes. | Complex; usually designed for 2 (or n) processes; busy waiting. |

### Analysis of the given solution
```
P0: turn = 1; flag[0] = true;  while (flag[1] && turn == 1); CS; flag[0] = false;
P1: turn = 0; flag[1] = true;  while (flag[0] && turn == 0); CS; flag[1] = false;
```
This is Peterson's algorithm with the two entry statements **swapped** (turn is set before flag).

**Mutual exclusion: NOT satisfied.** Counter-example:
1. P0: `turn = 1`
2. P1: `turn = 0`; `flag[1] = true`; tests `flag[0]` → false → **P1 enters the CS**
3. P0: `flag[0] = true`; tests `flag[1] && turn == 1` → turn is 0 → false → **P0 enters the CS**

Both are inside together.

**Progress: satisfied.** If the other process is not interested, its flag is false and the loop ends at once. If both are trying, turn has a single value, so at least one loop condition is false and one of them enters. No deadlock.

**Bounded waiting: satisfied.** A waiting process waits for at most **one** entry of the other. When the other re-enters it sets turn in the waiter's favour.

| Requirement | Satisfied? |
|---|---|
| Mutual exclusion | **No** |
| Progress | Yes |
| Bounded waiting | Yes |$a4cecd423$, $aac999e18$Spot the swapped order (turn before flag) and give the exact interleaving that breaks mutual exclusion.$aac999e18$, $a757ba9d3$[{"point": "Hardware vs software lock", "marks": 1}, {"point": "Mutual exclusion violated with interleaving", "marks": 1}, {"point": "Progress and bounded waiting", "marks": 0.5}]$a757ba9d3$::jsonb, 2.5, $a66da8bd4$written$a66da8bd4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af235e659$5b68fc4a-99d7-4a7f-93e4-7cfe699a32c4$af235e659$::uuid, $aa44343e9$Code (Peterson's algorithm with `turn` assigned **before** `flag`):
```
P0: turn = 1; flag[0] = true; while (flag[1] && turn == 1); CS; flag[0] = false;
P1: turn = 0; flag[1] = true; while (flag[0] && turn == 0); CS; flag[1] = false;
```

### 1. Mutual exclusion: NOT satisfied (proof by counter-example)
It is enough to show one execution with both in the CS:

| Step | P0 | P1 | turn | flag[0] | flag[1] |
|---|---|---|---|---|---|
| 1 | turn = 1 | | 1 | F | F |
| 2 | | turn = 0 | 0 | F | F |
| 3 | | flag[1] = true | 0 | F | T |
| 4 | | test flag[0] (F) → **enters CS** | 0 | F | T |
| 5 | flag[0] = true | | 0 | T | T |
| 6 | test turn == 1 (F) → **enters CS** | | 0 | T | T |

Both are in the CS, so ME is violated. (In real Peterson, flag is set first, so the second process to write turn is the one that waits.)

### 2. Progress: satisfied
- If P1 is not trying, flag[1] = false and P0's loop condition is false, so P0 enters immediately. The same holds symmetrically.
- If both are in the entry section, `turn` is either 0 or 1. If turn = 0, P0's condition `turn == 1` is false, so P0 enters; if turn = 1, P1 enters. Both can never spin forever (**no deadlock**), and only processes in the entry section take part in the decision.

### 3. Bounded waiting: satisfied (bound = 1)
Suppose P1 waits (flag[0] = true and turn = 0) while P0 is in the CS. When P0 exits it sets flag[0] = false, and P1 can enter. If P0 tries to re-enter first, it executes `turn = 1`. P1's condition `turn == 0` becomes false, so P1 enters, while P0 waits because flag[1] = true and turn = 1. So P1 waits for **at most one** entry by P0.

**Conclusion:** progress and bounded waiting hold, but mutual exclusion fails, so it is **not** a valid critical-section solution. Swapping the two statements (flag first, then turn) gives the correct Peterson's solution.$aa44343e9$, $a2f7225a8$A counter-example suffices to disprove ME; for progress and bounded waiting argue from the single value of turn.$a2f7225a8$, $a086ac5fd$[{"point": "Mutual exclusion counter-example", "marks": 1}, {"point": "Progress proof", "marks": 0.75}, {"point": "Bounded waiting proof", "marks": 0.75}]$a086ac5fd$::jsonb, 2.5, $a61a717e0$written$a61a717e0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab21d9c97$e95537eb-ccd1-41cc-b6dd-e1a2ae645aa0$ab21d9c97$::uuid, $a8a55edbb$Four applications (uses) of an operating system:
1. **Personal computers:** desktop/laptop OS (Windows, macOS, Linux) for office work, browsing and multimedia.
2. **Mobile devices:** Android and iOS on smartphones and tablets.
3. **Servers and data centres / cloud:** Linux and Windows Server running web, database and virtualised workloads.
4. **Embedded and real-time systems:** RTOS in cars, medical devices, industrial controllers, avionics and IoT devices.$a8a55edbb$, $a8f5df520$Give four distinct application domains with one example each.$a8f5df520$, null, 1, $ae3b299b2$written$ae3b299b2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad92c631a$eaa94a08-c534-4af0-840f-b91a90066727$ad92c631a$::uuid, $a4fa91472$Page size = 1 KB = 1024 bytes.

- **Page number** = ⌊121357 / 1024⌋ = **118**
- **Offset** = 121357 − 118 × 1024 = 121357 − 120832 = **525**$a4fa91472$, $a567cfcf8$Page = quotient, offset = remainder of division by the page size.$a567cfcf8$, null, 1, $ab4eae319$written$ab4eae319$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afedf10df$fc5e9bc6-00ce-40b6-8317-6fdd308968e9$afedf10df$::uuid, $a98cabe58$- **Seek time:** the time for the disk arm to move the read/write head to the **cylinder (track)** that holds the requested data.
- **Rotational latency:** the additional time, after the seek, for the disk to **rotate the desired sector under the head**. Average = half a rotation; e.g. at 7200 RPM, (60/7200)/2 ≈ 4.17 ms.

Access time = seek time + rotational latency + transfer time.$a98cabe58$, $ae2bb45b9$Distinguish arm movement (seek) from platter rotation (latency).$ae2bb45b9$, null, 1, $a441f1f86$written$a441f1f86$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab7acf823$fc181a10-074d-4034-ad69-d84db64df2c7$ab7acf823$::uuid, $a611e45fa$- **TLB hit** (85%): TLB lookup + one memory access = 50 + 400 = 450 ns
- **TLB miss** (15%): TLB lookup + page-table access + memory access = 50 + 400 + 400 = 850 ns

**EMAT = 0.85 × 450 + 0.15 × 850 = 382.5 + 127.5 = 510 ns**$a611e45fa$, $a34d1154a$Remember that a TLB miss costs two memory accesses (page table plus data).$a34d1154a$, null, 1, $a47fd4f14$written$a47fd4f14$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4518d4e$54774168-fd68-4aa9-8c43-c390e9ed453a$ae4518d4e$::uuid, $a25e221fd$- **Very large quantum:** each process finishes its burst within one slice, so RR **degenerates to FCFS**. Response time for interactive processes becomes poor (convoy effect).
- **Very small quantum:** the CPU switches very frequently, so **context-switch overhead dominates**, CPU efficiency and throughput fall, and turnaround time increases.

Rule of thumb: about 80% of CPU bursts should be shorter than the quantum.$a25e221fd$, $a66d38c35$Large q gives FCFS; small q gives switching overhead.$a66d38c35$, null, 1, $a24c612d8$written$a24c612d8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aab451c5e$30420179-1dd7-439d-84c6-1d001d07e9d8$aab451c5e$::uuid, $a475ea089$**Compaction** is a solution to **external fragmentation**. The OS **shuffles the memory contents** so that all allocated processes are moved together to one end of memory. All the scattered free holes then merge into **one large contiguous block**. It is possible only with **dynamic (execution-time) relocation**, because the base/relocation registers must be updated, and it is costly because large amounts of memory must be copied.$a475ea089$, $aa66d560e$Mention external fragmentation and the dynamic relocation requirement.$aa66d560e$, null, 1, $ad393a217$written$ad393a217$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a85d1428e$4a34c56e-5b7a-45d5-b2ae-4950a20fd927$a85d1428e$::uuid, $ab063dbf6$Both are **atomic** operations on a semaphore S:
```
wait(S) {            // P / down
    while (S <= 0);  // busy wait (or block the process)
    S--;
}
signal(S) {          // V / up
    S++;             // (wake one blocked process, if any)
}
```
`wait()` acquires a resource or enters the critical section; `signal()` releases it.$ab063dbf6$, $abece2fda$Write the classic definitions and say that they must execute atomically.$abece2fda$, null, 1, $a754626f9$written$a754626f9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e6d5a74$89ced5d6-0ddf-44bf-b18b-8c175f73eb86$a4e6d5a74$::uuid, $a45801f6c$**Aging** is a technique to prevent **starvation** in priority (or SJF) scheduling. The OS **gradually increases the priority of a process the longer it waits** in the ready queue (e.g. by 1 every 15 minutes). Eventually even a low-priority process reaches the highest priority and gets the CPU.$a45801f6c$, $ae2ff4dd4$Link aging to starvation in priority scheduling.$ae2ff4dd4$, null, 1, $ad08ae169$written$ad08ae169$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aedf28e66$f0ba07e3-d0e3-4a33-8f0e-96b415f3ca4d$aedf28e66$::uuid, $aab0e39a8$### Logical vs physical address
| Logical (virtual) address | Physical address |
|---|---|
| Generated by the **CPU** while a program runs | Actual address of a location in **main memory (RAM)** |
| Seen and used by the program / user | Never seen directly by the user program |
| The set of them is the logical address space | The set of them is the physical address space |
| Translated by the **MMU** (page table, relocation register) | Result of that translation, put on the memory bus |
| Can be larger than physical memory (virtual memory) | Limited by installed RAM |

### Calculations
Logical space = 16 GB = 2<sup>34</sup> B; page size = 128 KB = 2<sup>17</sup> B; physical memory = 1024 MB = 2<sup>30</sup> B.

| Quantity | Calculation | Result |
|---|---|---|
| (i) Logical address bits | log<sub>2</sub> 2<sup>34</sup> | **34 bits** (17-bit page no. + 17-bit offset) |
| (ii) Physical address bits | log<sub>2</sub> 2<sup>30</sup> | **30 bits** (13-bit frame no. + 17-bit offset) |
| (iii) Number of pages | 2<sup>34</sup> / 2<sup>17</sup> | **2<sup>17</sup> = 131072** |
| (iv) Number of frames | 2<sup>30</sup> / 2<sup>17</sup> | **2<sup>13</sup> = 8192** |
| (v) Page-table size | entries × entry size = 2<sup>17</sup> × 13 bits | **1,703,936 bits ≈ 208 KB** |

For (v), each entry must hold a 13-bit frame number. If entries are rounded to 2 bytes, the table size = 2<sup>17</sup> × 2 B = **256 KB** (4-byte entries give 512 KB).$aab0e39a8$, $a57524421$Express everything as powers of 2 first; the page-table size is (number of pages) × (frame-number bits).$a57524421$, $a51187795$[{"point": "Logical vs physical difference", "marks": 1.5}, {"point": "Address bits (i), (ii)", "marks": 1}, {"point": "Pages and frames (iii), (iv)", "marks": 1}, {"point": "Page-table size (v)", "marks": 1.5}]$a51187795$::jsonb, 5, $a3d884f00$written$a3d884f00$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaeaec577$42687886-03bf-4816-945e-dd522c29e4ad$aaeaec577$::uuid, $a4956dcf6$Reference string: 7, 0, 1, 2, 0, 3, 0, 4, 2, 3, 0, 3, 2, 3 (14 references; distinct pages 7, 0, 1, 2, 3, 4).

### (i) 4 frames
**Optimal:**

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 7 | 7 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 1 | 1 | 4 | 4 | 4 | 4 | 4 | 4 | 4 |
| F3 |  |  |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | H | H | H | H | H |

OPT faults = **6**

**LRU:**

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 7 | 7 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 1 | 1 | 4 | 4 | 4 | 4 | 4 | 4 | 4 |
| F3 |  |  |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | H | H | H | H | H |

LRU faults = **6**

### (ii) 5 frames
**Optimal:**

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 4 | 4 | 4 | 4 | 4 | 4 | 4 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F3 |  |  |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F4 |  |  |  |  |  | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | H | H | H | H | H |

OPT faults = **6**

**LRU:**

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 4 | 4 | 4 | 4 | 4 | 4 | 4 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F3 |  |  |  | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| F4 |  |  |  |  |  | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | H | H | H | H | H |

LRU faults = **6**

### Summary
| Frames | OPT | LRU |
|---|---|---|
| 4 | 6 | 6 |
| 5 | 6 | 6 |

With 4 frames only one replacement is needed: at page 4, OPT evicts 1 (never used again) and LRU evicts 7 (least recent). Neither victim is referenced again, so both give 6 faults. With 5 frames, the 6 faults are just the 6 compulsory (first-reference) faults. The string has only 6 distinct pages, so 6 is the minimum possible.$a4956dcf6$, $a8c4e177b$Show the frame contents column by column; note that 6 distinct pages means at least 6 compulsory faults.$a8c4e177b$, $ab4115042$[{"point": "4 frames OPT", "marks": 1.25}, {"point": "4 frames LRU", "marks": 1.25}, {"point": "5 frames OPT", "marks": 1.25}, {"point": "5 frames LRU", "marks": 1.25}]$ab4115042$::jsonb, 5, $a9924f2b2$written$a9924f2b2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1dbf9dac$b5e5d2c9-7b93-44e6-bc3c-ac0df0679892$a1dbf9dac$::uuid, $ae3844ca8$### Disk architecture
A magnetic disk (disk pack) has several **platters** on a common **spindle** rotating at constant speed (e.g. 5400–15000 RPM). Each platter has **two surfaces**, and each surface has its own **read/write head** on a **disk arm**. All arms move together, driven by the actuator.

![Disk architecture](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736212/focus_fox/pyq_answers/operating_systems/b5e5d2c9-1.png)
*Disk architecture*

- **Track:** a concentric circle on a surface.
- **Cylinder:** the set of tracks at the same arm position on all surfaces.
- **Sector:** a fixed-size part of a track (e.g. 512 B); the unit of transfer.
- **Access time** = seek time + rotational latency + transfer time.

### Formula
**Disk capacity = surfaces × tracks per surface × sectors per track × bytes per sector**
(surfaces = 2 × platters when both sides are used)

### Given disk pack
- Surfaces = 16 = 2<sup>4</sup>
- Tracks per surface = 128 = 2<sup>7</sup>
- Sectors per track = 256 = 2<sup>8</sup>
- Bytes per sector = 512 = 2<sup>9</sup>

Capacity = 2<sup>4</sup> × 2<sup>7</sup> × 2<sup>8</sup> × 2<sup>9</sup> = 2<sup>28</sup> bytes = **256 MB**

**Bits needed to address each byte = log<sub>2</sub>(2<sup>28</sup>) = 28 bits** (4 for surface + 7 for track + 8 for sector + 9 for byte).$ae3844ca8$, $a0d0ee4f9$Draw platters, spindle, arm and heads, label track/sector/cylinder, then express each quantity as a power of 2.$a0d0ee4f9$, $ab8f46976$[{"point": "Diagram and components", "marks": 2}, {"point": "Capacity formula", "marks": 1}, {"point": "Capacity and 28 bits", "marks": 2}]$ab8f46976$::jsonb, 5, $a1fbf6e14$written$a1fbf6e14$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac52a12d4$f71bca58-a853-49bc-a819-0db65cfed9d4$ac52a12d4$::uuid, $ad0528e28$**Preemptive system:**

![Preemptive: running → ready on interrupt](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736283/focus_fox/pyq_answers/operating_systems/f71bca58-1.png)
*Preemptive: running → ready on interrupt*

**Non-preemptive system:**

![Non-preemptive: no running → ready transition](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736285/focus_fox/pyq_answers/operating_systems/f71bca58-2.png)
*Non-preemptive: no running → ready transition*

In a **preemptive** system the OS can take the CPU away from a running process (timer interrupt, or a higher-priority process becomes ready). The process moves **running → ready**. In a **non-preemptive** system a running process keeps the CPU until it **terminates or blocks** for I/O (running → waiting); there is no running → ready edge.

| Aspect | Preemptive | Non-preemptive |
|---|---|---|
| CPU taken away? | Yes (interrupt / higher priority) | No, only on exit or block |
| Examples | RR, SRTF, preemptive priority | FCFS, SJF, non-preemptive priority |
| Response time | Good; suits interactive and real-time systems | Can be poor (convoy effect) |
| Overhead | More context switches | Fewer context switches |
| Shared data | Race conditions possible; needs synchronisation | Simpler |

**Advantages of preemptive:** better response time; no process can monopolise the CPU; high-priority work runs at once.
**Disadvantages:** context-switch overhead; race conditions on shared data and kernel structures; low-priority processes may starve.

**Advantages of non-preemptive:** simple, low overhead, predictable; no inconsistency from interruption mid-update.
**Disadvantages:** a long process blocks the others (poor response, convoy effect); unsuitable for time sharing and real-time systems.$ad0528e28$, $ac2a613fd$The diagrams must differ exactly in the running → ready (interrupt) edge; then compare with examples and pros/cons.$ac2a613fd$, $afd14a8ff$[{"point": "Process life-cycle diagrams", "marks": 2}, {"point": "Difference", "marks": 1.5}, {"point": "Advantages and disadvantages", "marks": 1.5}]$afd14a8ff$::jsonb, 5, $a741b0f39$written$a741b0f39$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a926ae8c4$bd0a1f23-ad06-4855-99fc-2c535b34b241$a926ae8c4$::uuid, $a07ba0393$Tracks 0–199, head at 60. The direction is not given, so the head is assumed to move **towards higher track numbers** first.

### (i) LOOK
60 → 70 → 125 → 140 → 160 → 185 → 192 → 50 → 43 → 30 → 25 → 15

![LOOK](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736219/focus_fox/pyq_answers/operating_systems/bd0a1f23-1.png)
*LOOK*

Total = (192 − 60) + (192 − 15) = 132 + 177 = **309**

### (ii) SCAN
60 → ... → 192 → **199** → 50 → 43 → 30 → 25 → 15

![SCAN](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736221/focus_fox/pyq_answers/operating_systems/bd0a1f23-2.png)
*SCAN*

Total = (199 − 60) + (199 − 15) = 139 + 184 = **323**

### (iii) C-LOOK
60 → ... → 192 → jump to **15** → 25 → 30 → 43 → 50

![C-LOOK](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736222/focus_fox/pyq_answers/operating_systems/bd0a1f23-3.png)
*C-LOOK*

Total = (192 − 60) + (192 − 15) + (50 − 15) = 132 + 177 + 35 = **344** (167 if the return jump is not counted)

### (iv) C-SCAN
60 → ... → 192 → **199** → jump to **0** → 15 → 25 → 30 → 43 → 50

![C-SCAN](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736224/focus_fox/pyq_answers/operating_systems/bd0a1f23-4.png)
*C-SCAN*

Total = (199 − 60) + (199 − 0) + (50 − 0) = 139 + 199 + 50 = **388** (189 if the return jump is not counted)

| Algorithm | Tracks traversed |
|---|---|
| LOOK | 309 |
| SCAN | 323 |
| C-LOOK | 344 |
| C-SCAN | 388 |

(If the head moves towards 0 first: LOOK = 222, SCAN = 252; C-LOOK and C-SCAN stay 344 and 388 including the jump.)$a07ba0393$, $a8e299f71$State the assumed direction, show the service order for each algorithm, and say whether the circular return is counted.$a8e299f71$, $a0e451aa9$[{"point": "LOOK", "marks": 1.25}, {"point": "SCAN", "marks": 1.25}, {"point": "C-LOOK", "marks": 1.25}, {"point": "C-SCAN", "marks": 1.25}]$a0e451aa9$::jsonb, 5, $afe705d90$written$afe705d90$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4158f520$600bda9a-4788-40b7-ba5d-8e0dff844c81$a4158f520$::uuid, $a8276e184$### The problem
A **producer** generates items and puts them in a shared buffer of fixed size **N**. A **consumer** removes and uses them. Both run concurrently.

**Key challenges**
1. **Buffer full:** the producer must not add when all N slots are full.
2. **Buffer empty:** the consumer must not remove from an empty buffer.
3. **Race condition:** both update the shared buffer/indices/count. Concurrent `count++` and `count--` can corrupt the data, so **mutual exclusion** is needed.
4. Avoid **busy waiting** and **deadlock**.

### Pseudocode of the problem (unsynchronised, wrong)
```
int count = 0;                    // shared
Producer:                         Consumer:
while (true) {                    while (true) {
  item = produce();                 while (count == 0) ;   // busy wait
  while (count == N) ;              item = buffer[out];
  buffer[in] = item;                out = (out + 1) % N;
  in = (in + 1) % N;                count--;               // race!
  count++;            // race!      consume(item);
}                                 }
```
`count++` and `count--` are each load–modify–store. Interleaving them can leave count as 4 or 6 when it should be 5.

### Solution with semaphores
```
semaphore mutex = 1;   // mutual exclusion on the buffer
semaphore empty = N;   // counts empty slots
semaphore full  = 0;   // counts full slots

Producer:                         Consumer:
while (true) {                    while (true) {
  item = produce();                 wait(full);      // wait for an item
  wait(empty);   // wait for slot   wait(mutex);
  wait(mutex);                      item = buffer[out];
  buffer[in] = item;                out = (out + 1) % N;
  in = (in + 1) % N;                signal(mutex);
  signal(mutex);                    signal(empty);   // slot freed
  signal(full);  // item added      consume(item);
}                                 }
```
- `empty` and `full` handle the full and empty conditions **without busy waiting**.
- `mutex` gives mutual exclusion on the buffer.
- The counting semaphore must be acquired **before** `mutex`. Reversing the order can deadlock: a producer holding mutex sleeps on a full buffer and blocks the consumer.$a8276e184$, $a3b60d422$Show the race on count in the naive code, then the three-semaphore solution with the correct wait order.$a3b60d422$, $a5721a3c8$[{"point": "Problem and challenges", "marks": 1.5}, {"point": "Pseudocode of problem (race)", "marks": 1}, {"point": "Semaphore solution", "marks": 2}, {"point": "Explanation", "marks": 0.5}]$a5721a3c8$::jsonb, 5, $a5b4c8381$written$a5b4c8381$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a978d3935$35ca6381-d40d-45ee-8731-9378d9bdf41e$a978d3935$::uuid, $acfd71b17$### System calls
A **system call** is the programmatic interface through which a user program requests a service from the **OS kernel** (I/O, process creation, memory, files). It is usually called through a library API (e.g. `printf` → `write`).

**How it works**
1. The program calls the library wrapper, which puts the **system-call number** and parameters in registers (or a memory block, or the stack).
2. A **trap** instruction switches the CPU to **kernel mode** and jumps to the system-call handler.
3. The handler uses the number to index the **system-call table**, runs the service routine, and puts the result in a register.
4. A **return-from-trap** instruction switches back to **user mode**.

**Types:** process control (`fork`, `exec`, `exit`, `wait`), file management (`open`, `read`, `write`, `close`), device management (`ioctl`), information maintenance (`getpid`, `time`), communication (`pipe`, `shmget`, `send`), protection (`chmod`).

### (i) `for (i = 1; i < 3; i++) fork(); fork();`
The loop runs for i = 1, 2, giving **2 forks**, plus 1 more fork, so there are **3 sequential forks**.
Total processes = 2<sup>3</sup> = 8, so **new processes = 2<sup>3</sup> − 1 = 7**.

### (ii) `if (fork() && fork()) fork(); printf(...)`
- First fork: the child **C1** gets 0 → `&&` is false → skips. The parent continues.
- Second fork (parent only): the child **C2** gets 0 → false → skips. The parent gets non-zero → condition true.
- Third fork (parent only): creates **C3**.

Processes: P, C1, C2, C3, and each prints once. **"Hello KIITians" is printed 4 times.**$acfd71b17$, $a49d0c624$Explain the trap/mode switch and system-call table, list call categories, and use short-circuit evaluation for (ii).$a49d0c624$, $a5b807d6e$[{"point": "System call explanation and types", "marks": 2}, {"point": "(i) 7 new processes", "marks": 1.5}, {"point": "(ii) 4 prints with reasoning", "marks": 1.5}]$a5b807d6e$::jsonb, 5, $a8a79d911$written$a8a79d911$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abac1d314$38cac05e-8e56-4c63-b9d9-918a24e82c3e$abac1d314$::uuid, $a4f94a809$### File attributes
**Name**, **identifier** (inode number), **type**, **location** (pointer to blocks), **size**, **protection** (rwx permissions), **owner/group**, and **time, date and user identification** (creation, last modification, last access).

### File operations
**Create**, **open**, **write**, **read**, **reposition (seek)**, **delete**, **truncate**, **close**; also append, rename, copy, get/set attributes.

### File allocation methods

![Contiguous, linked and indexed allocation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736103/focus_fox/pyq_answers/operating_systems/38cac05e-1.png)
*Contiguous, linked and indexed allocation*

**1. Contiguous allocation:** each file occupies a set of **consecutive blocks**. The directory stores the start block and length.
- (+) Simple; fast sequential and **direct access** (block = start + i); minimal seeks.
- (−) **External fragmentation**; file size must be known in advance and files are hard to grow (compaction needed).

**2. Linked allocation:** each file is a **linked list of blocks** scattered anywhere; each block holds a pointer to the next. The directory stores the first and last block.
- (+) No external fragmentation; files can grow easily.
- (−) **Only sequential access** is efficient; pointers use space; one damaged pointer loses the rest of the file. A variant, the **FAT** (File Allocation Table), keeps all pointers in a table.

**3. Indexed allocation:** all pointers of a file are kept in an **index block**. The directory points to the index block, whose i-th entry gives the i-th data block.
- (+) **Direct access** without external fragmentation.
- (−) Index block overhead (wasteful for small files); large files need a linked, multilevel or **combined scheme** (UNIX inode: direct, single, double and triple indirect).$a4f94a809$, $a16b99677$List attributes and operations briefly, then draw and compare the three allocation methods (access type, fragmentation, growth).$a16b99677$, $aa58ac935$[{"point": "Attributes and operations", "marks": 1.5}, {"point": "Contiguous", "marks": 1}, {"point": "Linked", "marks": 1}, {"point": "Indexed", "marks": 1.5}]$aa58ac935$::jsonb, 5, $a850d7232$written$a850d7232$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa7a868ff$fbaa3818-5b4f-43cd-9ac8-00da5fae9f17$aa7a868ff$::uuid, $aaafc4481$A newly arrived process enters the ready queue **before** the process preempted at the same instant.

### Time quantum = 2
Queue: t=2 [P2, P3, P1] → t=4 [P3, P1, P4, P5, P2] → t=5 [P1, P4, P5, P2] → t=7 [P4, P5, P2, P1] → t=9 [P5, P2, P1] → t=11 [P2, P1, P5] → t=12 [P1, P5] → t=13 [P5]

![RR q = 2](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736288/focus_fox/pyq_answers/operating_systems/fbaa3818-1.png)
*RR q = 2*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 5 | 13 | 13 | 8 | 0 |
| P2 | 1 | 3 | 12 | 11 | 8 | 1 |
| P3 | 2 | 1 | 5 | 3 | 2 | 2 |
| P4 | 3 | 2 | 9 | 6 | 4 | 4 |
| P5 | 4 | 3 | 14 | 10 | 7 | 5 |

**Average TAT = 43/5 = 8.6**, **average WT = 29/5 = 5.8**

### Time quantum = 4
P1 0–4 → P2 4–7 → P3 7–8 → P4 8–10 → P5 10–13 → P1 13–14

![RR q = 4](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736289/focus_fox/pyq_answers/operating_systems/fbaa3818-2.png)
*RR q = 4*

| Process | AT | BT | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|
| P1 | 0 | 5 | 14 | 14 | 9 | 0 |
| P2 | 1 | 3 | 7 | 6 | 3 | 3 |
| P3 | 2 | 1 | 8 | 6 | 5 | 5 |
| P4 | 3 | 2 | 10 | 7 | 5 | 5 |
| P5 | 4 | 3 | 13 | 9 | 6 | 6 |

**Average TAT = 42/5 = 8.4**, **average WT = 28/5 = 5.6**

**Comparison:** q = 4 gives slightly lower averages here (fewer context switches), but a worse response time for later arrivals.$aaafc4481$, $a69f5fe4c$Write the ready queue at each quantum expiry; TAT = CT − AT and WT = TAT − BT.$a69f5fe4c$, $a4d0cb635$[{"point": "Gantt chart q = 2", "marks": 1}, {"point": "Averages q = 2", "marks": 1.5}, {"point": "Gantt chart q = 4", "marks": 1}, {"point": "Averages q = 4", "marks": 1.5}]$a4d0cb635$::jsonb, 5, $a3eb0a718$written$a3eb0a718$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abb2d8ebd$672ae271-f277-4ef1-9be5-9cea5683db30$abb2d8ebd$::uuid, $a88b1ddce$### (i) Distributed operating systems
A **distributed OS** manages a collection of **independent, loosely coupled computers** connected by a network and makes them appear to users as **a single coherent system**. Each node has its own memory and clock, and nodes communicate by **message passing**.
- **Goals / advantages:** resource sharing (remote files, printers), **computation speed-up** through load sharing and process migration, **reliability** (if one site fails, others continue), and communication between users.
- **Transparency:** location, access, migration, replication and failure transparency.
- **Issues:** no global clock (needs clock synchronisation), distributed mutual exclusion and deadlock handling, network failures, security.
- **Examples:** Amoeba, LOCUS, Plan 9; cluster/cloud platforms provide similar services.

### (iii) Direct Memory Access (DMA)
With programmed I/O the CPU moves every byte between a device and memory, which wastes CPU time for bulk transfers. **DMA** lets a **DMA controller** transfer a whole block **directly between the device and main memory** without the CPU.
1. The CPU writes a **DMA command block** to the controller: source/destination address, byte count, direction.
2. The CPU goes on with other work.
3. The DMA controller takes over the memory bus (**cycle stealing**) and transfers the data word by word, decrementing the count.
4. When the count reaches 0 it raises **one interrupt** to tell the CPU the transfer is complete.

**Advantages:** the CPU is freed for computation, there is one interrupt per block instead of per byte, and high-speed devices (disks, network cards) get high throughput. **Drawback:** the CPU may be slightly slowed when the DMA controller steals bus cycles.$a88b1ddce$, $a8065d789$Pick any two and give definition, working steps and advantages for each; a short step list for DMA scores well.$a8065d789$, $ac6bcea1f$[{"point": "First note (definition, features, pros/cons)", "marks": 2.5}, {"point": "Second note (definition, working, pros)", "marks": 2.5}]$ac6bcea1f$::jsonb, 5, $a3ce77486$written$a3ce77486$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af5542c1d$96a3c9d7-4938-48ef-8155-eb2b9154e447$af5542c1d$::uuid, $a2b59efc8$The minimum average waiting time for non-preemptive scheduling with known bursts is given by **SJF**. Order: 10, 16, 20.

Waiting times: 0, 10, 10 + 16 = 26.

**Average WT = (0 + 10 + 26)/3 = 36/3 = 12 ms**$a2b59efc8$, $afd8773b5$SJF is optimal for average waiting time when all jobs arrive together.$afd8773b5$, null, 2, $ab4f9f395$written$ab4f9f395$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9a2bda7a$675c2e76-4ca4-4538-972a-c54b17de0aec$a9a2bda7a$::uuid, $ab5694ba8$**Answer: (a) At least twice.**

- P0 passes `wait(S0)` (S0 = 1), prints '0', and releases S1 and S2. P1 and P2 each run **once** (they have no loop) and each does `release(S0)`.
- **Case 1:** P1 releases S0, P0 waits and prints the 2nd '0', then P2 releases S0 and P0 prints the 3rd '0'. That makes **3 prints**.
- **Case 2:** P1 and P2 both release S0 before P0 waits again. S0 is **binary**, so it stays 1 and one signal is lost. P0 prints only **twice** and then blocks forever.

So '0' is printed 2 or 3 times, i.e. **at least twice**.$ab5694ba8$, $a5906de33$The key point is that a binary semaphore cannot count two releases, so one signal can be lost.$a5906de33$, null, 2, $a36383a8b$written$a36383a8b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7f57e68$9a8ee9d9-656d-4470-b565-ae435f71a141$ad7f57e68$::uuid, $ac482fabe$`fork()` is called when i % 2 == 0, i.e. for i = 0, 2, 4, 6, 8: **5 times** in sequence. Every existing process (parent and children, which continue the same loop) executes each later fork, so the number of processes doubles each time: 2<sup>5</sup> = 32.

**Child processes created = 2<sup>5</sup> − 1 = 31.**$ac482fabe$, $acc89bd19$Count how many times fork() executes along one path, then use 2^n − 1.$acc89bd19$, null, 2, $a9a87b0a4$written$a9a87b0a4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9d85834c$c8973c0f-f275-4581-9c86-1148cda065d5$a9d85834c$::uuid, $a8c3e73fd$**No.** A valid critical-section solution must satisfy **all three** requirements: **mutual exclusion, progress and bounded waiting**. Without **progress**, a process may be kept out of a **free** critical section by a process that is not even trying to enter, or the system can deadlock with everyone waiting. Example: strict alternation with a `turn` variable gives mutual exclusion and bounded waiting, but if P0 does not want to enter, P1 cannot enter twice in a row. So it is not a valid solution.$a8c3e73fd$, $a69d717f6$State all three requirements and give strict alternation as an example of missing progress.$a69d717f6$, null, 2, $a7500e217$written$a7500e217$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae77aa5b2$93b7e7c5-61c9-403a-a6f4-b7d8b6a9616c$ae77aa5b2$::uuid, $ac618dd49$Worst case: each process holds one unit less than its maximum, and none can finish:
(21 − 1) + (31 − 1) + (41 − 1) = 20 + 30 + 40 = 90 units, which is deadlock-prone.

Adding **one more unit** lets at least one process complete and release all its units.

**Minimum units of R = 90 + 1 = 91**$ac618dd49$, $a2f99c0dd$Use Σ(max_i − 1) + 1.$a2f99c0dd$, null, 2, $a55880ea3$written$a55880ea3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ef02583$cbb6c573-8b78-4162-b555-34ac45edf832$a6ef02583$::uuid, $ad46c1998$| Independent process | Cooperating process |
|---|---|
| **Cannot affect or be affected** by other processes. | **Can affect or be affected** by other processes. |
| Shares no data with any other process. | Shares data (shared memory) or communicates (message passing). |
| Execution is **deterministic** and reproducible. | Result may depend on the relative execution order; needs synchronisation. |
| Example: two unrelated compilations. | Example: producer–consumer, a browser's renderer and network threads. |

Reasons for cooperation: information sharing, computation speed-up, modularity, convenience.

**Race condition:** when several processes access and **manipulate shared data concurrently** and the **outcome depends on the order** in which the accesses happen.

Example: `counter = 5`; the producer does `counter++` and the consumer `counter--` at the same time. Each is `reg = counter; reg ± 1; counter = reg`. If the interleaving is P-load (5), C-load (5), P-store 6, C-store 4, the final value is **4** instead of 5.

Prevention: make the critical section mutually exclusive (locks, semaphores, monitors).$ad46c1998$, $a6d4f8941$Use a table for the difference and a concrete counter++/counter-- interleaving for the race condition.$a6d4f8941$, $a52667c8c$[{"point": "Independent vs cooperating", "marks": 1.25}, {"point": "Race condition with example", "marks": 1.25}]$a52667c8c$::jsonb, 2.5, $a837b5d9e$written$a837b5d9e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa4112eb5$1e952a61-5c7b-46b8-9189-01a08ffaefff$aa4112eb5$::uuid, $a927ca806$**Problem:** a producer process puts items into a shared buffer of **N** slots and a consumer process removes them. The producer must wait when the buffer is **full**, the consumer must wait when it is **empty**, and buffer updates must be **mutually exclusive**.

**Semaphores**
- `mutex = 1`: binary, for mutual exclusion on the buffer
- `empty = N`: counts empty slots
- `full = 0`: counts filled slots

```
Producer:                      Consumer:
do {                           do {
   item = produce();              wait(full);
   wait(empty);                   wait(mutex);
   wait(mutex);                     item = remove();
     add(item);                   signal(mutex);
   signal(mutex);                 signal(empty);
   signal(full);                  consume(item);
} while (true);                } while (true);
```

**Explanation**
- `wait(empty)` blocks the producer when there are 0 empty slots; `signal(full)` announces a new item.
- `wait(full)` blocks the consumer when there are no items; `signal(empty)` frees a slot.
- `mutex` stops the producer and consumer from changing the buffer at the same time (no race).
- `wait(empty/full)` must come **before** `wait(mutex)`, or a full or empty buffer causes deadlock.$a927ca806$, $ab67c06b8$Give the three semaphores with initial values and both code fragments; mention the ordering of waits.$ab67c06b8$, $a960d7acf$[{"point": "Problem statement", "marks": 0.5}, {"point": "Semaphores and code", "marks": 1.5}, {"point": "Explanation", "marks": 0.5}]$a960d7acf$::jsonb, 2.5, $a91b1d90e$written$a91b1d90e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa057e8f2$e05467fe-0c40-4eaa-8b76-111f5b1016ff$aa057e8f2$::uuid, $a19863a3e$A deadlock can occur only if **all four** conditions hold **simultaneously** (Coffman conditions):

1. **Mutual exclusion:** at least one resource is non-sharable; only one process can use it at a time (e.g. a printer).
2. **Hold and wait:** a process holds at least one resource while waiting for others held by other processes.
3. **No preemption:** a resource cannot be forcibly taken away; it is released only voluntarily by the holder after it finishes.
4. **Circular wait:** there is a set {P<sub>0</sub>, P<sub>1</sub>, …, P<sub>n</sub>} where P<sub>0</sub> waits for P<sub>1</sub>, P<sub>1</sub> for P<sub>2</sub>, …, and P<sub>n</sub> for P<sub>0</sub>.

Breaking any one of them **prevents** deadlock. Circular wait implies hold and wait, so the conditions are not fully independent.$a19863a3e$, $ad52d8932$Name all four and give a one-line meaning for each; adding "all must hold together" earns the last mark.$ad52d8932$, null, 2.5, $a1fd1856a$written$a1fd1856a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeae05898$c2acb448-de7d-4d7c-9a36-a5d34df85f84$aeae05898$::uuid, $a4a629e71$Rules: q = 2. A process returning from I/O or newly arriving joins the tail of the ready queue, ahead of a process preempted at the same instant.

**Trace**
| Time | Event | Ready queue after |
|---|---|---|
| 0–2 | P1 runs (BT1 left 2) | P2 arrives at 2 → [P2, P1] |
| 2–4 | P2 runs, finishes BT1 → I/O until **14** | P3 arrives at 4 → [P1, P3] |
| 4–6 | P1 runs, finishes BT1 → I/O until **11** | [P3] |
| 6–9 | P3 runs 2 + 1 (alone), finishes BT1 → I/O until **12** | [] |
| 9–11 | **CPU idle** | P1 returns at 11 |
| 11–13 | P1 (BT2 left 1); P3 returns at 12 | [P3, P1] |
| 13–15 | P3 (BT2 left 2); P2 returns at 14 | [P1, P2, P3] |
| 15–16 | P1 finishes | |
| 16–17 | P2 finishes | |
| 17–19 | P3 finishes | |

![Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736226/focus_fox/pyq_answers/operating_systems/c2acb448-1.png)
*Gantt chart*

TAT = completion − arrival; WT = TAT − (BT1 + BT2) − IOBT (time spent in the ready queue).

| Process | Completion | TAT | CPU (BT1 + BT2) | I/O | WT |
|---|---|---|---|---|---|
| P1 | 16 | 16 | 7 | 5 | **4** |
| P2 | 17 | 15 | 3 | 10 | **2** |
| P3 | 19 | 15 | 7 | 3 | **5** |

**Average TAT = (16 + 15 + 15)/3 = 46/3 ≈ 15.33**
**Average WT = (4 + 2 + 5)/3 = 11/3 ≈ 3.67**$a4a629e71$, $a74d02aff$Track when each process returns from I/O and rejoins the queue; do not count I/O time as waiting time.$a74d02aff$, $ac18360bd$[{"point": "Correct trace with I/O returns", "marks": 2}, {"point": "Gantt chart", "marks": 1}, {"point": "TAT", "marks": 1}, {"point": "WT", "marks": 1}]$ac18360bd$::jsonb, 5, $ad94f1f72$written$ad94f1f72$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($affcc3c50$1dec61b3-f592-41b3-b3a6-de68581eaa10$affcc3c50$::uuid, $ac4e76c69$### Components of a Resource Allocation Graph
- **Process vertices** P = {P<sub>1</sub>, …, P<sub>n</sub>}, drawn as **circles**.
- **Resource-type vertices** R = {R<sub>1</sub>, …, R<sub>m</sub>}, drawn as **rectangles**; each **dot** inside is one **instance**.
- **Request edge** P<sub>i</sub> → R<sub>j</sub>: P<sub>i</sub> has requested an instance of R<sub>j</sub> and is waiting.
- **Assignment edge** R<sub>j</sub> → P<sub>i</sub>: an instance of R<sub>j</sub> has been allocated to P<sub>i</sub> (drawn from the dot).
- (Claim edge, dashed P<sub>i</sub> ⇢ R<sub>j</sub>, in the avoidance version: a possible future request.)

**Rules:** no cycle means no deadlock. With a cycle, if every resource has a single instance there is deadlock. If resources have several instances, a cycle is necessary but **not sufficient** for deadlock.

### Given RAG
![Resource allocation graph](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736083/focus_fox/pyq_answers/operating_systems/1dec61b3-1.png)
*Resource allocation graph*

| Process | Holds | Requests |
|---|---|---|
| p1 | 1 × r2 | 1 × r1 |
| p2 | 1 × r1 | — |
| p3 | 1 × r1 | 1 × r2 |
| p4 | 1 × r2 | — |

Available = (r1 = 0, r2 = 0). There is a **cycle** p1 → r1 → p3 → r2 → p1, but r1 and r2 each have 2 instances, so we must check further.

**Reduction (detection algorithm)**, Work = (0, 0):
1. **p2** requests nothing → finishes, releases r1 → Work = (1, 0)
2. **p4** requests nothing → finishes, releases r2 → Work = (1, 1)
3. **p1** requests r1 (1 ≤ 1) → finishes, releases r2 → Work = (1, 2)
4. **p3** requests r2 (1 ≤ 2) → finishes, releases r1 → Work = (2, 2)

All processes complete, so **there is no deadlock; the system is in a safe state**.

**Safe sequence: ⟨p2, p4, p1, p3⟩** (⟨p4, p2, p3, p1⟩ is also valid).$ac4e76c69$, $ac66052f1$Explain why the cycle does not imply deadlock with multiple instances, then reduce the graph step by step.$ac66052f1$, $a811de71c$[{"point": "RAG components", "marks": 1.5}, {"point": "Graph and cycle observation", "marks": 1}, {"point": "Reduction steps", "marks": 1.5}, {"point": "Safe sequence", "marks": 1}]$a811de71c$::jsonb, 5, $a17793e74$written$a17793e74$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b1ea3ff$bb0323f0-d92d-4c80-b90e-414d7b6b9ebc$a9b1ea3ff$::uuid, $a1861b948$The **bootstrap program** (boot loader) is a small program stored in **ROM/firmware** (BIOS/UEFI) that runs when the computer is powered on or rebooted. It **initialises the hardware** (CPU registers, device controllers, memory), runs self-tests, **locates the OS kernel on disk, loads it into memory and starts executing it**. The kernel then starts the first process (init/systemd).$a1861b948$, $aad0bb628$Mention where it is stored (ROM/firmware) and that it loads the kernel.$aad0bb628$, null, 1, $abbc0618d$written$abbc0618d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a47d69f40$a70a8834-fa8f-4dca-9206-c4b162fa6820$a47d69f40$::uuid, $ade4f7933$A **semaphore** S is an integer synchronisation variable that, apart from initialisation, is accessed only through two **atomic** operations: **wait()** (P), which decrements S and blocks when no resource is available, and **signal()** (V), which increments S and wakes a waiting process. **Binary semaphores** (0/1) give mutual exclusion; **counting semaphores** control access to a resource with several instances.$ade4f7933$, $a5aeb7eb4$Define it with wait/signal and mention binary vs counting.$a5aeb7eb4$, null, 1, $a049821bc$written$a049821bc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43a96b63$c2f9ddcb-0cac-46ca-bf85-05a8c09a6cd4$a43a96b63$::uuid, $ac19eb8a4$Applications of distributed operating systems:
- **Resource sharing:** remote files, printers and databases across sites (e.g. distributed file systems).
- **Computation speed-up / load sharing:** scientific computing, clusters, grid and **cloud computing**.
- **Reliability:** banking, airline reservation and telecom systems continue if a site fails.
- **Communication:** e-mail, distributed databases, web services, IoT and sensor networks.$ac19eb8a4$, $ab7aa622f$List three or four application areas with an example each.$ab7aa622f$, null, 1, $a238c4068$written$a238c4068$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a42eade6e$627c8cab-8054-4958-a535-f6ab7299a8b8$a42eade6e$::uuid, $a408b7fe6$Deadlock can arise only if all four hold simultaneously:
1. **Mutual exclusion:** a resource is non-sharable.
2. **Hold and wait:** a process holds resources while waiting for others.
3. **No preemption:** resources are released only voluntarily.
4. **Circular wait:** a cycle P<sub>0</sub> → P<sub>1</sub> → … → P<sub>n</sub> → P<sub>0</sub> of processes, each waiting for the next.$a408b7fe6$, $a2ed26704$All four Coffman conditions must be named.$a2ed26704$, null, 1, $a73f5bbd3$written$a73f5bbd3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ca7b391$c3b1b886-2fec-4c99-89d4-6a81f14c9e6d$a4ca7b391$::uuid, $ae7678d94$- TLB hit (80%): 80 + 400 = 480 ns
- TLB miss (20%): 80 + 400 (page table) + 400 (data) = 880 ns

**EMAT = 0.8 × 480 + 0.2 × 880 = 384 + 176 = 560 ns**$ae7678d94$, $a2d34d3b7$A miss needs two memory accesses plus the TLB lookup.$a2d34d3b7$, null, 1, $ab97af859$written$ab97af859$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8ede782$d9027a11-4dff-48be-b9d9-8f62fd1ede34$ad8ede782$::uuid, $a082a14b7$Page size = 4 KB = 4096 bytes.
- **Page number** = ⌊521387 / 4096⌋ = **127**
- **Offset** = 521387 − 127 × 4096 = 521387 − 520192 = **1195**$a082a14b7$, $a0d655c2a$Quotient gives the page number and remainder the offset.$a0d655c2a$, null, 1, $a764c0655$written$a764c0655$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b785170$aa642d27-f086-40bf-bb9d-aa83d728c4db$a9b785170$::uuid, $af75e6d32$File attributes kept by the file system (in the FCB/inode and directory):
**Name, identifier** (unique number, e.g. inode no.), **type**, **location** (pointer to blocks on the device), **size** (current and maximum), **protection** (read/write/execute permissions), **owner/group**, and **time, date and user identification** (creation, last modification, last access).$af75e6d32$, $a45004ffd$Six or seven standard attributes are enough.$a45004ffd$, null, 1, $af33457cf$written$af33457cf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a604c152d$51b2c41f-9ce5-4efe-82db-4c0ca707a44b$a604c152d$::uuid, $a5e80c02f$**Context switching** is switching the CPU from one process (or thread) to another. The kernel **saves the state of the current process** (PC, registers, stack pointer, memory-management info) in its **PCB** and **loads the saved state of the next process** from its PCB. It is triggered by interrupts, time-slice expiry, blocking system calls or preemption. The switch time is pure **overhead**, since no useful work is done.$a5e80c02f$, $ac931171b$Mention saving to and restoring from the PCB and that the switch is overhead.$ac931171b$, null, 1, $a934eb788$written$a934eb788$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ada2488c4$e5cce566-b17c-40bc-bee5-feea05c773ff$ada2488c4$::uuid, $a3ed69a3b$Drawbacks of fixed (static) partitioning:
- **Internal fragmentation:** a process smaller than its partition wastes the rest of the partition.
- The **degree of multiprogramming is limited** to the number of partitions.
- A process **larger than the largest partition cannot run**.
- Partition sizes are fixed at system generation and cannot adapt to the workload.$a3ed69a3b$, $ae000d5fd$Internal fragmentation is the key drawback; add one more.$ae000d5fd$, null, 1, $add14eb81$written$add14eb81$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aabf6a4eb$2c3d2044-f1db-4143-b043-33ea31f1fae6$aabf6a4eb$::uuid, $ad501a301$**Thrashing** is a condition in virtual memory where a process (or the system) spends **more time paging (swapping pages in and out) than executing**. It happens because processes have fewer frames than their working sets need, so page faults are continuous. CPU utilisation drops sharply as the degree of multiprogramming increases.$ad501a301$, $a0b73e30d$Link thrashing to insufficient frames (working set) and falling CPU utilisation.$a0b73e30d$, null, 1, $a978c2609$written$a978c2609$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af6f24a17$ebfe732f-f5dc-428c-9556-f845668d6425$af6f24a17$::uuid, $a4d700cd8$![File allocation methods](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736270/focus_fox/pyq_answers/operating_systems/ebfe732f-1.png)
*File allocation methods*

### 1. Contiguous allocation
- **Structure:** each file occupies a set of **consecutive disk blocks**. The directory entry stores the **start block and length** (e.g. start 14, length 3 means blocks 14, 15, 16).
- **Advantage:** very fast **sequential and direct access**. Block i is start + i, with minimal head movement.
- **Drawback:** **external fragmentation**; also, the file size must be known in advance and files are hard to grow.

### 2. Linked allocation
- **Structure:** a file is a **linked list of blocks** scattered anywhere on disk. Each block stores a **pointer to the next** block, and the directory holds the first and last block. (Variant: **FAT**, which keeps all the next-pointers in a table at the start of the volume.)
- **Advantage:** **no external fragmentation**; a file can grow as long as free blocks exist.
- **Drawback:** **only sequential access** is efficient. Reaching block i needs i disk reads. Pointers also waste space, and a lost pointer breaks the chain (poor reliability).

### 3. Indexed allocation
- **Structure:** each file has an **index block** holding the addresses of all its data blocks. The directory points to the index block, and entry i gives block i. Large files use linked or multilevel index blocks, or the combined UNIX inode scheme.
- **Advantage:** supports **direct (random) access without external fragmentation**.
- **Drawback:** **overhead of the index block**, which is wasteful for very small files. The maximum file size is limited by the index size unless multilevel indexing is used.

| Method | Access | External fragmentation | Growth |
|---|---|---|---|
| Contiguous | Sequential + direct (fast) | Yes | Difficult |
| Linked | Sequential only | No | Easy |
| Indexed | Sequential + direct | No | Easy (up to index size) |$a4d700cd8$, $aaf3d8b54$For each method give structure, one advantage and one drawback as asked, with a diagram of the three.$aaf3d8b54$, $a9717fee1$[{"point": "Contiguous", "marks": 1.5}, {"point": "Linked", "marks": 1.5}, {"point": "Indexed", "marks": 1.5}, {"point": "Diagram / comparison", "marks": 0.5}]$a9717fee1$::jsonb, 5, $ac1c7bd76$written$ac1c7bd76$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6a90107e$8e13f65d-bb07-4472-a7b0-80b0d415a1d7$a6a90107e$::uuid, $a2acf8689$Head at 80, moving towards higher cylinders; cylinders 0–199.

### (a) C-SCAN
Serve upward to the end, jump to 0, continue upward:
80 → 85 → 90 → 110 → 125 → 175 → **199** → **0** → 21 → 45 → 55

![C-SCAN](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736165/focus_fox/pyq_answers/operating_systems/8e13f65d-1.png)
*C-SCAN*

Seek distance = (199 − 80) + (199 − 0) + (55 − 0) = 119 + 199 + 55 = **373 cylinders**
(If the return jump is not counted: 119 + 55 = 174.)

### (b) LOOK
Serve upward only as far as the last request, then reverse:
80 → 85 → 90 → 110 → 125 → 175 → 55 → 45 → 21

![LOOK](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736167/focus_fox/pyq_answers/operating_systems/8e13f65d-2.png)
*LOOK*

Seek distance = (175 − 80) + (175 − 21) = 95 + 154 = **249 cylinders**$a2acf8689$, $afecfb790$Show the service order and the arithmetic; say whether the C-SCAN return jump is counted.$afecfb790$, $a50a8ee0b$[{"point": "C-SCAN order and distance", "marks": 2.5}, {"point": "LOOK order and distance", "marks": 2.5}]$a50a8ee0b$::jsonb, 5, $a4d7e14f9$written$a4d7e14f9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3a2f97fd$ff15b7ab-64dd-4ddc-bc05-3718085d7065$a3a2f97fd$::uuid, $a23bf9ced$### Logical vs physical address
| Logical address | Physical address |
|---|---|
| Generated by the CPU during execution (virtual address) | Actual location in main memory |
| Visible to the user program | Not visible to the user program |
| Forms the logical (virtual) address space | Forms the physical address space |
| Translated by the MMU using the page table | Output of the MMU; sent to the memory unit |
| Can exceed physical memory size | Bounded by RAM size |

### Calculations
Logical space = 8 GB = 2<sup>33</sup> B; page size = 16 KB = 2<sup>14</sup> B; physical memory = 512 MB = 2<sup>29</sup> B.

| Quantity | Calculation | Result |
|---|---|---|
| (i) Logical address bits | log<sub>2</sub> 2<sup>33</sup> | **33 bits** (19 page + 14 offset) |
| (ii) Physical address bits | log<sub>2</sub> 2<sup>29</sup> | **29 bits** (15 frame + 14 offset) |
| (iii) Number of pages | 2<sup>33</sup> / 2<sup>14</sup> | **2<sup>19</sup> = 524288** |
| (iv) Number of frames | 2<sup>29</sup> / 2<sup>14</sup> | **2<sup>15</sup> = 32768** |
| (v) Page-table size | 2<sup>19</sup> entries × 15 bits | **7,864,320 bits = 960 KB** |

For (v), each entry must store a 15-bit frame number. With entries rounded to 2 bytes, the size = 2<sup>19</sup> × 2 B = **1 MB**.$a23bf9ced$, $ac8062f10$Convert every size to a power of 2; page-table size = number of pages × bits per frame number.$ac8062f10$, $aca5ad8f8$[{"point": "Logical vs physical", "marks": 1.5}, {"point": "(i), (ii)", "marks": 1}, {"point": "(iii), (iv)", "marks": 1}, {"point": "(v)", "marks": 1.5}]$aca5ad8f8$::jsonb, 5, $ae12b6e2c$written$ae12b6e2c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a617503de$80c582ac-5038-4f7a-8830-01bb6730f446$a617503de$::uuid, $a0bf9e14a$Reference string (20 references), 3 frames, initially empty.

### (a) LRU
Replace the page **least recently used**.

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 1 | 2 | 0 | 1 | 7 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 4 | 4 | 4 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 | 3 | 3 | 3 | 3 | 3 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 3 | 3 | 3 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 7 | 7 | 7 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | **F** | **F** | **F** | H | H | **F** | H | **F** | H | **F** | H | H |

**LRU page faults = 12** (hits = 8)

### (b) Optimal
Replace the page **not used for the longest time in the future**.

| Ref | 7 | 0 | 1 | 2 | 0 | 3 | 0 | 4 | 2 | 3 | 0 | 3 | 2 | 1 | 2 | 0 | 1 | 7 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F0 | 7 | 7 | 7 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 7 | 7 | 7 |
| F1 |  | 0 | 0 | 0 | 0 | 0 | 0 | 4 | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| F2 |  |  | 1 | 1 | 1 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F/H | **F** | **F** | **F** | **F** | H | **F** | H | **F** | H | H | **F** | H | H | **F** | H | H | H | **F** | H | H |

**Optimal page faults = 9** (hits = 11)

OPT gives the minimum number of faults (9), and LRU comes close with 12.$a0bf9e14a$, $a5f566d17$Show frame contents after each reference and mark faults; for OPT look ahead to find the farthest next use.$a5f566d17$, $a1f01def3$[{"point": "LRU trace", "marks": 2}, {"point": "LRU count", "marks": 0.5}, {"point": "OPT trace", "marks": 2}, {"point": "OPT count", "marks": 0.5}]$a1f01def3$::jsonb, 5, $a0eec6340$written$a0eec6340$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8d4ab584$ad845852-b9df-499d-bb7a-6a4a21b8ea15$a8d4ab584$::uuid, $a7256990f$### (i) Preemptive priority (lower number = higher priority)
- 0–1 P1 (3). At 1, P2 (1) arrives → preempts; P2 runs 1–5.
- At 5: P1 (3), P3 (4), P4 (2) → P4 runs 5–10.
- Then P1 10–17, P3 17–26.

![Priority Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736194/focus_fox/pyq_answers/operating_systems/ad845852-1.png)
*Priority Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 8 | 3 | 17 | 17 | 9 | 0 |
| P2 | 1 | 4 | 1 | 5 | 4 | 0 | 0 |
| P3 | 2 | 9 | 4 | 26 | 24 | 15 | 15 |
| P4 | 3 | 5 | 2 | 10 | 7 | 2 | 2 |

**Average WT = (9 + 0 + 15 + 2)/4 = 26/4 = 6.5**
**Average TAT = (17 + 4 + 24 + 7)/4 = 52/4 = 13**

### (ii) Round Robin (q = 4)
- 0–4 P1; at 4 the queue is [P2, P3, P4, P1].
- P2 4–8 (done), P3 8–12, P4 12–16, P1 16–20 (done), P3 20–24, P4 24–25 (done), P3 25–26 (done).

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736195/focus_fox/pyq_answers/operating_systems/ad845852-2.png)
*RR Gantt chart*

| Process | AT | BT | Priority | CT | TAT = CT − AT | WT = TAT − BT | RT |
|---|---|---|---|---|---|---|---|
| P1 | 0 | 8 | 3 | 20 | 20 | 12 | 0 |
| P2 | 1 | 4 | 1 | 8 | 7 | 3 | 3 |
| P3 | 2 | 9 | 4 | 26 | 24 | 15 | 6 |
| P4 | 3 | 5 | 2 | 25 | 22 | 17 | 9 |

**Average WT = (12 + 3 + 15 + 17)/4 = 47/4 = 11.75**
**Average TAT = (20 + 7 + 24 + 22)/4 = 73/4 = 18.25**$a7256990f$, $ac07a3fa6$Check for preemption at every arrival in priority scheduling; for RR list the queue order at t = 4.$ac07a3fa6$, $a6170466c$[{"point": "Priority Gantt chart", "marks": 1}, {"point": "Priority averages", "marks": 1.5}, {"point": "RR Gantt chart", "marks": 1}, {"point": "RR averages", "marks": 1.5}]$a6170466c$::jsonb, 5, $a489df586$written$a489df586$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abd925bd9$10c93c65-f32a-46c8-8178-08884a000976$abd925bd9$::uuid, $a9dde042e$```
Process A:              Process B:
A1: Y = X * 2;          B1: wait(S);
A2: X = Y;              B2: Z = X + 1;
A3: signal(S);          B3: X = Z;
```
X = 2 and **S = 0** initially.

**Key observation:** S = 0, so B blocks at `wait(S)` until A executes `signal(S)`. A signals only **after** A1 and A2 have completed. So A's update of X always happens entirely **before** B reads X: the semaphore enforces the ordering **A → B**.

**Possible execution sequences**
1. A1, A2, A3, B1, B2, B3 (A runs first entirely):
   Y = 4, X = 4, signal → B: Z = 4 + 1 = 5, X = **5**
2. B1 (blocks, S = 0) → A1, A2, A3 (wakes B) → B2, B3:
   X = 4, then Z = 5, X = **5**
3. A1, B1 (blocks) → A2, A3 → B2, B3: same, X = **5**

Whatever the interleaving, B2 always reads X = 4. The only thing that varies is *when* B starts waiting.

**The only possible final value of X is 5.**

(Without the semaphore, B could read X before A writes it, giving 3 (B overwrites after A), 6 (A reads after B) or 4 (A's write after B's). The semaphore initialised to 0 removes those outcomes.)$a9dde042e$, $a27859e29$Point out that S = 0 forces B to wait for A's signal, so every interleaving gives X = 5. Show at least two sequences.$a27859e29$, $a2cb84206$[{"point": "Role of S = 0 (ordering)", "marks": 2}, {"point": "Execution sequences", "marks": 2}, {"point": "Final value 5", "marks": 1}]$a2cb84206$::jsonb, 5, $a83b93b38$written$a83b93b38$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a696f3f0e$5866174d-908f-469f-84d7-9c3aca9ed44a$a696f3f0e$::uuid, $a3cb305ca$**Banker's algorithm** is Dijkstra's **deadlock-avoidance** algorithm for resources with multiple instances. Each process declares its **maximum** need in advance. Before granting a request, the OS pretends to allocate it and runs the **safety algorithm**. The request is granted only if the resulting state is **safe**, i.e. some order exists in which every process can obtain its maximum and finish. Data structures: Available, Max, Allocation, and Need = Max − Allocation.

### Need = Max − Allocation
| Process | Allocation (A B C) | Max (A B C) | Need (A B C) |
|---|---|---|---|
| P0 | 0 1 0 | 7 5 3 | **7 4 3** |
| P1 | 2 0 0 | 3 2 2 | **1 2 2** |
| P2 | 3 0 2 | 9 0 2 | **6 0 0** |
| P3 | 2 1 1 | 2 2 2 | **0 1 1** |
| P4 | 0 0 2 | 4 3 3 | **4 3 1** |

### Safety algorithm
Work = Available = (3, 3, 2). Repeatedly pick an unfinished process with Need ≤ Work.

| Process | Need | Work after it finishes |
|---|---|---|
| P1 | 1 2 2 | 5 3 2 |
| P3 | 0 1 1 | 7 4 3 |
| P4 | 4 3 1 | 7 4 5 |
| P0 | 7 4 3 | 7 5 5 |
| P2 | 6 0 0 | 10 5 7 |

P0 (7, 4, 3) and P2 (6, 0, 0) cannot run at first (Work A = 3). They run after P1, P3, P4 release their resources.

**The system is in a SAFE state.** Safe sequence: **⟨P1, P3, P4, P0, P2⟩** (⟨P1, P3, P4, P2, P0⟩ is also valid).$a3cb305ca$, $a3b5ff2f7$Explain the algorithm briefly, then show the Need matrix and the Work vector at each step.$a3b5ff2f7$, $a0624718c$[{"point": "Banker's algorithm explanation", "marks": 1}, {"point": "Need matrix", "marks": 1.5}, {"point": "Safety steps", "marks": 2}, {"point": "Safe sequence", "marks": 0.5}]$a0624718c$::jsonb, 5, $a6cc3962d$written$a6cc3962d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac8a66477$b77e0d18-890a-4d14-b173-186e993249cf$ac8a66477$::uuid, $a323c55bd$### System calls
A **system call** is the interface through which a user program requests a service from the OS kernel. It executes a **trap** that switches the CPU from user mode to kernel mode, runs the kernel routine selected via the system-call table, and returns to user mode.

**Types**
1. **Process control:** fork, exec, exit, wait, kill
2. **File management:** open, read, write, close, lseek
3. **Device management:** ioctl, read/write on devices, request/release device
4. **Information maintenance:** getpid, time, alarm, sleep
5. **Communication:** pipe, shmget, mmap, socket, send/recv
6. **Protection:** chmod, umask, chown

### The program
```
for (i = 0; i < 3; i++) {
    if (fork() == 0) continue;   // child keeps looping
    break;                       // parent leaves the loop
}
printf("Hello KIITians!\n");
```
- i = 0: P forks C1. **P** (fork > 0) breaks and prints. **C1** continues.
- i = 1: C1 forks C2. C1 breaks and prints. C2 continues.
- i = 2: C2 forks C3. C2 breaks and prints. C3 continues.
- i = 3: the loop ends in C3, and it prints.

![Process chain](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736214/focus_fox/pyq_answers/operating_systems/b77e0d18-1.png)
*Process chain: each process creates exactly one child*

Only the **child** continues looping, so the processes form a **chain**, not a tree.

- **Child processes created = 3** (4 processes in total)
- **Output:** "Hello KIITians!" printed **4 times** (once per process)$a323c55bd$, $a5ff7e373$Notice that only the child continues the loop, so n iterations give a chain of n children, not 2^n − 1.$a5ff7e373$, $af291d6f1$[{"point": "System call definition", "marks": 1}, {"point": "Types of system calls", "marks": 1.5}, {"point": "Trace / chain diagram", "marks": 1.5}, {"point": "3 children, 4 prints", "marks": 1}]$af291d6f1$::jsonb, 5, $a817766d4$written$a817766d4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9e067888$510c330b-ff84-47f3-89a5-12069653ae94$a9e067888$::uuid, $ac635e383$Gantt chart: A 0–10 (done), B 10–22, C 22–34, B 34–42 (done), C 42–60 (done).

![RR Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736121/focus_fox/pyq_answers/operating_systems/510c330b-1.png)
*RR Gantt chart*

Response time = first time on the CPU − arrival:
- **A = 0 ms**
- **B = 10 ms**
- **C = 22 ms**

(Average response time = 32/3 ≈ 10.67 ms. Completion times are A 10, B 42, C 60.)$ac635e383$, $a284a7f28$Response time is measured to the first run, not to completion.$a284a7f28$, null, 2, $a9d555e17$written$a9d555e17$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7e04388c$4cb54f4d-0efc-446a-8a3d-9d2abbe03db9$a7e04388c$::uuid, $adba099c5$After a process uses its quantum, it must wait for the other **(n − 1)** processes to run one quantum each, with **n** context switches (one before each of them and one back to it):

Time between two turns = (n − 1)q + n·s ≤ t

**q ≤ (t − n·s) / (n − 1)**

To minimise the number of context switches q should be as large as possible, so choose **q = (t − n s)/(n − 1)**.$adba099c5$, $a32ecb6ea$Count the (n − 1) other quanta and n context switches between two turns of the same process.$a32ecb6ea$, null, 2, $a424c45b0$written$a424c45b0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a258063c2$e0f27829-58d3-44d0-8e3f-edf932977d16$a258063c2$::uuid, $abf3d66ba$**(i) Voluntary context switch:** the process **gives up the CPU itself** because it cannot continue. Examples: it issues a blocking I/O request such as `read()` from disk or keyboard; it calls `wait()` on a semaphore that is 0; it calls `sleep()` or `sched_yield()`.

**(ii) Involuntary context switch:** the OS **takes the CPU away** although the process could continue. Examples: the **time quantum expires** (timer interrupt in RR); a **higher-priority process becomes ready** in preemptive priority scheduling (e.g. its I/O completes).$abf3d66ba$, $a1d49aa99$Voluntary = the process blocks or yields; involuntary = preemption by timer or a higher-priority process.$a1d49aa99$, null, 2, $aa32c4319$written$aa32c4319$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af8918c96$b2780d24-6fef-4216-aa3d-19a2cea3b5aa$af8918c96$::uuid, $a55cf3483$A **system call** is a request by a user program for a service provided by the **OS kernel** (e.g. `read`, `fork`, `open`). It is made through a **trap** that switches the CPU to kernel mode.

| System call | Function call |
|---|---|
| Transfers control to the **kernel**; mode switch user → kernel → user | Jumps to code in the **same address space**, stays in user mode |
| Invoked by a trap/software interrupt with a system-call number | Invoked by an ordinary call instruction |
| Can access hardware and privileged resources | Cannot perform privileged operations |
| Higher overhead (mode switch, argument checks) | Cheap |
| Example: `write()` | Example: `strlen()`, a user-defined `add()` |$a55cf3483$, $a9fba584f$Stress the user/kernel mode switch through a trap as the key difference.$a9fba584f$, null, 2, $a459755a2$written$a459755a2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af01b504e$a40cbc56-d3e4-466e-af68-560aa6e0b230$af01b504e$::uuid, $a68f0bc38$**P() (wait / proberen = test)** and **V() (signal / verhogen = increment)** are the only two operations on a semaphore S after initialisation. They are executed **atomically**.

**Busy-waiting definition**
```
P(S) {                 V(S) {
    while (S <= 0) ;       S = S + 1;
    S = S - 1;         }
}
```

**Blocking definition** (no busy wait; a semaphore is a value plus a list of waiting processes):
```
P(S) {                         V(S) {
    S.value--;                     S.value++;
    if (S.value < 0) {             if (S.value <= 0) {
        add this process to S.list;    remove a process Q from S.list;
        block();                       wakeup(Q);
    }                              }
}                              }
```
- **P** tries to acquire: it decrements S, and if no unit is available the caller waits.
- **V** releases: it increments S and wakes one waiting process, if any.
- In the blocking version a negative S.value tells how many processes are waiting.$a68f0bc38$, $ad65d02c1$Give both definitions and emphasise atomicity; the blocking version scores extra.$ad65d02c1$, $af3890b94$[{"point": "P() definition", "marks": 1}, {"point": "V() definition", "marks": 1}, {"point": "Atomicity / blocking version", "marks": 0.5}]$af3890b94$::jsonb, 2.5, $affc225d0$written$affc225d0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4258c2f$a55edfe6-5a79-4799-b091-089047501530$ab4258c2f$::uuid, $a008d6cc7$Use one process per light and three semaphores to pass control **Red → Green → Yellow → Red**. Only one light can be on at a time.

```
semaphore sRed = 1, sGreen = 0, sYellow = 0;
// delay() waits 10 seconds

Red() {                      Green() {                    Yellow() {
  while (true) {               while (true) {               while (true) {
    wait(sRed);                  wait(sGreen);                wait(sYellow);
    red_on();                    green_on();                  yellow_on();
    for (k = 0; k < 5; k++)      for (k = 0; k < 3; k++)      delay();      // 10 s
        delay();   // 50 s           delay();   // 30 s       yellow_off();
    red_off();                   green_off();                 signal(sRed);
    signal(sGreen);              signal(sYellow);           }
  }                            }                            }
}                            }
```

**Why it works**
- Initially only `sRed = 1`, so Red goes first. Green and Yellow block.
- Each light, after its duration, turns itself off and **signals the next** semaphore. This enforces the fixed order and mutual exclusion: at any moment exactly one semaphore is 1, so exactly one light is on.
- Yellow signals `sRed`, so the cycle (50 + 30 + 10 = 90 s) repeats forever.$a008d6cc7$, $aabe35b33$Chain three semaphores initialised 1, 0, 0 and call delay() 5, 3 and 1 times.$aabe35b33$, $aeae4cc60$[{"point": "Semaphores with initial values", "marks": 0.5}, {"point": "Code for three processes", "marks": 1.5}, {"point": "Explanation of order/mutual exclusion", "marks": 0.5}]$aeae4cc60$::jsonb, 2.5, $a3b9ad2ec$written$a3b9ad2ec$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a15c8c307$753f7ac3-3d72-4451-8d28-f54265fb4754$a15c8c307$::uuid, $a17d655b2$**Analysis:** 4 servants, and at least 2 must always be inside. A servant may leave only if 3 or more are inside, so after leaving at least 2 remain. Equivalently, **at most 2 servants can be out at the same time**. This is a counting-semaphore problem.

**Semaphore**
```
semaphore out = 2;   // number of servants still allowed to go out
                     // (initially all 4 are inside, so 4 - 2 = 2 may leave)
```

**Code**
```
EXIT() {               // servant wants to go out
    P(out);            // blocks if 2 servants are already out
    go_out_of_house();
}

ENTRY() {              // servant comes back
    enter_house();
    V(out);            // one more servant may now go out
}
```

**Correctness**
- `out` = (number inside) − 2. P(out) succeeds only when out ≥ 1, i.e. when **3 or more** are inside, as required.
- With out = 0 (only 2 inside), a third servant trying to exit **blocks** until someone returns and executes V(out).
- So the house never has fewer than **2 servants**.

(Alternative: keep an integer `inside = 4` protected by `mutex = 1`, and make a servant wait on a semaphore while inside < 3. The single counting semaphore above is simpler and needs no busy waiting.)$a17d655b2$, $a066e5b4c$Translate the rule into "at most 2 out", so a counting semaphore initialised to 2 suffices. State the initial value explicitly.$a066e5b4c$, $aaa576603$[{"point": "Semaphore with initial value 2", "marks": 0.5}, {"point": "EXIT() and ENTRY() code", "marks": 1.5}, {"point": "Justification", "marks": 0.5}]$aaa576603$::jsonb, 2.5, $a09a041be$written$a09a041be$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2729fafb$b2e9b347-d37d-4879-bb80-bc37c36c8733$a2729fafb$::uuid, $a945400b2$As a process executes it changes **state**. The five-state model:

![Process state transition diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736210/focus_fox/pyq_answers/operating_systems/b2e9b347-1.png)
*Process state transition diagram*

**States**
- **New:** the process is being created (PCB allocated).
- **Ready:** in main memory, waiting to be assigned the CPU.
- **Running:** its instructions are being executed (one per CPU at a time).
- **Waiting (blocked):** waiting for an event such as I/O completion or a signal.
- **Terminated:** finished execution; resources are being reclaimed.

**Transitions**
1. **New → Ready (admitted):** the long-term scheduler admits the process.
2. **Ready → Running (dispatch):** the short-term scheduler selects it.
3. **Running → Ready (interrupt/preemption):** time quantum expires or a higher-priority process arrives.
4. **Running → Waiting:** the process requests I/O or waits for an event.
5. **Waiting → Ready:** the I/O or event completes.
6. **Running → Terminated (exit):** the process finishes or is killed.

There is no waiting → running transition; the process must go through ready. (With swapping, **suspended-ready** and **suspended-blocked** states are added.)$a945400b2$, $a08945431$Draw all five states with labelled edges and explain each transition and its cause.$a08945431$, $a749ef75c$[{"point": "Diagram", "marks": 1}, {"point": "States", "marks": 0.75}, {"point": "Transitions with causes", "marks": 0.75}]$a749ef75c$::jsonb, 2.5, $aeb3fd89a$written$aeb3fd89a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad255cad9$effb72ef-7e72-4145-861a-dcb13159f48a$ad255cad9$::uuid, $a92cf7635$A **thread** is the basic unit of CPU utilisation, a "lightweight process". It has its own **thread ID, program counter, register set and stack**, and **shares the code, data, open files and other resources** of its process with the process's other threads. Benefits: responsiveness, resource sharing, economy (cheap creation/switching) and scalability on multicore.

**Thread mapping (user threads → kernel threads)**

![Multithreading models](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736272/focus_fox/pyq_answers/operating_systems/effb72ef-1.png)
*Multithreading models*

1. **Many-to-one:** many user threads map to a single kernel thread. Thread management is done by a user-level library and is fast. If one thread makes a blocking call the **whole process blocks**, and threads cannot run in parallel on multiple cores. Example: Green threads.
2. **One-to-one:** each user thread has its own kernel thread. This gives **true parallelism**, and a blocking call blocks only that thread. Creating a kernel thread per user thread is costly, so the number of threads may be limited. Example: Linux, Windows.
3. **Many-to-many:** many user threads are multiplexed onto an equal or smaller number of kernel threads. It combines the advantages: as many user threads as needed, parallel execution, and no whole-process blocking. It is complex to implement. The **two-level model** also allows a user thread to be bound to a kernel thread.$a92cf7635$, $a72d4fd2b$Define thread with what is private vs shared, then draw and compare the three mappings.$a72d4fd2b$, $a242a43b8$[{"point": "Thread definition", "marks": 0.75}, {"point": "Three mapping models with diagram", "marks": 1.75}]$a242a43b8$::jsonb, 2.5, $a79154335$written$a79154335$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afda6b1e4$5758c660-cd75-453e-a58e-92930d1fef3c$afda6b1e4$::uuid, $addc82688$Each process runs **half** its burst, does 4 ms of I/O, then needs the other half. Under FCFS the ready queue is ordered by the **time a process (re)enters it**, and a running process is never preempted.

| Process | Arrival | Burst | First half | I/O | Second half |
|---|---|---|---|---|---|
| A | 0 | 10 | 5 | 4 | 5 |
| B | 2 | 16 | 8 | 4 | 8 |
| C | 12 | 6 | 3 | 4 | 3 |
| D | 18 | 4 | 2 | 4 | 2 |

**Trace**
- 0–5: A (first half) → I/O 5–9, A back in the queue at 9.
- 5–13: B (first half; arrived at 2) → I/O 13–17, back at 17.
- 13–18: A (rejoined at 9, before C at 12) → **A finishes at 18**.
- 18–21: C (queued since 12) → I/O 21–25, back at 25.
- 21–29: B (back at 17, before D at 18) → **B finishes at 29**.
- 29–31: D (first half) → I/O 31–35.
- 31–34: C (back at 25) → **C finishes at 34**.
- 34–35: **CPU idle** (D still in I/O).
- 35–37: D → **D finishes at 37**.

![FCFS Gantt chart](https://res.cloudinary.com/y5uz1na7/image/upload/v1796736134/focus_fox/pyq_answers/operating_systems/5758c660-1.png)
*FCFS Gantt chart*

Waiting time = time in the ready queue = completion − arrival − burst − 4 (I/O):

| Process | Completion | TAT | Waiting time |
|---|---|---|---|
| A | 18 | 18 | 18 − 0 − 10 − 4 = **4** |
| B | 29 | 27 | 29 − 2 − 16 − 4 = **7** |
| C | 34 | 22 | 34 − 12 − 6 − 4 = **12** |
| D | 37 | 19 | 37 − 18 − 4 − 4 = **11** |

**Average waiting time = (4 + 7 + 12 + 11)/4 = 34/4 = 8.5 ms**$addc82688$, $a7cf4d717$Treat each return from I/O as a new arrival in the FCFS queue, and exclude the I/O time from waiting time.$a7cf4d717$, $a39fa78ea$[{"point": "Splitting bursts and I/O handling", "marks": 1}, {"point": "Gantt chart", "marks": 2}, {"point": "Waiting time of each process", "marks": 1.5}, {"point": "Average", "marks": 0.5}]$a39fa78ea$::jsonb, 5, $a6d02decf$written$a6d02decf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a90284334$6fe3911d-dbb6-458e-ae8e-c1125f9c8397$a90284334$::uuid, $a45dbbcc5$focus_fox/pyq_answers/operating_systems/6fe3911d-1$a45dbbcc5$, $a1430e560$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736154/focus_fox/pyq_answers/operating_systems/6fe3911d-1.png$a1430e560$, $a3d8d63cb$i-node with 8 direct, single, double and triple indirect pointers$a3d8d63cb$, 1225, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abf53daff$663fde4b-bb7c-4a34-833a-88cd252e6d0a$abf53daff$::uuid, $a6c1791eb$focus_fox/pyq_answers/operating_systems/663fde4b-1$a6c1791eb$, $a82ae393e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736151/focus_fox/pyq_answers/operating_systems/663fde4b-1.png$a82ae393e$, $ac090e9e9$Contiguous, linked and indexed allocation$ac090e9e9$, 1200, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac51fffdc$30ed260d-e1ae-48d8-859c-717ceafab4d3$ac51fffdc$::uuid, $a50f9444c$focus_fox/pyq_answers/operating_systems/30ed260d-1$a50f9444c$, $ac43a3755$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736095/focus_fox/pyq_answers/operating_systems/30ed260d-1.png$ac43a3755$, $a136fe3b1$Schematic view of a monitor with condition variables$a136fe3b1$, 1225, 655, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4d250926$01d962e7-c1ed-4c83-a2fd-a2db16ed731f$a4d250926$::uuid, $afa3bfc9b$focus_fox/pyq_answers/operating_systems/01d962e7-1$afa3bfc9b$, $ad5f4b9af$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736059/focus_fox/pyq_answers/operating_systems/01d962e7-1.png$ad5f4b9af$, $a48b6b590$RR Gantt chart$a48b6b590$, 1250, 345, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a56673cb0$01d962e7-c1ed-4c83-a2fd-a2db16ed731f$a56673cb0$::uuid, $a61ee4175$focus_fox/pyq_answers/operating_systems/01d962e7-2$a61ee4175$, $a81ec3ed4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736061/focus_fox/pyq_answers/operating_systems/01d962e7-2.png$a81ec3ed4$, $a59da5308$Preemptive priority Gantt chart$a59da5308$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acbdcc6ce$60e26605-3826-44dc-9aec-77ea1894abbd$acbdcc6ce$::uuid, $a468fd882$focus_fox/pyq_answers/operating_systems/60e26605-1$a468fd882$, $ab1e048f1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736147/focus_fox/pyq_answers/operating_systems/60e26605-1.png$ab1e048f1$, $a24371a18$Paging hardware with TLB$a24371a18$, 1250, 675, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a610e332b$ad8925db-db22-49ad-8eb2-ccfaa76f31f9$a610e332b$::uuid, $a2648ccc9$focus_fox/pyq_answers/operating_systems/ad8925db-1$a2648ccc9$, $a2b3013f5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736198/focus_fox/pyq_answers/operating_systems/ad8925db-1.png$a2b3013f5$, $ad397c7a5$Process state transition diagram$ad397c7a5$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a86ca6f6d$ce6aa575-5a41-42d9-8988-42087980fea5$a86ca6f6d$::uuid, $a250c86ef$focus_fox/pyq_answers/operating_systems/ce6aa575-1$a250c86ef$, $a6c845967$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736242/focus_fox/pyq_answers/operating_systems/ce6aa575-1.png$a6c845967$, $a6d28bbf9$SCAN head movement$a6d28bbf9$, 1250, 780, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acbfefbaa$ce6aa575-5a41-42d9-8988-42087980fea5$acbfefbaa$::uuid, $aca403ab9$focus_fox/pyq_answers/operating_systems/ce6aa575-2$aca403ab9$, $ae7d75775$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736244/focus_fox/pyq_answers/operating_systems/ce6aa575-2.png$ae7d75775$, $aa0da618c$C-LOOK head movement$aa0da618c$, 1250, 725, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3329970a$5efd10cc-f1a5-4d95-8da8-be34327582f8$a3329970a$::uuid, $a252a860d$focus_fox/pyq_answers/operating_systems/5efd10cc-1$a252a860d$, $a6c639670$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736145/focus_fox/pyq_answers/operating_systems/5efd10cc-1.png$a6c639670$, $a1fe0da8b$UNIX i-node with direct and indirect block pointers$a1fe0da8b$, 1225, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8e479113$3c333f29-8c4d-447c-88da-147fb748702a$a8e479113$::uuid, $a3cfb5bd0$focus_fox/pyq_answers/operating_systems/3c333f29-1$a3cfb5bd0$, $a34f452f9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736108/focus_fox/pyq_answers/operating_systems/3c333f29-1.png$a34f452f9$, $a709717d4$Non-virtual machine vs virtual machines$a709717d4$, 1225, 388, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a98021406$d3f63bdb-bdef-485c-adac-f34a56bff149$a98021406$::uuid, $a7999116b$focus_fox/pyq_answers/operating_systems/d3f63bdb-1$a7999116b$, $a121eef80$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736256/focus_fox/pyq_answers/operating_systems/d3f63bdb-1.png$a121eef80$, $a8b51b4c3$Steps in handling a page fault$a8b51b4c3$, 1225, 550, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a117166bd$c9c7fa6c-e3d4-4739-894a-5e4d8f1952c3$a117166bd$::uuid, $a0d3d14df$focus_fox/pyq_answers/operating_systems/c9c7fa6c-1$a0d3d14df$, $ab8c4b3dc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736237/focus_fox/pyq_answers/operating_systems/c9c7fa6c-1.png$ab8c4b3dc$, $aae29050d$RAG and its wait-for graph$aae29050d$, 1225, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acd0c8320$37f322d2-867c-43c0-b899-8d49587df6a3$acd0c8320$::uuid, $a508fcec0$focus_fox/pyq_answers/operating_systems/37f322d2-1$a508fcec0$, $a0399a7ac$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736100/focus_fox/pyq_answers/operating_systems/37f322d2-1.png$a0399a7ac$, $ab479e586$FCFS head movement$ab479e586$, 1250, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a31fea907$37f322d2-867c-43c0-b899-8d49587df6a3$a31fea907$::uuid, $a15d31c9d$focus_fox/pyq_answers/operating_systems/37f322d2-2$a15d31c9d$, $ad2388ffe$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736101/focus_fox/pyq_answers/operating_systems/37f322d2-2.png$ad2388ffe$, $a9d7a95ec$SSTF head movement$a9d7a95ec$, 1250, 725, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aff65ed24$5aad8198-955e-4cc6-980a-ac9ce9eb995c$aff65ed24$::uuid, $a9ec5cf60$focus_fox/pyq_answers/operating_systems/5aad8198-1$a9ec5cf60$, $ade192541$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736136/focus_fox/pyq_answers/operating_systems/5aad8198-1.png$ade192541$, $afa435aa5$RR Gantt chart, q = 3$afa435aa5$, 1250, 345, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abfe5a267$5aad8198-955e-4cc6-980a-ac9ce9eb995c$abfe5a267$::uuid, $a81d6d320$focus_fox/pyq_answers/operating_systems/5aad8198-2$a81d6d320$, $a35230514$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736137/focus_fox/pyq_answers/operating_systems/5aad8198-2.png$a35230514$, $a7683b33b$Preemptive priority Gantt chart$a7683b33b$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9253728a$937be8b9-f3ad-4515-9bfe-227c9b38e3ec$a9253728a$::uuid, $ab322b88e$focus_fox/pyq_answers/operating_systems/937be8b9-1$ab322b88e$, $a3f8e3336$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736169/focus_fox/pyq_answers/operating_systems/937be8b9-1.png$a3f8e3336$, $a8c909641$Segmentation hardware$a8c909641$, 1225, 588, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a21462ed9$43fac9f9-5787-45fc-a936-0fff03a6f64a$a21462ed9$::uuid, $aab86b278$focus_fox/pyq_answers/operating_systems/43fac9f9-1$aab86b278$, $a1e2d2e01$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736111/focus_fox/pyq_answers/operating_systems/43fac9f9-1.png$a1e2d2e01$, $a36522aaa$Contiguous, linked and indexed allocation$a36522aaa$, 1200, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a55d9d5bf$a96bf21b-c3d9-413d-bdc5-4f5ce284eb29$a55d9d5bf$::uuid, $ac677dd03$focus_fox/pyq_answers/operating_systems/a96bf21b-1$ac677dd03$, $aa721e3ca$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736190/focus_fox/pyq_answers/operating_systems/a96bf21b-1.png$aa721e3ca$, $ae0f93cb7$Internal vs external fragmentation$ae0f93cb7$, 1225, 445, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abba191bf$2f4fd1e2-aca5-418b-98a0-9610c2786fc2$abba191bf$::uuid, $a3dfec058$focus_fox/pyq_answers/operating_systems/2f4fd1e2-1$a3dfec058$, $a258ef82c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736093/focus_fox/pyq_answers/operating_systems/2f4fd1e2-1.png$a258ef82c$, $a088b372c$Queueing diagram of process scheduling$a088b372c$, 1225, 675, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa5f4a0ad$1a92f6c1-58df-45cc-9973-b3993f8f70ee$aa5f4a0ad$::uuid, $a6aeac3a5$focus_fox/pyq_answers/operating_systems/1a92f6c1-1$a6aeac3a5$, $acdc1b307$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736073/focus_fox/pyq_answers/operating_systems/1a92f6c1-1.png$acdc1b307$, $a334f4dc0$RR Gantt chart, q = 4$a334f4dc0$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae9c3a989$1a92f6c1-58df-45cc-9973-b3993f8f70ee$ae9c3a989$::uuid, $a03b11f6e$focus_fox/pyq_answers/operating_systems/1a92f6c1-2$a03b11f6e$, $abab0d151$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736075/focus_fox/pyq_answers/operating_systems/1a92f6c1-2.png$abab0d151$, $a69b0975d$SRTF Gantt chart$a69b0975d$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afd59169d$1b9b5184-4ac6-4eca-be85-1440ec7b6cb5$afd59169d$::uuid, $ac3aa4b16$focus_fox/pyq_answers/operating_systems/1b9b5184-1$ac3aa4b16$, $a825daa1f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736079/focus_fox/pyq_answers/operating_systems/1b9b5184-1.png$a825daa1f$, $a06822573$FCFS head movement$a06822573$, 1250, 560, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0493a0ed$1b9b5184-4ac6-4eca-be85-1440ec7b6cb5$a0493a0ed$::uuid, $a25297527$focus_fox/pyq_answers/operating_systems/1b9b5184-2$a25297527$, $a07cd1c2c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736081/focus_fox/pyq_answers/operating_systems/1b9b5184-2.png$a07cd1c2c$, $af4c74643$SSTF head movement$af4c74643$, 1250, 560, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a47d91115$947f533f-8e17-4851-883f-b17b9ca6006f$a47d91115$::uuid, $acd72f786$focus_fox/pyq_answers/operating_systems/947f533f-1$acd72f786$, $adf14f338$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736174/focus_fox/pyq_answers/operating_systems/947f533f-1.png$adf14f338$, $a42faca50$Monitor with condition variables$a42faca50$, 1225, 655, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7168b425$d1046718-0165-422b-804d-f275cefaa9b9$a7168b425$::uuid, $a46d908d8$focus_fox/pyq_answers/operating_systems/d1046718-1$a46d908d8$, $a553edc1b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736252/focus_fox/pyq_answers/operating_systems/d1046718-1.png$a553edc1b$, $a9511ff50$RAG and its wait-for graph$a9511ff50$, 1225, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0e00d1ca$da81948c-e183-4d41-b6db-d13e39310cb7$a0e00d1ca$::uuid, $aa4b2d17a$focus_fox/pyq_answers/operating_systems/da81948c-1$aa4b2d17a$, $a8edcf333$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736260/focus_fox/pyq_answers/operating_systems/da81948c-1.png$a8edcf333$, $aa2360d83$Multilevel feedback queues$aa2360d83$, 1200, 503, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a418b8cc6$3bcc9dcc-cb99-4ab9-9c66-ed6778cc226d$a418b8cc6$::uuid, $a875a0b1f$focus_fox/pyq_answers/operating_systems/3bcc9dcc-1$a875a0b1f$, $a78e66567$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736105/focus_fox/pyq_answers/operating_systems/3bcc9dcc-1.png$a78e66567$, $a24a0fd27$Process state transition diagram$a24a0fd27$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab749cb8a$3bcc9dcc-cb99-4ab9-9c66-ed6778cc226d$ab749cb8a$::uuid, $a1f1d7091$focus_fox/pyq_answers/operating_systems/3bcc9dcc-2$a1f1d7091$, $a4b82ce37$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736106/focus_fox/pyq_answers/operating_systems/3bcc9dcc-2.png$a4b82ce37$, $af8256127$Multilevel feedback queue$af8256127$, 1200, 503, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a258103c4$c5426682-be93-4b03-b841-906d229df9f0$a258103c4$::uuid, $a0f2f2b1a$focus_fox/pyq_answers/operating_systems/c5426682-1$a0f2f2b1a$, $a34171477$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736232/focus_fox/pyq_answers/operating_systems/c5426682-1.png$a34171477$, $a5cba10ed$Process control block$a5cba10ed$, 550, 665, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab1db8f95$5228cb1b-02e3-401a-9ff0-2ff6e3582b42$ab1db8f95$::uuid, $ae6df8a30$focus_fox/pyq_answers/operating_systems/5228cb1b-1$ae6df8a30$, $aaff464db$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736126/focus_fox/pyq_answers/operating_systems/5228cb1b-1.png$aaff464db$, $a896d5019$Single-threaded vs multithreaded process$a896d5019$, 1250, 485, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a745ae391$5b93b566-f550-4557-9a1f-8263f46bf922$a745ae391$::uuid, $a92828977$focus_fox/pyq_answers/operating_systems/5b93b566-1$a92828977$, $a4aa63987$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736139/focus_fox/pyq_answers/operating_systems/5b93b566-1.png$a4aa63987$, $aac269b7e$RR Gantt chart$aac269b7e$, 1250, 490, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae73faf97$5b93b566-f550-4557-9a1f-8263f46bf922$ae73faf97$::uuid, $a77baebb5$focus_fox/pyq_answers/operating_systems/5b93b566-2$a77baebb5$, $a90c905fd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736140/focus_fox/pyq_answers/operating_systems/5b93b566-2.png$a90c905fd$, $a9067fc60$SRTF Gantt chart$a9067fc60$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aebe66363$d3a60ee6-1102-4533-8052-92dfc04f60bf$aebe66363$::uuid, $a0c2dea3c$focus_fox/pyq_answers/operating_systems/d3a60ee6-1$a0c2dea3c$, $a2da221b3$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736254/focus_fox/pyq_answers/operating_systems/d3a60ee6-1.png$a2da221b3$, $acd51cc2b$Process life cycle under non-preemptive scheduling$acd51cc2b$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afec0e051$f5061b66-82ad-4d03-85ee-2531f4c3964d$afec0e051$::uuid, $a6827e388$focus_fox/pyq_answers/operating_systems/f5061b66-1$a6827e388$, $a639a4b91$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736273/focus_fox/pyq_answers/operating_systems/f5061b66-1.png$a639a4b91$, $a6b451952$FCFS$a6b451952$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af7feaaf0$f5061b66-82ad-4d03-85ee-2531f4c3964d$af7feaaf0$::uuid, $a4334df48$focus_fox/pyq_answers/operating_systems/f5061b66-2$a4334df48$, $ab8354da8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736274/focus_fox/pyq_answers/operating_systems/f5061b66-2.png$ab8354da8$, $a90a79d4d$SJF$a90a79d4d$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a700f8499$f5061b66-82ad-4d03-85ee-2531f4c3964d$a700f8499$::uuid, $a5cca5557$focus_fox/pyq_answers/operating_systems/f5061b66-3$a5cca5557$, $aebcbac39$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736276/focus_fox/pyq_answers/operating_systems/f5061b66-3.png$aebcbac39$, $aa4a78be7$Non-preemptive priority$aa4a78be7$, 1250, 200, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a33d7e875$f5061b66-82ad-4d03-85ee-2531f4c3964d$a33d7e875$::uuid, $ac33724a7$focus_fox/pyq_answers/operating_systems/f5061b66-4$ac33724a7$, $a1c2bef33$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736277/focus_fox/pyq_answers/operating_systems/f5061b66-4.png$a1c2bef33$, $a79a9b782$RR, quantum 1$a79a9b782$, 1250, 345, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afce4ba4f$52adbe5b-fdd6-4fe7-a22e-85bb2149a2b4$afce4ba4f$::uuid, $aedb75d73$focus_fox/pyq_answers/operating_systems/52adbe5b-1$aedb75d73$, $a6a74d16f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736129/focus_fox/pyq_answers/operating_systems/52adbe5b-1.png$a6a74d16f$, $a8305ad65$Paging model of logical and physical memory$a8305ad65$, 1175, 565, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a075697e6$52adbe5b-fdd6-4fe7-a22e-85bb2149a2b4$a075697e6$::uuid, $a6dee895b$focus_fox/pyq_answers/operating_systems/52adbe5b-2$a6dee895b$, $a032858e4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736131/focus_fox/pyq_answers/operating_systems/52adbe5b-2.png$a032858e4$, $ad0fd252b$Paging hardware with TLB$ad0fd252b$, 1250, 675, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0fa6dd55$4e65b625-72e2-4046-99eb-e6907a530087$a0fa6dd55$::uuid, $a55ca5686$focus_fox/pyq_answers/operating_systems/4e65b625-1$a55ca5686$, $ad29823aa$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736118/focus_fox/pyq_answers/operating_systems/4e65b625-1.png$ad29823aa$, $a80e61a3a$Example mapping of pages to frames$a80e61a3a$, 1175, 1045, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a49ef62b2$02434fc9-2cde-4300-9ef2-144e63532908$a49ef62b2$::uuid, $ac855ca5d$focus_fox/pyq_answers/operating_systems/02434fc9-1$ac855ca5d$, $a2ed351bb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736063/focus_fox/pyq_answers/operating_systems/02434fc9-1.png$a2ed351bb$, $a21f7e59f$SCAN head movement$a21f7e59f$, 1250, 780, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8afdc0a3$7d00fe66-d299-4069-854d-6eca1dee52cb$a8afdc0a3$::uuid, $a2429a810$focus_fox/pyq_answers/operating_systems/7d00fe66-1$a2429a810$, $a280f84d5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736157/focus_fox/pyq_answers/operating_systems/7d00fe66-1.png$a280f84d5$, $a1650c36f$LOOK head movement$a1650c36f$, 1250, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a53b34d74$c355ed02-37e1-42d0-8890-4d3a5802415f$a53b34d74$::uuid, $acc5d2251$focus_fox/pyq_answers/operating_systems/c355ed02-1$acc5d2251$, $a9679ddbc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736227/focus_fox/pyq_answers/operating_systems/c355ed02-1.png$a9679ddbc$, $aef6018f9$FCFS head movement$aef6018f9$, 1250, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($adc3eeecd$e83d8678-b7a7-42a6-9690-da79a27c88df$adc3eeecd$::uuid, $acde8dd52$focus_fox/pyq_answers/operating_systems/e83d8678-1$acde8dd52$, $a0da15747$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736268/focus_fox/pyq_answers/operating_systems/e83d8678-1.png$a0da15747$, $ae9daae20$SSTF head movement$ae9daae20$, 1250, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8cd87299$cb71e66d-257b-44d3-b3c4-d05b64bfe6a4$a8cd87299$::uuid, $a35bf8f12$focus_fox/pyq_answers/operating_systems/cb71e66d-1$a35bf8f12$, $a468df6f5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736239/focus_fox/pyq_answers/operating_systems/cb71e66d-1.png$a468df6f5$, $a27895991$C-SCAN head movement$a27895991$, 1250, 835, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aae47e1ca$deb3050e-001c-4bc6-b6b8-562ccc043c39$aae47e1ca$::uuid, $ac06ccbbc$focus_fox/pyq_answers/operating_systems/deb3050e-1$ac06ccbbc$, $a5e0c597b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736263/focus_fox/pyq_answers/operating_systems/deb3050e-1.png$a5e0c597b$, $ac90062fc$C-LOOK head movement$ac90062fc$, 1250, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4d3fcf20$25e06398-4cb7-4d7f-898b-1604b55a1830$a4d3fcf20$::uuid, $a5172c4c4$focus_fox/pyq_answers/operating_systems/25e06398-1$a5172c4c4$, $a4cdbb64d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736090/focus_fox/pyq_answers/operating_systems/25e06398-1.png$a4cdbb64d$, $a1b47d291$Contiguous, linked and indexed allocation$a1b47d291$, 1200, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9cba9f6e$9ad953db-aab5-4aff-8f96-61b334bb4caa$a9cba9f6e$::uuid, $adc7fe17c$focus_fox/pyq_answers/operating_systems/9ad953db-1$adc7fe17c$, $ae954277b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736182/focus_fox/pyq_answers/operating_systems/9ad953db-1.png$ae954277b$, $a291d9b32$Process control block$a291d9b32$, 550, 665, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab8f9f0c9$d502aa1c-c9d7-4ad4-a375-8bb1116179d3$ab8f9f0c9$::uuid, $ad22c2928$focus_fox/pyq_answers/operating_systems/d502aa1c-1$ad22c2928$, $ae4be7a68$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736258/focus_fox/pyq_answers/operating_systems/d502aa1c-1.png$ae4be7a68$, $a89577223$Process state transition diagram$a89577223$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aada5ed4f$a0e9db34-b2a2-49f2-968c-e2eb0cfc2b9d$aada5ed4f$::uuid, $a961afeab$focus_fox/pyq_answers/operating_systems/a0e9db34-1$a961afeab$, $aecb60577$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736185/focus_fox/pyq_answers/operating_systems/a0e9db34-1.png$aecb60577$, $a3edbf13e$Multilevel feedback queue$a3edbf13e$, 1200, 503, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afc3fc6ec$f5468c28-5678-4232-b201-256679237214$afc3fc6ec$::uuid, $aaff6e06d$focus_fox/pyq_answers/operating_systems/f5468c28-1$aaff6e06d$, $a198928ed$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736279/focus_fox/pyq_answers/operating_systems/f5468c28-1.png$a198928ed$, $ad45e1ce9$RR Gantt chart$ad45e1ce9$, 1250, 345, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac6e80f24$f5468c28-5678-4232-b201-256679237214$ac6e80f24$::uuid, $abaf4599d$focus_fox/pyq_answers/operating_systems/f5468c28-2$abaf4599d$, $a96080ca2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736280/focus_fox/pyq_answers/operating_systems/f5468c28-2.png$a96080ca2$, $a7b4706b1$SRTF Gantt chart$a7b4706b1$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad52cc8d1$19cae1a6-5495-4589-a89e-8bd8c1e605cc$ad52cc8d1$::uuid, $a543201f8$focus_fox/pyq_answers/operating_systems/19cae1a6-1$a543201f8$, $a984c7d17$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736072/focus_fox/pyq_answers/operating_systems/19cae1a6-1.png$a984c7d17$, $a47bcdef6$SRTN Gantt chart$a47bcdef6$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6affcd4d$51cdf356-2178-4489-aca0-51594f737596$a6affcd4d$::uuid, $adc04af95$focus_fox/pyq_answers/operating_systems/51cdf356-1$adc04af95$, $a88a917c4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736123/focus_fox/pyq_answers/operating_systems/51cdf356-1.png$a88a917c4$, $a7d7e35ff$RR Gantt chart$a7d7e35ff$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a06de5b92$51cdf356-2178-4489-aca0-51594f737596$a06de5b92$::uuid, $aaba85689$focus_fox/pyq_answers/operating_systems/51cdf356-2$aaba85689$, $abb4d06bd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736124/focus_fox/pyq_answers/operating_systems/51cdf356-2.png$abb4d06bd$, $a6f6d40cd$SJF Gantt chart$a6f6d40cd$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3abf657c$95da0486-bef0-4f30-81ab-ebcd4a2d4ae6$a3abf657c$::uuid, $aa11cc09c$focus_fox/pyq_answers/operating_systems/95da0486-1$aa11cc09c$, $a50140005$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736179/focus_fox/pyq_answers/operating_systems/95da0486-1.png$a50140005$, $a7dccb5eb$Queueing diagram$a7dccb5eb$, 1225, 675, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aed10ce69$7269c413-c899-492e-845e-0bb055ce6160$aed10ce69$::uuid, $a37ef45ea$focus_fox/pyq_answers/operating_systems/7269c413-1$a37ef45ea$, $a77af6c21$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736155/focus_fox/pyq_answers/operating_systems/7269c413-1.png$a77af6c21$, $ac9d4cd99$Internal vs external fragmentation$ac9d4cd99$, 1225, 445, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a202a7c21$c4da75b6-62ab-42fc-9bed-4a28f4bef99b$a202a7c21$::uuid, $ac8c96543$focus_fox/pyq_answers/operating_systems/c4da75b6-1$ac8c96543$, $a7471c13c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736231/focus_fox/pyq_answers/operating_systems/c4da75b6-1.png$a7471c13c$, $a2fc8a887$Page-fault handling using the hardware$a2fc8a887$, 1225, 550, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae21b6535$4cc87d47-008b-4fe4-b82c-2303c29fe021$ae21b6535$::uuid, $ad245eb16$focus_fox/pyq_answers/operating_systems/4cc87d47-1$ad245eb16$, $a39e424a2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736116/focus_fox/pyq_answers/operating_systems/4cc87d47-1.png$a39e424a2$, $a0f3f3ece$Resource-allocation graph and its wait-for graph$a0f3f3ece$, 1225, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9735c63b$a790a0fa-bfcf-4530-9708-2afc461f548d$a9735c63b$::uuid, $a9b7cfb58$focus_fox/pyq_answers/operating_systems/a790a0fa-1$a9b7cfb58$, $ab222a62f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736186/focus_fox/pyq_answers/operating_systems/a790a0fa-1.png$ab222a62f$, $a13ee0bb8$FCFS Gantt chart$a13ee0bb8$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aea1fd772$a790a0fa-bfcf-4530-9708-2afc461f548d$aea1fd772$::uuid, $a5263ef84$focus_fox/pyq_answers/operating_systems/a790a0fa-2$a5263ef84$, $ab4b1f896$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736187/focus_fox/pyq_answers/operating_systems/a790a0fa-2.png$ab4b1f896$, $aa2a2691b$RR Gantt chart$aa2a2691b$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4f26f6ec$a790a0fa-bfcf-4530-9708-2afc461f548d$a4f26f6ec$::uuid, $a2d95736b$focus_fox/pyq_answers/operating_systems/a790a0fa-3$a2d95736b$, $aa4193c3d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736188/focus_fox/pyq_answers/operating_systems/a790a0fa-3.png$aa4193c3d$, $a84f70fe8$Preemptive priority Gantt chart$a84f70fe8$, 1250, 200, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6b84eb3a$93f342ec-4641-40a0-9c08-81c08a4b2227$a6b84eb3a$::uuid, $aecb8cdee$focus_fox/pyq_answers/operating_systems/93f342ec-1$aecb8cdee$, $adf8db92c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736172/focus_fox/pyq_answers/operating_systems/93f342ec-1.png$adf8db92c$, $abcc63648$Five-state process model$abcc63648$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae484cabd$314b517d-5940-4f52-8727-9fe48c0bd796$ae484cabd$::uuid, $ae4588ada$focus_fox/pyq_answers/operating_systems/314b517d-1$ae4588ada$, $a23a2db14$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736096/focus_fox/pyq_answers/operating_systems/314b517d-1.png$a23a2db14$, $ac8e374ae$SRTF CPU schedule$ac8e374ae$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa1706def$de73ef03-9559-4fd5-84c9-276083154021$aa1706def$::uuid, $a5d691bb0$focus_fox/pyq_answers/operating_systems/de73ef03-1$a5d691bb0$, $a2a100b42$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736261/focus_fox/pyq_answers/operating_systems/de73ef03-1.png$a2a100b42$, $a8a93aa7b$Process state diagram$a8a93aa7b$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a46c2bd08$0a33db4e-bc87-407d-8e15-870697ad962c$a46c2bd08$::uuid, $a519c3922$focus_fox/pyq_answers/operating_systems/0a33db4e-1$a519c3922$, $a3d7977a5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736064/focus_fox/pyq_answers/operating_systems/0a33db4e-1.png$a3d7977a5$, $aff9dc110$FCFS with context switches$aff9dc110$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a571d4917$808ba1cd-c6c5-4fe9-9222-fa4c43c221c7$a571d4917$::uuid, $a41e52d6b$focus_fox/pyq_answers/operating_systems/808ba1cd-1$a41e52d6b$, $aa6ee067c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736159/focus_fox/pyq_answers/operating_systems/808ba1cd-1.png$aa6ee067c$, $a42b2edf4$RR Gantt chart, q = 3$a42b2edf4$, 1250, 345, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a73b9985b$aff15cef-7170-4e83-95e5-da5488b4ada2$a73b9985b$::uuid, $a9fd22bb1$focus_fox/pyq_answers/operating_systems/aff15cef-1$a9fd22bb1$, $a58bf1396$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736202/focus_fox/pyq_answers/operating_systems/aff15cef-1.png$a58bf1396$, $a8f22cab9$Paging hardware with TLB$a8f22cab9$, 1250, 675, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abf5f58b4$b7c45fbf-c11b-40e6-a17b-1a2d28d14d48$abf5f58b4$::uuid, $a1adc7c3a$focus_fox/pyq_answers/operating_systems/b7c45fbf-1$a1adc7c3a$, $a871c7d73$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736215/focus_fox/pyq_answers/operating_systems/b7c45fbf-1.png$a871c7d73$, $ae32c2d70$Internal vs external fragmentation$ae32c2d70$, 1225, 445, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a62ce0080$937f0f11-de08-46d9-8763-2402af3354e4$a62ce0080$::uuid, $a4614bee1$focus_fox/pyq_answers/operating_systems/937f0f11-1$a4614bee1$, $a73c42804$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736170/focus_fox/pyq_answers/operating_systems/937f0f11-1.png$a73c42804$, $a94ae4b78$Combined (UNIX) i-node scheme$a94ae4b78$, 1225, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a105fa130$d0aa35c6-5db8-4222-9a35-e6ab8af010a9$a105fa130$::uuid, $a6e36152a$focus_fox/pyq_answers/operating_systems/d0aa35c6-1$a6e36152a$, $a8cf242a7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736249/focus_fox/pyq_answers/operating_systems/d0aa35c6-1.png$a8cf242a7$, $ae0e7ebe2$FCFS head movement$ae0e7ebe2$, 1250, 670, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a04a6a08f$d0aa35c6-5db8-4222-9a35-e6ab8af010a9$a04a6a08f$::uuid, $a7eed99f2$focus_fox/pyq_answers/operating_systems/d0aa35c6-2$a7eed99f2$, $a1d135880$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736251/focus_fox/pyq_answers/operating_systems/d0aa35c6-2.png$a1d135880$, $a2cbbea10$SSTF head movement$a2cbbea10$, 1250, 670, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a13a111fb$32275ceb-6f06-4539-b29a-e6eb105bebf0$a13a111fb$::uuid, $a56564b25$focus_fox/pyq_answers/operating_systems/32275ceb-1$a56564b25$, $afba29609$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736098/focus_fox/pyq_answers/operating_systems/32275ceb-1.png$afba29609$, $a0f8caf7b$Context switch from process to process$a0f8caf7b$, 1250, 738, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7f745c4c$45f7ac81-3156-415c-b5ee-aba9a255fcad$a7f745c4c$::uuid, $a44b03491$focus_fox/pyq_answers/operating_systems/45f7ac81-1$a44b03491$, $a44a826ee$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736113/focus_fox/pyq_answers/operating_systems/45f7ac81-1.png$a44a826ee$, $a4ae74acd$Single-threaded and multithreaded processes$a4ae74acd$, 1250, 485, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a453f41e3$22b98ad7-0da5-4988-8308-0b836f066574$a453f41e3$::uuid, $a6823dbe4$focus_fox/pyq_answers/operating_systems/22b98ad7-1$a6823dbe4$, $a3ab8cba4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736087/focus_fox/pyq_answers/operating_systems/22b98ad7-1.png$a3ab8cba4$, $ae42afdcf$SRTF Gantt chart$ae42afdcf$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afaef09c6$22b98ad7-0da5-4988-8308-0b836f066574$afaef09c6$::uuid, $af9a29ae5$focus_fox/pyq_answers/operating_systems/22b98ad7-2$af9a29ae5$, $aae09f03d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736088/focus_fox/pyq_answers/operating_systems/22b98ad7-2.png$aae09f03d$, $aed7ed59c$RR Gantt chart$aed7ed59c$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa6661f5d$ac9be1b3-8764-49e1-8123-92d20f5f3ee3$aa6661f5d$::uuid, $a50e19e9f$focus_fox/pyq_answers/operating_systems/ac9be1b3-1$a50e19e9f$, $a230ad23a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736192/focus_fox/pyq_answers/operating_systems/ac9be1b3-1.png$a230ad23a$, $aece8aefb$SJF Gantt chart$aece8aefb$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7ecd8212$ac9be1b3-8764-49e1-8123-92d20f5f3ee3$a7ecd8212$::uuid, $a8712fade$focus_fox/pyq_answers/operating_systems/ac9be1b3-2$a8712fade$, $a010aacdc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736193/focus_fox/pyq_answers/operating_systems/ac9be1b3-2.png$a010aacdc$, $a270cd572$Priority Gantt chart$a270cd572$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a03ad2632$cf512596-040d-4d77-8a4d-d0a71a1ee1b0$a03ad2632$::uuid, $af45eb8e1$focus_fox/pyq_answers/operating_systems/cf512596-1$af45eb8e1$, $a48a48e31$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736246/focus_fox/pyq_answers/operating_systems/cf512596-1.png$a48a48e31$, $adcc6f844$RR Gantt chart$adcc6f844$, 1250, 345, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad711d481$cf512596-040d-4d77-8a4d-d0a71a1ee1b0$ad711d481$::uuid, $adcd0b807$focus_fox/pyq_answers/operating_systems/cf512596-2$adcd0b807$, $a48a08a50$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736248/focus_fox/pyq_answers/operating_systems/cf512596-2.png$a48a08a50$, $a755e7574$Priority Gantt chart$a755e7574$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($addff03b9$2b34ccb5-9ac4-40d7-85c1-7db0b6f783f5$addff03b9$::uuid, $a31b0883a$focus_fox/pyq_answers/operating_systems/2b34ccb5-1$a31b0883a$, $aa76c05f9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736091/focus_fox/pyq_answers/operating_systems/2b34ccb5-1.png$aa76c05f9$, $acd3c622c$SRTF Gantt chart$acd3c622c$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a494bd5c0$9d450284-a2c6-42f8-a364-60413f6dcfd2$a494bd5c0$::uuid, $acbed12a6$focus_fox/pyq_answers/operating_systems/9d450284-1$acbed12a6$, $a12e38f30$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736183/focus_fox/pyq_answers/operating_systems/9d450284-1.png$a12e38f30$, $a965b33f3$Preemptive priority Gantt chart$a965b33f3$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab8780964$cba15bd9-a8bc-43bc-aca9-367e69c6465f$ab8780964$::uuid, $a110db19b$focus_fox/pyq_answers/operating_systems/cba15bd9-1$a110db19b$, $a63418a65$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736240/focus_fox/pyq_answers/operating_systems/cba15bd9-1.png$a63418a65$, $a4b37aa1a$Preemptive priority Gantt chart$a4b37aa1a$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af64a8d14$e5e63ea9-8b98-4bac-9f25-13595c346064$af64a8d14$::uuid, $a0e74207d$focus_fox/pyq_answers/operating_systems/e5e63ea9-1$a0e74207d$, $acbd4dcb6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736265/focus_fox/pyq_answers/operating_systems/e5e63ea9-1.png$acbd4dcb6$, $a928ca1b6$Interrupt handling$a928ca1b6$, 1050, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a94d83d10$17c1ab22-328d-4c9b-9f15-c74dd1fb8952$a94d83d10$::uuid, $a94286e8e$focus_fox/pyq_answers/operating_systems/17c1ab22-1$a94286e8e$, $a44e6e10a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736071/focus_fox/pyq_answers/operating_systems/17c1ab22-1.png$a44e6e10a$, $ae6a67c85$Medium-term scheduling (swapping)$ae6a67c85$, 1225, 555, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a20cfdebc$8c10a066-1a1f-49f9-ab14-7def9d0b542c$a20cfdebc$::uuid, $aa71a7f6c$focus_fox/pyq_answers/operating_systems/8c10a066-1$aa71a7f6c$, $afa140903$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736162/focus_fox/pyq_answers/operating_systems/8c10a066-1.png$afa140903$, $a4f364082$Process state diagram$a4f364082$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a750bca63$968da5a6-54ad-4c00-b26f-62d280f9d163$a750bca63$::uuid, $afefb47c3$focus_fox/pyq_answers/operating_systems/968da5a6-1$afefb47c3$, $a7c30b71f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736180/focus_fox/pyq_answers/operating_systems/968da5a6-1.png$a7c30b71f$, $a0b387cd5$PCB$a0b387cd5$, 550, 665, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af05e2445$c784e88f-6b91-462e-b913-919219af6ca7$af05e2445$::uuid, $aeee960e8$focus_fox/pyq_answers/operating_systems/c784e88f-1$aeee960e8$, $a28946ddc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736234/focus_fox/pyq_answers/operating_systems/c784e88f-1.png$a28946ddc$, $a9a85f254$Shared memory vs message passing$a9a85f254$, 1250, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad6ca9aca$b2cb9f07-33e5-4c78-a379-70d07b59d931$ad6ca9aca$::uuid, $a7f0daa7c$focus_fox/pyq_answers/operating_systems/b2cb9f07-1$a7f0daa7c$, $aa66303ad$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736207/focus_fox/pyq_answers/operating_systems/b2cb9f07-1.png$aa66303ad$, $a19a1c555$Priority Gantt chart$a19a1c555$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae90ea2ea$b2cb9f07-33e5-4c78-a379-70d07b59d931$ae90ea2ea$::uuid, $ad5a709af$focus_fox/pyq_answers/operating_systems/b2cb9f07-2$ad5a709af$, $afa6e5e2d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736208/focus_fox/pyq_answers/operating_systems/b2cb9f07-2.png$afa6e5e2d$, $ac4daca16$RR Gantt chart$ac4daca16$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a12b41b2e$67c9ba47-e723-4af0-9173-0ab5cc468df0$a12b41b2e$::uuid, $acbe18303$focus_fox/pyq_answers/operating_systems/67c9ba47-1$acbe18303$, $a2da8c148$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736152/focus_fox/pyq_answers/operating_systems/67c9ba47-1.png$a2da8c148$, $af611cd10$FCFS head movement$af611cd10$, 1250, 615, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a45df360f$c86dedcb-b594-4ca9-be3f-fd76a9e3b793$a45df360f$::uuid, $a42b8cb61$focus_fox/pyq_answers/operating_systems/c86dedcb-1$a42b8cb61$, $a17fc070d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736236/focus_fox/pyq_answers/operating_systems/c86dedcb-1.png$a17fc070d$, $a98abbb9a$Single- vs multithreaded process$a98abbb9a$, 1250, 485, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad0988ffa$1f4b8821-0517-4d7f-b769-2cec85f82eae$ad0988ffa$::uuid, $af02812fd$focus_fox/pyq_answers/operating_systems/1f4b8821-1$af02812fd$, $ab80d90d9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736086/focus_fox/pyq_answers/operating_systems/1f4b8821-1.png$ab80d90d9$, $ab1ca1393$Medium-term scheduling$ab1ca1393$, 1225, 555, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3c972b77$fd11b0ff-6541-44e2-8656-5ca735a9947d$a3c972b77$::uuid, $aedc4f8f9$focus_fox/pyq_answers/operating_systems/fd11b0ff-1$aedc4f8f9$, $a6cda943d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736290/focus_fox/pyq_answers/operating_systems/fd11b0ff-1.png$a6cda943d$, $a35821d4c$Gantt chart$a35821d4c$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad344fd2e$5bbd30b3-2764-4013-8cf4-5e0be2acca8f$ad344fd2e$::uuid, $a3186ae31$focus_fox/pyq_answers/operating_systems/5bbd30b3-1$a3186ae31$, $a2d6b7501$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736142/focus_fox/pyq_answers/operating_systems/5bbd30b3-1.png$a2d6b7501$, $a62357d20$Process with one vs many threads$a62357d20$, 1250, 485, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab85e2998$5bbd30b3-2764-4013-8cf4-5e0be2acca8f$ab85e2998$::uuid, $a654b704b$focus_fox/pyq_answers/operating_systems/5bbd30b3-2$a654b704b$, $a176947eb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736143/focus_fox/pyq_answers/operating_systems/5bbd30b3-2.png$a176947eb$, $a70bad72f$Multithreading models$a70bad72f$, 1250, 420, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a40632899$1414a980-37cd-4b28-bf0f-9d13a0e0807d$a40632899$::uuid, $afab0df44$focus_fox/pyq_answers/operating_systems/1414a980-1$afab0df44$, $a2da6a22c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736066/focus_fox/pyq_answers/operating_systems/1414a980-1.png$a2da6a22c$, $a0caf8f71$Process tree$a0caf8f71$, 1250, 615, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a071cc594$49607b83-3c0f-4dfa-a0b7-1290508eea51$a071cc594$::uuid, $afd63311f$focus_fox/pyq_answers/operating_systems/49607b83-1$afd63311f$, $a67df375f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736115/focus_fox/pyq_answers/operating_systems/49607b83-1.png$a67df375f$, $ac1fe4b60$Process tree$ac1fe4b60$, 1300, 815, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a49a01e0f$95d28688-a800-4f17-bc12-52ec9e2574df$a49a01e0f$::uuid, $af82c605a$focus_fox/pyq_answers/operating_systems/95d28688-1$af82c605a$, $a13c7d225$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736175/focus_fox/pyq_answers/operating_systems/95d28688-1.png$a13c7d225$, $a05ae0d25$Priority Gantt chart$a05ae0d25$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae1d207dd$95d28688-a800-4f17-bc12-52ec9e2574df$ae1d207dd$::uuid, $a06df6ceb$focus_fox/pyq_answers/operating_systems/95d28688-2$a06df6ceb$, $a2aed4dde$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736177/focus_fox/pyq_answers/operating_systems/95d28688-2.png$a2aed4dde$, $aef373082$RR Gantt chart$aef373082$, 1250, 345, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5c8ff99e$61fc05ad-5a50-4f9d-8a4f-dbce0dbef4fd$a5c8ff99e$::uuid, $ac4a8f8e9$focus_fox/pyq_answers/operating_systems/61fc05ad-1$ac4a8f8e9$, $ae5cd4112$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736148/focus_fox/pyq_answers/operating_systems/61fc05ad-1.png$ae5cd4112$, $ae2961dfd$SJF Gantt chart$ae2961dfd$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a39ff183e$61fc05ad-5a50-4f9d-8a4f-dbce0dbef4fd$a39ff183e$::uuid, $a31d7e79a$focus_fox/pyq_answers/operating_systems/61fc05ad-2$a31d7e79a$, $ac3e3c392$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736149/focus_fox/pyq_answers/operating_systems/61fc05ad-2.png$ac3e3c392$, $a4aa92c05$Priority Gantt chart$a4aa92c05$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acafd9c31$c41d4d7e-a31a-40e4-895f-d36a377d7bd2$acafd9c31$::uuid, $a5c0c2ea1$focus_fox/pyq_answers/operating_systems/c41d4d7e-1$a5c0c2ea1$, $aab5a4cbf$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736229/focus_fox/pyq_answers/operating_systems/c41d4d7e-1.png$aab5a4cbf$, $afb7eaf5b$Acyclic-graph directory$afb7eaf5b$, 1200, 480, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a11274c00$527e132a-56db-4d29-9d54-0156bced2ca5$a11274c00$::uuid, $a1ad95102$focus_fox/pyq_answers/operating_systems/527e132a-1$a1ad95102$, $a3989622c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736127/focus_fox/pyq_answers/operating_systems/527e132a-1.png$a3989622c$, $a7d6fc2a2$Gantt chart$a7d6fc2a2$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa548faf2$438675ab-adff-4f12-a7e8-c8c7abd00e67$aa548faf2$::uuid, $a4250a2ee$focus_fox/pyq_answers/operating_systems/438675ab-1$a4250a2ee$, $abcd34cdc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736110/focus_fox/pyq_answers/operating_systems/438675ab-1.png$abcd34cdc$, $af8a6d441$Gantt chart$af8a6d441$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abf6ce0cc$1b1bb0b0-4694-438d-b288-adf54e83e438$abf6ce0cc$::uuid, $ab58ea854$focus_fox/pyq_answers/operating_systems/1b1bb0b0-1$ab58ea854$, $a4e9e99e0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736076/focus_fox/pyq_answers/operating_systems/1b1bb0b0-1.png$a4e9e99e0$, $a53038e7e$RR Gantt chart$a53038e7e$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aaa4b9c4d$1b1bb0b0-4694-438d-b288-adf54e83e438$aaa4b9c4d$::uuid, $a635959c8$focus_fox/pyq_answers/operating_systems/1b1bb0b0-2$a635959c8$, $a6f5d7986$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736078/focus_fox/pyq_answers/operating_systems/1b1bb0b0-2.png$a6f5d7986$, $a3eef2683$Priority Gantt chart$a3eef2683$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a12c77177$ba2b006d-f2ff-4c36-8939-05afb1c4e800$a12c77177$::uuid, $a25e18fe4$focus_fox/pyq_answers/operating_systems/ba2b006d-1$a25e18fe4$, $afd1c91e3$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736217/focus_fox/pyq_answers/operating_systems/ba2b006d-1.png$afd1c91e3$, $a31bc3889$Thrashing$a31bc3889$, 1175, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aab0fd2a8$8c7c43a7-b855-4ade-b9e7-6d1922e15f01$aab0fd2a8$::uuid, $a54a86eda$focus_fox/pyq_answers/operating_systems/8c7c43a7-1$a54a86eda$, $ac10090b7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736164/focus_fox/pyq_answers/operating_systems/8c7c43a7-1.png$ac10090b7$, $aec799664$Bounded buffer$aec799664$, 1200, 363, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9fcc0d0d$15cb43c1-8b87-4f41-8f84-9ba3d284c09e$a9fcc0d0d$::uuid, $a5abc565c$focus_fox/pyq_answers/operating_systems/15cb43c1-1$a5abc565c$, $a8e78b7bd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736067/focus_fox/pyq_answers/operating_systems/15cb43c1-1.png$a8e78b7bd$, $a1cdc8ff5$SSTF head movement$a1cdc8ff5$, 1250, 615, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2272a301$15cb43c1-8b87-4f41-8f84-9ba3d284c09e$a2272a301$::uuid, $ad7ea415f$focus_fox/pyq_answers/operating_systems/15cb43c1-2$ad7ea415f$, $a4420ead5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736069/focus_fox/pyq_answers/operating_systems/15cb43c1-2.png$a4420ead5$, $a6a70e04e$C-SCAN head movement$a6a70e04e$, 1250, 725, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a44d026de$f8fef0e7-0693-4eee-a9dc-92a5ea8daa5b$a44d026de$::uuid, $a41e9bba4$focus_fox/pyq_answers/operating_systems/f8fef0e7-1$a41e9bba4$, $a837bb2cc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736286/focus_fox/pyq_answers/operating_systems/f8fef0e7-1.png$a837bb2cc$, $a106ad0ce$Open-file data structures$a106ad0ce$, 1250, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac70f9093$541bb015-5c8e-47d4-94fe-02a9831894d0$ac70f9093$::uuid, $aa282aaa8$focus_fox/pyq_answers/operating_systems/541bb015-1$aa282aaa8$, $a3ba1ca3a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736132/focus_fox/pyq_answers/operating_systems/541bb015-1.png$a3ba1ca3a$, $ae0105680$UNIX inode$ae0105680$, 1225, 750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9fc8c661$4fac2c7c-d60a-436f-bdf6-7a48a21872a3$a9fc8c661$::uuid, $a68bf0485$focus_fox/pyq_answers/operating_systems/4fac2c7c-1$a68bf0485$, $ac0628e1b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736120/focus_fox/pyq_answers/operating_systems/4fac2c7c-1.png$ac0628e1b$, $a13c6f162$Context switch between P0 and P1$a13c6f162$, 1250, 738, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0f1f4c8b$b1f21452-3898-4d28-9d34-f880cb771b35$a0f1f4c8b$::uuid, $a4231f69e$focus_fox/pyq_answers/operating_systems/b1f21452-1$a4231f69e$, $ac82af0dd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736204/focus_fox/pyq_answers/operating_systems/b1f21452-1.png$ac82af0dd$, $a92f53ce7$RR Gantt chart$a92f53ce7$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae6f83718$b1f21452-3898-4d28-9d34-f880cb771b35$ae6f83718$::uuid, $aed7015d6$focus_fox/pyq_answers/operating_systems/b1f21452-2$aed7015d6$, $a1718c33e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736205/focus_fox/pyq_answers/operating_systems/b1f21452-2.png$a1718c33e$, $afdae0ff2$Priority Gantt chart$afdae0ff2$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2d845db0$ae9d952a-f18f-4359-820b-3c11a7eb5918$a2d845db0$::uuid, $aec27d341$focus_fox/pyq_answers/operating_systems/ae9d952a-1$aec27d341$, $a3db8a182$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736200/focus_fox/pyq_answers/operating_systems/ae9d952a-1.png$a3db8a182$, $a31296143$Bounded buffer of size 5$a31296143$, 1200, 363, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a313dbbb0$b5e5d2c9-7b93-44e6-bc3c-ac0df0679892$a313dbbb0$::uuid, $a3867296d$focus_fox/pyq_answers/operating_systems/b5e5d2c9-1$a3867296d$, $ada8947ae$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736212/focus_fox/pyq_answers/operating_systems/b5e5d2c9-1.png$ada8947ae$, $ac9c77312$Disk architecture$ac9c77312$, 1300, 590, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a561c2402$f71bca58-a853-49bc-a819-0db65cfed9d4$a561c2402$::uuid, $a820ee8e0$focus_fox/pyq_answers/operating_systems/f71bca58-1$a820ee8e0$, $aa232ae78$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736283/focus_fox/pyq_answers/operating_systems/f71bca58-1.png$aa232ae78$, $aad201ca7$Preemptive: running → ready on interrupt$aad201ca7$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af9111bac$f71bca58-a853-49bc-a819-0db65cfed9d4$af9111bac$::uuid, $a0e84eddb$focus_fox/pyq_answers/operating_systems/f71bca58-2$a0e84eddb$, $aae946e40$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736285/focus_fox/pyq_answers/operating_systems/f71bca58-2.png$aae946e40$, $aced20fbd$Non-preemptive: no running → ready transition$aced20fbd$, 1250, 688, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($adcd0db10$bd0a1f23-ad06-4855-99fc-2c535b34b241$adcd0db10$::uuid, $afd91b8b7$focus_fox/pyq_answers/operating_systems/bd0a1f23-1$afd91b8b7$, $aa7542857$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736219/focus_fox/pyq_answers/operating_systems/bd0a1f23-1.png$aa7542857$, $afeaf0792$LOOK$afeaf0792$, 1250, 780, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a182fc33d$bd0a1f23-ad06-4855-99fc-2c535b34b241$a182fc33d$::uuid, $a445693dc$focus_fox/pyq_answers/operating_systems/bd0a1f23-2$a445693dc$, $ada32f3a2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736221/focus_fox/pyq_answers/operating_systems/bd0a1f23-2.png$ada32f3a2$, $a228687a3$SCAN$a228687a3$, 1250, 835, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6d427dab$bd0a1f23-ad06-4855-99fc-2c535b34b241$a6d427dab$::uuid, $aae20e429$focus_fox/pyq_answers/operating_systems/bd0a1f23-3$aae20e429$, $a2e419995$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736222/focus_fox/pyq_answers/operating_systems/bd0a1f23-3.png$a2e419995$, $ab6267f65$C-LOOK$ab6267f65$, 1250, 780, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af44162b1$bd0a1f23-ad06-4855-99fc-2c535b34b241$af44162b1$::uuid, $a2eea634a$focus_fox/pyq_answers/operating_systems/bd0a1f23-4$a2eea634a$, $ae31f7113$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736224/focus_fox/pyq_answers/operating_systems/bd0a1f23-4.png$ae31f7113$, $af94f72a3$C-SCAN$af94f72a3$, 1250, 890, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a92d95309$38cac05e-8e56-4c63-b9d9-918a24e82c3e$a92d95309$::uuid, $a971b2b9d$focus_fox/pyq_answers/operating_systems/38cac05e-1$a971b2b9d$, $ae1a98fed$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736103/focus_fox/pyq_answers/operating_systems/38cac05e-1.png$ae1a98fed$, $a80bf8164$Contiguous, linked and indexed allocation$a80bf8164$, 1200, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a92ae5c47$fbaa3818-5b4f-43cd-9ac8-00da5fae9f17$a92ae5c47$::uuid, $a14b92243$focus_fox/pyq_answers/operating_systems/fbaa3818-1$a14b92243$, $a1f55c6a1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736288/focus_fox/pyq_answers/operating_systems/fbaa3818-1.png$a1f55c6a1$, $a188446a8$RR q = 2$a188446a8$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af3f842f4$fbaa3818-5b4f-43cd-9ac8-00da5fae9f17$af3f842f4$::uuid, $a388ea1cd$focus_fox/pyq_answers/operating_systems/fbaa3818-2$a388ea1cd$, $af756d123$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736289/focus_fox/pyq_answers/operating_systems/fbaa3818-2.png$af756d123$, $a4f6a44cd$RR q = 4$a4f6a44cd$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3c50271a$c2acb448-de7d-4d7c-9a36-a5d34df85f84$a3c50271a$::uuid, $a89940117$focus_fox/pyq_answers/operating_systems/c2acb448-1$a89940117$, $a14a3eddd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736226/focus_fox/pyq_answers/operating_systems/c2acb448-1.png$a14a3eddd$, $a645259d8$Gantt chart$a645259d8$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a73ae82c5$1dec61b3-f592-41b3-b3a6-de68581eaa10$a73ae82c5$::uuid, $ad5d5e975$focus_fox/pyq_answers/operating_systems/1dec61b3-1$ad5d5e975$, $a0ccf8711$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736083/focus_fox/pyq_answers/operating_systems/1dec61b3-1.png$a0ccf8711$, $a4d6943c1$Resource allocation graph$a4d6943c1$, 1200, 670, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2ef2d40e$ebfe732f-f5dc-428c-9556-f845668d6425$a2ef2d40e$::uuid, $adce1d5d5$focus_fox/pyq_answers/operating_systems/ebfe732f-1$adce1d5d5$, $a94be5d35$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736270/focus_fox/pyq_answers/operating_systems/ebfe732f-1.png$a94be5d35$, $adcf7e9c4$File allocation methods$adcf7e9c4$, 1200, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a444abd7e$8e13f65d-bb07-4472-a7b0-80b0d415a1d7$a444abd7e$::uuid, $ac28d7a0c$focus_fox/pyq_answers/operating_systems/8e13f65d-1$ac28d7a0c$, $a22e87b23$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736165/focus_fox/pyq_answers/operating_systems/8e13f65d-1.png$a22e87b23$, $a9543f451$C-SCAN$a9543f451$, 1250, 725, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad33310ab$8e13f65d-bb07-4472-a7b0-80b0d415a1d7$ad33310ab$::uuid, $aa2dbbc32$focus_fox/pyq_answers/operating_systems/8e13f65d-2$aa2dbbc32$, $a43f01a07$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736167/focus_fox/pyq_answers/operating_systems/8e13f65d-2.png$a43f01a07$, $a569135a5$LOOK$a569135a5$, 1250, 615, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6310c504$ad845852-b9df-499d-bb7a-6a4a21b8ea15$a6310c504$::uuid, $ae5d24652$focus_fox/pyq_answers/operating_systems/ad845852-1$ae5d24652$, $af3de2091$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736194/focus_fox/pyq_answers/operating_systems/ad845852-1.png$af3de2091$, $ab68b5e8f$Priority Gantt chart$ab68b5e8f$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3bf02166$ad845852-b9df-499d-bb7a-6a4a21b8ea15$a3bf02166$::uuid, $ad4c23680$focus_fox/pyq_answers/operating_systems/ad845852-2$ad4c23680$, $a5513d7a7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736195/focus_fox/pyq_answers/operating_systems/ad845852-2.png$a5513d7a7$, $a9ce2cb00$RR Gantt chart$a9ce2cb00$, 1250, 200, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acca59e28$b77e0d18-890a-4d14-b173-186e993249cf$acca59e28$::uuid, $a0562df4c$focus_fox/pyq_answers/operating_systems/b77e0d18-1$a0562df4c$, $a5906df12$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736214/focus_fox/pyq_answers/operating_systems/b77e0d18-1.png$a5906df12$, $a8f69e8ae$Process chain$a8f69e8ae$, 950, 625, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af791897b$510c330b-ff84-47f3-89a5-12069653ae94$af791897b$::uuid, $a39ae8470$focus_fox/pyq_answers/operating_systems/510c330b-1$a39ae8470$, $af9921ac3$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736121/focus_fox/pyq_answers/operating_systems/510c330b-1.png$af9921ac3$, $a0186cd9b$RR Gantt chart$a0186cd9b$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2b021a1c$b2e9b347-d37d-4879-bb80-bc37c36c8733$a2b021a1c$::uuid, $a36af88f7$focus_fox/pyq_answers/operating_systems/b2e9b347-1$a36af88f7$, $a602f95aa$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736210/focus_fox/pyq_answers/operating_systems/b2e9b347-1.png$a602f95aa$, $abf9cfbdc$Process state transition diagram$abf9cfbdc$, 1250, 688, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab7a1e37c$effb72ef-7e72-4145-861a-dcb13159f48a$ab7a1e37c$::uuid, $a55dc9722$focus_fox/pyq_answers/operating_systems/effb72ef-1$a55dc9722$, $a0086fe3a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736272/focus_fox/pyq_answers/operating_systems/effb72ef-1.png$a0086fe3a$, $a27131dc2$Multithreading models$a27131dc2$, 1250, 420, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7eb5b78f$5758c660-cd75-453e-a58e-92930d1fef3c$a7eb5b78f$::uuid, $a91cd4d31$focus_fox/pyq_answers/operating_systems/5758c660-1$a91cd4d31$, $a7721eade$https://res.cloudinary.com/y5uz1na7/image/upload/v1796736134/focus_fox/pyq_answers/operating_systems/5758c660-1.png$a7721eade$, $a7cc09a6b$FCFS Gantt chart$a7cc09a6b$, 1250, 200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
commit;
