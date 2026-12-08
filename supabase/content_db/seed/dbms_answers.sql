-- Seed: DBMS (CS20006) model answers. Generated; re-running it updates in place.
-- Content project hoihnpzdlivaoywrshmk. Apply after 20261208120000_create_question_answers.sql.
begin;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aedd4549d$f281b919-03e2-4be3-b5f6-e411be066d2a$aedd4549d$::uuid, $ab3ec472b$| Logical data independence | Physical data independence |
|---|---|
| Change the **conceptual** schema without changing external schemas / programs | Change the **internal** schema without changing the conceptual schema |
| Between external and conceptual levels (external/conceptual mapping) | Between conceptual and internal levels (conceptual/internal mapping) |
| e.g. add a column, add or split a table | e.g. add an index, change file organisation or storage device |
| Harder to achieve | Easier to achieve |$ab3ec472b$, $acc7dcb7d$Data independence = schema change at one level without changing the next higher level.$acc7dcb7d$, $a9600e949$[{"point": "Definitions with levels / mappings", "marks": 1}, {"point": "Examples and difficulty", "marks": 1}]$a9600e949$::jsonb, 2, $a50d5c99c$website$a50d5c99c$, $a39ade5bb$imp-s9$a39ade5bb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a718e6f1a$2c3bb88e-a8fc-4eca-a385-f273b9cf7e07$a718e6f1a$::uuid, $aec414817$The **query processor** converts a user's high-level query into low-level operations that the storage manager can execute, as efficiently as possible.

**Tasks / components**

1. **DDL interpreter**: interprets DDL statements and records the definitions (metadata) in the **data dictionary**.
2. **DML compiler (parsing and translation)**: checks the syntax of the query, verifies relation/attribute names against the data dictionary and translates it into a relational-algebra expression / evaluation plan.
3. **Query optimisation**: chooses the cheapest of the equivalent evaluation plans (using indexes and statistics).
4. **Embedded DML precompiler**: converts DML statements embedded in a host language (C, Java) into procedure calls.
5. **Query evaluation engine**: executes the chosen plan and returns the result.

```
SQL query → parser & translator → RA expression → optimizer → execution plan → evaluation engine → result
```$aec414817$, $a190c5487$List at least four components with one line each; the parse → optimise → evaluate pipeline is what examiners look for.$a190c5487$, null, 2, $a9de6c5a5$adapted$a9de6c5a5$, $ae03cb5c8$pred-14$ae03cb5c8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa45c8843$0f57dc0f-33fc-4c77-978c-eff7f25f1086$aa45c8843$::uuid, $ab0fd2591$The WHERE clause becomes a **selection (σ)** and the SELECT list becomes a **projection (π)**; projection is applied last.

```
π ename, eno, phno, city ( σ eno = 5001 ∧ dno = 32 (EMPLOYEE) )
```

- σ<sub>eno = 5001 ∧ dno = 32</sub>(EMPLOYEE) keeps only the tuples satisfying both conditions (AND → ∧).
- π<sub>ename, eno, phno, city</sub> then keeps only the four required columns.

> **Note:** σ must be applied before π here, because dno is not in the projected list; projecting first would lose dno.$ab0fd2591$, $a1e38c4bf$Write σ inside π and use ∧ for AND; marks are lost if the projection is done first and dno disappears.$a1e38c4bf$, null, 2, $ab4ef782c$written$ab4ef782c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9cd81651$2633b1de-63a1-4716-8e8a-0c14a5570fbd$a9cd81651$::uuid, $a171e0e1f$**3 tables.**

- **E1**(<u>a1</u>, …) and **E2**(<u>b1</u>, …): one table per strong entity set (2 tables).
- **R1 (one-to-many)**: no table of its own; the primary key of the "one" side is added as a foreign key in the table of the "many" side (e.g. E2(<u>b1</u>, …, a1)).
- **R2 (many-to-many)**: always needs its own table R2(<u>a1, b1</u>) whose primary key is the combination of both keys (1 table).

```
E1 + E2 + R2  =  3 tables   (R1 is absorbed into the N-side table)
```$a171e0e1f$, $a0584f38c$Only M:N relationships (and multivalued attributes) force an extra table; 1:1 and 1:N are absorbed as foreign keys. (A GATE question; the answer is 3.)$a0584f38c$, null, 1, $a937b6836$website$a937b6836$, $ae6a35bd7$es25-1b$ae6a35bd7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afe77b3b5$1e0d182d-df6f-47e1-8896-119d7d6b4987$afe77b3b5$::uuid, $a9b08683c$**True.** A **candidate key** is a **minimal super key** (uniquely identifies every tuple and no proper subset does). A relation can have several candidate keys; the designer **chooses one of them** as the **primary key** (it must also be NOT NULL). So every primary key is a candidate key, but not every candidate key is the primary key (the rest are **alternate keys**).

> **Example:** STUDENT(roll\_no, reg\_no, email, name): candidate keys {roll\_no}, {reg\_no}, {email}. Choose **roll\_no** as primary key → reg\_no and email become alternate keys. {roll\_no, name} is a super key but not a candidate key (not minimal), so it can never be the primary key.$a9b08683c$, $a9b346c9b$Say both directions: PK ⊆ candidate keys, but candidate key ⇏ primary key. One example table is enough.$a9b346c9b$, null, 1, $a05e0a1b3$website$a05e0a1b3$, $ae74d0ff0$ea24-1a$ae74d0ff0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac2ecf4ca$884ef19b-385e-4926-870c-b305fb0fad8a$ac2ecf4ca$::uuid, $a3d5d0759$**Assumptions**: each doctor and each employee belongs to exactly one department; a patient registers in one department (registration date stored on the relationship); a doctor treats many patients and a patient may be treated by many doctors; a patient may make several payments (one per discharge); a patient may hold zero or more insurance policies and a policy covers one patient. Surrogate ids (doc\_id, emp\_id, pid, pay\_id) are added as keys.

![ER diagram: hospital management (double line = total participation of PATIENT in Registers)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679379/focus_fox/pyq_answers/dbms/es24-5b-2bbcd1dc7d.png)

*ER diagram: hospital management (double line = total participation of PATIENT in Registers)*

**Relational schema with keys** (PK underlined, FK in italics):

```
DEPARTMENT(deptno, dname)
DOCTOR(doc_id, name, designation, specialization, deptno → DEPARTMENT)
EMPLOYEE(emp_id, ename, ..., deptno → DEPARTMENT)
PATIENT(pid, name, address, age, deptno → DEPARTMENT, reg_date)
TREATS(doc_id, pid)                       -- M:N relationship table
PAYMENT(pay_id, amount, pay_date, discharge_date, pid → PATIENT)
INSURANCE(policyno, type, company, pid → PATIENT)
```$a3d5d0759$, $adbbce45e$Registration "required for all patients" means total participation (double line) of PATIENT. The M:N Treats needs its own table with a composite key. State assumptions in two or three lines; any sensible ones are accepted.$adbbce45e$, $a0648fcde$[{"point": "Entities with attributes and primary keys", "marks": 2}, {"point": "Relationships with cardinality and participation", "marks": 1.5}, {"point": "Assumptions and primary / foreign keys identified", "marks": 1.5}]$a0648fcde$::jsonb, 5, $a5ee61f63$website$a5ee61f63$, $a89c964bc$es24-5b$a89c964bc$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a28267c86$58768f98-4bd4-4ae4-bb61-db49b1cf6a88$a28267c86$::uuid, $a4dd6680c$**Integrity constraints** are rules specified on the database schema that every legal database instance must satisfy. The DBMS checks them on every INSERT, UPDATE and DELETE and rejects (or repairs) changes that violate them, so the data stays accurate and consistent.

![Types of integrity constraints](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679393/focus_fox/pyq_answers/dbms/es25-2b-d2e4ee87ad.png)

*Types of integrity constraints*

1. **Domain constraint**: every value of an attribute must come from its domain (data type, length, range, NOT NULL). Example: **age INT** rejects 'abc'; **name VARCHAR(30) NOT NULL** rejects a NULL name.
2. **Key constraint**: no two tuples may have the same value of a candidate key. Example: **email VARCHAR(50) UNIQUE**: inserting a second student with the same email fails.
3. **Entity integrity**: the primary key can never be NULL (otherwise the tuple cannot be identified). Example: **roll INT PRIMARY KEY**: INSERT INTO Student VALUES (NULL, 'Asha', 20) is rejected.
4. **Referential integrity**: a foreign key value must either be NULL or match an existing primary key value in the referenced table. Example: Enroll(roll) REFERENCES Student(roll); inserting Enroll(999, 'CS20006') when roll 999 does not exist is rejected. Deleting a referenced student is handled by **ON DELETE RESTRICT / CASCADE / SET NULL**.
5. **Check (semantic / general) constraints**: business rules on values. Example: **CHECK (marks BETWEEN 0 AND 100)**, or an ASSERTION across tables.

```
CREATE TABLE Student (
  roll   INT PRIMARY KEY,                    -- entity integrity + key
  name   VARCHAR(30) NOT NULL,               -- domain
  email  VARCHAR(50) UNIQUE,                 -- key (candidate key)
  age    INT CHECK (age >= 17)              -- check
);
CREATE TABLE Enroll (
  roll   INT REFERENCES Student(roll) ON DELETE CASCADE,   -- referential
  course CHAR(8),
  PRIMARY KEY (roll, course)
);
```

| Operation | Can violate |
|---|---|
| INSERT | domain, key, entity, referential (child side) |
| DELETE | referential only (parent row still referenced) |
| UPDATE | all of them (on the changed attribute) |$a4dd6680c$, $a1dca6386$Students often merge entity integrity (PK not NULL) and key constraint (uniqueness): write them separately. For referential integrity always say "FK is NULL or matches an existing PK".$a1dca6386$, $a7040904f$[{"point": "Definition of integrity constraint", "marks": 1}, {"point": "Domain constraint with example", "marks": 0.75}, {"point": "Key and entity integrity with example", "marks": 1.25}, {"point": "Referential integrity with example and delete options", "marks": 1.5}, {"point": "Check / general constraint with SQL example", "marks": 0.5}]$a7040904f$::jsonb, 5, $a076158ee$website$a076158ee$, $a829a1d6a$es25-2b$a829a1d6a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a092f5aac$042ee80b-27ae-4061-a56c-d7980e7089fe$a092f5aac$::uuid, $a5d4595ac$- **Data redundancy and inconsistency**: the same data duplicated in many files, copies disagree after updates.
- **Difficulty in accessing data**: a new program is needed for every new query.
- **Data isolation**: data scattered in files of different formats.
- **Integrity problems**: constraints (balance >= 0) buried in program code, hard to add or change.
- **Atomicity problems**: a crash midway through a transfer leaves partial updates.
- **Concurrent-access anomalies**: no control over simultaneous updates.
- **Security problems**: hard to give each user access to only part of the data.$a5d4595ac$, $aaa70c5fe$Four or five of these with a word of explanation earn the full mark (Korth ch.1 list).$aaa70c5fe$, null, 1, $a07043142$website$a07043142$, $a45f82f01$es24-1c$a45f82f01$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a65b7bd99$27760b42-0dc2-47b8-ab1e-735cfa277b27$a65b7bd99$::uuid, $ae635a565$Schema: CUSTOMER(cust\_num, cust\_name, street, city), DEPOSIT(acc\_num, cust\_num, balance, branch\_name), LOAN(loan\_num, cust\_num, loan\_amt, branch\_name). CUSTOMER and LOAN (or DEPOSIT) share only **cust\_num**, so the natural join ⋈ joins on it.

### (a) Loan details: loan > Rs 10,000 from 'SBI, BBSR'
```
σ loan_amt > 10000 ∧ branch_name = 'SBI, BBSR' (LOAN)
```
(If the customer details are also wanted: CUSTOMER ⋈ σ<sub>loan_amt > 10000 ∧ branch_name = 'SBI, BBSR'</sub>(LOAN).)

### (b) Account number and customer number with balance not more than Rs 50,000
```
π acc_num, cust_num ( σ balance ≤ 50000 (DEPOSIT) )
```

### (c) Customer number as cno and name as cname, customers of Rourkela
```
ρ (cno, cname) ( π cust_num, cust_name ( σ city = 'Rourkela' (CUSTOMER) ) )
```
The rename operator ρ gives the result columns the new names.

### (d) Customers with balance < 20,000 but no loan
```
π cust_num ( σ balance < 20000 (DEPOSIT) )  −  π cust_num (LOAN)
```
Set difference removes every customer who appears in LOAN; both sides have the single attribute cust\_num, so they are union-compatible.

### (e) Customer name, loan number and branch name of customers with a loan at 'SBI, BBSR'
```
π cust_name, loan_num, branch_name ( σ branch_name = 'SBI, BBSR' (CUSTOMER ⋈ LOAN) )
```
Better (smaller intermediate result): π<sub>cust_name, loan_num, branch_name</sub>(CUSTOMER ⋈ σ<sub>branch_name = 'SBI, BBSR'</sub>(LOAN)).$ae635a565$, $a367ef231$Use ρ for the renaming in (c) and set difference (−) for "but not having a loan" in (d); both operands of − must have the same attributes.$a367ef231$, $afca001fb$[{"point": "(a) selection with both conditions", "marks": 1}, {"point": "(b) projection over selection", "marks": 1}, {"point": "(c) rename with ρ", "marks": 1}, {"point": "(d) set difference on cust_num", "marks": 1}, {"point": "(e) join, selection and projection", "marks": 1}]$afca001fb$::jsonb, 5, $aaf1160b5$written$aaf1160b5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a82cab6d3$7ac68c4c-9e04-4004-9124-296f54fbca2d$a82cab6d3$::uuid, $aa34578fe$### (a) Create the tables with key constraints
```sql
CREATE TABLE Borrower (
  id_no  INT PRIMARY KEY,
  name   VARCHAR(30) NOT NULL
);

CREATE TABLE Book (
  book_no         INT PRIMARY KEY,
  title           VARCHAR(60) NOT NULL,
  author          VARCHAR(40),
  borrower_id_no  INT,
  FOREIGN KEY (borrower_id_no) REFERENCES Borrower(id_no)
);
```
borrower\_id\_no is a **foreign key** (NULL = book not issued); name and title are NOT NULL as required.

### (b) Add borrower Amit and issue book 2054 to him
```sql
INSERT INTO Borrower (id_no, name) VALUES (1005, 'Amit');
INSERT INTO Book (book_no, title, author, borrower_id_no)
       VALUES (2054, 'Database System Concepts', 'Korth', 1005);
```
The borrower must be inserted first, otherwise the foreign key is violated.

### (c) Add the column books\_issued
```sql
ALTER TABLE Borrower ADD books_issued INT DEFAULT 0;
```

### (d) Update the number of books issued to Amit
```sql
UPDATE Borrower
SET    books_issued = (SELECT COUNT(*) FROM Book WHERE borrower_id_no = 1005)
WHERE  id_no = 1005;          -- sets it to 1
```

### (e) Amit returns the book: remove the issued record
```sql
DELETE FROM Book
WHERE  book_no = 2054 AND borrower_id_no = 1005;

UPDATE Borrower SET books_issued = books_issued - 1 WHERE id_no = 1005;
```

> **Note:** If the book must stay in the library catalogue, mark it as returned instead: UPDATE Book SET borrower\_id\_no = NULL WHERE book\_no = 2054;$aa34578fe$, $abd108f75$Declare the foreign key from Book to Borrower and insert the parent row (Borrower) before the child row (Book). ALTER TABLE ... ADD is the expected syntax for (c).$abd108f75$, $af3fa2bcd$[{"point": "(a) CREATE TABLE with PK, FK and NOT NULL", "marks": 1.5}, {"point": "(b) two INSERTs in the right order", "marks": 1}, {"point": "(c) ALTER TABLE ADD column", "marks": 0.5}, {"point": "(d) UPDATE books_issued", "marks": 1}, {"point": "(e) DELETE the issued record", "marks": 1}]$af3fa2bcd$::jsonb, 5, $a4bb2f724$written$a4bb2f724$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9dd5d55$c058ae26-8356-4da0-87ad-df9228ddfecc$ae9dd5d55$::uuid, $a0ff1ba35$**Specialization** is a **top-down** process: an entity set is divided into sub-groups (subclasses) that have their own extra attributes or relationships. **Generalization** is the **bottom-up** reverse: several entity sets with common features are combined into one higher-level entity set. Both are drawn with an **ISA** triangle, and the lower-level sets **inherit** all attributes and relationships of the higher-level set.

![Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png)

*Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)*

**Constraints**
- **Disjoint** (entity in at most one subclass) vs **overlapping** (in several).
- **Total** (every superclass entity is in some subclass, double line) vs **partial** (single line).
- **Condition-defined** (by an attribute value, e.g. type = 'savings') vs **user-defined** membership.

> **Example:** Car and Truck generalize to Vehicle(vehicle\_id, price); Vehicle specializes back into Car(max\_speed) and Truck(tonnage).$a0ff1ba35$, $acb16776c$State top-down vs bottom-up and inheritance, and draw an ISA triangle; mentioning the disjoint/total constraints earns the remaining marks.$acb16776c$, null, 2.5, $aa405902e$adapted$aa405902e$, $a88295cab$mid23a-5a$a88295cab$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a30c6a3ca$b3acb58d-3bc7-4042-948b-d8d2a5088454$a30c6a3ca$::uuid, $a75741142$**Data abstraction** hides storage complexity from users through three levels (ANSI/SPARC architecture). Each level is described by a schema, and the DBMS maps requests between levels.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730742/focus_fox/pyq_answers/dbms/mid24-4-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

| Level | Describes | Used by | Significance |
|---|---|---|---|
| **Physical / internal** | **How** data is stored: blocks, record formats, file organisation, indexes, hashing, compression | DBMS, system programmers, DBA tuning | Lets storage be optimised for speed and space |
| **Logical / conceptual** | **What** data is stored and how it is related: all relations, attributes, types, keys, constraints (one schema for the whole DB) | DBA, designers | Single integrated, consistent model of the enterprise; hides physical details |
| **View / external** | Only the part of the DB a user group needs (many views) | End users, application programs | Simplicity and security (hides other data, e.g. salary) |

> **Library example**: physical: Book records in a B+-tree file on ISBN; logical: Book(isbn, title, author\_id), Member(…), Issue(…); views: a member sees "my issued books", the librarian sees "overdue books with fines".

**Data independence** = the capacity to change the schema at one level without having to change the schema at the next higher level.

- **Physical data independence** (between internal and conceptual): change the internal schema, e.g. add an index, reorganise files, move to another disk, and only the conceptual/internal mapping changes; the conceptual schema and programs are untouched. Easier to achieve.
- **Logical data independence** (between conceptual and external): change the conceptual schema, e.g. add an attribute, add or split a relation, and only the external/conceptual mapping (view definitions) changes; existing views and programs keep working. Harder to achieve, because programs depend on the logical structure.$a75741142$, $a69189804$Data independence exists *between* levels; say clearly which mapping absorbs each change.$a69189804$, $a886c8c6d$[{"point": "Three-level diagram with mappings", "marks": 1.5}, {"point": "Significance of physical, logical and view levels", "marks": 1.5}, {"point": "Physical data independence explained with example", "marks": 1}, {"point": "Logical data independence explained with example", "marks": 1}]$a886c8c6d$::jsonb, 5, $ab43f143e$website$ab43f143e$, $aa35c335d$mid24-4$aa35c335d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a27589301$949a85d3-1b4d-4d86-bb81-3bfa8466f871$a27589301$::uuid, $a3d3a7583$A **data model** is a collection of conceptual tools for describing **data, relationships between data, data semantics and consistency constraints**. It gives the structure in which a database is designed and implemented.

| Category | Model | Structure |
|---|---|---|
| Conceptual (high level) | **Entity-Relationship** | Entities, attributes, relationships (ER diagram) |
| Representational | **Relational** | Tables of tuples linked by key values |
| Representational | **Hierarchical** | Records in a tree (one parent per child) |
| Representational | **Network** | Records in a graph of owner-member sets |
| Representational | **Object-oriented / object-relational** | Objects with attributes, methods, inheritance |
| Semi-structured | **XML / JSON** | Self-describing, schema may vary per item |
| Physical (low level) | Record formats, indexes, access paths | How data is stored on disk |

The relational model is the most widely used today because it is simple, declarative (SQL) and gives data independence.$a3d3a7583$, $a19683fd2$Give the definition first, then name the models with one-line structures; a small table is enough for full marks.$a19683fd2$, null, 2, $aa21e0e95$adapted$aa21e0e95$, $a0e845e66$pred-22$a0e845e66$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aca248853$0478be89-c78f-4177-83ff-8bfdf876fbde$aca248853$::uuid, $aacd38843$**Justified (with the right reading).** For **2NF and 3NF** there is **always** a decomposition that is both **lossless-join and dependency-preserving**: the **3NF synthesis algorithm** (Bernstein) builds one relation for each FD of a **minimal cover** (plus one relation containing a candidate key), so every FD is checked inside a single relation. Since every 3NF relation is also in 2NF, the same holds for 2NF. **BCNF cannot guarantee this.**

> **Example:** R(A, B, C) with AB → C and C → B. Keys: AB, AC; B is prime, so R is already in **3NF** and both FDs are preserved. BCNF would force the split R1(C, B), R2(A, C), which loses AB → C (it can be checked only after a join).

> **Note:** An arbitrary, careless 3NF decomposition can still lose an FD; the guarantee is for the synthesis method, i.e. a dependency-preserving 3NF decomposition always exists.$aacd38843$, $a4c887857$Say "3NF synthesis always gives lossless + dependency-preserving, BCNF may not" and back it with the AB → C, C → B example.$a4c887857$, null, 2, $a6e2efe95$written$a6e2efe95$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5aba8096$31da556e-6a84-4f10-a87a-d5594dd62a95$a5aba8096$::uuid, $ac365d778$A **NULL** is a special marker meaning that a value is **unknown, not applicable or missing**. It is **not** zero or an empty string.

**Importance**
- Lets a tuple be stored even when some values are not yet known (e.g. phone not given).
- Represents "not applicable" values (e.g. a student's spouse\_name).
- A **foreign key may be NULL** to show "no related tuple" (e.g. an employee not yet assigned a department).
- SQL treats it specially: comparisons with NULL give **UNKNOWN** (three-valued logic), it is tested with **IS NULL / IS NOT NULL**, and aggregates (SUM, AVG, COUNT(col)) ignore NULLs. A **primary key can never be NULL** (entity integrity).

> **Example:** EMP(eid, name, dno, commission): (101, 'Ravi', NULL, NULL) means Ravi's department is not yet assigned and commission does not apply. SELECT name FROM EMP WHERE dno IS NULL; finds him, but WHERE dno = NULL returns nothing.$ac365d778$, $a003a9f37$Give the three meanings of NULL and show IS NULL in an example; mention that the primary key cannot be NULL.$a003a9f37$, null, 2, $a1ec32bff$written$a1ec32bff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa3b8fcbf$13a6ceb6-b255-4c82-9694-0841d516f18a$aa3b8fcbf$::uuid, $a40276a4f$| Database (system) analyst | Database administrator (DBA) |
|---|---|
| Studies the **requirements** of end users and the organisation | Has **central control** over the data and programs of the running DBMS |
| Identifies the data to be stored, designs the conceptual/logical schema and specifies transactions (canned queries) | Defines the schema and storage structure, grants/revokes **authorization**, monitors performance |
| Works mainly **before / during development** (analysis and design) | Works **after installation** (day-to-day operation and maintenance) |
| Interacts with users and application programmers | Handles **backup and recovery**, security, tuning, routine maintenance |
| e.g. writes the requirement spec and ER design of a library DB | e.g. creates users, indexes, schedules backups of the library DB |$a40276a4f$, $aacf0728f$Contrast design/requirements (analyst) with control/administration (DBA); four rows in a table are enough.$aacf0728f$, null, 2, $a9d02022e$written$a9d02022e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ec3dc47$145cfc80-7b9f-4d48-8d65-6a30c88ea516$a8ec3dc47$::uuid, $a7909c6eb$**Redundancy in tuples** (the same fact stored in many tuples, e.g. dept name and location repeated for every employee in EMP\_DEPT):
- **Wasted storage**.
- **Update anomaly**: changing a department's location requires updating every tuple; missing one creates inconsistency.
- **Insertion anomaly**: a new department with no employees cannot be stored (the key eid would be NULL).
- **Deletion anomaly**: deleting the last employee of a department loses the department's details.

**Many NULL values in tuples** (attributes that do not apply to most tuples):
- **Wasted storage** at the physical level.
- **Ambiguous meaning**: NULL may mean "not applicable", "unknown" or "exists but not recorded".
- **Problems in queries**: joins on NULL attributes do not match, and COUNT/SUM/AVG behave unexpectedly because NULLs are ignored.

Remedy: **normalise** (decompose) the relation, and move rarely applicable attributes into a separate relation.$a7909c6eb$, $a0669edf1$Name all three anomalies for redundancy, and storage + ambiguity + join/aggregate problems for NULLs (Navathe's informal design guidelines 2 and 3).$a0669edf1$, null, 2, $a593821e1$written$a593821e1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a972d4ef5$7eac848e-565b-4109-960e-b3b373511d44$a972d4ef5$::uuid, $a49d48166$A **super key** is any set of attributes that uniquely identifies tuples; a **candidate key** is a super key that is **minimal** (no proper subset is a super key). So a candidate key is by definition a super key, but a super key may contain extra attributes.

```
STUDENT(roll, name, phone):  {roll} is a candidate key and a super key.
{roll, name} is a super key (still unique) but NOT a candidate key, because its subset {roll} is already a super key.
```$a49d48166$, $ab87f12ef$The key word is "minimal"; show one super key that is not minimal.$ab87f12ef$, null, 1, $a4d658fce$website$a4d658fce$, $a57300cbc$es24-1e$a57300cbc$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aafe96831$db88ea30-7e6c-4231-9b80-428b9bc64433$aafe96831$::uuid, $afb8b0674$F = {A → BC, E → CF, B → E, CD → EF}. Start from {A, B} and keep adding right sides of FDs whose left side is already in the set.

```
{A, B}
A → BC     ⇒ {A, B, C}
B → E      ⇒ {A, B, C, E}
E → CF     ⇒ {A, B, C, E, F}
CD → EF    D ∉ set, not applicable
no further change
```

**{A, B}⁺ = {A, B, C, E, F}**

Since D is missing, {A, B} is **not** a super key of R (the candidate key is AD).$afb8b0674$, $ad4cbe7c9$Show each step with the FD used; note that D never appears on a right side, so it can never enter the closure.$ad4cbe7c9$, null, 2, $ae7e3ea54$adapted$ae7e3ea54$, $a06660bab$rdb21-11-v3$a06660bab$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1343af83$0285884c-e7cf-47cc-82e7-a3c2c1e9886e$a1343af83$::uuid, $ad70ba91d$```
Minimum = 0        no tuple of A matches any tuple of B on the common attributes
Maximum = M × N    every tuple of A matches every tuple of B (all have the same common value),
                    or A and B have no common attribute (natural join = Cartesian product)
```

Special case: if the common attribute is a key of B and a NOT NULL foreign key in A, the result has exactly M tuples.$ad70ba91d$, null, null, 1, $a743b54f1$website$a743b54f1$, $a1feea466$ea22-1j$a1feea466$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9532b28b$861f2ce3-f7ae-4bf1-9a8e-f24b50a59bc1$a9532b28b$::uuid, $ae34832cf$**False.** A transaction enters the **partially committed** state after its **last statement** has executed, but its updates may still be only in main-memory buffers. It moves to **committed** only after the commit work succeeds (log records, including ⟨T commit⟩, are forced to stable storage and any final checks pass).

If a **failure** occurs in between (system crash, disk/log write failure, deferred integrity check or concurrency-control validation fails), the transaction goes to the **failed** state, is rolled back and becomes **aborted**.

```
active → partially committed → committed → terminated
               ↓
             failed → aborted
```

So from partially committed there are **two** possible exits, committed or failed.$ae34832cf$, $afc5e1792$Draw the state diagram and show the partially committed → failed edge; give one reason (crash before the commit log record is written).$afc5e1792$, null, 2, $a2d372409$adapted$a2d372409$, $a67efa5c9$ea24-1j$a67efa5c9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aacda99e1$698511d4-0d3b-4fba-98ee-0bb6863e5832$aacda99e1$::uuid, $ac07a9296$A **multivalued attribute** can hold **more than one value** for the same entity (e.g. an employee may have several phone numbers). In an ER diagram it is drawn as a **double ellipse** and written {phone\_no}.

![Entity set EMPLOYEE with the multivalued attribute phone_no](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679301/focus_fox/pyq_answers/dbms/698511d4-1.png)

*Entity set EMPLOYEE with the multivalued attribute phone\_no*

**Translation to relations**: a multivalued attribute becomes a **separate relation** containing the key of the entity plus the attribute; the key of the new relation is both together.

```
EMPLOYEE(emp_id, name)                    PK: emp_id
EMP_PHONE(emp_id, phone_no)               PK: (emp_id, phone_no)
                                          FK: emp_id → EMPLOYEE
```$ac07a9296$, $a79d6cf35$Use the double ellipse and put the multivalued attribute in its own table with a composite key; leaving it in EMPLOYEE violates 1NF.$a79d6cf35$, null, 2, $ad8e94f61$written$ad8e94f61$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39903ca3$e7996481-1977-4e4e-b0ce-9faa66294f5f$a39903ca3$::uuid, $a15007719$| Serial schedule | Concurrent (non-serial) schedule |
|---|---|
| Transactions execute **one after another**; all operations of one finish before the next starts | Operations of different transactions are **interleaved** |
| Always **consistent** (correct) | May be inconsistent; correct only if **serializable** |
| Poor CPU / disk utilisation, high waiting time | Better throughput and response time |
| No concurrency control needed | Needs concurrency control (locking, timestamps) |
| n transactions give n! serial schedules | Many more possible orders |

**Example**: T<sub>1</sub> transfers 50 from A to B; T<sub>2</sub> reads A.

```
Serial (T1 then T2):  R1(A) W1(A) R1(B) W1(B) R2(A)
Concurrent:           R1(A) W1(A) R2(A) R1(B) W1(B)
```

In the concurrent schedule T<sub>2</sub> runs while T<sub>1</sub> is still active; it is equivalent to the serial order T<sub>1</sub> → T<sub>2</sub>, so it is serializable.$a15007719$, $a5ab013ce$Give one serial and one interleaved schedule of the same two transactions and say that a concurrent schedule is correct only if serializable.$a5ab013ce$, null, 2, $abfdc9eb0$written$abfdc9eb0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af74abe41$bd87e946-d430-4d7e-a5fe-318f4dfb744d$af74abe41$::uuid, $ab6a1fa06$Let F = Faculty, De = Dean, Dp = Department, C = Chairperson, P = Professor, Rk = Rank, S = Student.

> **Note:** The FD list is read as: F → De, De → F, Dp → C, P → Rk C, Dp → F, S → Dp F De, P Rk → Dp F.

**Step 1: canonical (minimal) cover**

```
Split RHS:  F→De, De→F, Dp→C, P→Rk, P→C, Dp→F,
            S→Dp, S→F, S→De, PRk→Dp, PRk→F
Left-reduce: PRk→Dp  →  P→Dp   (Rk extraneous: P→Rk)
             PRk→F   →  P→F
Remove redundant FDs:
  P→C   (P→Dp, Dp→C)          S→F  (S→Dp, Dp→F)
  S→De  (S→Dp→F→De)           P→F  (P→Dp, Dp→F)
Fc = { F→De, De→F, Dp→C, Dp→F, P→Rk, P→Dp, S→Dp }
```

**Step 2: candidate key**: P and S never appear on a right side.

```
{P, S}⁺ = P S Rk Dp C F De = all 7 attributes   ⇒ key = {Professor, Student}
```

**Step 3: one relation per left side of Fc** (F→De and De→F give the same relation)

| Relation | FDs | Key |
|---|---|---|
| R1(<u>Faculty</u>, Dean) | F → De, De → F | Faculty (Dean is also a key) |
| R2(<u>Department</u>, Chairperson, Faculty) | Dp → C, Dp → F | Department |
| R3(<u>Professor</u>, Rank, Department) | P → Rk, P → Dp | Professor |
| R4(<u>Student</u>, Department) | S → Dp | Student |
| R5(<u>Professor, Student</u>) | (key relation) | Professor, Student |

**Step 4**: no relation contains a candidate key of R, so R5 is added (done above); no relation is a subset of another.

Every FD of Fc lies inside one relation ⇒ **dependency preserving**; R5 holds the key ⇒ **lossless join**; each relation has only FDs whose left side is a key ⇒ every relation is in **3NF** (in fact BCNF).$ab6a1fa06$, $a731f3b98$Find the minimal cover before grouping, and do not forget the extra relation holding the candidate key {Professor, Student}; without it the decomposition is not lossless.$a731f3b98$, $a6c2d8a3e$[{"point": "Minimal cover with extraneous / redundant FDs removed", "marks": 1.5}, {"point": "Candidate key {Professor, Student}", "marks": 1}, {"point": "Relations formed from the cover", "marks": 1.5}, {"point": "Key relation added; lossless and dependency preserving stated", "marks": 1}]$a6c2d8a3e$::jsonb, 5, $a7b05e5b0$written$a7b05e5b0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae2f6bbde$a45b9495-a1f1-4ff9-96b5-5d56449c087a$ae2f6bbde$::uuid, $a8f4b55b0$**Composite key**: a **key** made of **two or more attributes** that together identify an entity/tuple uniquely, while no single one of them does. It is a concept of **identification**.

**Composite attribute**: a **single attribute** that can be divided into smaller meaningful sub-parts (name → first\_name, last\_name; address → street, city, pin). It is a concept of **attribute structure**.

| Composite key | Composite attribute |
|---|---|
| Several attributes jointly form the key | One attribute made of sub-attributes |
| About uniqueness | About structure of a value |
| ER: **each** attribute of the key is underlined | ER: ellipse connected to its component ellipses |
| Table: several columns form the PRIMARY KEY | Table: one column per component (flattened) |
| e.g. SECTION(<u>course\_id, sec\_no</u>, room) | e.g. name(first\_name, last\_name) |

**Multivalued attribute**: an attribute that can have several values for one entity (a student's phone numbers); drawn as a **double ellipse**, mapped to a separate table.

![Chen notation: composite attribute name, multivalued attribute phone, composite key {course_id, sec_no}](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679309/focus_fox/pyq_answers/dbms/a45b9495-1.png)

*Chen notation: composite attribute name, multivalued attribute phone, composite key {course\_id, sec\_no}*

**Mapping to relations**

```
STUDENT(roll, first_name, last_name)          composite attribute flattened
STUDENT_PHONE(roll, phone)                    multivalued → new table, PK (roll, phone)
SECTION(course_id, sec_no, room)              composite key: PK (course_id, sec_no)
```$a8f4b55b0$, $a214441af$Draw all three in one ER diagram: underline every attribute of the composite key, branch the composite attribute into sub-ellipses, and use a double ellipse for the multivalued one.$a214441af$, $aebb9fa27$[{"point": "Composite key vs composite attribute: definitions and differences", "marks": 2}, {"point": "ER notation for composite key, composite attribute and multivalued attribute", "marks": 1.5}, {"point": "Illustrative ER diagram / example with mapping", "marks": 1.5}]$aebb9fa27$::jsonb, 5, $aa85884ad$adapted$aa85884ad$, $a31fd5f31$pred-01$a31fd5f31$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a01e4097c$60f1c7f4-032b-476d-9643-04fbc1497ebb$a01e4097c$::uuid, $addc3764b$### (i) ER diagram

**Assumptions**

- An organization conducts one fest per session, so over the years it has many fests: Organization 1 : N Annual\_Fest, with *session* stored on the fest.
- A person may attend many fests and a fest has many visitors: Attends is M : N.
- "Either ... or" means the specialization of Person is **disjoint**; it is taken as partial (visitors who are none of the three may exist).
- One employee (or staff) manages many students; a student has at most one employee manager and one staff manager (1 : N).
- Each event is managed by one student; a student may manage several events (1 : N).
- Reward has no key of its own (reward\_name repeats across events): **weak entity** owned by Event, partial key reward\_name.
- contact is **multivalued**.

![ER diagram: organizations, annual fests, persons (Employee / Student / Staff), events and rewards. Notation: rectangle = entity (attributes listed, underlined = key, {a} = multivalued, a() = derived), double rectangle = weak entity, diamond = relationship (double diamond = identifying), double line = total participation, 1/N/M = mapping cardinality.](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679464/focus_fox/pyq_answers/dbms/rdb23-2a-cafec35f4a.png)

*ER diagram: organizations, annual fests, persons (Employee / Student / Staff), events and rewards. Notation: rectangle = entity (attributes listed, underlined = key, {a} = multivalued, a() = derived), double rectangle = weak entity, diamond = relationship (double diamond = identifying), double line = total participation, 1/N/M = mapping cardinality.*

### (ii) Relational schemas (PK underlined, FK → referenced table)

| Relation | Mapping rule |
|---|---|
| ORGANIZATION(<u>org\_id</u>, org\_name, domain) | Strong entity |
| ANNUAL\_FEST(<u>fest\_id</u>, fest\_name, budget, theme, session, org\_id → ORGANIZATION) | Entity + 1:N Conducts (FK on N side); UNIQUE(org\_id, session) |
| PERSON(<u>pr\_id</u>, pr\_name, age) | Superclass entity |
| PERSON\_CONTACT(<u>pr\_id, contact</u>) | Multivalued attribute; pr\_id → PERSON |
| EMPLOYEE(<u>pr\_id</u>, salary) | Subclass: key of superclass, pr\_id → PERSON |
| STAFF(<u>pr\_id</u>, working\_hours) | Subclass, pr\_id → PERSON |
| STUDENT(<u>pr\_id</u>, cgpa, emp\_mgr → EMPLOYEE, staff\_mgr → STAFF) | Subclass + two 1:N "manages" as FKs |
| ATTENDS(<u>pr\_id, fest\_id</u>) | M:N relationship |
| EVENT(<u>event\_id</u>, event\_name, category, fest\_id → ANNUAL\_FEST, mgr\_pr\_id → STUDENT) | Entity + 1:N Contains + 1:N Ev\_Manager |
| PARTICIPATES(<u>pr\_id, event\_id</u>) | M:N relationship; pr\_id → STUDENT |
| REWARD(<u>event\_id, reward\_name</u>, prize) | Weak entity: owner key + partial key; event\_id → EVENT ON DELETE CASCADE |

```
11 relations: 1:N relationships are absorbed as foreign keys on the N side;
M:N relationships (Attends, Participates) and the multivalued attribute (contact)
get their own tables; the weak entity's key = owner key + partial key.
```$addc3764b$, $afff80eec$Reward is the weak entity (key = event\_id + reward\_name) and contact needs its own table. Map the ISA with one table per subclass holding the superclass key, and absorb every 1:N relationship as a foreign key.$afff80eec$, $a4156e3e2$[{"point": "Entities with keys, multivalued contact and specialization of Person", "marks": 2.5}, {"point": "Weak entity Reward and relationships with cardinality/participation, assumptions", "marks": 2.5}, {"point": "Entity, subclass and multivalued-attribute tables", "marks": 2}, {"point": "Relationship tables / FKs and weak entity table with correct keys", "marks": 3}]$a4156e3e2$::jsonb, 10, $a170d03f1$adapted$a170d03f1$, $a96f89d24$rdb23-2a$a96f89d24$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a183efeac$15f43f50-322d-4a77-997c-aee3d971653f$a183efeac$::uuid, $a3d538f7a$F = {A → BC, AB → D, A → D, B → CE, C → E, B → C, A → DE}

**Step 1: single attribute on the right side (remove duplicates)**
```
A→B, A→C, AB→D, A→D, B→C, B→E, C→E, A→E
```

**Step 2: extraneous attributes on the left side**
```
AB → D :  {A}⁺ = A B C D E ∋ D  ⇒ B is extraneous ⇒ A → D (already present)
```

**Step 3: remove redundant FDs** (an FD is redundant if its RHS is in the closure of its LHS under the remaining FDs)

| FD | Closure of LHS without it | Redundant? |
|---|---|---|
| A → C | {A}⁺ = A B D C E (A→B, B→C) | Yes |
| A → E | {A}⁺ = A B D C E (B→E) | Yes |
| B → E | {B}⁺ = B C E (B→C, C→E) | Yes |
| A → B | {A}⁺ = A D | No |
| A → D | {A}⁺ = A B C E | No |
| B → C | {B}⁺ = B | No |
| C → E | {C}⁺ = C | No |

**Step 4: combine FDs with the same left side**

```
Canonical cover Fc = { A → BD,  B → C,  C → E }
```

Check: under Fc, {A}⁺ = ABCDE and {B}⁺ = BCE, so every original FD (A→BC, AB→D, A→D, B→CE, C→E, B→C, A→DE) is implied; Fc ≡ F.$a3d538f7a$, $a59fb9308$Split the right sides first, remove extraneous left-side attributes (AB → D becomes A → D), then drop redundant FDs one at a time and finally merge A → B and A → D.$a59fb9308$, $a1e0f8f96$[{"point": "Right sides split into single attributes", "marks": 1}, {"point": "Extraneous B in AB → D found", "marks": 1}, {"point": "Redundant FDs A→C, A→E, B→E removed with closures", "marks": 2}, {"point": "Final canonical cover {A→BD, B→C, C→E}", "marks": 1}]$a1e0f8f96$::jsonb, 5, $af971ea09$written$af971ea09$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8f8483d1$96075df1-ae59-4711-9fca-627af09db1e1$a8f8483d1$::uuid, $af981d384$A binary decomposition {R1, R2} is **lossless** iff (1) R1 ∪ R2 = R, (2) R1 ∩ R2 ≠ ∅, and (3) R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺ (the common attributes form a super key of one part).

1. **Union**: {Z,P,Q} ∪ {X,Y,W,P,Q} = {X,Y,W,Z,P,Q} = R ✓
2. **Intersection**: R1 ∩ R2 = {P, Q} ≠ ∅ ✓
3. **Closure of the common attributes**:
   ```
   {P,Q}⁺ = {P, Q}
          PQ → Z      ⇒ {P, Q, Z}
          (XY → W, XW → P, XY → Q not applicable: X ∉ closure)
   {P,Q}⁺ = {P, Q, Z} ⊇ R1 = {Z, P, Q}
   ```
4. So PQ → R1 (PQ is a key of R1) ✓

**The decomposition is lossless (non-additive).**

> **Example:** Intuition: in R1 each (P,Q) pair has exactly one Z, so joining R2 back with R1 on (P,Q) attaches exactly one Z to each R2 tuple and creates no spurious tuples.$af981d384$, null, $a96f60ea3$[{"point": "Lossless-join condition stated", "marks": 1}, {"point": "Common attributes PQ and closure {P,Q}⁺ computed", "marks": 1}, {"point": "Conclusion: PQ → R1, lossless", "marks": 1}]$a96f60ea3$::jsonb, 3, $ab41171f2$website$ab41171f2$, $ab43da9d7$ea22-6a$ab43da9d7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afa72eeb0$6235c99f-ab3a-44ad-a58e-746a685179be$afa72eeb0$::uuid, $a418a4eef$Employee(empno, name, office, age), Books(isbn, title, authors, publisher), Loan(empno, isbn, date). Books and Loan share only **isbn**.

**Relational algebra**
```
π title ( σ authors = 'Korth' (Books)  ⋈  σ date = '01-APR-2016' (Loan) )
```

**Tuple relational calculus**
```
{ t | ∃ b ∈ Books ( ∃ l ∈ Loan ( b.isbn = l.isbn ∧ b.authors = 'Korth'
                                ∧ l.date = '01-APR-2016' ∧ t.title = b.title ) ) }
```

**Domain relational calculus**
```
{ ⟨ti⟩ | ∃ i, a, p ( ⟨i, ti, a, p⟩ ∈ Books ∧ a = 'Korth'
                     ∧ ∃ e, d ( ⟨e, i, d⟩ ∈ Loan ∧ d = '01-APR-2016' ) ) }
```
(the shared variable i makes the join on isbn)

**SQL**
```sql
SELECT DISTINCT B.title
FROM   Books B JOIN Loan L ON B.isbn = L.isbn
WHERE  B.authors = 'Korth'
  AND  L."date" = DATE '2016-04-01';
```

> **Note:** If a book can have several authors stored in one column, use B.authors LIKE '%Korth%'. "date" is a reserved word in SQL, hence the quotes.$a418a4eef$, $a4676f79e$Write all four forms; in DRC the join is shown by reusing the same domain variable for isbn. Do not forget DISTINCT in SQL, since RA projection removes duplicates.$a4676f79e$, $a53950afe$[{"point": "Relational algebra", "marks": 1.25}, {"point": "Tuple relational calculus", "marks": 1.25}, {"point": "Domain relational calculus", "marks": 1.25}, {"point": "SQL", "marks": 1.25}]$a53950afe$::jsonb, 5, $a1fb2aee0$written$a1fb2aee0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8fa28702$6e46dcbd-dfbb-4737-b740-93ecd63a6278$a8fa28702$::uuid, $a53dfade5$Employee(empno, name, office, age), Books(isbn, title, authors, publisher), Loan(empno, isbn, date). Employee ⋈ Loan joins on **empno**, Loan ⋈ Books on **isbn**.

**Relational algebra**
```
π name ( Employee ⋈ Loan ⋈ σ title = 'Database' ∧ publisher = 'TMH' (Books) )
```

**Tuple relational calculus**
```
{ t | ∃ e ∈ Employee ( ∃ l ∈ Loan ( ∃ b ∈ Books (
        e.empno = l.empno ∧ l.isbn = b.isbn ∧ b.title = 'Database'
        ∧ b.publisher = 'TMH' ∧ t.name = e.name ) ) ) }
```

**Domain relational calculus**
```
{ ⟨n⟩ | ∃ e, o, g ( ⟨e, n, o, g⟩ ∈ Employee
         ∧ ∃ i, d ( ⟨e, i, d⟩ ∈ Loan
         ∧ ∃ ti, a, p ( ⟨i, ti, a, p⟩ ∈ Books ∧ ti = 'Database' ∧ p = 'TMH' ) ) ) }
```

**SQL**
```sql
SELECT DISTINCT E.name
FROM   Employee E
       JOIN Loan  L ON E.empno = L.empno
       JOIN Books B ON L.isbn  = B.isbn
WHERE  B.title = 'Database'
  AND  B.publisher = 'TMH';
```

> **Note:** If "a Database book" means any book on databases, replace the title condition by title LIKE '%Database%'.$a53dfade5$, $a234b15fa$Join all three relations (Employee–Loan on empno, Loan–Books on isbn) and apply σ on Books before joining; in DRC reuse the variables e and i to express the joins.$a234b15fa$, $a5a2752cb$[{"point": "Relational algebra", "marks": 1.25}, {"point": "Tuple relational calculus", "marks": 1.25}, {"point": "Domain relational calculus", "marks": 1.25}, {"point": "SQL", "marks": 1.25}]$a5a2752cb$::jsonb, 5, $abd5914a3$written$abd5914a3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9c2b8604$5385e4f5-de2e-4854-8c7d-1526f6a9d135$a9c2b8604$::uuid, $ab4ca40aa$**Order m = 5** (maximum children per node):

```
max keys per node = m − 1 = 4
min keys per non-root node = ⌈m/2⌉ − 1 = 2
Overflow (5 keys) → split: median (3rd key) moves up, 2 keys stay left, 2 go right
```

**Insertion**

1. Insert 15, 27, 56, 35 → one node, kept sorted: **[15 27 35 56]** (full).
2. Insert 45 → [15 27 35 45 56] overflows. Median **35** moves up to a new root; leaves [15 27] and [45 56].
3. Insert 87 → [45 56 87]; insert 76 → [45 56 76 87] (full).
4. Insert 7 → [7 15 27]; insert 22 → [7 15 22 27] (full).
5. Insert 72 → right leaf [45 56 72 76 87] overflows. Median **72** moves up: root [35 72].
   ![After inserting 72: root (35 72), leaves (7 15 22 27) (45 56) (76 87)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679296/focus_fox/pyq_answers/dbms/5385e4f5-1.png)
   *After inserting 72: root [35 72], leaves [7 15 22 27] [45 56] [76 87]*
6. Insert 20 → left leaf [7 15 20 22 27] overflows. Median **20** moves up: root [20 35 72].

![Final B-tree of order 5 after all insertions](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679297/focus_fox/pyq_answers/dbms/5385e4f5-2.png)

*Final B-tree of order 5 after all insertions*

**Delete 76**

76 is in leaf [76 87]; removing it leaves [87] with 1 key < minimum 2 → **underflow**. Its only sibling [45 56] has exactly the minimum (2 keys), so borrowing is not possible → **merge**: sibling + separator **72** from the parent + [87] → [45 56 72 87] (4 keys, allowed). The root loses 72 → [20 35].

![B-tree after deleting 76: the leaf merges with its sibling and 72 comes down](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679299/focus_fox/pyq_answers/dbms/5385e4f5-3.png)

*B-tree after deleting 76: the leaf merges with its sibling and 72 comes down*

```
Final: root [20 | 35];  leaves [7 15]  [22 27]  [45 56 72 87]
```$ab4ca40aa$, $a83ebaf47$In a B-tree the median moves up (it is not copied into a leaf). On underflow try borrowing first; here the sibling has only the minimum, so merge with the separator 72.$a83ebaf47$, $a10965f5c$[{"point": "Order 5 → max 4, min 2 keys, split rule", "marks": 0.5}, {"point": "Splits at 45, 72 and 20 shown", "marks": 1.5}, {"point": "Correct final tree [20 35 72] / [7 15] [22 27] [45 56] [76 87]", "marks": 1}, {"point": "Delete 76: underflow, merge with 72 → [20 35] / [7 15] [22 27] [45 56 72 87]", "marks": 2}]$a10965f5c$::jsonb, 5, $a2c3a5a92$adapted$a2c3a5a92$, $a5018fdbc$es25-2a$a5018fdbc$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2777c375$795d63b6-3bb1-45ec-bf32-c982a1afb8cc$a2777c375$::uuid, $a7cd215ad$An **index** is an auxiliary file of (search-key, pointer) entries that speeds up access to records. With Elmasri & Navathe terminology:

| | Primary index | Clustering index | Secondary index |
|---|---|---|---|
| Data file ordered on the index field? | **Yes** | **Yes** | **No** |
| Index field | Ordering **key** field (unique) | Ordering **non-key** field (duplicates) | Any other field (key or non-key) |
| Entries | One per **data block** (block anchor) | One per **distinct value** (points to first block with it) | One per **record** (or per value with a block of pointers) |
| Dense / sparse | Sparse | Sparse | **Dense** |
| How many per file | One (excludes clustering) | One (excludes primary) | Many |
| Example (EMPLOYEE file) | File sorted on emp\_id, index on emp\_id | File sorted on dept\_no, index on dept\_no | Index on phone or on city of the same file |

**Primary index**: the file is sorted on emp\_id; the index holds the first emp\_id of every block, e.g. (101 → block 1), (151 → block 2). To find 160, search the index for the largest key ≤ 160 (151) and read block 2.

**Clustering index**: the file is sorted on dept\_no, many employees per department; entries (10 → block 1), (20 → block 3), ...; all records of dept 20 are found in consecutive blocks starting at block 3.

**Secondary index**: the file is not ordered on city, so an entry is needed for every record (or every city with a list of record pointers), e.g. ('BBSR' → r3, r8, r15). It gives fast lookup on a non-ordering field but is larger and slower than a primary index for range scans.

> **Note:** Silberschatz calls both primary and clustering indexes "primary (clustering) indexes" and the third kind a "secondary (non-clustering) index".$a7cd215ad$, $a0788e21e$The key distinction is whether the data file is physically ordered on the indexed field and whether that field is unique; state sparse vs dense and that a file can have only one primary or clustering index.$a0788e21e$, $ab0a5be79$[{"point": "Primary index with example", "marks": 1.5}, {"point": "Clustering index with example", "marks": 1.5}, {"point": "Secondary index (dense) with example", "marks": 1.5}, {"point": "Comparison / at most one ordering index", "marks": 0.5}]$ab0a5be79$::jsonb, 5, $a280bdee0$adapted$a280bdee0$, $a083fc604$imp-s4$a083fc604$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa2a8b445$e1703584-11f5-4257-8726-fb4c0e45eca1$aa2a8b445$::uuid, $ab4dca7c1$**Rules of conflict serializability**

Two operations **conflict** if they (1) belong to **different transactions**, (2) access the **same data item**, and (3) **at least one is a write**: R–W, W–R and W–W conflict; R–R does not. A schedule is **conflict serializable** if it can be turned into a serial schedule by swapping adjacent **non-conflicting** operations. Test: draw the **precedence graph** (edge T<sub>i</sub> → T<sub>j</sub> if an operation of T<sub>i</sub> conflicts with a later operation of T<sub>j</sub>); the schedule is conflict serializable **iff the graph has no cycle**.

**Given schedule**

| Step | T<sub>1</sub> | T<sub>2</sub> |
|---|---|---|
| 1 | R(A) | |
| 2 | | R(A) |
| 3 | W(A) | |
| 4 | | W(A) |
| 5 | R(B) | |
| 6 | | R(B) |
| 7 | | W(B) |
| 8 | W(B) | |

**Conflicting pairs**

| Pair (earlier → later) | Type | Edge |
|---|---|---|
| R1(A) (1) → W2(A) (4) | R–W | T<sub>1</sub> → T<sub>2</sub> |
| W1(A) (3) → W2(A) (4) | W–W | T<sub>1</sub> → T<sub>2</sub> |
| R1(B) (5) → W2(B) (7) | R–W | T<sub>1</sub> → T<sub>2</sub> |
| R2(A) (2) → W1(A) (3) | R–W | T<sub>2</sub> → T<sub>1</sub> |
| R2(B) (6) → W1(B) (8) | R–W | T<sub>2</sub> → T<sub>1</sub> |
| W2(B) (7) → W1(B) (8) | W–W | T<sub>2</sub> → T<sub>1</sub> |

![Precedence graph: edges in both directions form a cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730700/focus_fox/pyq_answers/dbms/e1703584-1.png)

*Precedence graph: edges in both directions form a cycle*

The graph has the cycle **T<sub>1</sub> → T<sub>2</sub> → T<sub>1</sub>**, so the schedule is **not conflict serializable** (it is equivalent to neither T<sub>1</sub>T<sub>2</sub> nor T<sub>2</sub>T<sub>1</sub>). It is a lost-update situation: T<sub>2</sub>'s write of A overwrites T<sub>1</sub>'s, and T<sub>1</sub>'s write of B overwrites T<sub>2</sub>'s.$ab4dca7c1$, $aaaecaf64$List every conflicting pair with its edge, then look for a cycle; one edge each way is enough to prove non-serializability.$aaaecaf64$, $aeaf4789e$[{"point": "Conflict rules and precedence-graph test stated", "marks": 1.5}, {"point": "Conflicting pairs identified", "marks": 1.5}, {"point": "Precedence graph drawn", "marks": 1}, {"point": "Conclusion: cycle, not conflict serializable", "marks": 1}]$aeaf4789e$::jsonb, 5, $a95b4a19d$written$a95b4a19d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d0f740f$f7856d91-564e-4771-8e09-b59b1c9bfd5c$a5d0f740f$::uuid, $ae846edea$Both are **log-based recovery** schemes; they differ in **when** the updates of a transaction reach the database on disk.

**Deferred database modification**: all writes are recorded only in the log; the database is updated **after the transaction partially commits** (commit record written).
- Log record: ⟨T<sub>i</sub>, X, new value⟩ (no old value needed).
- Recovery: **REDO** every transaction whose ⟨T<sub>i</sub> start⟩ and ⟨T<sub>i</sub> commit⟩ are both in the log; transactions without commit are simply ignored. **No UNDO** is needed.

**Immediate database modification**: updates may be written to the database **while the transaction is still active** (after the log record is written: write-ahead logging).
- Log record: ⟨T<sub>i</sub>, X, old value, new value⟩.
- Recovery: **UNDO** T<sub>i</sub> if the log has ⟨T<sub>i</sub> start⟩ but no ⟨T<sub>i</sub> commit⟩ (restore old values, in reverse order); **REDO** T<sub>i</sub> if both are present.

> **Example:** T<sub>0</sub> transfers 50 from A (1000) to B (2000).

| Deferred log | Immediate log |
|---|---|
| ⟨T<sub>0</sub> start⟩ | ⟨T<sub>0</sub> start⟩ |
| ⟨T<sub>0</sub>, A, 950⟩ | ⟨T<sub>0</sub>, A, 1000, 950⟩ |
| ⟨T<sub>0</sub>, B, 2050⟩ | ⟨T<sub>0</sub>, B, 2000, 2050⟩ |
| ⟨T<sub>0</sub> commit⟩ | ⟨T<sub>0</sub> commit⟩ |
| DB written only after commit | A, B may be written on disk any time after their log records |

Crash just after ⟨T<sub>0</sub>, B, ...⟩ (no commit): **deferred** → do nothing, the DB still has A = 1000, B = 2000; **immediate** → undo(T<sub>0</sub>): A = 1000, B = 2000 restored from old values.

| Basis | Deferred | Immediate |
|---|---|---|
| DB updated | After commit | Before commit |
| Log stores | New value only | Old and new values |
| Recovery operations | Redo only | Undo and redo |
| Buffer need | All updates held until commit | Less memory |
| Concurrency | Uncommitted data never on disk | Needs care (cascading rollback possible) |$ae846edea$, $ad1e8a411$Write the two log formats side by side and say redo-only vs undo/redo; examiners award most marks for the recovery actions after a crash.$ad1e8a411$, $a2e4d2e36$[{"point": "Deferred modification: idea, log record, redo-only recovery", "marks": 1.5}, {"point": "Immediate modification: idea, log record, undo/redo recovery", "marks": 1.5}, {"point": "Example log with crash recovery", "marks": 1.5}, {"point": "Comparison", "marks": 0.5}]$a2e4d2e36$::jsonb, 5, $abf965583$written$abf965583$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1860fa23$c23dfcd9-a216-477f-ab7b-76d84839f0c4$a1860fa23$::uuid, $a78198b25$Each transaction T<sub>i</sub> gets a unique **timestamp** TS(T<sub>i</sub>) when it starts (system clock or counter); older = smaller. The protocol ensures that conflicting operations execute in **timestamp order**, so the schedule is conflict-equivalent to the serial order of timestamps. For every data item Q the system keeps:

- **W-timestamp(Q)**: largest TS of any transaction that wrote Q successfully;
- **R-timestamp(Q)**: largest TS of any transaction that read Q successfully.

**Rules**

1. **T<sub>i</sub> issues read(Q)**: if TS(T<sub>i</sub>) < W-TS(Q), T<sub>i</sub> would read a value already overwritten by a younger transaction → **reject, roll back T<sub>i</sub>**. Otherwise execute and set R-TS(Q) = max(R-TS(Q), TS(T<sub>i</sub>)).
2. **T<sub>i</sub> issues write(Q)**: if TS(T<sub>i</sub>) < R-TS(Q), a younger transaction already read the old value → **reject, roll back**. If TS(T<sub>i</sub>) < W-TS(Q), T<sub>i</sub> writes an obsolete value → **reject, roll back**. Otherwise execute and set W-TS(Q) = TS(T<sub>i</sub>).
3. A rolled-back transaction restarts with a **new** (larger) timestamp.

> **Example 1**: TS(T1) = 10, TS(T2) = 20; initially R-TS(A) = W-TS(A) = 0.   
> 1. T1: read(A) → 10 ≥ W-TS 0 → OK, R-TS(A) = 10.   
> 2. T2: read(A) → OK, R-TS(A) = 20.   
> 3. T2: write(A) → 20 ≥ R-TS 20 and ≥ W-TS 0 → OK, W-TS(A) = 20.   
> 4. T1: write(A) → 10 < R-TS(A) = 20 → **T1 rolled back** (T2, which is "later", already read A).

**Thomas' write rule** (modification of the write rule): if TS(T<sub>i</sub>) < W-TS(Q) but TS(T<sub>i</sub>) ≥ R-TS(Q), the write is obsolete and nobody needs it, so it is **ignored** instead of rolling T<sub>i</sub> back.

> **Example 2**: TS(T1) = 10, TS(T2) = 20. T2: write(A) → W-TS(A) = 20. T1: write(A) → 10 < 20 and R-TS(A) = 0 ≤ 10. Basic TO: roll back T1. Thomas' rule: skip T1's write, T1 continues (result is view-equivalent to T1, T2).

**Properties**: conflict serializable; **deadlock-free** (no transaction ever waits); but **starvation** is possible (long transactions restarted repeatedly) and schedules may be non-recoverable / cascading unless writes are deferred until commit (strict timestamp ordering). With Thomas' rule schedules are view serializable.$a78198b25$, $aa90be295$Make a small table of (operation, check, R-TS, W-TS) for each step: examiners award marks per step. The notes cover timestamps only briefly; this answer follows Silberschatz §18.5.$aa90be295$, $a60ce21a6$[{"point": "Timestamps, R-TS and W-TS defined", "marks": 1}, {"point": "Read and write rules", "marks": 1.5}, {"point": "Worked example", "marks": 1.25}, {"point": "Thomas' write rule and properties", "marks": 1.25}]$a60ce21a6$::jsonb, 5, $a979091ff$website$a979091ff$, $aea71be71$imp-l3$aea71be71$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a41ade4c1$61f65f51-1d9f-48d8-bfd8-fe3d96237974$a41ade4c1$::uuid, $a8590c7e5$A **join** combines tuples of two relations that satisfy a join condition.

- **Inner join** (theta / equi / natural join) returns **only matching** tuples; tuples with no partner are lost.
- **Outer join** returns the matching tuples **plus** the unmatched tuples of one or both relations, padded with **NULL**s: **left** (⟕, keeps all of the left relation), **right** (⟖, all of the right), **full** (⟗, all of both). It avoids loss of information.

```
Emp(eid, name, dno) = {(1, Asha, 10), (2, Ravi, 20)}      Dept(dno, dname) = {(10, Sales), (30, HR)}

Emp ⋈ Dept   (inner)        (1, Asha, 10, Sales)
Emp ⟕ Dept   (left outer)   (1, Asha, 10, Sales), (2, Ravi, 20, NULL)
Emp ⟖ Dept   (right outer)  (1, Asha, 10, Sales), (NULL, NULL, 30, HR)
Emp ⟗ Dept   (full outer)   (1, Asha, 10, Sales), (2, Ravi, 20, NULL), (NULL, NULL, 30, HR)
```

```
SELECT e.name, d.dname FROM Emp e INNER JOIN Dept d ON e.dno = d.dno;
SELECT e.name, d.dname FROM Emp e LEFT OUTER JOIN Dept d ON e.dno = d.dno;
```

| Inner join | Outer join |
|---|---|
| Only matching rows | Matching rows + unmatched rows with NULLs |
| Size ≤ \|r\| × \|s\| | Left outer size ≥ \|r\|; full outer ≥ max(\|r\|, \|s\|) |
| Basic RA (σ over ×) | Extended RA; can be written as inner join ∪ (unmatched tuples × NULL) |
| e.g. employees with a department | e.g. all employees, even those without a department |$a8590c7e5$, $abf02cb42$A tiny example table and the four results is the most efficient way to score full marks.$abf02cb42$, $a7c6fd37c$[{"point": "Inner join definition", "marks": 1}, {"point": "Left, right, full outer join definitions", "marks": 1.5}, {"point": "Worked example on two small tables", "marks": 1.5}, {"point": "SQL syntax and comparison", "marks": 1}]$a7c6fd37c$::jsonb, 5, $a8c4bc843$website$a8c4bc843$, $a38cbec1b$mid23a-5c$a38cbec1b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a80f63b33$d4730852-ea72-433d-bddb-51f7172c6302$a80f63b33$::uuid, $a58b0419b$**True.** Set operations (∪, ∩, −) compare **whole tuples**, so both relations must have tuples of the same form. Two relations r and s are **union compatible** if:
1. they have the **same arity** (number of attributes), and
2. the domains of the i-th attributes of r and s are **the same** (compatible), for every i.

Otherwise the result would not be a valid relation (e.g. a tuple of 2 values mixed with a tuple of 3 values), and comparing a name with an age is meaningless.

> **Example:** π<sub>cust_name</sub>(Depositor) ∪ π<sub>cust_name</sub>(Borrower) is valid (both have one attribute of the same domain). Student(roll, name) ∪ Course(cid, title, credits) is **invalid**: arities 2 and 3 differ.

(Cartesian product and join do **not** need union compatibility.)$a58b0419b$, $af8ba0c3e$State both conditions (same number of attributes and same domains) and give one valid and one invalid example.$af8ba0c3e$, null, 2, $a4f949751$written$a4f949751$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaf1dc5b2$d445a668-23cf-452b-abd6-50caadc2005a$aaf1dc5b2$::uuid, $a424aa4f7$A **recursive relationship** is one in which the **same entity set participates more than once in different roles** (degree 1, unary).

**Example where it is required**: Course has prerequisite Course. "DBMS requires Data Structures" relates two Course entities, one in the role *course* and one in the role *prerequisite* (M:N). Another: Employee *supervises* Employee (1:N), shown below.

![Recursive (unary) relationship: Employee plays two roles in Supervises](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679442/focus_fox/pyq_answers/dbms/mid25-1c-f60aca1072.png)

*Recursive (unary) relationship: Employee plays two roles in Supervises*

Table: Employee(<u>emp\_id</u>, name, *supervisor\_id*) where supervisor\_id is a foreign key to the same table.$a424aa4f7$, $af4aa0a23$Mention role names; for M:N recursion (prerequisites) a separate table Prereq(<u>course\_id, prereq\_id</u>) is needed.$af4aa0a23$, null, 1, $a621843d9$website$a621843d9$, $a92d31636$mid25-1c$a92d31636$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af59eb322$bf4e18e6-0950-4eb4-bc0b-be1ba963bfd8$af59eb322$::uuid, $aecd28b5c$| Naive user | Database administrator (DBA) |
|---|---|
| Unsophisticated end user who interacts **only through ready-made application programs / forms** | Person with **central control** over the whole database system |
| Needs no knowledge of the DBMS, schema or SQL | Expert in DBMS, schema, storage and security |
| Performs **canned transactions** (withdraw cash at an ATM, book a ticket) | Defines schema and storage structures, grants/revokes **authorization**, handles **backup and recovery**, monitors and tunes performance |
| Uses only a small part (a view) of the data | Has access to and responsibility for the entire database |$aecd28b5c$, $a5a1f21bf$Key contrast: naive users run canned transactions through an interface; the DBA controls schema, access, backup and performance.$a5a1f21bf$, null, 2, $a444cacff$written$a444cacff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4403672b$cdd66e39-eb47-434c-8bfd-bed5723c64dd$a4403672b$::uuid, $a80a15bf4$**No, not always.** Referential integrity only says that every **non-NULL** B value in R must appear as a B value in S:

```
π B (R)  ⊆  π B (S)      (always, if R.B is NOT NULL)
```

The reverse need not hold: S may contain B values that **no tuple of R references**. Equality holds only in the special case where every S tuple is referenced by some R tuple (total participation).

> **Example:** S(B, C) = {(10, Sales), (20, HR)}; R(A, B) = {(1, 10), (2, 10)}. π<sub>B</sub>(R) = {10} but π<sub>B</sub>(S) = {10, 20}, so π<sub>B</sub>(R) ≠ π<sub>B</sub>(S) although the foreign key is satisfied. (If R.B can be NULL, π<sub>B</sub>(R) may even contain NULL, which is not in S.)$a80a15bf4$, $adf7e0001$Say ⊆ holds but = does not, and give a referenced-table value (20) that no R tuple uses.$adf7e0001$, null, 2, $a2485a122$written$a2485a122$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9961ec30$3cf7483c-096d-4575-808b-2087152c2652$a9961ec30$::uuid, $a8e8aa047$The basic (primitive) relational-algebra operators are σ, π, ∪, −, ×, ρ. **Intersection is not basic**; it can be written with set difference:

```
R ∩ S  =  R − (R − S)
```

- R − S = tuples in R but not in S.
- Removing those from R leaves exactly the tuples in **both** R and S.

Equivalent forms: R ∩ S = S − (S − R) = (R ∪ S) − ((R − S) ∪ (S − R)).

> **Example:** R = {1, 2, 3}, S = {2, 3, 4}: R − S = {1}; R − {1} = {2, 3} = R ∩ S. (R and S must be union compatible.)$a8e8aa047$, $aeb317079$R − (R − S) is the expected answer; verify it on a tiny example.$aeb317079$, null, 2, $a61b93584$written$a61b93584$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0437524a$9473b846-f4f5-44a7-b001-2340b2f35774$a0437524a$::uuid, $a0f1db414$![A record may have only one parent in the hierarchical model but several owners in the network model.](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730748/focus_fox/pyq_answers/dbms/pred-22-d01d3584b9.png)

*A record may have only one parent in the hierarchical model but several owners in the network model.*

**1. Hierarchical model** (IBM IMS): records are organised as a **tree**; each child record has exactly **one parent** (1:N links), e.g. Department → Employee → Dependent.

- **Pros**: simple and easy to understand; very fast access along predefined parent-child paths; parent-child links enforce integrity (no child without a parent); natural for hierarchical data (organisation charts, file directories).
- **Cons**: M:N relationships need duplicated (virtual) records → redundancy; insertion of a child needs a parent, deleting a parent deletes all its children (anomalies); navigational, record-at-a-time programming; poor data independence: structural changes require program changes.

**2. Network model** (CODASYL DBTG, IDMS): records form a **graph** connected by owner-member **sets**; a member may have **many owners**.

- **Pros**: represents M:N relationships directly without duplication; more flexible and faster for complex relationships than the hierarchical model; standardised (CODASYL).
- **Cons**: very complex pointer structure; programmers must navigate record by record; changes in structure are hard; poor data independence.

**3. Relational model** (Codd, 1970): data stored in **tables (relations)** of rows and columns; relationships are represented by **values** (primary key / foreign key), not pointers, e.g. Dept(<u>dno</u>, dname), Emp(<u>eno</u>, ename, dno).

- **Pros**: very simple tabular structure; declarative, non-procedural queries (SQL, relational algebra); high logical and physical **data independence**; sound mathematical theory (normalisation, integrity constraints); handles 1:1, 1:N and M:N uniformly.
- **Cons**: joins can be costly (needs a good optimiser and more hardware); weak for complex nested objects (CAD, multimedia); the uniform table structure may hide real-world semantics.

| Feature | Hierarchical | Network | Relational |
|---|---|---|---|
| Structure | Tree | Graph | Tables |
| Links | Pointers (1 parent) | Pointers (many owners) | Key values |
| M:N | Duplication needed | Direct (link records) | Separate table |
| Query | Navigational | Navigational | Declarative (SQL) |
| Data independence | Low | Low | High |$a0f1db414$, $ae5fcaafa$Draw the tree vs graph picture and a small table, and give at least two pros and two cons for each model; "links by values, not pointers" is the key point for the relational model.$ae5fcaafa$, $a58b855f4$[{"point": "Hierarchical model: structure, pros and cons", "marks": 1.5}, {"point": "Network model: structure, pros and cons", "marks": 1.5}, {"point": "Relational model: structure, pros and cons", "marks": 1.5}, {"point": "Diagrams / comparison", "marks": 0.5}]$a58b855f4$::jsonb, 5, $a3affb861$adapted$a3affb861$, $a6caeba78$rmid20-2b$a6caeba78$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9bc00a06$cb99ef5f-92f6-4919-9188-e034c8b73d4a$a9bc00a06$::uuid, $a667064f6$**Tables with keys** (Borrow references both other tables; an employee may borrow the same book again on another day, so the date is part of its key):

```
CREATE TABLE Employee (
  empno   INT PRIMARY KEY,
  name    VARCHAR(40) NOT NULL,
  office  VARCHAR(30),
  age     INT CHECK (age > 0)
);

CREATE TABLE Books (
  isbn      VARCHAR(13) PRIMARY KEY,
  title     VARCHAR(100),
  authors   VARCHAR(100),
  publisher VARCHAR(40)
);

CREATE TABLE Borrow (
  empno  INT REFERENCES Employee(empno),
  isbn   VARCHAR(13) REFERENCES Books(isbn),
  bdate  DATE,
  PRIMARY KEY (empno, isbn, bdate)
);
```

> **Note:** The column is called *date* in the question; DATE is a reserved word in Oracle, so it is named bdate here.

**(i) Employees working in the 'Bhubaneswar' office**

```
σ_{office = 'Bhubaneswar'} (Employee)

SELECT * FROM Employee WHERE office = 'Bhubaneswar';
```

**(ii) Employees who borrowed a TMH book and also a PHI book** ("and" means both, so intersect the two sets):

```
TMH ← π_{empno} ( Borrow ⋈ σ_{publisher = 'TMH'} (Books) )
PHI ← π_{empno} ( Borrow ⋈ σ_{publisher = 'PHI'} (Books) )
RESULT ← TMH ∩ PHI
```

```
SELECT b.empno FROM Borrow b JOIN Books k ON b.isbn = k.isbn
WHERE  k.publisher = 'TMH'
INTERSECT
SELECT b.empno FROM Borrow b JOIN Books k ON b.isbn = k.isbn
WHERE  k.publisher = 'PHI';
```

> **Common mistake:** σ<sub>publisher = 'TMH' ∧ publisher = 'PHI'</sub> is always empty, because one book has only one publisher. Using ∨ instead gives employees who borrowed *either* kind of book.$a667064f6$, $a72ca87b8$Show PRIMARY KEY and FOREIGN KEY (REFERENCES) clauses clearly; for (ii) the examiner looks for the intersection (or two joins), not a single selection with AND.$a72ca87b8$, $ababf02de$[{"point": "CREATE TABLE statements with primary keys", "marks": 1}, {"point": "Foreign keys in Borrow", "marks": 1}, {"point": "(i) relational algebra and SQL", "marks": 1}, {"point": "(ii) relational algebra with ∩ and SQL with INTERSECT", "marks": 2}]$ababf02de$::jsonb, 5, $a3e489bb2$written$a3e489bb2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0ece74a2$88783c05-e8da-4852-a90a-ea65a4b0f266$a0ece74a2$::uuid, $acf790b5d$**Data independence** is the ability to change the schema at one level of the database without having to change the schema at the next higher level (or the application programs). It comes from the two mappings of the three-schema architecture.

- **Physical data independence**: change the internal schema (add an index, change file organisation, move to a new disk) without changing the conceptual schema. Only the conceptual/internal mapping changes.
- **Logical data independence**: change the conceptual schema (add a column or a table, split a table) without changing external views or programs. Only the external/conceptual mapping changes.

**Why it is important**: in a file system every program contains the file layout, so any change in storage or structure forces rewriting the programs. With data independence:

1. Programs keep working while the database evolves, so **maintenance cost is low**.
2. The DBA can **tune performance** (indexes, reorganisation) freely.
3. New requirements (new attributes, tables) can be added without affecting existing users.

> **Example:** Adding an index on Student(cgpa) speeds up queries, but every program that reads Student runs unchanged.$acf790b5d$, $a8dae4daf$Define both kinds, say which mapping absorbs each change, and contrast with file systems to 'justify'.$a8dae4daf$, null, 2.5, $a7df55f5e$written$a7df55f5e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f376ce5$ce85c7ec-3dc3-489e-857c-8736f7cd62b4$a5f376ce5$::uuid, $acfdcec9f$**Aggregation** is an abstraction that treats a **relationship set together with its participating entity sets** as a single higher-level entity, so that it can itself take part in another relationship. (Plain ER cannot relate a relationship to an entity.) It is drawn as a **rectangle enclosing** the relationship and its entities.

![The aggregate (EMPLOYEE–WORKS_FOR–PROJECT, dashed box) participates in REQUIRE with MACHINERY](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679366/focus_fox/pyq_answers/dbms/es23-1c-cd4ce15490.png)

*The aggregate (EMPLOYEE–WORKS\_FOR–PROJECT, dashed box) participates in REQUIRE with MACHINERY*

> **Example:** An employee working on a project needs some machinery: REQUIRE relates the *work assignment* (not the employee alone, not the project alone) to MACHINERY, so WORKS\_FOR is aggregated.$acfdcec9f$, $a2b99d346$Draw the enclosing box: that box is "how it is represented", and examiners look for it.$a2b99d346$, null, 1, $a70848c2d$website$a70848c2d$, $aa44af826$es23-1c$aa44af826$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7e59a3de$6f518db9-03b0-4499-afbe-c88723de64cd$a7e59a3de$::uuid, $ae152f4c1$- **Super key**: any set of one or more attributes whose values uniquely identify a tuple (may contain extra attributes). E.g. {roll}, {roll, name}.
- **Candidate key**: a **minimal** super key: no proper subset is a super key. E.g. {roll}, {email}.
- **Primary key**: the candidate key **chosen** by the designer to identify tuples; cannot be NULL; one per table. E.g. roll. The other candidate keys are alternate keys.

```
Primary key ⊆ candidate keys ⊆ super keys
```$ae152f4c1$, $a2103e17d$One example relation (Student with roll and email) makes all three definitions concrete.$a2103e17d$, null, 1, $a6815f466$website$a6815f466$, $aac7cebc5$mid19-1a$aac7cebc5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a35174088$6f5e3592-7887-4c7f-ad0c-eb35ecbe710b$a35174088$::uuid, $a7bdaa653$**Logical design** decides *what* data is stored and how it is related (ER model → relations, keys, constraints, normalisation), independent of any storage detail; **physical design** decides *how* it is stored (file organisation, indexes, partitioning).

- Physical choices depend on the logical structure and on the queries, so they cannot be made first.
- A correct logical design removes **redundancy and anomalies** early, when fixes are cheap.
- Keeping the two separate gives **physical data independence**: storage can later be tuned without changing the logical schema or programs.$a7bdaa653$, $ab19c3f51$Link the answer to the three-schema architecture: conceptual before internal.$ab19c3f51$, null, 1, $a0241945f$website$a0241945f$, $ad411305e$mid19-1b$ad411305e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a13368797$0981e4af-c3ff-402b-988e-9620081addc2$a13368797$::uuid, $a369075f2$- **Theta join** r ⋈<sub>θ</sub> s = σ<sub>θ</sub>(r × s), where θ may use any comparison (=, ≠, <, ≤, >, ≥). E.g. Emp ⋈<sub>Emp.sal > Mgr.sal</sub> Mgr.
- **Equi join**: a theta join in which θ uses **only =** (conjunctions of equalities). E.g. Emp ⋈<sub>Emp.dno = Dept.dno</sub> Dept; both dno columns are kept.$a369075f2$, $aa50b6fa3$Every equi join is a theta join, not vice versa.$aa50b6fa3$, null, 1, $a6d66e432$website$a6d66e432$, $ac06411ec$mid19-1d$ac06411ec$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($accc78306$3ffa430a-d9a3-41e5-8d32-2636fb752b09$accc78306$::uuid, $ab24bd356$| Cartesian product (×) | Join (⋈) |
|---|---|
| Pairs **every** tuple of R with **every** tuple of S, no condition | Pairs only the tuples that satisfy a **join condition**: R ⋈<sub>θ</sub> S = σ<sub>θ</sub>(R × S) |
| \|R × S\| = \|R\| · \|S\|, degree = deg(R) + deg(S) | 0 ≤ \|R ⋈ S\| ≤ \|R\| · \|S\|; natural join keeps the common attribute only once |
| Mostly meaningless pairs (spurious combinations) | Combines **related** tuples (e.g. through a foreign key) |

> **Example:** **Example.** STUDENT(SNO, NAME) = {(1, Albert), (2, Nora)}, MARKS(SNO, SCORE) = {(1, 80), (2, 75)}.  
>  STUDENT × MARKS has 2 × 2 = **4** tuples, including (1, Albert, 2, 75) which pairs Albert with Nora's score.  
>  STUDENT ⋈ MARKS (natural join on SNO) has only the **2** matching tuples: (1, Albert, 80), (2, Nora, 75).$ab24bd356$, $a3ed1bc79$The one-line key: "join = Cartesian product followed by a selection". The official answer says join is "denoted by Select Operation", which is garbled: join is denoted ⋈ and is equivalent to σ applied to ×.$a3ed1bc79$, null, 1, $a7688f3d5$website$a7688f3d5$, $ad325746a$es23-1a$ad325746a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af4e7e3e3$7ae02118-bb38-4cef-b19e-990d18e76b5a$af4e7e3e3$::uuid, $ad02277c0$The **three-schema architecture** (ANSI/SPARC) describes a database at three levels so that user applications are separated from the physical database.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730738/focus_fox/pyq_answers/dbms/mid19-2-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

1. **Internal level**: the internal schema describes the physical storage structure (record formats, files, indexes, access paths) using a physical data model.
2. **Conceptual level**: one conceptual schema describes the structure of the whole database for all users: entities, types, relationships, constraints; physical details are hidden.
3. **External level**: several external schemas (user views); each describes the part of the database that one user group is interested in and hides the rest.

**Need for mappings**: each user refers only to its external schema, but data exists only at the internal level. The DBMS must transform a request on a view into a request on the conceptual schema (**external/conceptual mapping**) and then into operations on stored records (**conceptual/internal mapping**), and reformat the results back to the user's view. Mappings also absorb schema changes, giving data independence.

| Logical data independence | Physical data independence |
|---|---|
| Ability to change the conceptual schema without changing external schemas or application programs | Ability to change the internal schema without changing the conceptual schema |
| Only the external/conceptual mapping is changed | Only the conceptual/internal mapping is changed |
| e.g. adding an attribute or a new relation, splitting a relation | e.g. creating an index, changing file organisation, moving files to another disk |
| More difficult to achieve | Easier to achieve |$ad02277c0$, $a944bd1c0$Identical to Mid-Sem 2020 Q2 (official scheme 2 + 1 + 2).$a944bd1c0$, $a466a9ad8$[{"point": "Three levels described, with diagram", "marks": 2}, {"point": "Need for mappings", "marks": 1}, {"point": "Logical vs physical data independence", "marks": 2}]$a466a9ad8$::jsonb, 5, $a448b4dae$website$a448b4dae$, $aa8430013$mid19-2$aa8430013$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9f0c21f9$6e83805e-207b-433e-b6df-7e76fe0c9466$a9f0c21f9$::uuid, $a5959c58d$**Relational algebra** is a procedural query language: each operation takes one or two relations and returns a relation, so operations can be composed. Examples use

```
Student(roll, name, dept) = {(1, Asha, CSE), (2, Ravi, IT), (3, Mina, CSE)}
CSE_club(roll) = {(1), (4)}        Music_club(roll) = {(1), (2)}        Dept(dept, hod) = {(CSE, Rao), (IT, Sen)}
```

**Unary operations** (one relation)

- **Selection σ<sub>p</sub>(r)**: rows satisfying predicate p. σ<sub>dept = 'CSE'</sub>(Student) = {(1, Asha, CSE), (3, Mina, CSE)}.
- **Projection π<sub>A</sub>(r)**: chosen columns, duplicates removed. π<sub>dept</sub>(Student) = {CSE, IT}.
- **Rename ρ<sub>x(A1,…)</sub>(r)**: gives the result (or its attributes) a new name; needed for self-joins. ρ<sub>S2</sub>(Student).

**Binary operations** (two relations)

- **Union r ∪ s**, **difference r − s**, **intersection r ∩ s**: relations must be **union compatible** (same degree, compatible domains). CSE\_club ∪ Music\_club = {1, 2, 4}; CSE\_club − Music\_club = {4}; CSE\_club ∩ Music\_club = {1}.
- **Cartesian product r × s**: every pairing; Student × Dept has 3 × 2 = 6 tuples.
- **Join**: theta join σ<sub>θ</sub>(r × s); **natural join** Student ⋈ Dept = {(1, Asha, CSE, Rao), (2, Ravi, IT, Sen), (3, Mina, CSE, Rao)}; outer joins keep unmatched tuples.
- **Division r ÷ s**: tuples of r related to **all** tuples of s ("for all" queries).

| Unary | Binary |
|---|---|
| σ, π, ρ (and aggregation G) | ∪, −, ∩, ×, ⋈ (θ, natural, outer), ÷ |
| Fundamental: σ, π, ρ | Fundamental: ∪, −, ×; derived: ∩ = r − (r − s), ⋈, ÷ |$a5959c58d$, $a9dd7264b$Use one small sample table for all examples; it saves time and shows outputs clearly.$a9dd7264b$, $a8e30b090$[{"point": "Unary operations σ, π, ρ with examples", "marks": 2}, {"point": "Set operations with union compatibility", "marks": 1.5}, {"point": "Product, joins, division with examples", "marks": 1.5}]$a8e30b090$::jsonb, 5, $ad40c9971$website$ad40c9971$, $adada7a2f$mid19-3$adada7a2f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae5226fa1$c17c4c53-b4d7-45d9-86a6-1fbf5d42bc64$ae5226fa1$::uuid, $a5ee5ad71$**Assumptions**: a patient registers with one department; each patient is managed by one employee; every patient must be registered (total).

![ER diagram: hospital (double line = total participation; underlined = key)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679416/focus_fox/pyq_answers/dbms/mid19-4-3092c1f751.png)

*ER diagram: hospital (double line = total participation; underlined = key)*

**Relational schema** (italic = foreign key):

```
Department (deptno, deptname, location)
Doctor     (docid, docname, desgn, specialization, deptno)          deptno → Department   (Enrolled_in N:1)
Employee   (empid, empname, mobno, deptno)                         deptno → Department   (Works_in N:1)
Patient    (pid, pname, street, city, pin, age, contactno,
            deptno, empid)                                      deptno → Department NOT NULL (Registers), empid → Employee (Manages)
Treats     (docid, pid)                                        → Doctor, → Patient   (M:N)
```

Composite address is flattened into street, city, pin; the N:1 relationships are absorbed as foreign keys on the N side; the M:N Treats becomes its own table. (age could be replaced by dob, with age derived.)$a5ee5ad71$, $adca8b838$"One doctor in one department only" → N:1; "multiple doctors / multiple patients" → M:N, which alone needs a separate table.$adca8b838$, $ad32a301e$[{"point": "Entities with keys and attributes (composite address)", "marks": 1.5}, {"point": "Relationships with correct cardinalities and participation", "marks": 1.5}, {"point": "Relational schema with PKs and FKs", "marks": 2}]$ad32a301e$::jsonb, 5, $aa115c3de$website$aa115c3de$, $a310682c3$mid19-4$a310682c3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a43fa861b$67a85a02-e432-4561-8eb4-6472a653fdf9$a43fa861b$::uuid, $a423a6ef3$Schema: Employee(<u>empno</u>, ename, dept, doj, mob), Customer(<u>cno</u>, cname, city, mobno, interest), Deal(<u>empno, cno</u>, date, category). Employees deal with customers, so parts (c)-(e), which literally say "customers dealing with customers", are read as **employees** dealing with customers.

### (a) Customers staying in 'BBSR'

```
π_{cname} ( σ_{city = 'BBSR'} (Customer) )

SELECT cname FROM Customer WHERE city = 'BBSR';
```

### (b) Employees dealing in the 'Fashion' category

```
π_{ename} ( Employee ⋈ σ_{category = 'Fashion'} (Deal) )

SELECT DISTINCT e.ename FROM Employee e, Deal d
WHERE  e.empno = d.empno AND d.category = 'Fashion';
```

### (c) Employees dealing with all the customers ("all" → division)

```
π_{ename} ( Employee ⋈ ( π_{empno, cno} (Deal) ÷ π_{cno} (Customer) ) )

SELECT e.ename FROM Employee e JOIN Deal d ON e.empno = d.empno
GROUP BY e.empno, e.ename
HAVING COUNT(DISTINCT d.cno) = (SELECT COUNT(*) FROM Customer);
```

### (d) Employees dealing with customers interested in 'Designer Handbags'

```
π_{empno, ename} ( Employee ⋈ Deal ⋈ σ_{interest = 'Designer Handbags'} (Customer) )

SELECT DISTINCT e.empno, e.ename FROM Employee e, Deal d, Customer c
WHERE  e.empno = d.empno AND d.cno = c.cno AND c.interest = 'Designer Handbags';
```

### (e) Employees dealing with 'BBSR' customers in 2018

```
π_{ename} ( Employee ⋈ σ_{date ≥ '2018-01-01' ∧ date ≤ '2018-12-31'} (Deal) ⋈ σ_{city = 'BBSR'} (Customer) )

SELECT DISTINCT e.ename FROM Employee e, Deal d, Customer c
WHERE  e.empno = d.empno AND d.cno = c.cno
  AND  c.city = 'BBSR' AND d.date BETWEEN '2018-01-01' AND '2018-12-31';
```

> **Note:** The three relations share only empno (Employee, Deal) and cno (Customer, Deal), so the natural joins above join on exactly those keys.$a423a6ef3$, $aedc6dbf1$State your reading of the garbled parts (c)-(e) in one line; the word 'all' in (c) signals division (or HAVING COUNT = total in SQL).$aedc6dbf1$, $a2f393a53$[{"point": "(a)", "marks": 1}, {"point": "(b)", "marks": 1}, {"point": "(c) division / HAVING COUNT", "marks": 1}, {"point": "(d)", "marks": 1}, {"point": "(e) with date range", "marks": 1}]$a2f393a53$::jsonb, 5, $af2c93469$adapted$af2c93469$, $a8eddee73$mid19-5a$a8eddee73$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ab8e1f6$e14a578f-cf67-4ecf-a0a1-4fd2cf927a87$a8ab8e1f6$::uuid, $abec75041$| Disjoint | Overlapping |
|---|---|
| An entity of the superclass can belong to **at most one** subclass | An entity can belong to **more than one** subclass at the same time |
| Shown by "d" in the circle / the word disjoint next to ISA | Shown by "o" / overlapping (default in Silberschatz) |
| Employee → Salaried\_Emp or Hourly\_Emp | Person → Student and/or Employee (a teaching assistant is both) |

![Left: disjoint specialization (an employee is salaried OR hourly). Right: overlapping (a person can be both student and employee)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679426/focus_fox/pyq_answers/dbms/mid23a-1e-18406dedcb.png)

*Left: disjoint specialization (an employee is salaried OR hourly). Right: overlapping (a person can be both student and employee)*

Both are independent of the completeness constraint (total / partial).$abec75041$, $ae9ee00c5$Mention that disjointness is separate from total/partial participation.$ae9ee00c5$, $a84d4a38e$[{"point": "Definitions of disjoint and overlapping", "marks": 1}, {"point": "Examples (with notation)", "marks": 1}]$a84d4a38e$::jsonb, 2, $a66e4213c$website$a66e4213c$, $a1dfd52d2$mid23a-1e$a1dfd52d2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3df92ada$b6174ef6-4678-4426-8df5-3bc628051d5a$a3df92ada$::uuid, $aa414cd3d$| PRIMARY KEY | UNIQUE key |
|---|---|
| At most **one** per table | Any number per table |
| **NULL not allowed** (entity integrity) | NULL allowed (NULLs are not considered equal) |
| Chosen identifier, referenced by foreign keys | Enforces uniqueness of an alternate (candidate) key |
| Usually creates a clustered index | Usually a non-clustered index |

So both enforce uniqueness, but only the primary key also forbids NULLs and is the table's identity.$aa414cd3d$, $a95c5a53c$The official solution says a UNIQUE column may hold only one NULL: that is SQL Server behaviour. In standard SQL (Oracle, MySQL, PostgreSQL) a UNIQUE column may contain several NULLs.$a95c5a53c$, null, 1, $a1dd8a836$website$a1dd8a836$, $a4509fa3f$mid20-1c$a4509fa3f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af5723dc4$c8d36302-70d8-4eb3-9140-618176223e72$af5723dc4$::uuid, $a4003fc6a$```
SELECT FullName
FROM   EmployeeDetails NATURAL JOIN EmployeeSalary
WHERE  Salary >= 5000 AND Salary <= 10000;
```

or, with an explicit condition: SELECT FullName FROM EmployeeDetails E, EmployeeSalary S WHERE E.EmpId = S.EmpId AND S.Salary BETWEEN 5000 AND 10000;

Result: **John Snow**.$a4003fc6a$, $a4e540ff7$Matches the official solution. BETWEEN is inclusive.$a4e540ff7$, null, 1, $a9376e7af$website$a9376e7af$, $a0d28e6cc$mid20-1d$a0d28e6cc$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a54e50045$cc4ac40c-03bc-48e0-bba6-939febddfca0$a54e50045$::uuid, $ad94f10b7$**(C) The sum of all students' marks.**

Basic RA operators only select, project, combine and compare tuples; none of them computes a new value from many tuples. SUM needs the **aggregation** operator <sub>G</sub>sum(Marks) (extended RA). The others are expressible:

```
(A) π_{Name, Address}(σ_{Students.SchoolNo = Schools.SchoolNo}(Students × Schools))
(B) π_{Name}(σ_{Students.SchoolNo = Schools.SchoolNo ∧ Name = SchoolName}(Students × Schools))
(D) π_{Name}(σ_{SchoolNo = 'S1'}(Students))
```$ad94f10b7$, $a79950774$Justify by naming the missing operator (aggregation, 𝒢) and show one of the other three is expressible.$a79950774$, null, 1, $afcdbe171$website$afcdbe171$, $ab8e05cb8$es23-1d$ab8e05cb8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af8ee954c$dcdcb368-5c2a-4191-8dd9-aa74aebbc53b$af8ee954c$::uuid, $aed3005c6$**Data analyst** (database / systems analyst): studies the requirements of end users, decides **what data** must be stored and how it is related, prepares the conceptual design (ER model) and specifications for transactions, and later analyses the stored data to produce reports and insights for decision making. Works closely with users and the DBA.

**Application programmer**: a computer professional who **writes application programs** (in Java, Python, C with embedded SQL / JDBC) that access the database, implementing the specifications given by analysts. Builds forms, reports and user interfaces (often with RAD tools) used by naive users, and tests and maintains these programs.$aed3005c6$, $ae7fea374$Two or three duties for each is enough.$ae7fea374$, $a0631702b$[{"point": "Data analyst role", "marks": 1}, {"point": "Application programmer role", "marks": 1}]$a0631702b$::jsonb, 2, $adb2c6cf1$website$adb2c6cf1$, $a6fd78d4d$mid20-3b$a6fd78d4d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa32fb160$6b29f04f-90f1-4138-a325-800a639ec935$aa32fb160$::uuid, $a13b365f1$Schema: Sailor(<u>sid</u>, sname, age, rating), Boats(<u>bid</u>, bname, bcolor), Reserves(<u>sid, bid, day</u>).

### (a) Boats reserved by sailor 567

```
π_{bid} ( σ_{sid = 567} (Reserves) )
```

No join is needed: Reserves already holds both ids.

### (b) Names of sailors who reserved red boats

```
π_{sname} ( Sailor ⋈ Reserves ⋈ σ_{bcolor = 'red'} (Boats) )
```

### (c) Boats with at least two reservations by different sailors

```
π_{R1.bid} ( σ_{R1.bid = R2.bid ∧ R1.sid ≠ R2.sid} ( ρ_{R1}(Reserves) × ρ_{R2}(Reserves) ) )
```

The self-product pairs every reservation with every other; keeping pairs on the same boat by different sailors leaves exactly the boats reserved by ≥ 2 distinct sailors.

### (d) Sailors with rating 5 whose name starts with 'P'

```
π_{sname} ( σ_{rating = 5 ∧ sname LIKE 'P%'} (Sailor) )
```

(Pure relational algebra has no LIKE; using the SQL pattern inside σ is accepted.)

### (e) Sailors who reserved boat 100 on Monday

```
π_{sname} ( Sailor ⋈ σ_{bid = 100 ∧ day = 'Monday'} (Reserves) )
```$a13b365f1$, $ab7d5db78$Push selections onto the smallest relation before joining, and rename both copies of Reserves in (c) so R1.sid and R2.sid can be told apart.$ab7d5db78$, $ae2395e8a$[{"point": "(a)", "marks": 1}, {"point": "(b)", "marks": 1}, {"point": "(c) self-join with rename", "marks": 1}, {"point": "(d)", "marks": 1}, {"point": "(e)", "marks": 1}]$ae2395e8a$::jsonb, 5, $a146806fc$adapted$a146806fc$, $a629e636b$mid20-4a$a629e636b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acc55ca57$def2198f-ea78-4ec1-8ee6-08269c0a730f$acc55ca57$::uuid, $a6f26af16$### A. ER diagram

**Design decisions**

- **Student**: roll (key), name, dob, **age derived** from dob (dashed ellipse), hobby (**multivalued**), **address composite** (door\_no, street\_name, city, state, pin).
- **Registers**: Student M : N Course. **Consists\_of**: Course M : N Subject.
- **Assigned**: Lecturer N : 1 Cabin (a cabin holds at most 2 lecturers; each lecturer has a cabin, total).
- **Teaches**: Lecturer N : 1 Subject (one subject per lecturer, total).
- **Salary\_History** is a **weak entity** owned by Lecturer; credit\_date is the discriminator; identifying relationship **Has** (1 : N).
- **Manages**: Lecturer 1 : N Student (assumed each student has one managing lecturer).

![ER diagram: university (students, courses, lecturers, cabins, subjects, salary history)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679418/focus_fox/pyq_answers/dbms/mid20-5a-7a0134f4cc.png)

*ER diagram: university (students, courses, lecturers, cabins, subjects, salary history)*

### B. Relational schema

```
Cabin          (cabin_no, floor)
Subject        (subject_id, subject_name, duration)
Lecturer       (lect_id, lect_name, email, contact_no, cabin_no, subject_id)    → Cabin, → Subject
Salary_History (lect_id, credit_date, amt_credited, deductions)              → Lecturer (ON DELETE CASCADE)
Student        (roll, name, dob, door_no, street_name, city, state, pin, lect_id)  → Lecturer
Student_hobby  (roll, hobby)                                                → Student
Course         (course_id, course_name)
Registers      (roll, course_id)                                            → Student, → Course
Consists_of    (course_id, subject_id)                                       → Course, → Subject
```

Primary keys: Cabin(<u>cabin\_no</u>), Subject(<u>subject\_id</u>), Lecturer(<u>lect\_id</u>), Salary\_History(<u>lect\_id, credit\_date</u>), Student(<u>roll</u>), Student\_hobby(<u>roll, hobby</u>), Course(<u>course\_id</u>), Registers(<u>roll, course\_id</u>), Consists\_of(<u>course\_id, subject\_id</u>).

Mapping rules used: N:1 relationships (Assigned, Teaches, Manages) become foreign keys on the N side; M:N relationships become tables; the weak entity's key = owner key + discriminator; the composite address is flattened; derived age is not stored; multivalued hobby gets its own table.$a6f26af16$, $a14eed116$The 'two lecturers per cabin' rule is a cardinality limit, not a subclass; the salary history must be a weak entity whose key includes lect_id.$a14eed116$, $a059b9132$[{"point": "ER: Student with composite address, derived age, multivalued hobby", "marks": 0.75}, {"point": "ER: relationships with correct cardinalities (M:N, N:1, 1:N)", "marks": 1}, {"point": "ER: Lecturer-Cabin sharing limit", "marks": 0.5}, {"point": "ER: Salary history as weak entity with identifying relationship", "marks": 0.75}, {"point": "Schema: entity tables incl. weak entity key", "marks": 1}, {"point": "Schema: relationships as FKs / separate tables", "marks": 1}]$a059b9132$::jsonb, 5, $a7afe4036$adapted$a7afe4036$, $ab51c23f9$mid20-5a$ab51c23f9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a311706d4$239c66c6-0a29-4e20-bfbc-1d875a017d85$a311706d4$::uuid, $a47c11f99$**(a) ≡ (b); (c) can differ.**

**Why (a) = (b)**: in R ⋈ σ<sub>B=1</sub>S every S-tuple has B = 1, so only R-tuples with B = 1 can join, and each of them joins with every S-tuple with B = 1. Hence R ⋈ σ<sub>B=1</sub>S = σ<sub>B=1</sub>R ⋈ σ<sub>B=1</sub>S, which is just a Cartesian product on (A, C) once B (always 1) is projected away: π<sub>A</sub>(σ<sub>B=1</sub>R) × π<sub>C</sub>(σ<sub>B=1</sub>S).

**Why (c) differs**: π<sub>A</sub>R drops B before the product, so **every** A-value of R is paired with the S-tuples having B = 1, even if that R-tuple's B is not 1.

**Simplest instance**: R = {(0, 2)}, S = {(1, 5)} (one tuple each).

```
a.  R ⋈ σ_{B=1}S : (0,2) does not join (B = 2 ≠ 1)          → ∅
b.  π_A(σ_{B=1}R) = ∅  so  ∅ × {5}                    → ∅
c.  π_AR = {0};  {0} × {(1, 5)} = {(0, 1, 5)};  π_{A,C}      → {(0, 5)}   ≠ ∅
```

> **Example:** The official solution uses R = {(A1, 1), (A2, 2)}, S = {(1, C1)}: a = b = {(A1, C1)} but c = {(A1, C1), (A2, C1)}. Same idea; the one-tuple instance above is simpler.$a47c11f99$, $ad9f18623$Always evaluate all three expressions on your instance; showing a ≠ c alone is not enough to prove which two are equivalent.$ad9f18623$, $a7cfc545d$[{"point": "Identifies (c) as the odd one", "marks": 1.5}, {"point": "Reason why (a) and (b) are always equal", "marks": 1.5}, {"point": "Counter-example instance with all three results evaluated", "marks": 2}]$a7cfc545d$::jsonb, 5, $aa4dfbf96$website$aa4dfbf96$, $a737b393d$mid20-6$a737b393d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9939da33$57b65cd8-6e52-4124-90c8-3285dcf1655a$a9939da33$::uuid, $a2e35619f$Without concurrency control, interleaved operations of transactions can leave the database inconsistent. Two classic problems:

**I. Lost update (W-W conflict)**: two transactions read the same item and both write it; the second write overwrites the first, so one update is lost. Let X = 100; T1 withdraws 10, T2 deposits 20.

| Time | T1 | T2 | X in DB |
|---|---|---|---|
| 1 | read(X) → 100 |  | 100 |
| 2 |  | read(X) → 100 | 100 |
| 3 | X := X - 10; write(X) |  | 90 |
| 4 |  | X := X + 20; write(X) | **120** |

Correct value is 110; T1's update is **lost**.

**II. Dirty read / temporary update (W-R conflict)**: a transaction reads a value written by another transaction that has not committed and later aborts.

| Time | T1 | T2 | X in DB |
|---|---|---|---|
| 1 | read(X) → 100 |  | 100 |
| 2 | X := X - 10; write(X) |  | 90 |
| 3 |  | read(X) → 90 (dirty) | 90 |
| 4 |  | X := X + 20; write(X); commit | 110 |
| 5 | fails → **rollback** (X restored to 100) |  | ? |

T2 used the value 90 that "never existed"; its committed result 110 is wrong (should be 120) and the schedule is **non-recoverable**.

**Prevention**: lock-based protocols (2PL: X-lock on X makes T2 wait; strict 2PL holds X-locks until commit, preventing dirty reads), timestamp ordering, or isolation levels (READ COMMITTED prevents dirty reads).$a2e35619f$, $a8bebad42$Show actual numbers in the schedule so the lost or wrong value is visible. Dirty read needs the writing transaction to ABORT; if it commits there is no anomaly.$a8bebad42$, $aacc0a158$[{"point": "Lost update explained", "marks": 1}, {"point": "Lost update schedule with values", "marks": 1.5}, {"point": "Dirty read explained", "marks": 1}, {"point": "Dirty read schedule with rollback", "marks": 1.5}]$aacc0a158$::jsonb, 5, $ac52ec9b5$website$ac52ec9b5$, $af755248b$es24-4b$af755248b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acf9e0e53$48f841fa-e8f0-484a-9270-1507d5b0d761$acf9e0e53$::uuid, $a258a3b34$**Method**: one node per transaction; for each pair of operations of **different** transactions on the **same item** with at least one write (R-W, W-R, W-W), draw Ti → Tj when Ti's operation comes first. Acyclic graph ⇔ conflict serializable.

**(a)** R4(X), R2(X), R3(X), W1(Y), W2(X), R3(Y), W2(Y)

| Conflicting pair | Type | Edge |
|---|---|---|
| R4(X) … W2(X) | R-W on X | T4 → T2 |
| R3(X) … W2(X) | R-W on X | T3 → T2 |
| W1(Y) … R3(Y) | W-R on Y | T1 → T3 |
| W1(Y) … W2(Y) | W-W on Y | T1 → T2 |
| R3(Y) … W2(Y) | R-W on Y | T3 → T2 |

(R4(X), R2(X), R3(X) are all reads: no conflict.)

![Precedence graph of schedule (a): no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730724/focus_fox/pyq_answers/dbms/es24-3a-6010bb4823.png)

*Precedence graph of schedule (a): no cycle*

No cycle, so (a) is **conflict serializable**. T2 must come last and T1 before T3; T4 only needs to precede T2. Equivalent serial orders: **T1 → T3 → T4 → T2**, **T1 → T4 → T3 → T2**, **T4 → T1 → T3 → T2**.

**(b)** R1(X), R2(Z), R1(Z), R3(X), R3(Y), W1(X), W3(Y), R2(Y), W2(Z), W2(Y)

| Conflicting pair | Type | Edge |
|---|---|---|
| R3(X) … W1(X) | R-W on X | T3 → T1 |
| R1(Z) … W2(Z) | R-W on Z | T1 → T2 |
| R3(Y) … W2(Y) | R-W on Y | T3 → T2 |
| W3(Y) … R2(Y) | W-R on Y | T3 → T2 |
| W3(Y) … W2(Y) | W-W on Y | T3 → T2 |

![Precedence graph of schedule (b): no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730726/focus_fox/pyq_answers/dbms/es24-3a-79141c7d27.png)

*Precedence graph of schedule (b): no cycle*

No cycle, so (b) is **conflict serializable**, with the single equivalent serial order **T3 → T1 → T2**.$a258a3b34$, $a80067e34$Read-read pairs never conflict. Draw each edge once even if several pairs give it. T1 in (a) has only W1(Y) but it still creates edges T1 → T3 and T1 → T2.$a80067e34$, $a1e6e5836$[{"point": "(a) conflicting pairs and precedence graph", "marks": 1.5}, {"point": "(a) acyclic → conflict serializable, serial order(s)", "marks": 1}, {"point": "(b) conflicting pairs and precedence graph", "marks": 1.5}, {"point": "(b) acyclic → conflict serializable, order T3 T1 T2", "marks": 1}]$a1e6e5836$::jsonb, 5, $af04ca099$website$af04ca099$, $a6ad7f698$es24-3a$a6ad7f698$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b015ea8$c4746e3b-9d71-4d36-967f-0f8f4da1d8f5$a1b015ea8$::uuid, $a634a1864$**Why serializability preserves consistency**: each transaction, run alone on a consistent database, leaves it consistent (C of ACID). Hence any **serial** schedule is correct. A concurrent schedule that is **equivalent to some serial schedule** (same reads-from and final writes, or same order of conflicting operations) therefore also leaves the database consistent, while allowing interleaving for throughput. Non-serializable interleavings cause lost updates, dirty reads and inconsistent analysis. The concurrency-control manager only allows serializable schedules (via 2PL or timestamps).

**Conflicting pairs in S**

```
On A: R2(A) … W1(A)   T2 → T1        (R1(A) and W1(A) are the same txn)
On B: R1(B) … W2(B)   T1 → T2
      R3(B) … W2(B)   T3 → T2
```

![Cycle T1 → T2 → T1: S is not conflict serializable](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730750/focus_fox/pyq_answers/dbms/rdb22s2-11a-29b7cf61fe.png)

*Cycle T1 → T2 → T1: S is not conflict serializable*

The graph has the cycle **T1 → T2 → T1** ⇒ S is **not conflict serializable** (no serial order can put T1 both before and after T2).$a634a1864$, $a2978e959$T3's edge does not matter for the verdict; the 2-cycle between T1 and T2 is enough.$a2978e959$, $acab2813e$[{"point": "Explanation of serializability and consistency", "marks": 2}, {"point": "Conflicting pairs identified", "marks": 1.5}, {"point": "Precedence graph drawn", "marks": 1.5}, {"point": "Verdict with cycle shown", "marks": 1}]$acab2813e$::jsonb, 6, $a682e2e42$website$a682e2e42$, $a7d34fb4b$rdb22s2-11a$a7d34fb4b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a59e28c7d$84f1cf48-6e5d-45a3-a40a-88dc95013d90$a59e28c7d$::uuid, $a073f235a$### (a) View serializability of S = R1(A), R2(A), W3(A), W1(A)

**Labelled precedence graph test** (Korth): add a dummy **T<sub>b</sub>** that writes every item first and **T<sub>f</sub>** that reads every item last.

```
S' = Wb(A), R1(A), R2(A), W3(A), W1(A), Rf(A)
reads-from:  R1(A) from Tb,  R2(A) from Tb,  Rf(A) from T1 (final write)
```

1. For each reads-from pair add an edge (label 0): Tb → T1, Tb → T2, T1 → Tf.
2. Tb → T1 (T1 reads the initial A): every other writer of A (T3) must come **after** T1: **T1 → T3** (0).
3. Tb → T2: the other writers T3 and T1 must come after T2: **T2 → T3**, **T2 → T1** (0).
4. T1 → Tf (T1 is the final writer): every other writer (T3) must come **before** T1: **T3 → T1** (0).

![Labelled precedence graph (all edges label 0, i.e. compulsory): cycle T1 ⇄ T3, so S is not view serializable](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730752/focus_fox/pyq_answers/dbms/rdb22s2-11b-fe6ccfc0ce.png)

*Labelled precedence graph (all edges label 0, i.e. compulsory): cycle T1 ⇄ T3, so S is not view serializable*

All edges are compulsory and T1 → T3 → T1 is a **cycle**, so **S is not view serializable**.

Check: T1 must read the initial A (T3 cannot precede T1) but T1 must also write A last (T3 cannot follow T1): impossible in any serial order.

### (b) State of the locking schedule

**The schedule is in a DEADLOCK.**

- T1 holds Lock-X(A); T2 holds Lock-X(B).
- T2 requests Lock-X(A): A is held by T1, so **T2 waits for T1**.
- T1 requests Lock-X(B): B is held by T2, so **T1 waits for T2**.

![Wait-for graph: cycle T1 → T2 → T1 means deadlock](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730753/focus_fox/pyq_answers/dbms/rdb22s2-11c-a761955847.png)

*Wait-for graph: cycle T1 → T2 → T1 means deadlock*

The wait-for graph has the cycle T1 → T2 → T1 (hold-and-wait plus circular wait), so neither can proceed. Both are still in the growing phase, which shows that **2PL does not prevent deadlock**. Resolution: pick a victim (e.g. T2), roll it back and release B; T1 then gets B and completes. Prevention: wait-die / wound-wait, conservative 2PL or a fixed lock order.$a073f235a$, $ae3f70a40$In (a) state the three view conditions (initial read, reads-from, final write) through Tb and Tf; in (b) the word 'deadlock' alone is not enough: show who holds and who waits.$ae3f70a40$, $acae1d426$[{"point": "(a) Tb / Tf and reads-from pairs", "marks": 1}, {"point": "(a) labelled edges and graph", "marks": 1}, {"point": "(a) cycle and verdict", "marks": 1}, {"point": "(b) identifies deadlock", "marks": 1}, {"point": "(b) justification with wait-for graph", "marks": 1.5}, {"point": "(b) resolution / remark on 2PL", "marks": 0.5}]$acae1d426$::jsonb, 6, $a5144b19c$adapted$a5144b19c$, $ab2ee970f$rdb22s2-11b$ab2ee970f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5939e60c$c118be43-aa16-43aa-8629-ade07dcfad8d$a5939e60c$::uuid, $a3973950c$**(a)** R2(X), W3(X), W1(X), W2(Y), R4(X), R4(Y)

```
On X: R2(X) … W3(X)  T2 → T3      R2(X) … W1(X)  T2 → T1
      W3(X) … W1(X)  T3 → T1      W3(X) … R4(X)  T3 → T4      W1(X) … R4(X)  T1 → T4
On Y: W2(Y) … R4(Y)  T2 → T4
```

![(a) acyclic (T2→T4 is on Y, all other edges on X): conflict serializable, serial order T2 → T3 → T1 → T4](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730757/focus_fox/pyq_answers/dbms/rdb22s3-11a-95816cb223.png)

*(a) acyclic (T2→T4 is on Y, all other edges on X): conflict serializable, serial order T2 → T3 → T1 → T4*

No cycle ⇒ **conflict serializable**; the only topological order is **T2 → T3 → T1 → T4**.

**(b)** R1(X); W1(X); R3(X); R2(X); W3(X)

**View conditions of S**: initial read: T1 reads the initial X; reads-from: R3(X) and R2(X) both read the value written by T1; final write of X: T3.

**Labelled precedence graph**: add Tb (writes X first) and Tf (reads X last).

```
reads-from edges:  Tb → T1,  T1 → T3,  T1 → T2,  T3 → Tf
Tb → T1   : other writer T3 must follow T1      ⇒ T1 → T3
T1 → T3   : other writers besides T1, T3: none
T1 → T2   : writer T3 must be before T1 or after T2 ⇒ pair {T3 → T1, T2 → T3} (label p);
            T3 → T1 would close the cycle T1 → T3 → T1, so choose T2 → T3
T3 → Tf   : writer T1 must precede T3             ⇒ T1 → T3
```

Choosing T2 → T3 from the pair leaves the graph Tb → T1 → T2 → T3 → Tf (plus T1 → T3): **acyclic** ⇒ **view serializable**, equivalent to **T1 → T2 → T3**.

![(b) acyclic: conflict serializable (hence view serializable), order T1 → T2 → T3](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730755/focus_fox/pyq_answers/dbms/rdb22s3-11a-44db21bcfe.png)

*(b) acyclic: conflict serializable (hence view serializable), order T1 → T2 → T3*

Check against serial T1, T2, T3: T1 reads initial X, writes X; T2 reads X from T1; T3 reads X from T1 (T2 does not write); final writer T3. All three view conditions match. (S is in fact conflict serializable too, with the same precedence graph, and every conflict-serializable schedule is view serializable.)$a3973950c$, $a4582b068$For (b) you may shortcut: build the ordinary precedence graph, find it acyclic, and state "conflict serializable ⇒ view serializable", then verify the view conditions with the serial order.$a4582b068$, $a59364ce4$[{"point": "(a) conflicting pairs", "marks": 1}, {"point": "(a) graph, verdict and serial order", "marks": 2}, {"point": "(b) reads-from / initial read / final write", "marks": 1}, {"point": "(b) labelled graph, verdict and equivalent serial schedule", "marks": 2}]$a59364ce4$::jsonb, 6, $ab8cf1dae$website$ab8cf1dae$, $a1683a512$rdb22s3-11a$a1683a512$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac30fed70$e6f3a752-7215-4cf5-b42d-a88519f04da1$ac30fed70$::uuid, $a7c839f93$Log of the two transactions (B = bank account, M = mortgage payment):

```
1. ⟨T1, START⟩
2. ⟨T1, B, old = 12000, new = 10000⟩
3. ⟨T1, M, old = 0,     new = 2000⟩
4. ⟨T1, COMMIT⟩
5. ⟨T2, START⟩
6. ⟨T2, B, old = 10000, new = 10500⟩     (5% interest on 10000)
7. ⟨T2, COMMIT⟩
```

**Rules**

- **Deferred update**: a transaction's writes reach the database only after its COMMIT record is in the log. Recovery is **redo-only (NO-UNDO/REDO)**: redo every transaction that has both START and COMMIT; ignore the rest.
- **Immediate update**: writes may reach the database before commit (write-ahead logging keeps old values). Recovery is **UNDO/REDO**: redo committed transactions (forward, new values), undo uncommitted ones (backward, old values) and write ⟨Ti, ABORT⟩.

**Case 1: crash just before record 6** (log has records 1-5)

| Scheme | T1 (START + COMMIT) | T2 (START only) | Final values |
|---|---|---|---|
| Deferred | redo(T1): B = 10000, M = 2000 | ignore (never touched the DB) | B = 10000, M = 2000 |
| Immediate | redo(T1): B = 10000, M = 2000 | undo(T2): no update records, nothing to restore; write ⟨T2, ABORT⟩ | B = 10000, M = 2000 |

**Case 2: crash just before record 7** (log has records 1-6)

| Scheme | T1 | T2 (START + update, no COMMIT) | Final values |
|---|---|---|---|
| Deferred | redo(T1): B = 10000, M = 2000 | ignore; record 6 is discarded, the DB was never changed | B = 10000, M = 2000 |
| Immediate | redo(T1): B = 10000, M = 2000 | undo(T2) using record 6: B ← old value 10000 (the disk may hold 10500); write ⟨T2, ABORT⟩ | B = 10000, M = 2000 |

In every case T1's transfer survives (durability) and T2's interest is not applied (atomicity); T2 must be **restarted** after recovery to credit the interest (B would then become 10500).

> **Note:** Redo is idempotent, so redoing T1 is safe even if its updates had already reached the disk before the crash.$a7c839f93$, $ac7a9847c$Say clearly which transactions are redone and which are undone/ignored for each crash point, and give the final B and M; never undo in the deferred scheme, because uncommitted writes never reached the database.$ac7a9847c$, $a1f9908c8$[{"point": "Deferred vs immediate recovery rules (redo-only vs undo/redo)", "marks": 1.5}, {"point": "Crash before record 6: actions for both schemes", "marks": 2}, {"point": "Crash before record 7: actions for both schemes (undo T2 with old value in immediate)", "marks": 2}, {"point": "Final values of B and M", "marks": 0.5}]$a1f9908c8$::jsonb, 6, $ae3fa6dc2$written$ae3fa6dc2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5b099eaf$81776ce2-6744-457e-bcaa-6a7d27c425d7$a5b099eaf$::uuid, $a179aca32$Schema: EMPLOYEE(person\_name, street, city), WORKS(person\_name, company\_name, salary), COMPANY(company\_name, city), MANAGERS(person\_name, manager\_name).

### (a) Employees who work for 'TCS'

```
π_{person_name} ( σ_{company_name = 'TCS'} (WORKS) )
```

### (b) Employees who earn more than every employee of 'Infosys' (no aggregates)

Find everyone who is **not** above every Infosys salary (earns ≤ some Infosys employee) and subtract them from all workers.

```
INF    ← ρ_{I(iname, icomp, isal)} ( σ_{company_name = 'Infosys'} (WORKS) )
LOW    ← π_{person_name} ( σ_{salary ≤ isal} ( WORKS × INF ) )
RESULT ← π_{person_name} (WORKS) − LOW
```

LOW holds every employee whose salary is ≤ that of at least one Infosys employee (including all Infosys employees), so the difference leaves exactly those earning more than every Infosys employee.

### (c) Employees who live in the same city and street as their managers

```
M ← ρ_{M(mname, mstreet, mcity)} (EMPLOYEE)
π_{EMPLOYEE.person_name} (
   σ_{EMPLOYEE.street = mstreet ∧ EMPLOYEE.city = mcity} (
      (EMPLOYEE ⋈ MANAGERS) ⋈_{MANAGERS.manager_name = mname} M ) )
```

EMPLOYEE ⋈ MANAGERS (natural join on person\_name) gives each employee's address and manager; the theta join attaches the manager's own address from the renamed copy.

### (d) Give all employees a 10% salary rise

Update in relational algebra = replace the relation by a generalised projection of itself:

```
WORKS ← π_{person_name, company_name, salary * 1.1} (WORKS)
```

(SQL: UPDATE WORKS SET salary = salary * 1.1;)$a179aca32$, $aa610c095$'More than every' without aggregates = all − (those ≤ some); self-joins need ρ; an update in RA is written as R ← generalised projection of R.$aa610c095$, $a7e4743e3$[{"point": "(a) selection + projection", "marks": 1}, {"point": "(b) set-difference approach without aggregates", "marks": 2}, {"point": "(c) rename for the manager and correct join conditions", "marks": 2}, {"point": "(d) update with generalised projection", "marks": 1}]$a7e4743e3$::jsonb, 6, $adc08da91$adapted$adc08da91$, $a24385e1e$ea24-5a$a24385e1e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a92c377c8$97b371d9-3f41-4223-b8e7-807a2c20e526$a92c377c8$::uuid, $aa40f176d$An **index** is an auxiliary file of entries ⟨search-key value, pointer⟩, kept sorted on the key, that lets the DBMS find records without scanning the whole data file.

**Example file**: STUDENT(<u>roll</u>, name, …) stored **sorted on roll**, 2 records per block in blocks B1-B3.

![Primary (sparse) index on the ordering key roll, and secondary (dense) index on the non-ordering field name](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730698/focus_fox/pyq_answers/dbms/97b371d9-1.png)

*Primary (sparse) index on the ordering key roll, and secondary (dense) index on the non-ordering field name*

**Primary index**

- Built on the **ordering key field** of an **ordered** file (the file is physically sorted on roll, which is unique).
- **Sparse**: one entry per **data block**, ⟨key of the block's first (anchor) record, block pointer⟩: (101, B1), (103, B2), (105, B3).
- Search for roll 104: binary search in the index finds the largest key ≤ 104, i.e. 103 → read block B2 → find 104.
- At most **one** primary index per file.

**Secondary index**

- Built on a **non-ordering field** (here name; may be a candidate key or a non-key); the file is **not** sorted on it.
- **Dense**: one entry per **record**, ⟨name, record pointer⟩, sorted on name: Asha → 102, Bina → 105, …, Ravi → 101.
- Search for 'Dev': binary search in the index → pointer → record 104 in B2.
- For a non-key field (e.g. dept) each entry points to a **bucket** of record pointers (extra level of indirection).
- A file can have **many** secondary indexes.

| Primary index | Secondary index |
|---|---|
| On the ordering key; file sorted on it | On a non-ordering field; file not sorted on it |
| Sparse (one entry per block) | Dense (one entry per record) |
| Only one per file | Many per file |
| Fewer entries, faster range scans (records contiguous) | More entries; range scans may read a block per record |$aa40f176d$, $ac75ffac9$Draw the diagram showing sparse block pointers for the primary index and dense record pointers for the secondary index; 'sparse vs dense' and 'one vs many per file' are the scoring points.$ac75ffac9$, $aaad9a47c$[{"point": "Definition of index", "marks": 0.5}, {"point": "Primary index explained with example", "marks": 1.5}, {"point": "Secondary index explained with example", "marks": 1.5}, {"point": "Schematic diagram", "marks": 1.5}, {"point": "Differences", "marks": 1}]$aaad9a47c$::jsonb, 6, $aad41595b$written$aad41595b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a514f79d3$90fd604c-51bd-4440-8e24-94572a2027c3$a514f79d3$::uuid, $a8684c915$Given: r = 24,000, B = 512 bytes, R = 120 bytes, index entry R<sub>i</sub> = 7 + 5 = 12 bytes (unspanned records).

**(a) Blocking factors**

```
Data file : bfr  = ⌊B / R⌋   = ⌊512 / 120⌋ = ⌊4.27⌋  = 4 records/block
Index file: bfr_i = ⌊B / R_i⌋ = ⌊512 / 12⌋  = ⌊42.67⌋ = 42 entries/block
```

**(b) Number of blocks**

```
Data blocks  b   = ⌈r / bfr⌉   = ⌈24000 / 4⌉ = 6000 blocks
Primary index is sparse: one entry per data block → r_i = 6000 entries
Index blocks b_i = ⌈6000 / 42⌉ = ⌈142.86⌉ = 143 blocks
```

**(c) Binary search on the data file** (no index)

```
accesses = ⌈log_2 b⌉ = ⌈log_2 6000⌉ = ⌈12.55⌉ = 13 block accesses     (2^12 = 4096 < 6000 ≤ 8192 = 2^13)
```

**(d) Binary search on the index file**

```
accesses = ⌈log_2 b_i⌉ = ⌈log_2 143⌉ = ⌈7.16⌉ = 8 block accesses       (2^7 = 128 < 143 ≤ 256 = 2^8)
```

To actually fetch the record, add 1 access for the data block the index points to: **8 + 1 = 9** block accesses, against 13 without the index.$a8684c915$, $a08f8246e$Floor for blocking factors, ceiling for block counts and log2. A primary index is sparse: it has one entry per DATA BLOCK (6000), not per record (24000).$a08f8246e$, $a68ac95db$[{"point": "Blocking factors 4 and 42", "marks": 1.5}, {"point": "Data blocks 6000; index entries = data blocks", "marks": 1}, {"point": "Index blocks 143", "marks": 1}, {"point": "Binary search on data file: 13", "marks": 1.5}, {"point": "Binary search on index: 8 (+1 = 9 for the record)", "marks": 1}]$a68ac95db$::jsonb, 6, $a4a2310fc$adapted$a4a2310fc$, $ad7016d94$ea24-6a$ad7016d94$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7eb8838d$b70e4527-ba28-4505-b4a8-f2bce22e1a14$a7eb8838d$::uuid, $a02791d1d$**Order 3** (order = maximum child pointers per node): each node holds at most **2 keys** (3 pointers); a non-root internal node has at least 2 children, a leaf at least 1 key.

**Splitting rules**

- **Leaf overflow** (3 keys): left leaf keeps ⌈3/2⌉ = 2 keys, right leaf gets 1; the **first key of the right leaf is copied** up to the parent (it stays in the leaf). Leaves are linked left to right.
- **Internal overflow** (3 keys): the middle key **moves** up; one key stays on each side.

**Insertions**

```
Insert 1, 4 : [1 | 4]                                   (fits)

Insert 7    : [1 4 7] overflows → [1 | 4]  [7], copy 7 up → new root
                    [7]
              [1 | 4]   [7]

Insert 10   : [7 | 10]                                  (fits)
                    [7]
              [1 | 4]   [7 | 10]

Insert 16   : [7 10 16] overflows → [7 | 10]  [16], copy 16 up
                    [7 | 16]
              [1 | 4]  [7 | 10]  [16]

Insert 20   : [16 | 20]                                 (fits)
                    [7 | 16]
              [1 | 4]  [7 | 10]  [16 | 20]

Insert 32   : [16 20 32] overflows → [16 | 20]  [32], copy 32 up
              root [7 16 32] overflows → move middle 16 up, new root
                          [16]
                  [7]              [32]
              [1 | 4]  [7 | 10]  [16 | 20]  [32]

Insert 41   : [32 | 41]                                 (fits)
```

![Final B+ tree of order 3 (height 3); dashed arrows = leaf chain](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679313/focus_fox/pyq_answers/dbms/b70e4527-1.png)

*Final B+ tree of order 3 (height 3); dashed arrows = leaf chain*

All 8 keys are in the leaves in sorted order; 7, 16 and 32 also appear in internal nodes as separators. Search for 20: 20 ≥ 16 → right; 20 < 32 → leaf [16 | 20].

> **Note:** With right-biased splits (left leaf keeps 1 key) a different but equally valid tree results; state the convention and apply it consistently.$a02791d1d$, $ade6edd04$State the order-3 limits and the split convention first; in a B+ tree a leaf split copies the key up, an internal split moves it up. Show the tree after every split, especially the root split on 32.$ade6edd04$, $a62d80e1e$[{"point": "Order-3 limits and split rules stated", "marks": 1}, {"point": "Leaf splits on 7 and 16 correct", "marks": 1.5}, {"point": "Insert 32: leaf split plus root split, new root 16", "marks": 2}, {"point": "Final tree with leaf links", "marks": 1.5}]$a62d80e1e$::jsonb, 6, $a4113cd00$written$a4113cd00$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5e55d788$c076e94c-a86b-4ae0-bbe1-1e8a99c97be0$a5e55d788$::uuid, $aaed07ff4$Schema: Flight(flno, from, to), Aircraft(<u>aid</u>, aname, cruise\_range), Certified(<u>eid, aid</u>), Employee(<u>eid</u>, ename, salary). A pilot is an employee who appears in Certified.

> **Note:** Parts III and IV need the flight distance (an aircraft can fly a non-stop flight only if cruise\_range ≥ distance). The printed Flight schema omits it, so Flight(flno, from, to, **distance**) is assumed, as in the standard version of this schema.

**I. eids of pilots certified for Boeing aircraft**

```
π_{eid} ( Certified ⋈ σ_{aname = 'Boeing'} (Aircraft) )
```

**II. Names of certified pilots**

```
π_{ename} ( Employee ⋈ π_{eid} (Certified) )
```

**III. aids of aircraft usable on non-stop Bhubaneswar → Delhi flights**

```
BD ← σ_{from = 'Bhubaneswar' ∧ to = 'Delhi'} (Flight)
π_{aid} ( σ_{cruise_range ≥ distance} ( Aircraft × BD ) )
```

**IV. Flights that can be piloted by every pilot earning more than Rs 100,000** ("every" → division)

```
CanFly ← π_{flno, eid} ( σ_{cruise_range ≥ distance} ( Flight × Aircraft ) ⋈ Certified )
Rich   ← π_{eid} ( σ_{salary > 100000} (Employee) ⋈ Certified )
RESULT ← CanFly ÷ Rich
```

CanFly lists (flight, pilot) pairs where the pilot is certified on some aircraft with enough range for that flight; dividing by the set of high-salary pilots keeps the flights paired with **all** of them. Rich is joined with Certified so that only pilots (not other employees) are counted.$aaed07ff4$, $a55332526$Use division for 'every'; make sure the divisor contains only pilots (join with Certified) and that the dividend has exactly the attributes (flno, eid).$a55332526$, $a10921919$[{"point": "I. join Certified with Boeing aircraft", "marks": 1}, {"point": "II. certified pilots' names", "marks": 1}, {"point": "III. range condition with Bhubaneswar-Delhi flights", "marks": 1.5}, {"point": "IV. division with correct dividend and divisor", "marks": 2.5}]$a10921919$::jsonb, 6, $a33148612$written$a33148612$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab485030e$8f5ed258-a074-465f-a592-1649aa287467$ab485030e$::uuid, $ad92b75f9$**Order 4** (order = maximum child pointers per node): each node holds at most **3 keys**. A leaf that gets a 4th key splits into two leaves of 2 keys and the **first key of the right leaf is copied** up; an internal node that gets a 4th key keeps 2 keys, **moves** the 3rd up and keeps the 4th on the right. Letters are compared alphabetically.

```
Insert M, O, T : [M | O | T]                               (full, no split)

Insert H : [H M O T] overflows → [H | M]  [O | T], copy O up → new root
                   [O]
           [H | M]      [O | T]

Insert E : [E | H | M]                                     (fits)
                   [O]
           [E | H | M]  [O | T]

Insert R : [O | R | T]                                     (fits)
                   [O]
           [E | H | M]  [O | R | T]

Insert L : [E H L M] overflows → [E | H]  [L | M], copy L up
                   [L | O]
           [E | H]  [L | M]  [O | R | T]

Insert A : [A | E | H]                                     (fits)

Insert N : [L | M | N]                                     (fits)
                   [L | O]
           [A | E | H]  [L | M | N]  [O | R | T]

Insert D : [A D E H] overflows → [A | D]  [E | H], copy E up
           root [E | L | O] has 3 keys (maximum, no split)
```

![Final B+ tree of order 4 (height 2); dashed arrows = leaf chain](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679306/focus_fox/pyq_answers/dbms/8f5ed258-1.png)

*Final B+ tree of order 4 (height 2); dashed arrows = leaf chain*

Splits happen only on inserting **H, L and D**. All 10 letters are in the leaves in alphabetical order (A D E H L M N O R T), linked left to right; E, L, O are copied into the root as separators. Search for N: L ≤ N < O → third leaf.$ad92b75f9$, $ac80cc856$Sort letters alphabetically inside nodes and copy (not move) the separator up on a leaf split. The root with 3 keys is full but legal for order 4; it would split only at a 4th key.$ac80cc856$, $a5b3ecbed$[{"point": "Order-4 limits and split rule stated", "marks": 1}, {"point": "Split on H (new root O)", "marks": 1.5}, {"point": "Split on L and split on D with correct separators", "marks": 2}, {"point": "Final tree with leaf links", "marks": 1.5}]$a5b3ecbed$::jsonb, 6, $a561e90da$written$a561e90da$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61e3373e$f5f255f2-4455-49b2-bebc-edf9d18cc787$a61e3373e$::uuid, $af3a96998$**Answer: (b) R has no duplicates and S is non-empty.**

SELECT DISTINCT m, n FROM R, S computes π<sub>m, n</sub>(R × S) with duplicates removed.

- If S is **empty**, R × S is empty, so the result is empty, not R.
- If S is non-empty, every tuple of R appears in R × S (|S| times); projecting on (m, n) and applying DISTINCT gives each R-tuple **once**.
- So the result equals R only if R itself has **no duplicate** tuples.

Duplicates in S do not matter, which rules out (a) and (c); (d) is not required.$af3a96998$, $ad40fd544$Check both conditions: an empty S kills the Cartesian product, and DISTINCT removes R's own duplicates.$ad40fd544$, null, 2, $afe3650cf$written$afe3650cf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8560bb4b$4d37ded5-a848-44ed-82ff-70c51661ecb9$a8560bb4b$::uuid, $aee5d5e25$**Answer: (d) projection operation in relational algebra, except that SELECT in SQL retains duplicates.**

- The SQL **SELECT clause** lists the columns to output, which is **projection π**; the **WHERE clause** corresponds to selection σ.
- Relational algebra works on **sets**, so π removes duplicate tuples. SQL works on **multisets (bags)** and keeps duplicates unless SELECT **DISTINCT** is written.

> **Example:** SELECT dept FROM Student may return CSE twice; π<sub>dept</sub>(Student) returns it once.$aee5d5e25$, $ae3d73d71$Do not confuse the SELECT clause (π) with the selection operator σ (WHERE clause).$ae3d73d71$, null, 2, $ac11f8ec9$written$ac11f8ec9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9f71c73$b4f2eec4-49af-4cdf-a00f-8499a138d52d$aa9f71c73$::uuid, $acaecba51$**Answer: (d) 5**

The inner query is a self-join of R on A and B; it outputs one row for every **pair** (r1, r2) with the same (A, B).

| (A, B) group | Tuples in group | Pairs |
|---|---|---|
| (10, 20) | (10,20,30), (10,20,50) | 2 × 2 = 4 |
| (70, 20) | (70,20,80) | 1 × 1 = 1 |

COUNT(*) = 4 + 1 = **5** (duplicate rows are kept because there is no DISTINCT).$acaecba51$, $a24c48e32$For a self-join on an attribute group, add up (group size)² over all groups.$a24c48e32$, null, 2, $ae74058fa$written$ae74058fa$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a514e4f0e$ac1f6875-9dff-4ffc-9300-414e33807be8$a514e4f0e$::uuid, $ad43f9069$**Answer: (d) I and II**

- **I is true**: DELETE is **DML** (removes selected rows, fires triggers, can use WHERE); TRUNCATE (removes all rows, keeps the table) and DROP (removes the table and its definition) are **DDL**.
- **II is true**: DELETE is logged row by row and can be **rolled back** before COMMIT; TRUNCATE and DROP are DDL, which auto-commit (e.g. in Oracle), so they cannot be rolled back.
- III is the opposite of II, so false; IV is false because DELETE is not DDL.

> **Note:** Some systems (PostgreSQL, SQL Server) allow TRUNCATE inside a transaction to be rolled back; the standard textbook answer is still (d).$ad43f9069$, $aba8e233d$Classify each command (DML vs DDL) first; the rollback behaviour follows from that.$aba8e233d$, null, 2, $a6e6ed4ce$written$a6e6ed4ce$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3b67b9c6$ce6ec308-ef18-4a46-b576-37773eee1608$a3b67b9c6$::uuid, $aa4e31cc2$**Answer: (b) Every entity in R1 is related to exactly one entity in R2.**

- **Many-to-one from R1 to R2**: each R1 entity is related to **at most one** R2 entity.
- **Total participation of R1**: each R1 entity is related to **at least one** R2 entity. Together: **exactly one**.
- Total participation of R2 with |R1| > |R2|: every R2 entity has at least one R1 partner, and by counting some R2 entity must have **more than one**. So (c) and (d) are false.

(a) is also true but weaker; (b) is the complete, exact statement.$aa4e31cc2$, $a511c85d2$Combine cardinality (at most one) with participation (at least one) to get 'exactly one'.$a511c85d2$, null, 2, $af20cba0c$written$af20cba0c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a23a385df$07b9d3e8-a506-47d0-ba4f-cc6e7ea50d44$a23a385df$::uuid, $a46dbb85f$**Answer: (a) 6**

| Item | Mapping | Tables |
|---|---|---|
| Entities P, Q, S | one table each | 3 |
| Multi-valued attribute of S | separate table (S-key, value) | 1 |
| R1 (1:N, P-Q) | FK of P added to Q (many side) | 0 |
| R2 (M:N, P-Q) | own table | 1 |
| R3 (N:1, Q-S) | FK of S added to Q (many side) | 0 |
| R4 (M:N, Q-S) | own table | 1 |

**Minimum number of tables = 3 + 1 + 1 + 1 = 6.**$a46dbb85f$, $aa7cf2d0c$1:N and N:1 relationships are absorbed into the many side; every M:N relationship and every multi-valued attribute needs its own table.$aa7cf2d0c$, null, 2, $aaf87038e$adapted$aaf87038e$, $a68481921$ea24-1f$a68481921$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab95d8d6a$56daaa2a-10c2-4aef-a27e-a5c5a37b5623$ab95d8d6a$::uuid, $ad54a0c01$**Answer: (c) Bank\_Account\_No is a candidate key** is NOT correct.

- (a) Correct: each student has a **unique** Mail\_id, so it identifies a student and is minimal: a candidate key.
- (b) Correct: Roll\_No is unique for each student, so it can be chosen as the primary key.
- (c) **Not correct**: accounts can be **joint**, so two students may store the **same** primary account number; Bank\_Account\_No does not uniquely identify a tuple, so it is not even a super key.
- (d) Correct: any **superset of a super key is a super key**, so S ∪ {Hostel\_Room\_No} is still a super key.$ad54a0c01$, $a96b8a6e9$A candidate key must be unique in every possible instance; the phrase 'joint accounts' is the clue that Bank_Account_No can repeat.$a96b8a6e9$, null, 2, $a9f0f3a83$written$a9f0f3a83$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00dfcb87$18a79700-3d08-4786-90d3-397adc869210$a00dfcb87$::uuid, $ab9af3504$**Answer: b) Operations (b) and (c) will cause violation.**

P(u, v, w) is the **referencing** relation (u is a foreign key) and Q(a, b, c) is the **referenced** relation.

| Operation | Effect on referential integrity |
|---|---|
| (a) Insert into Q | Safe: a new key value nobody refers to |
| (b) Insert into P | **May violate**: the new u may not exist in Q's primary key |
| (c) Delete from Q | **May violate**: tuples of P may still refer to the deleted key (unless ON DELETE CASCADE / SET NULL) |
| (d) Delete from P | Safe: removing a referencing tuple breaks nothing |$ab9af3504$, $a6318ca5c$Violations come from inserting into the referencing table or deleting (or updating the key) in the referenced table.$a6318ca5c$, null, 2, $a47386508$written$a47386508$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aef02cb55$d9ae0856-2434-4223-8f44-e525bec6a8bd$aef02cb55$::uuid, $afd96764b$**Answer: (b) Only recovery management component.**

- **Durability** means the effects of a committed transaction survive any later failure.
- The **recovery-management component** guarantees it: it writes log records to stable storage before commit (write-ahead logging), forces the commit record, and after a crash **redoes** committed transactions (and undoes uncommitted ones).
- The **concurrency-control component** handles **isolation**, and the transaction manager / programmer handle consistency; atomicity is also ensured by the recovery manager.$afd96764b$, $a86040dca$Map each ACID property to its component: A and D → recovery manager, I → concurrency control, C → programmer/integrity checks.$a86040dca$, null, 2, $afef1f67e$written$afef1f67e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f00b026$c46d464d-6241-4d2e-864d-ede515e1cb0a$a5f00b026$::uuid, $a6f17e508$**Answer: (c) Only I and III**

- **I true**: upgrade = S-lock → X-lock; downgrade = X-lock → S-lock.
- **II false**: upgrading is allowed only in the **growing** phase (it acquires a stronger lock), and downgrading only in the **shrinking** phase (it releases power), not in both phases.
- **III true**: 2PL with lock conversion (upgrades in the growing phase, downgrades in the shrinking phase) still has a lock point, so it generates only **conflict-serializable** schedules (Korth).$a6f17e508$, $a6568d456$Upgrade = acquiring (growing phase), downgrade = releasing (shrinking phase); the second half of statement II is the trap.$a6568d456$, null, 2, $a639bf3c2$written$a639bf3c2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3e891fb4$f04515e9-f0ad-42bd-be2f-1f05bd7efcd2$a3e891fb4$::uuid, $a893b3bac$**Answer: c) Only III** is incorrect.

TS(T1) = 004 < TS(T2) = 006, so T1 is the older transaction.

- **I correct**: T1's Read(X) is rejected (T1 rolled back) if TS(T1) < W-timestamp(X), because a younger transaction has already overwritten X.
- **II correct**: in basic timestamp ordering a conflicting operation is never made to wait; the transaction is rolled back and restarted, so there is no waiting and **no deadlock**.
- **III incorrect**: if TS(T1) < R-timestamp(X), a younger transaction has already read X, so T1's Write(X) must be **rejected**, not executed.$a893b3bac$, $a1a6d4b1c$Write rule: reject if TS(Ti) < R-TS(X) or TS(Ti) < W-TS(X); read rule: reject if TS(Ti) < W-TS(X).$a1a6d4b1c$, null, 2, $ab4c12267$written$ab4c12267$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1288cf42$47779282-16f3-4326-9769-9f953a90d81a$a1288cf42$::uuid, $a8b44cda0$**Answer: (a) Deferred database modification.**

In the **deferred modification** scheme all writes of a transaction are recorded only in the log as ⟨T<sub>i</sub>, X, V<sub>new</sub>⟩; the database itself is updated **only after the transaction commits** (after ⟨T<sub>i</sub> commit⟩ reaches stable storage).

- On a crash, a transaction with a commit record is **redone**; an uncommitted one is simply ignored, because it never touched the database. So **no undo** (and no old values) is needed.
- Immediate modification lets uncommitted writes reach the database, so it needs both undo and redo.$a8b44cda0$, $ab00be798$Link the phrase "does not update the database until it has committed" directly to the definition of deferred modification and mention redo-only recovery.$ab00be798$, null, 2, $a3be071a5$written$a3be071a5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4b30952$dd45ac00-43d2-4b40-8de9-228cd7d7d1a8$ae4b30952$::uuid, $a5c4cb914$**Answer: (c) SV, WV, TV, XV.**

V never appears on any right-hand side, so V is in every key. Closures (F = {UZ→Y, S→TU, T→UXZ, W→S, X→WY}):

```
SV⁺ : S→TU ⇒ STUV, T→UXZ ⇒ STUVXZ, X→WY ⇒ STUVWXYZ   ✔
TV⁺ : T→UXZ ⇒ TUVXZ, X→WY ⇒ TUVWXYZ, W→S ⇒ all       ✔
WV⁺ : W→S ⇒ SVW, then as SV⁺ ⇒ all                    ✔
XV⁺ : X→WY ⇒ VWXY, W→S ⇒ ... ⇒ all                    ✔
UV⁺ = UV,  YV⁺ = YV,  ZV⁺ = ZV                         ✘
```

All four are minimal (V alone is not a key), so the candidate keys are **SV, TV, WV, XV**. Options (b) and (d) contain UV/YV, which are not keys; (a) contains WY, which lacks V.$a5c4cb914$, $a2130dd9e$Start from the attribute that never appears on a right side (V); it must be part of every key, which eliminates options quickly.$a2130dd9e$, null, 2, $ad1ab6ef4$written$ad1ab6ef4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af5c8ea6c$11a9c315-adcc-403c-987b-11017c025c5e$af5c8ea6c$::uuid, $ad4ffbe90$**Answer: (c) Every relation in BCNF is also in 3NF.**

- BCNF requires the LHS of every non-trivial FD X → Y to be a super key; 3NF allows this **or** Y prime. Any BCNF relation therefore satisfies 3NF. ✔
- (a) is false: R(S, C, T) with SC → T, T → C is in 3NF but not BCNF.
- (b) is the definition of **2NF** (full functional dependency on every key), not 3NF.
- (d) is false: 4NF deals with **multivalued** dependencies; join dependencies are the subject of 5NF.$ad4ffbe90$, $a959752b0$Remember the chain BCNF ⊂ 3NF ⊂ 2NF ⊂ 1NF; 4NF = MVDs, 5NF = join dependencies.$a959752b0$, null, 2, $a78778d2e$written$a78778d2e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae5b60f79$496a791a-c39c-489b-b87b-9f81d874490a$ae5b60f79$::uuid, $a33aa2e31$**Answer: (b) R1 is in 2NF and R2 is in 3NF.**

```
R1(ABCDEF): AB→C, C→ABDE, DE→F.   Candidate keys: AB, C   (prime A, B, C)
R2(ABC)   : AB→C, C→AB.           Candidate keys: AB, C
```

- **R1**: no non-prime attribute depends on A alone or B alone, so no partial dependency → 2NF. But DE → F: DE is not a super key and F is non-prime (transitive, C → DE → F) → **not 3NF**. Highest = 2NF.
- **R2**: every determinant (AB, C) is a key → R2 is in BCNF, hence also in **3NF**.

Only (b) is consistent ((a), (c), (d) all fail for R1 or R2).$a33aa2e31$, $a0e498a25$Find all candidate keys first: C is a key of R1 too (C → ABDE → F), which is why DE → F is the only problem.$a0e498a25$, null, 2, $a06eecf95$written$a06eecf95$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a35b7a452$5a26a264-4410-4cf7-b251-119903a3e01a$a35b7a452$::uuid, $a15c6b4f6$**Answer: (c) 8.**

A super key is any attribute set that contains a key. With P as the only key, every super key must contain P, and each of the remaining 3 attributes (Q, R, S) may be present or absent:

```
Super keys = 2^(n − 1) = 2^(4 − 1) = 2^3 = 8
{P}, PQ, PR, PS, PQR, PQS, PRS, PQRS
```$a15c6b4f6$, $addffa5aa$Formula for a single-attribute key: 2^(n−1). List them to show the count if time permits.$addffa5aa$, null, 2, $ad61981bf$written$ad61981bf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a944fa019$f3948198-ad40-4cf7-8167-2ff5583e23b2$a944fa019$::uuid, $ae43d5388$**Answer: (b) Only II (Internal level).**

The three-schema architecture has:
- **Internal (physical) level**: describes the physical storage structures: files, records, blocks, indexes, access paths. This is where **low-level data structures** are defined.
- **Conceptual level**: describes the whole database (entities, attributes, relationships, constraints) for the community of users, hiding storage details.
- **External level**: individual user views.

So only the internal level deals with low-level data structures.$ae43d5388$, $a5d1ee12f$Name the three levels and attach "physical storage / data structures" to the internal level.$a5d1ee12f$, null, 2, $a7148d1bb$written$a7148d1bb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab9936a9c$4066ac23-d640-461b-a541-65eaef91e7c6$ab9936a9c$::uuid, $aac24f65e$**Answer: (c) KLOM.**

A super key must contain the whole primary key {K, N}.

| Option | Contains K and N? | Super key? |
|---|---|---|
| KLNO | Yes | Yes |
| KMNOL | Yes | Yes |
| KLOM | **N missing** | **No** |
| KLN | Yes | Yes |$aac24f65e$, $a5aa85639$Simply check which option misses an attribute of the primary key.$a5aa85639$, null, 2, $a29160223$written$a29160223$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3972cf8f$1c37b225-7d75-4b33-bc99-4a950024cca8$a3972cf8f$::uuid, $a8a9e2a6c$**Answer: (d) All statements are true.**

1. **True** (for a leaf split, which is how every insertion split starts): the middle key is **copied up** to the parent and also kept as the first key of the new right leaf, because every key must remain in the leaf level. (When an *internal* node splits, the middle key is moved up, not retained.)
2. **True**: random access by searching from the root; sequential access by following the linked list of leaf nodes.
3. **True**: internal nodes hold keys as separators (with child pointers); leaves hold the keys with record pointers.$a8a9e2a6c$, $aeac628fd$The key point is "copy up" in a leaf split vs "push up" in an internal split; mention it to show you know the difference.$aeac628fd$, null, 2, $afd18e9d4$written$afd18e9d4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a061445c0$97f7cbde-e89a-4b43-bda1-36aa5901ffdd$a061445c0$::uuid, $a419feead$**Answer: (b) 4.**

```
Maximum pointers in a node: n = 9   →  max keys per node = n − 1 = 8
Minimum keys in a leaf (non-root) = ⌈(n − 1) / 2⌉ = ⌈8 / 2⌉ = 4
```

(For comparison, an internal non-root node must have at least ⌈n/2⌉ = 5 pointers, i.e. 4 keys.)$a419feead$, $a6d514ea2$In Korth's B+ tree, a leaf holds between ⌈(n−1)/2⌉ and n−1 keys; do not confuse pointers with keys.$a6d514ea2$, null, 2, $aaa779b33$written$aaa779b33$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6a6f1dc9$89080872-d8fa-4120-87ee-4650f9c037e9$a6a6f1dc9$::uuid, $a518bf7da$**Answer: (a) I and II are true.**

- **I. True**: a secondary index is built on a non-ordering field and gives an *additional* access path to a file that already has a primary organisation (ordering field / primary index).
- **II. True**: it can be on a **candidate key** (unique values, one dense entry per record) or on a **non-key** field with duplicates (using a block of record pointers or repeated entries).
- **III. False**: it is not limited to non-key fields, as II shows.$a518bf7da$, $a716449f8$Remember that a secondary index is always dense and may be on a key or non-key field.$a716449f8$, null, 2, $a7cc4bfcb$written$a7cc4bfcb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7684c2c5$407e895b-d1cd-4ee5-b10f-677ea3333ee8$a7684c2c5$::uuid, $aeb2fa0c3$**Answer: (c) Both (a) and (b).**

```
(a) Pseudo-transitivity: X → Y and WY → Z  ⇒  WX → Z      ✔
(b) Composition:         X → Y and Z → W   ⇒  XZ → YW     ✔
```

Check by closure: {W, X}⁺ = {W, X, Y, Z} contains Z; {X, Z}⁺ = {X, Y, Z, W} contains Y and W.$aeb2fa0c3$, $a288abbe2$State the rule used for each FD: pseudo-transitivity (X→Y, WY→Z ⊢ WX→Z) and composition (X→Y, Z→W ⊢ XZ→YW).$a288abbe2$, null, 2, $a7f7931b0$written$a7f7931b0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad1b77ceb$942f30b9-66b4-400e-b757-f5b7ae528e74$ad1b77ceb$::uuid, $a85996b37$**Answer: (c) Augmentation and transitivity.**

```
1. X → Y        given
2. XZ → YZ      augmentation of (1) by Z
3. Z → W        given
4. YZ → YW      augmentation of (3) by Y
5. XZ → YW      transitivity of (2) and (4)
```

Only Armstrong's axioms of augmentation and transitivity are needed (this is exactly how the composition rule is proved).$a85996b37$, $a0c0c4c52$Write the 5-line derivation; naming the rules without derivation may lose marks.$a0c0c4c52$, null, 2, $afdf946f4$written$afdf946f4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa055d914$88d74cde-03ba-4bb2-aec4-c0f295c3717e$aa055d914$::uuid, $a37d486b1$**Answer: (d) None of the above** (all three statements are true).

- **(a) True**: a binary decomposition of R into R1, R2 is lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2, i.e. the common attribute(s) form a (super) key of at least one of the relations.
- **(b) True**: the 3NF synthesis algorithm always gives a lossless and dependency-preserving decomposition.
- **(c) True**: BCNF decomposition is always lossless but may lose dependencies, e.g. R(J, K, L) with JK → L, L → K.

No statement is false, so the answer is (d).$a37d486b1$, $acee3c071$Know the standard facts: 3NF = lossless + dependency preserving always; BCNF = lossless always, preservation not guaranteed.$acee3c071$, null, 2, $a21764416$written$a21764416$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a32f62355$9a4d4228-9a20-4cc9-8ea9-ab66e273b750$a32f62355$::uuid, $a05832b4f$**Answer: (b) 2NF.**

```
AB⁺ = {A, B, C, D, E, F}  → candidate key AB (A, B never on a RHS)
A⁺ = {A},  B⁺ = {B}       → no partial dependency
```

- **2NF**: every non-prime attribute (C, D, E, F) depends on the whole key AB. ✔
- **3NF**: C → D and E → F have a non-key LHS and a non-prime RHS (transitive: AB → C → D, AB → E → F). ✘

Highest normal form = **2NF**.$a05832b4f$, $a4cf224b8$Show AB is the only key and that A, B alone determine nothing; then point out the transitive dependencies.$a4cf224b8$, null, 2, $acd63301e$written$acd63301e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8498de2$9668ea7a-0b89-4a8b-8f5f-f0249db684fd$ad8498de2$::uuid, $ac910a467$**Answer: (a) C → B.**

| A | B | C |
|---|---|---|
| 1 | 2 | 3 |
| 4 | 2 | 3 |
| 5 | 3 | 3 |
| 2 | 4 | 4 |

C = 3 appears with B = 2 and with B = 3, so **C → B is violated**. A → B and AB → C hold (A is unique), and B → C holds (B = 2 always gives C = 3). An instance can only prove that an FD does *not* hold, so C → B is the inferable answer.$ac910a467$, $a635a7a46$An instance can disprove an FD (two tuples equal on LHS, different on RHS) but never prove one.$a635a7a46$, null, 2, $a5cf1d84f$written$a5cf1d84f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0bbc824e$d76b3c10-4d5d-4cce-a76c-bdeccd7d09d1$a0bbc824e$::uuid, $a486bbd45$**Answer: (d) {⟨x<sub>1</sub>, x<sub>2</sub>, …, x<sub>n</sub>⟩ | P(x<sub>1</sub>, x<sub>2</sub>, …, x<sub>n</sub>)}.**

In **domain relational calculus** the variables range over attribute *domains* (values), not tuples. x<sub>1</sub> … x<sub>n</sub> are domain variables and P is a formula built from atoms such as ⟨x<sub>1</sub>, …, x<sub>n</sub>⟩ ∈ r and x<sub>i</sub> θ c, joined by ∧, ∨, ¬, ∃, ∀.

> **Example:** {⟨n⟩ | ∃ i, d, s (⟨i, n, d, s⟩ ∈ instructor ∧ s > 80000)} gives names of instructors earning more than 80000.$a486bbd45$, $af91c1445$Contrast with tuple relational calculus, {t | P(t)}, where t is a tuple variable.$af91c1445$, null, 2, $a21e1a4c8$written$a21e1a4c8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a38f8bc80$3d1e88b9-510a-442f-b4ba-ef07f7d8b275$a38f8bc80$::uuid, $ad1727c6a$**Answer: (c) I only.**

- **Timestamp ordering**: conflicting operations are executed in timestamp order, so the precedence graph only has edges from older to younger transactions → **conflict serializable**. A transaction never waits; it is rolled back and restarted instead → **no deadlock**.
- **Two-phase locking**: guarantees conflict serializability but **not** freedom from deadlock (T1 holds X(A) and waits for B while T2 holds X(B) and waits for A).$ad1727c6a$, $a7182dbfe$Give the one-line reason for each: TO never waits, 2PL can wait in a cycle.$a7182dbfe$, null, 2, $a51f402d4$written$a51f402d4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af0bcffa0$0822b691-3b89-43c7-b133-175f2b81246b$af0bcffa0$::uuid, $a7f823a38$### (a) ER diagram

**Assumptions**

- Department is identified by its unique **dname**; *location* is **multivalued** ("a department may have several locations").
- MANAGES is **1 : 1**; every department has a manager (total), most employees manage none (partial). *start\_date* is an attribute of MANAGES.
- WORKS\_FOR is **N : 1**; every employee works for exactly one department (total) and every department has employees (total).
- CONTROLS is **1 : N**; every project is controlled by one department (total). Project has unique pnumber (key) and unique pname, single plocation.
- WORKS\_ON is **M : N** with attribute *hours* (hours per week).
- DEPENDENT is a **weak entity** (dep\_name not unique) owned by EMPLOYEE through the identifying relationship DEPENDENTS\_OF; partial key dep\_name.
- EMPLOYEE is specialised into OFFICER and SECRETARY: **disjoint, total** (every employee is exactly one of them). All relationships attach to EMPLOYEE.

![ER diagram of the company database: Chen notation, double line = total participation, double rectangle / double diamond = weak entity / identifying relationship, dashed underline = partial key, {} = multivalued](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679290/focus_fox/pyq_answers/dbms/0822b691-1.png)

*ER diagram of the company database: Chen notation, double line = total participation, double rectangle / double diamond = weak entity / identifying relationship, dashed underline = partial key, {} = multivalued*

### (b) Relational schema

```
EMPLOYEE   (emp_no, name, address, salary, sex, birth_date, emp_type, dname)
             PK emp_no;  dname FK → DEPARTMENT NOT NULL   (WORKS_FOR, N:1)
             emp_type ∈ {'OFFICER', 'SECRETARY'} NOT NULL  (disjoint, total ISA)
DEPARTMENT (dname, mgr_emp_no, mgr_start_date)
             PK dname;  mgr_emp_no FK → EMPLOYEE, UNIQUE, NOT NULL   (MANAGES, 1:1)
DEPT_LOCATION (dname, location)
             PK (dname, location);  dname FK → DEPARTMENT   (multivalued attribute)
PROJECT    (pnumber, pname, plocation, dname)
             PK pnumber;  pname UNIQUE;  dname FK → DEPARTMENT NOT NULL   (CONTROLS, 1:N)
WORKS_ON   (emp_no, pnumber, hours)
             PK (emp_no, pnumber);  emp_no FK → EMPLOYEE, pnumber FK → PROJECT   (M:N)
DEPENDENT  (emp_no, dep_name, birth_date, relationship)
             PK (emp_no, dep_name);  emp_no FK → EMPLOYEE ON DELETE CASCADE   (weak entity)
```

**Mapping rules used**

1. Each strong entity → a table with its key as PK; the weak entity takes the owner's key + partial key as PK.
2. 1 : 1 MANAGES → FK on the total side (DEPARTMENT), with the relationship attribute start\_date.
3. 1 : N relationships (WORKS\_FOR, CONTROLS) → FK on the N side.
4. M : N WORKS\_ON → separate table, PK = both keys, plus *hours*.
5. Multivalued *location* → separate table.
6. Disjoint, total specialisation without own attributes → a type attribute in EMPLOYEE. (Alternative: OFFICER(<u>emp\_no</u>) and SECRETARY(<u>emp\_no</u>), each emp\_no FK → EMPLOYEE.)

Total: **6 relations**.$a7f823a38$, $a61b65b91$Examiners look for the weak entity DEPENDENT with a partial key, hours on the M:N WORKS_ON relationship, start_date on MANAGES and a separate table for the multivalued location; write the assumptions first.$a61b65b91$, $ae91549ab$[{"point": "Assumptions stated", "marks": 1}, {"point": "Entities with keys, multivalued location, weak entity DEPENDENT with partial key", "marks": 3}, {"point": "Relationships with cardinality, participation and attributes (start_date, hours); disjoint total ISA", "marks": 3}, {"point": "Relational schema with correct PK / FK for all relations", "marks": 5}]$ae91549ab$::jsonb, 12, $a60dccaca$written$a60dccaca$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac4218550$6d2f5df7-53b2-489c-bcd8-69d60241adde$ac4218550$::uuid, $a6abfa05b$### (a) ER diagram

**Assumptions**

- An institution conducts one cultural event **every year**, so over the years it has many events: INSTITUTION 1 : N CULTURAL\_EVENT, with *year* stored on the event (UNIQUE(inst\_ID, year)). Every event belongs to one institution (total).
- PERSON attends many events and an event has many persons: ATTENDS is **M : N**.
- PERSON is specialised into EMPLOYEE (salary), STUDENT (CGPA) and STAFF (working\_hrs): "either ... or" means **disjoint**; taken as partial (visitors who are none of the three may exist).
- "All students are managed by both employees and staff": one employee (or staff member) manages many students, each student has one employee manager and one staff manager → EMP\_MANAGES and STAFF\_MANAGES are **1 : N**.
- Every event has many sessions; a session belongs to one event (1 : N, session total).
- PARTICIPATES (STUDENT–SESSION) is **M : N**. COORDINATES is **1 : N**: each session has one student coordinator (total), a student may coordinate several sessions.
- AWARD is a **weak entity** (awardName is unique only within its session), owned by SESSION through the identifying relationship HAS\_AWARD; partial key awardName.

![ER diagram for institutions, cultural events, sessions, awards and persons (Employee / Student / Staff). Entity boxes list attributes, underlined = key, dashed underline = partial key, double rectangle / double diamond = weak entity / identifying relationship, double line = total participation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679303/focus_fox/pyq_answers/dbms/6d2f5df7-1.png)

*ER diagram for institutions, cultural events, sessions, awards and persons (Employee / Student / Staff). Entity boxes list attributes, underlined = key, dashed underline = partial key, double rectangle / double diamond = weak entity / identifying relationship, double line = total participation*

### (b) Relational schema

```
INSTITUTION    (inst_ID, inst_Name, domain)                         PK inst_ID
CULTURAL_EVENT (eventID, eventName, eventTheme, budget, year, inst_ID)
                 PK eventID;  inst_ID FK → INSTITUTION NOT NULL;  UNIQUE(inst_ID, year)
PERSON         (personID, personName, age, address)                 PK personID
EMPLOYEE       (personID, salary)          PK personID, FK → PERSON
STAFF          (personID, working_hrs)     PK personID, FK → PERSON
STUDENT        (personID, CGPA, emp_mgr_ID, staff_mgr_ID)
                 PK personID, FK → PERSON
                 emp_mgr_ID FK → EMPLOYEE(personID);  staff_mgr_ID FK → STAFF(personID)
ATTENDS        (personID, eventID)         PK (personID, eventID); FKs → PERSON, CULTURAL_EVENT
SESSION        (sessionID, sessionName, sessionType, eventID, coordinator_ID)
                 PK sessionID;  eventID FK → CULTURAL_EVENT NOT NULL
                 coordinator_ID FK → STUDENT(personID) NOT NULL
PARTICIPATES   (student_ID, sessionID)     PK (student_ID, sessionID)
                 student_ID FK → STUDENT, sessionID FK → SESSION
AWARD          (sessionID, awardName, prize_money)
                 PK (sessionID, awardName);  sessionID FK → SESSION ON DELETE CASCADE
```

**Mapping rules used**: one table per strong entity; superclass/subclass mapped as a PERSON table plus one table per subclass sharing personID (works for a disjoint, partial ISA); 1 : N relationships (CONDUCTS, HAS\_SESSION, COORDINATES, EMP\_MANAGES, STAFF\_MANAGES) as FKs on the N side; M : N relationships (ATTENDS, PARTICIPATES) as separate tables; the weak entity AWARD takes the owner's key + partial key as PK. Total: **10 relations**.$a6abfa05b$, $aa79555ea$AWARD is the weak entity ("identified by awardName within its own session"); use an ISA for Employee/Student/Staff and two separate relationships between STUDENT and SESSION (participates, coordinates).$aa79555ea$, $afb88267d$[{"point": "Assumptions stated", "marks": 1}, {"point": "Entities with keys and disjoint specialisation of PERSON", "marks": 2.5}, {"point": "Weak entity AWARD with identifying relationship and partial key", "marks": 1.5}, {"point": "Relationships with correct cardinality and participation", "marks": 2}, {"point": "Relational schema with PK / FK for all relations", "marks": 5}]$afb88267d$::jsonb, 12, $ada9af920$adapted$ada9af920$, $a49f88ced$rdb23-2a$a49f88ced$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4f0b8de6$ac81f392-a5c3-471b-b0d8-aac0180dbe48$a4f0b8de6$::uuid, $ad8c6055f$### (a) ER diagram

**Assumptions**

- *model\_no* and *capacity* are simple attributes of AIRPLANE (model is not modelled as a separate entity). reg\_no is the key.
- Every flight is carried out by exactly one airplane (FLIGHT total); an airplane carries many flights over time: CARRIED\_BY is **N : 1**.
- A passenger may book many flights and a flight has many passengers: BOOKS is **M : N** with attribute *seat\_no*; one passenger books at most one seat per flight.
- PILOT is a subclass of EMPLOYEE (emp\_id, name) with its own attribute licence\_no.
- CAN\_FLY is **M : N** (a pilot can fly various airplanes, an airplane can be flown by many pilots).
- ALLOTTED is **N : 1**: each pilot is allotted to exactly one flight (total), a flight may have several pilots (captain, co-pilot).
- Departure / arrival date-time are single attributes (date and time together).

![ER diagram of the flight database: Chen notation, entity boxes list attributes, underlined = key, double line = total participation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679311/focus_fox/pyq_answers/dbms/ac81f392-1.png)

*ER diagram of the flight database: Chen notation, entity boxes list attributes, underlined = key, double line = total participation*

### (b) Relational schema

```
AIRPLANE  (reg_no, model_no, capacity)                         PK reg_no
FLIGHT    (flight_no, dep_airport, dest_airport, dep_date_time, arr_date_time, reg_no)
            PK flight_no;  reg_no FK → AIRPLANE NOT NULL          (CARRIED_BY, N:1)
PASSENGER (email, given_names, surname)                        PK email
BOOKING   (email, flight_no, seat_no)
            PK (email, flight_no);  email FK → PASSENGER, flight_no FK → FLIGHT
            UNIQUE (flight_no, seat_no)                           (BOOKS, M:N)
EMPLOYEE  (emp_id, name)                                       PK emp_id
PILOT     (emp_id, licence_no, flight_no)
            PK emp_id, FK → EMPLOYEE;  flight_no FK → FLIGHT NOT NULL   (ALLOTTED, N:1)
CAN_FLY   (emp_id, reg_no)
            PK (emp_id, reg_no);  emp_id FK → PILOT, reg_no FK → AIRPLANE   (M:N)
```

**Mapping rules used**: one table per entity; subclass PILOT gets the superclass key emp\_id as PK and FK; N : 1 relationships (CARRIED\_BY, ALLOTTED) become FKs on the N side with NOT NULL for total participation; M : N relationships (BOOKS, CAN\_FLY) become separate tables whose PK is the pair of keys; *seat\_no* goes with the BOOKS relationship, and UNIQUE(flight\_no, seat\_no) stops a seat from being sold twice. Total: **7 relations**.$ad8c6055f$, $a0b95b6b9$Put seat_no on the BOOKS relationship, not on PASSENGER or FLIGHT; "carried out by a single airplane" and "allotted to only one flight" fix the N:1 cardinalities.$a0b95b6b9$, $a36f49e3e$[{"point": "Assumptions stated", "marks": 1}, {"point": "Entities with attributes and keys (pilot as employee)", "marks": 3}, {"point": "Relationships with correct cardinality and participation, seat_no on BOOKS", "marks": 3}, {"point": "Relational schema with PK / FK for all relations", "marks": 5}]$a36f49e3e$::jsonb, 12, $aca3c0e61$written$aca3c0e61$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2fec0def$5e51d078-54aa-4abb-9d96-9a77d0c6f0c4$a2fec0def$::uuid, $adcd6a571$**Extraneous attribute**: an attribute A in an FD α → β of F is **extraneous** if it can be removed without changing F⁺.
- A ∈ α is extraneous if (α − A)⁺ computed under F contains β.
- A ∈ β is extraneous if, after replacing α → β by α → (β − A), α⁺ still contains A.

**Canonical cover of F = {W→X, Y→X, Z→WXY, WY→Z}**

**Step 1: single attribute on the RHS.**

```
F = { W→X,  Y→X,  Z→W,  Z→X,  Z→Y,  WY→Z }
```

**Step 2: extraneous LHS attributes** (only WY → Z has two):

```
Is W extraneous?  Y⁺ = {Y, X}  → no Z  ⇒ keep W
Is Y extraneous?  W⁺ = {W, X}  → no Z  ⇒ keep Y
```

**Step 3: redundant FDs** (closure of the LHS without the FD):

| FD | Closure without it | Redundant? |
|---|---|---|
| W → X | W⁺ = {W} | No |
| Y → X | Y⁺ = {Y} | No |
| Z → W | Z⁺ = {Z, X, Y} | No |
| Z → X | Z⁺ = {Z, W, Y, X} (Z → W → X) | **Yes, remove** |
| Z → Y | Z⁺ = {Z, W, X} | No |
| WY → Z | {W, Y}⁺ = {W, Y, X} | No |

**Step 4: combine by union.**

```
Fc = { W → X,  Y → X,  Z → WY,  WY → Z }
```

Check: under F<sub>c</sub>, Z⁺ = {Z, W, Y, X}, so Z → WXY still holds; F ≡ F<sub>c</sub>.$adcd6a571$, $a9879a6fd$Define extraneous for both sides, then follow the order: split RHS, remove extraneous LHS attributes, remove redundant FDs, union. Z → X is the only redundant FD (via Z → W → X).$a9879a6fd$, $ae5d17a15$[{"point": "Definition of extraneous attribute", "marks": 1}, {"point": "RHS split and extraneous-attribute check on WY → Z", "marks": 1}, {"point": "Redundant FD Z → X found with closures", "marks": 1}, {"point": "Final canonical cover {W→X, Y→X, Z→WY, WY→Z}", "marks": 1}]$ae5d17a15$::jsonb, 4, $a2284da53$written$a2284da53$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ce0b7db$d1dbbe7c-dc8a-47ec-a7ee-51108374878a$a8ce0b7db$::uuid, $a4e979721$BCNF requires that for every non-trivial X → Y, **X is a super key**. 3NF also allows X → Y when **Y is a prime attribute**. So every BCNF relation is in 3NF, but not the reverse.

```
R(Student, Course, Teacher)   F = { Student Course → Teacher,  Teacher → Course }
Candidate keys: {Student, Course}, {Student, Teacher}   → all three attributes are prime
Teacher → Course : Teacher is not a super key, but Course is prime  → allowed in 3NF, violates BCNF
```

R is in 3NF but **not in BCNF** (redundancy: a teacher's course is repeated for every student), which shows BCNF is the stricter form.$a4e979721$, $a91219a96$The example must have a non-key determinant whose RHS is prime; otherwise it is not even in 3NF.$a91219a96$, null, 1, $a0a8c3260$website$a0a8c3260$, $a1a2e1660$es24-1b$a1a2e1660$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c4986c7$e485ab11-7c0d-40a6-9d3f-cee6ca372645$a0c4986c7$::uuid, $adca0d47a$**Step 1: candidate key.** A and B never appear on a right side, so both are in every key.

```
{A, B}⁺ : AB → CE ⇒ {A, B, C, E};  BC → D ⇒ {A, B, C, D, E} = R
A⁺ = {A},  B⁺ = {B}
Candidate key = AB (only one).   Prime: A, B    Non-prime: C, D, E
```

**Step 2: check each FD.**

| FD | LHS super key? | RHS prime? | Partial dependency? | Violates |
|---|---|---|---|---|
| AB → CE | Yes | - | No | none |
| BC → D | No | No | No (BC is not a subset of AB) | 3NF (transitive AB → BC → D) |
| C → E | No | No | No (C is not part of AB) | 3NF (transitive AB → C → E) |

- **2NF** ✔: no non-prime attribute depends on A alone or B alone (A⁺ = A, B⁺ = B).
- **3NF** ✘: BC → D and C → E are transitive dependencies of non-prime attributes.

**Highest normal form = 2NF.**

> **Note:** a 3NF decomposition would be R1(A, B, C), R2(B, C, D), R3(C, E).$adca0d47a$, $a48e573b5$BC → D is not a partial dependency because BC is not a proper subset of the key AB; it is transitive. Show A⁺ and B⁺ to prove 2NF.$a48e573b5$, $ad29edcd4$[{"point": "Closure and candidate key AB", "marks": 1.5}, {"point": "FD-by-FD check (no partial, transitive dependencies)", "marks": 1.5}, {"point": "Conclusion: 2NF", "marks": 1}]$ad29edcd4$::jsonb, 4, $a47c0bdd5$written$a47c0bdd5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac6e67e27$4256141b-7037-4a7c-b0e8-724b9699346c$ac6e67e27$::uuid, $a33827292$**a. Candidate keys**

C and E never appear on any right-hand side, so they must be in every key.

```
CE⁺ = {C, E}  → (CE → D) {C, E, D} → (D → B) {C, E, D, B} → (C → A) {A, B, C, D, E} = R
C⁺ = {C, A}     E⁺ = {E}     → neither alone is a key
Candidate key = CE (the only one).   Prime: C, E    Non-prime: A, B, D
```

**b. Highest normal form**

| FD | BCNF? (LHS super key) | 3NF? (or RHS prime) | 2NF? (no partial dep.) |
|---|---|---|---|
| CE → D | Yes | Yes | Yes |
| D → B | No | No (B non-prime, transitive) | Yes |
| C → A | No | No | **No**: C is part of key CE, A non-prime |

C → A is a **partial dependency**, so R is not in 2NF. All values are atomic, so R is in **1NF** only.

**c. BCNF decomposition**

1. C → A violates BCNF (C⁺ = CA). Split R into **R1(C, A)** and R'(B, C, D, E). FDs on R': CE → D, D → B.
2. In R'(B, C, D, E) key is CE; D → B violates BCNF (D⁺ = DB). Split into **R2(D, B)** and **R3(C, D, E)**.
3. Check: R1(C, A) key C; R2(D, B) key D; R3(C, D, E) key CE with CE → D. Every determinant is a key, so all are in BCNF.

```
Final: R1(C, A),  R2(D, B),  R3(C, E, D)
```

**Lossless**: each split was on X → Y with X a key of one part (C in R1, D in R2). **Dependency preserving**: C → A in R1, D → B in R2, CE → D in R3, so all FDs are kept.$a33827292$, $afe2b0275$Do not stop at "not in BCNF": the question asks for the best NF, which is 1NF because of the partial dependency C → A. Decompose on one violating FD at a time and re-check each part.$afe2b0275$, $a1a10536b$[{"point": "Closure of CE and conclusion that CE is the only candidate key", "marks": 1.5}, {"point": "Partial dependency C → A identified, highest NF = 1NF", "marks": 1.5}, {"point": "BCNF decomposition into (C,A), (D,B), (C,D,E) with justification", "marks": 2}]$a1a10536b$::jsonb, 5, $ad4c106b9$website$ad4c106b9$, $a35d70206$es24-2a$a35d70206$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af8f6fac0$ba8d52dd-d490-468b-856f-bfedd2e210a8$af8f6fac0$::uuid, $a20c8076a$F = {UV→WX, U→V, VY→XU, Y→X, W→X}

**Step 1: single attribute on the right (decomposition rule).**

```
F1 = { UV→W,  UV→X,  U→V,  VY→X,  VY→U,  Y→X,  W→X }
```

**Step 2: remove extraneous attributes from the left sides.**

```
UV→W :  is V extraneous?  U⁺ = {U, V, W, X} ∋ W   ⇒ yes → U→W
UV→X :  is V extraneous?  U⁺ ∋ X                   ⇒ yes → U→X
VY→X :  is V extraneous?  Y⁺ = {Y, X} ∋ X           ⇒ yes → Y→X (duplicate, drop)
VY→U :  is V extraneous?  Y⁺ = {Y, X}  ∌ U          ⇒ no
        is Y extraneous?  V⁺ = {V}     ∌ U          ⇒ no
F2 = { U→W,  U→X,  U→V,  VY→U,  Y→X,  W→X }
```

**Step 3: remove redundant FDs** (closure of the LHS using the other FDs).

| FD | Closure without it | Redundant? |
|---|---|---|
| U → W | U⁺ = {U, X, V} | No |
| U → X | U⁺ = {U, W, V, X} (U → W → X) | **Yes, remove** |
| U → V | U⁺ = {U, W, X} | No |
| VY → U | {V, Y}⁺ = {V, Y, X} | No |
| Y → X | Y⁺ = {Y} | No |
| W → X | W⁺ = {W} | No |

**Step 4: union of FDs with the same LHS.**

```
Fc = { U → VW,   VY → U,   Y → X,   W → X }
```

**Verification**: under F<sub>c</sub>, {U, V}⁺ = {U, V, W, X} (gives UV → WX), {V, Y}⁺ = {V, Y, U, X, W} (gives VY → XU), and every FD of F<sub>c</sub> is implied by F, so F ≡ F<sub>c</sub>. (Candidate keys of R: UY and VY.)$a20c8076a$, $a5c05c91a$Do the extraneous-attribute step before the redundant-FD step; U → X becomes redundant only after UV → W has been reduced to U → W.$a5c05c91a$, $a891d0b10$[{"point": "Splitting RHS into single attributes", "marks": 1}, {"point": "Extraneous V found in UV→W, UV→X, VY→X with closures", "marks": 2}, {"point": "Redundant FD U → X removed (closure test for every FD)", "marks": 1.5}, {"point": "Final canonical cover {U→VW, VY→U, Y→X, W→X} with check", "marks": 1.5}]$a891d0b10$::jsonb, 6, $a809fd45e$written$a809fd45e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae6b4e95e$89127754-ce59-4e28-9e24-d43c63a5cc31$ae6b4e95e$::uuid, $a2cfcb02e$### (a) Candidate keys, prime and non-prime attributes

A never appears on a right side, so A is in every key; A⁺ = {A} is not enough.

```
{A, B}⁺ : AB → C ⇒ ABC;  C → D ⇒ ABCD = R     ✔
{A, C}⁺ : C → B ⇒ ABC;   C → D ⇒ ABCD = R     ✔
{A, D}⁺ = {A, D}                                ✘
```

- **Candidate keys: AB, AC**
- **Prime attributes: A, B, C**   **Non-prime: D**

### (b) Normal form and normalisation

| FD | LHS super key? | RHS prime? | Problem |
|---|---|---|---|
| AB → C | Yes | - | none |
| C → B | No | Yes (B prime) | violates BCNF only |
| C → D | No | No | **partial dependency**: C ⊂ key AC, D non-prime |

C → D is a partial dependency, so R is **not in 2NF**, hence **neither in 3NF nor in BCNF**; R is only in **1NF**.

**3NF decomposition (synthesis from the canonical cover Fc = {AB → C, C → BD}):**

```
R1(A, B, C)   FDs: AB → C, C → B    keys AB, AC   (contains a key of R ⇒ lossless)
R2(C, B, D)   FDs: C → BD           key C          BCNF
```

R1 is in 3NF (C → B has a prime RHS) but not BCNF. The decomposition is lossless (R1 ∩ R2 = {B, C} contains C, the key of R2) and dependency preserving.

**BCNF**: decompose R1 further on C → B into **(C, B)** (already inside R2) and **(A, C)**:

```
BCNF result: R2(C, B, D) with key C,   R3(A, C) with key AC
```

This is lossless, but AB → C is no longer preserved, so the 3NF design {R1, R2} is usually preferred.$a2cfcb02e$, $a60f4c40c$Find both keys (AB and AC) before classifying: C → D is partial because C is part of the key AC. Mention that BCNF here loses AB → C.$a60f4c40c$, $a686b5201$[{"point": "Closures and candidate keys AB, AC", "marks": 1.5}, {"point": "Prime / non-prime attributes", "marks": 0.5}, {"point": "Partial dependency C → D: not 2NF, so not 3NF or BCNF", "marks": 1.5}, {"point": "Lossless 3NF decomposition R1(A,B,C), R2(C,B,D)", "marks": 1.5}, {"point": "BCNF decomposition and dependency-preservation remark", "marks": 1}]$a686b5201$::jsonb, 6, $a456484e0$written$a456484e0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9fd6783f$b90981ca-82bc-4fa3-a606-2b403243e52a$a9fd6783f$::uuid, $a0c23953c$### (a) Canonical cover of F = {A→BC, B→C, A→B, AB→C}

**Step 1: union rule** (combine FDs with the same LHS):

```
A→BC and A→B  ⇒  A→BC
F = { A→BC,  B→C,  AB→C }
```

**Step 2: extraneous attribute on the LHS of AB → C.**

```
Is A extraneous?  B⁺ (under F) = {B, C} ∋ C   ⇒ yes, AB→C becomes B→C (already present)
F = { A→BC,  B→C }
```

**Step 3: extraneous attribute on the RHS of A → BC.**

```
Is C extraneous?  Using {A→B, B→C}: A⁺ = {A, B, C} ∋ C   ⇒ yes
F = { A→B,  B→C }
```

**Step 4: check again**: no LHS has two attributes; removing A → B gives A⁺ = {A}, removing B → C gives B⁺ = {B}, so neither is redundant and no FD has the same LHS twice.

```
Fc = { A → B,   B → C }
```

### (b) F<sub>c</sub> is equivalent to F

Two sets are equivalent if each FD of one is implied by the other (F⁺ = F<sub>c</sub>⁺).

| FD of F | Closure of LHS under Fc | Implied? |
|---|---|---|
| A → BC | A⁺ = {A, B, C} | Yes |
| B → C | B⁺ = {B, C} | Yes |
| A → B | A⁺ = {A, B, C} | Yes |
| AB → C | {A, B}⁺ = {A, B, C} | Yes |

| FD of Fc | Closure of LHS under F | Implied? |
|---|---|---|
| A → B | A⁺ = {A, B, C} | Yes |
| B → C | B⁺ = {B, C} | Yes |

F ⊆ F<sub>c</sub>⁺ and F<sub>c</sub> ⊆ F⁺, therefore **F ≡ F<sub>c</sub>**.$a0c23953c$, $a826b18da$This is Korth's standard example: show both the LHS extraneous test (A in AB → C) and the RHS extraneous test (C in A → BC), then prove equivalence in both directions.$a826b18da$, $a335af3fa$[{"point": "Union of A→BC and A→B", "marks": 1}, {"point": "A extraneous in AB → C", "marks": 1.5}, {"point": "C extraneous in A → BC; Fc = {A→B, B→C}", "marks": 1.5}, {"point": "Equivalence shown in both directions with closures", "marks": 2}]$a335af3fa$::jsonb, 6, $a68012573$written$a68012573$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a32eef5ea$6c34170e-93ef-4f4e-bb2d-d689441ace09$a32eef5ea$::uuid, $a9dc7de05$### (a) The decomposition is lossy

A binary decomposition is lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺.

```
R1 ∩ R2 = {A, B, C} ∩ {D, E} = ∅
∅⁺ = ∅  (no FD has an empty LHS), so ∅ → ABC and ∅ → DE do not hold   ⇒ LOSSY
```

**Counter-example instance** satisfying BD → E and A → C:

| A | B | C | D | E |
|---|---|---|---|---|
| a1 | b1 | c1 | d1 | e1 |
| a2 | b2 | c2 | d2 | e2 |

π<sub>ABC</sub>(r) ⋈ π<sub>DE</sub>(r) is a Cartesian product (no common attribute), giving 2 × 2 = 4 tuples, e.g. (a1, b1, c1, d2, e2), which was not in r. Spurious tuples appear, so the join is lossy.

### (b) Adding one dependency X → Y

> **Note:** As printed, R1 and R2 share **no attribute**, so no FD X → Y between single attributes can make the decomposition lossless (the join is always a Cartesian product). The paper most likely meant R2 to share one attribute with R1; the two usual readings are solved below.

- **R2 = (B, D, E)**, common attribute B. Add **B → D**: then B → D and BD → E give B → BDE = R2, so R1 ∩ R2 → R2 ⇒ **lossless**. (B → A also works: B → A → C gives B → ABC = R1.)
- **R2 = (A, D, E)**, common attribute A. Add **A → B**: then A → B and A → C give A → ABC = R1, so R1 ∩ R2 → R1 ⇒ **lossless**.

Rule used: choose X = the common attribute and Y so that X⁺ covers all of R1 or all of R2.$a9dc7de05$, $ac57a80e6$Use the test R1 ∩ R2 → R1 or R1 ∩ R2 → R2 and show a small counter-example instance for the lossy case.$ac57a80e6$, $affd169e7$[{"point": "Lossless-join test stated", "marks": 1}, {"point": "Lossy shown (empty / non-key intersection, spurious tuple example)", "marks": 2}, {"point": "Single FD X → Y making it lossless, with closure justification", "marks": 2}]$affd169e7$::jsonb, 5, $a8b447c97$written$a8b447c97$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4346cc88$f8328998-22d1-4a4c-83de-78e092c91a8e$a4346cc88$::uuid, $a6255c804$### (a) Candidate keys

F = {A → BC, B → E, E → DA}. Every attribute appears on some right side, so test closures:

```
A⁺ : A → BC ⇒ ABC;  B → E ⇒ ABCE;  E → DA ⇒ ABCDE   ✔
B⁺ : B → E ⇒ BE;    E → DA ⇒ ABDE;  A → BC ⇒ ABCDE   ✔
E⁺ : E → DA ⇒ ADE;  A → BC ⇒ ABCDE                    ✔
C⁺ = {C},  D⁺ = {D},  {C, D}⁺ = {C, D}                ✘
```

**Candidate keys: A, B, E** (single attributes, so all are minimal). Prime: A, B, E; non-prime: C, D.

### (b) Is S in 3NF? **Yes.**

| FD | LHS super key? |
|---|---|
| A → BC | Yes (A is a key) |
| B → E | Yes (B is a key) |
| E → DA | Yes (E is a key) |

For every non-trivial FD the LHS is a super key, so the 3NF condition holds (no partial or transitive dependency of C or D: they depend only on keys).

### (c) Is S in BCNF? **Yes.**

BCNF requires every determinant to be a super key. The determinants A, B and E are all candidate keys, so **S is in BCNF** (and therefore also in 3NF).$a6255c804$, $aaec5712b$Compute all three closures; once A, B, E are all keys, every FD has a key on the left and both answers are yes.$aaec5712b$, $a98ff7d5f$[{"point": "Closures and candidate keys A, B, E", "marks": 2}, {"point": "3NF: yes, with FD-by-FD justification", "marks": 1.5}, {"point": "BCNF: yes, every determinant is a key", "marks": 1.5}]$a98ff7d5f$::jsonb, 5, $aaa018559$written$aaa018559$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa6f15acf$7f6320d9-37d2-4288-9c30-f39e0db49869$aa6f15acf$::uuid, $a4750d19c$**Given**: r = 50000, B = 1024 bytes, R = 256 bytes, index entry R<sub>i</sub> = 8 + 8 = 16 bytes; records are unspanned.

**a) Blocking factors**

```
Data file : bfr  = ⌊B / R⌋  = ⌊1024 / 256⌋ = 4 records per block
Index file: bfr_i = ⌊B / R_i⌋ = ⌊1024 / 16⌋  = 64 entries per block
```

**b) Number of blocks**

```
Data blocks  b  = ⌈r / bfr⌉ = ⌈50000 / 4⌉ = 12500 blocks
A primary index is sparse: one entry per data block (block anchor)
Index entries r_i = b = 12500
Index blocks b_i = ⌈12500 / 64⌉ = ⌈195.31⌉ = 196 blocks
```

**c) Binary search on the data file**

```
Block accesses = ⌈log_2 b⌉ = ⌈log_2 12500⌉ = ⌈13.61⌉ = 14
```

> **Also know:** Using the primary index instead: binary search on the index file ⌈log<sub>2</sub> 196⌉ = 8 accesses, plus 1 access to the data block = **9** block accesses, a saving of 5 accesses. A two-level (multilevel) index would need only ⌈196 / 64⌉ = 4 second-level blocks, then 1 top block: 3 index levels + 1 = 4 accesses.$a4750d19c$, $adaf21040$Use floor for blocking factors and ceiling for block counts and log₂. A primary index has one entry per data **block**, not per record (that would be a dense index of 782 blocks).$adaf21040$, $a5bc1adff$[{"point": "Blocking factors 4 and 64", "marks": 1}, {"point": "Data blocks 12500 and index blocks 196 (one entry per block)", "marks": 1.5}, {"point": "Binary search 14 block accesses with log working", "marks": 1.5}]$a5bc1adff$::jsonb, 4, $ab880fac0$website$ab880fac0$, $a4bf6a352$ea22-7b$a4bf6a352$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5e8f221f$9891c57c-d5c9-4487-983e-7a2bcbdebc0b$a5e8f221f$::uuid, $ade210355$**Given**: r = 50000, B = 1024 bytes, R = 256 bytes, index entry R<sub>i</sub> = 8 + 8 = 16 bytes, unspanned records. A **secondary index** is on a **non-ordering** field, so it is **dense**: one index entry per record.

**a) Blocking factors**

```
Data file : bfr  = ⌊B / R⌋  = ⌊1024 / 256⌋ = 4 records per block
Index file: bfr_i = ⌊B / R_i⌋ = ⌊1024 / 16⌋  = 64 entries per block
```

**b) Number of blocks**

```
Data blocks   b  = ⌈r / bfr⌉ = ⌈50000 / 4⌉ = 12500 blocks
Index entries r_i = r = 50000            (dense: one per record)
Index blocks  b_i = ⌈50000 / 64⌉ = ⌈781.25⌉ = 782 blocks
```

**c) Block accesses**

```
Binary search on the data file (on its ordering field) = ⌈log_2 12500⌉ = ⌈13.61⌉ = 14
```

The indexed field is **not** the ordering field, so a binary search on that field is not possible without the index: a linear search needs b / 2 = **6250** block accesses on average (12500 in the worst case).

Using the secondary index: ⌈log<sub>2</sub> 782⌉ + 1 = 10 + 1 = **11** block accesses.

> **Note:** Compared with a primary index (196 index blocks, sparse), the secondary index is larger (782 blocks) because it must have an entry for every record.$ade210355$, $ae8e4d180$The key difference from a primary index: a secondary index is dense, so index entries = 50000 (782 blocks), not 12500. Use floor for blocking factors and ceiling for block counts and log₂.$ae8e4d180$, $a76d4d3a2$[{"point": "Blocking factors 4 and 64", "marks": 1}, {"point": "Data blocks 12500 and dense index blocks 782", "marks": 1.5}, {"point": "Binary search 14 accesses (log working), with linear-search / index remark", "marks": 1.5}]$a76d4d3a2$::jsonb, 4, $a786f8f00$adapted$a786f8f00$, $a33b01278$ea22-7b$a33b01278$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab0b7f8bc$8c05709c-73f8-407a-b802-8e464c9cd1dc$ab0b7f8bc$::uuid, $a99916d12$**Assumption**: the file is ordered on the key, so the first index level is a **sparse primary index** (one entry per data block). The dense case is shown after.

**a) Blocking factors**

```
Data file:   bfr  = ⌊B / R⌋  = ⌊1024 / 256⌋ = 4 records / block
Index file:  bfri = ⌊B / Ri⌋ = ⌊1024 / 16⌋  = 64 entries / block  (= fan-out fo)
```

**b) Number of blocks**

```
Data blocks  b  = ⌈r / bfr⌉ = ⌈50000 / 4⌉ = 12500 blocks

Level 1 entries r1 = 12500 (one per data block)  → b1 = ⌈12500 / 64⌉ = ⌈195.3⌉ = 196 blocks
Level 2 entries r2 = 196                          → b2 = ⌈196 / 64⌉   = ⌈3.06⌉  = 4 blocks
Level 3 entries r3 = 4                            → b3 = ⌈4 / 64⌉     = 1 block  (top level)

Index blocks = 196 + 4 + 1 = 201 blocks,  levels t = 3
Block accesses to find a record = t + 1 = 3 + 1 = 4
```

![Three-level index, fan-out 64](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730730/focus_fox/pyq_answers/dbms/es24-6a-46f830345c.png)

*Three-level index, fan-out 64*

> **Also know:** **If the index is dense** (unordered file / secondary key): level 1 has one entry per record: ⌈50000 / 64⌉ = ⌈781.25⌉ = 782 blocks, level 2 ⌈782 / 64⌉ = 13, level 3 = 1 → 796 index blocks, still 3 levels and 4 block accesses.$a99916d12$, $a0a32b0ca$Use floor for blocking factor (a record cannot span blocks) and ceiling for number of blocks. State the sparse/dense assumption; both are accepted if consistent.$a0a32b0ca$, $a3105b727$[{"point": "Blocking factors 4 and 64", "marks": 2}, {"point": "Data blocks 12500", "marks": 1}, {"point": "Index levels 196, 4, 1 and total 201 index blocks", "marks": 2}]$a3105b727$::jsonb, 5, $ae115a193$website$ae115a193$, $a74c10d04$es24-6a$a74c10d04$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2fca7ff2$5288619a-a419-429e-a9fc-7843f37be19d$a2fca7ff2$::uuid, $a0869ce79$| Composite key | Composite attribute |
|---|---|
| A **key made of two or more attributes** that together identify a tuple uniquely (no single one of them does). | An **attribute that can be divided into sub-attributes**, each with its own meaning. |
| Concept of **uniqueness / identification** (relational and ER level). | Concept of the **structure of one attribute** (ER level); flattened into its simple parts when mapped to tables. |
| e.g. ENROLL(<u>roll\_no, course\_id</u>, grade): neither roll\_no nor course\_id alone is unique, the pair is. | e.g. Name → (first\_name, middle\_name, last\_name); Address → (street, city, pin). |

So a composite key is a set of attributes; a composite attribute is one attribute with internal structure. A composite attribute can be part of a key, but the two ideas are independent.$a0869ce79$, $a17d03854$Give one example of each; the examiner wants the "key = identification, attribute = structure" contrast.$a17d03854$, null, 1, $af81bca7a$website$af81bca7a$, $a2d374ca9$ea22-1a$a2d374ca9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ee807e0$d7f4e7d5-8d07-4440-a2d8-6fc32adcf637$a6ee807e0$::uuid, $a160693f8$The **hierarchical data model** stores data as records arranged in a **tree** (each child has exactly one parent, parent–child links). Its disadvantages:

- **No M : N relationships**: a child can have only one parent, so many-to-many data must be duplicated → **redundancy** and possible inconsistency.
- **Rigid structure**: adding or changing relationships requires reorganising the whole tree.
- **Navigational access**: queries must follow the path from the root; access to a child only through its parent, so ad-hoc queries are hard.
- **Insertion / deletion anomalies**: a child cannot be inserted without a parent; deleting a parent deletes all its children.
- **Lack of data independence**: application programs depend on the physical tree structure.$a160693f8$, $a926272a1$Mention the one-parent tree restriction first; most other disadvantages (redundancy, anomalies) follow from it.$a926272a1$, null, 2, $aaa3ed423$written$aaa3ed423$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a03b3d873$a95b60fe-05c3-43df-859f-bbe0c14a771a$a03b3d873$::uuid, $ab8aa9817$A super key is any superset of a candidate key. Use inclusion-exclusion:

```
|SK containing A₁A₂|          = 2^{n−2}   (other n−2 attributes free)
|SK containing A₂A₃|          = 2^{n−2}
|SK containing both (A₁A₂A₃)| = 2^{n−3}

Super keys = 2^{n−2} + 2^{n−2} − 2^{n−3} = 2^{n−1} − 2^{n−3} = 3 · 2^{n−3}
```

Check, n = 3: {A₁A₂, A₂A₃, A₁A₂A₃} = 3 = 3·2⁰ ✓. For n = 5 the answer is 12.$ab8aa9817$, $a6906bd77$Do not simply add 2<sup>n−2</sup> + 2<sup>n−2</sup>: the super keys containing A₁A₂A₃ are counted twice and must be subtracted once.$a6906bd77$, null, 1, $a34420b55$website$a34420b55$, $a220395de$ea22-1b$a220395de$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aff102727$49a4d367-b907-4616-baf0-697d7b4f51d0$aff102727$::uuid, $a85e28b60$The **network data model** (CODASYL) stores records connected by **links / owner–member sets**, forming a graph, so a record can have several parents. Its disadvantages:

- **Complexity**: the many pointers (sets) make the schema and its maintenance complex.
- **Navigational, record-at-a-time access**: programmers must traverse links explicitly; no simple declarative query language.
- **Lack of structural (data) independence**: changing a set or link structure forces application programs to change.
- **M : N relationships** still need an extra link (intersection) record type.
- Difficult to design and use for end users compared with tables in the relational model.$a85e28b60$, $aa6ec86d2$Contrast with the relational model: the network model is navigational and structurally dependent.$aa6ec86d2$, null, 2, $a0da4f638$written$a0da4f638$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a396db748$f9c96f63-ad28-4308-b8dd-b946434b2554$a396db748$::uuid, $ad97fc4f0$**Reading the diagram** (Korth convention: an arrow points to the "one" side, a double line is total participation):

- **R1**: arrows to both E1 and E2 → **one-to-one**; E1 has **total** participation (double line), E2 partial.
- **R2**: arrow to E3 → **many-to-one** from E2 to E3; E2 has **total** participation.
- Keys assumed: A for E1, C for E2, E for E3.

**Minimisation**: a 1:1 or N:1 relationship is merged into the table of the entity on the "many" / total side, so R1 and R2 need no table of their own:

```
E1_R1 (A, B, C)     C → FK to E2, UNIQUE, NOT NULL (E1 total in R1)
E2_R2 (C, D, E)     E → FK to E3, NOT NULL (E2 total in R2)
E3    (E, F, G)
```

**Minimum number of relations = 3.**$ad97fc4f0$, $ae1b25465$E1 and E2 cannot be merged into one table here: only E1 is total in R1, so E2 entities without a partner would leave E1's key A NULL. Merging two entity sets is allowed only when the 1:1 relationship is total on both sides.$ae1b25465$, null, 1, $aed2ee4bd$website$aed2ee4bd$, $acaef123e$ea22-1c$acaef123e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acf21b11d$0b718dfa-b299-417a-ad48-2c809e6a78df$acf21b11d$::uuid, $a550de3ce$The **relational data model** represents data as a collection of **tables (relations)** of rows and columns, related through common key values. Advantages:

- **Simplicity**: data is seen as tables, easy to understand and design.
- **Data independence**: logical and physical structures are separated; tables can be changed without rewriting programs.
- **Powerful declarative query languages** (relational algebra, SQL): the user says *what* to retrieve, not *how*.
- **Flexibility**: any relationship (1:1, 1:N, M:N) is expressed through keys and joins; no fixed access paths.
- **Integrity and normalisation**: keys, foreign keys and constraints, plus normal forms, reduce redundancy and anomalies.
- Strong mathematical foundation (set theory), multi-user support and security through views and GRANT.$a550de3ce$, $a242625a5$Five or six crisp points are enough; mention data independence and SQL explicitly.$a242625a5$, null, 2, $aebecdd8f$written$aebecdd8f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae65e9a97$c5f998e1-b858-4fa1-9c98-08649a718778$ae65e9a97$::uuid, $adfeb3d80$A **partial dependency** exists when a **non-prime attribute** is functionally dependent on a **proper subset of a candidate key** (not on the whole key). It can occur only when a candidate key is composite, and a relation with a partial dependency is **not in 2NF**.

> **Example:** RESULT(<u>roll\_no, course\_id</u>, student\_name, grade), key = {roll\_no, course\_id}  
>  roll\_no → student\_name is a partial dependency (student\_name depends on only part of the key); grade depends on the whole key (full dependency). Fix: split into STUDENT(<u>roll\_no</u>, student\_name) and RESULT(<u>roll\_no, course\_id</u>, grade).$adfeb3d80$, null, null, 1, $a78665e7b$website$a78665e7b$, $a3627a33f$ea22-1d$a3627a33f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5ab4dbd1$8a9d2684-1397-4e02-a0b2-aed86ec83ef0$a5ab4dbd1$::uuid, $a7f831daf$The **Entity-Relationship (ER) model** is a high-level conceptual data model that describes data as **entities**, **attributes** and **relationships**, drawn as an ER diagram. Advantages:

- **Simple and easy to understand**: diagrams can be read by non-technical users, so it is a good communication tool between designers and users.
- **Visual representation** of the whole database structure (entities, keys, cardinality, participation).
- **Conceptual / DBMS-independent**: design is done before choosing a specific DBMS.
- **Easy conversion to tables**: well-defined rules map an ER diagram to a relational schema.
- **Expressive**: supports weak entities, specialisation / generalisation and aggregation; helps catch design errors early.$a7f831daf$, $a8167d7fe$Stress that it is a conceptual design tool that is easy to convert into relations.$a8167d7fe$, null, 2, $af2c98b36$written$af2c98b36$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a75249f6d$b2253299-98bf-4842-b70c-a2f476330a40$a75249f6d$::uuid, $a54357a46$**True.** Take R(A, B) with atomic values (so it is in 1NF). Only four cases are possible for its non-trivial FDs:

| FDs that hold | Candidate key(s) | BCNF? |
|---|---|---|
| none | AB | Yes (no non-trivial FD to violate) |
| A → B | A | Yes, LHS A is a super key |
| B → A | B | Yes, LHS B is a super key |
| A → B and B → A | A, B | Yes, both LHS are super keys |

In every case the left side of each non-trivial FD is a super key, so **every binary relation is in BCNF**.$a54357a46$, null, null, 1, $a39f6eae6$website$a39f6eae6$, $ab0d92603$ea22-1e$ab0d92603$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7650ec46$8fb81859-c525-42ff-9eca-613e58ce482a$a7650ec46$::uuid, $aedd931cb$**Dirty read** (temporary update, W-R conflict): a transaction reads a value written by another transaction that has **not yet committed**. If the writer later aborts, the reader has used a value that never officially existed.

```
T1: R(A), W(A)                  ......  abort
T2:                R(A) (dirty), W(A), commit
```

**Blind write**: a transaction **writes a data item without reading it first** (e.g. T2: W(A) with no earlier R(A) in T2). Blind writes are what make some schedules **view serializable but not conflict serializable**.$aedd931cb$, null, null, 1, $a1e79ac43$website$a1e79ac43$, $a3fe0bee6$ea22-1f$a3fe0bee6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afeeac78c$34fcdbad-cb2a-4ff5-94b4-b6b895835af9$afeeac78c$::uuid, $a5a7cef48$A schedule is **conflict serializable** if it is **conflict equivalent** to some serial schedule, i.e. it can be turned into a serial schedule by swapping adjacent **non-conflicting** operations. Two operations conflict if they belong to different transactions, access the same item and at least one is a write (R-W, W-R, W-W).

**Test**: draw the precedence graph (edge Ti → Tj for each conflicting pair where Ti's operation comes first). The schedule is conflict serializable **iff the graph has no cycle**; a topological order gives the equivalent serial schedule.$a5a7cef48$, $a6424d566$Strictly it is a schedule (not a transaction) that is conflict serializable: say so in one phrase.$a6424d566$, null, 1, $acf344b53$website$acf344b53$, $a3df1a224$es24-1h$a3df1a224$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a76d4e524$43b98407-4a15-45b8-876b-11d0ffd245ce$a76d4e524$::uuid, $a4ef9b5e4$| B tree | B+ tree |
|---|---|
| Keys and data (record pointers) stored in **all nodes**, internal and leaf | Record pointers only in **leaf nodes**; internal nodes hold only routing keys |
| Each key appears **once** in the tree | Keys of internal nodes are **repeated** in the leaves |
| Leaves are **not linked**; range query needs a tree traversal | Leaves form a **linked list**: fast sequential / range scans |
| Search may end at an internal node (faster for one key) | Every search goes to a leaf (uniform cost) |
| Deletion is complex (key may be in an internal node) | Deletion always from a leaf: simpler |
| Lower fan-out (internal nodes carry data pointers) | Higher fan-out, so a shorter tree |$a4ef9b5e4$, null, null, 1, $af987f8f3$website$af987f8f3$, $aeace39e5$ea22-1h$aeace39e5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5b8fb003$c8e42002-d918-4727-ba24-9a8ee77d0a74$a5b8fb003$::uuid, $aba92f886$| Primary index | Clustering index |
|---|---|
| Data file is ordered on a **key** field (unique values) | Data file is ordered on a **non-key** field (duplicates allowed) |
| One index entry **per data block** (block anchor = first record of the block): sparse | One index entry **per distinct value** of the field, pointing to the first block holding that value: sparse |
| e.g. EMPLOYEE file sorted on emp\_id, index on emp\_id | e.g. EMPLOYEE file sorted on dept\_no, index on dept\_no |

A file can have at most one of the two, since it can be physically ordered on only one field. (Silberschatz uses "primary index" for any index whose search key defines the file's order, i.e. a clustering index; the distinction above is Elmasri & Navathe's.)$aba92f886$, null, null, 1, $a7fd2c1b8$website$a7fd2c1b8$, $a2864accf$ea22-1i$a2864accf$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7cf67876$2c94a164-35f7-4f0c-9ef1-307166e0b606$a7cf67876$::uuid, $a48cb85cc$A **Database Administrator (DBA)** is the person (or team) who has **central control over both the data and the programs** that access it. The DBA designs, implements, secures and maintains the database so that it is available, consistent and efficient for all users.

![Main responsibilities of the DBA](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730702/focus_fox/pyq_answers/dbms/ea22-2a-286060b994.png)

*Main responsibilities of the DBA*

**Roles / functions of the DBA** (Silberschatz):

1. **Schema definition**: creates the conceptual (logical) schema by executing DDL statements.
2. **Storage structure and access-method definition**: decides file organisation, indexes, physical placement of data.
3. **Schema and physical-organisation modification**: changes the schema or physical layout when requirements change or to improve performance.
4. **Granting authorization for data access**: decides who can see or change which data (GRANT / REVOKE, roles) and enforces security.
5. **Specifying integrity constraints**: keys, domain and referential constraints that the DBMS checks on every update.
6. **Routine maintenance**: periodic **backups** and **recovery** after failures, monitoring free disk space, performance monitoring and tuning, installing upgrades.
7. **Liaison with users**: understands user requirements, helps application developers, documents standards.$a48cb85cc$, $a10eb2ce4$List at least five roles with one line each; "central control over data and programs" is the textbook definition.$a10eb2ce4$, $a3f8abe4c$[{"point": "Definition of DBA (central control of data and programs)", "marks": 1}, {"point": "Schema, storage structure and modification roles", "marks": 1}, {"point": "Authorization / security and integrity constraints", "marks": 1}, {"point": "Backup, recovery, monitoring and tuning", "marks": 1}]$a3f8abe4c$::jsonb, 4, $a80f259be$website$a80f259be$, $ac66b386f$ea22-2a$ac66b386f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0dadeb99$bb0e3e54-2577-4368-ae77-c8f234d8d135$a0dadeb99$::uuid, $a6f9001bd$**Answer: C. Exam(Exam_id, Exam_name, Stud_id)**

Mapping rules:
- Each strong entity gets its own table: **Student**(<u>stud_id</u>, S_name) (A) and **Exam**(<u>Exam_id</u>, Exam_name) (D).
- An **M:N** relationship always becomes a separate table holding the keys of both sides plus its own attributes: **Qualification**(<u>stud_id, Exam_id</u>, Qualified_date) (B).

Putting Stud_id inside Exam (C) is wrong: one exam is qualified by many students, so Exam would need one row per student, repeating Exam_name and breaking Exam_id as the key. Only a 1:N relationship is absorbed as a foreign key.$a6f9001bd$, $ade90af0a$For M:N relationships the foreign keys go into a separate relationship table, never into either entity table.$ade90af0a$, null, 1, $ac54386a3$written$ac54386a3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8b99f384$d6e5049f-0de1-4846-856f-14273c520583$a8b99f384$::uuid, $aa4f32a5d$A **self-referential (recursive / unary) relationship** is a relationship in which the **same entity set participates more than once in different roles**. Role names on the lines say which role each participation plays. Example: an EMPLOYEE *supervises* other EMPLOYEEs (roles: supervisor and subordinate).

![Recursive 1:N relationship SUPERVISES on EMPLOYEE with role names (arrow towards the supervisor role)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730703/focus_fox/pyq_answers/dbms/ea22-2b-22785529c7.png)

*Recursive 1:N relationship SUPERVISES on EMPLOYEE with role names (arrow towards the supervisor role)*

One supervisor supervises many subordinates; each subordinate has at most one supervisor, so the relationship is **1 : N** (arrow towards the "one" role, supervisor).

**Minimum tables = 1.** In a 1:N relationship the relationship is absorbed into the "many" side; here both sides are the same entity set, so the supervisor's key is stored as a foreign key column in EMPLOYEE itself:

```
EMPLOYEE (emp_id, name, salary, supervisor_id)
   supervisor_id  FOREIGN KEY REFERENCES EMPLOYEE(emp_id), NULL allowed (top boss)
```

| emp\_id | name | salary | supervisor\_id |
|---|---|---|---|
| E1 | Asha | 90000 | NULL |
| E2 | Ravi | 60000 | E1 |
| E3 | Neha | 55000 | E1 |
| E4 | Amit | 40000 | E2 |

**Keys**: primary key / candidate key / super key base = **emp\_id**; foreign key = **supervisor\_id** (self-referencing emp\_id). Super keys are emp\_id and every superset of it.

> **Note:** For a **M:N** self-referential relationship (e.g. COURSE has prerequisite COURSE) 2 tables are needed: COURSE(<u>course\_id</u>, ...) and PREREQ(<u>course\_id, prereq\_id</u>), both columns foreign keys to COURSE.$aa4f32a5d$, $ab9199804$Always write the role names on the two lines of a recursive relationship; without them the diagram is ambiguous and loses marks.$ab9199804$, $ad2af07ed$[{"point": "Definition with roles", "marks": 1}, {"point": "ER diagram with role names and cardinality", "marks": 1}, {"point": "Minimum 1 table with self-referencing FK schema", "marks": 1.5}, {"point": "All keys (PK, FK) named", "marks": 0.5}]$ad2af07ed$::jsonb, 4, $a8a35e013$website$a8a35e013$, $a36e4be23$ea22-2b$a36e4be23$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac0a47427$1522ac08-43ed-47d1-ab79-629a1c53fc63$ac0a47427$::uuid, $aa8f75862$**Answer: B. 4 tables**

| Table | Why |
|---|---|
| E1(<u>a1</u>, …) | strong entity |
| E1_mobile(<u>a1, mobile_no</u>) | a **multivalued attribute** always needs its own table |
| E2(<u>b1</u>, …, a1) | strong entity; **T1 (1:N)** is absorbed by adding the key of the "one" side as a foreign key on the "many" side |
| T2(<u>a1, b1</u>) | **T2 (M:N)** always needs its own table |

```
2 entities + 1 multivalued attribute + 1 M:N relationship = 4
```$aa8f75862$, $adce1b43f$Count +1 for every multivalued attribute and every M:N relationship; 1:1 and 1:N relationships need no extra table.$adce1b43f$, null, 1, $ad9b334c2$adapted$ad9b334c2$, $a46385719$es25-1b$a46385719$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af94f27b9$bd8677bb-80b8-444f-bdb1-46ad715b3d78$af94f27b9$::uuid, $ab31c3c8c$**Answer: C. R(a1, b2, r1)**

A many-to-many relationship is mapped to its own table containing the **primary keys of both participating entity sets** plus the relationship's **own attributes**:

```
R( a1, b2, r1 )     PK = (a1, b2)
     a1 → FK to E1,  b2 → FK to E2
```

A copies all attributes (only keys are needed), B uses b1, which is not the key of E2, and D contains r2, which does not exist.$ab31c3c8c$, $aa4ecf443$Pick the KEY of each entity (here b2, not b1) plus the relationship's own attributes; non-key attributes stay in the entity tables.$aa4ecf443$, null, 1, $ab242e307$written$ab242e307$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2d4f0301$e34c8f76-f974-4df0-bf97-4da911940d58$a2d4f0301$::uuid, $af94e266d$**Answer: B.** Student(<u>username</u>), Assignment(<u>shortname</u>, due_date, url), Submission(<u>username, shortname, version</u>, submit_date, data)

- Strong entities map directly: Student and Assignment keep only their own attributes.
- **Submission** is a **weak entity** with two identifying owners, so its table gets the **primary keys of both owners** (username, shortname) plus its **partial key** (version); together they form its primary key. username and shortname are also foreign keys.
- Identifying relationships submit and complete need **no table** of their own (they are captured by those foreign keys).

A lacks the owners' keys (version alone cannot identify a submission); C and D wrongly add attributes to Assignment / Student.$af94e266d$, $aca5d3b59$Weak entity table = owners' keys + partial key (all together form the PK); identifying relationships produce no separate table.$aca5d3b59$, null, 1, $a6f9f9d2b$written$a6f9f9d2b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9086ccd4$e2604d7f-66c3-4c6e-8d45-5736561f1f63$a9086ccd4$::uuid, $a80d84d4a$**Armstrong's axioms** are inference rules for deriving all FDs implied by a set F (computing F⁺). They are **sound** (derive only FDs that really hold) and **complete** (derive every FD in F⁺).

| Axiom | Rule | Example |
|---|---|---|
| Reflexivity | if Y ⊆ X then X → Y (trivial FD) | {roll, name} → name |
| Augmentation | if X → Y then XZ → YZ | roll → name ⇒ roll, course → name, course |
| Transitivity | if X → Y and Y → Z then X → Z | eno → dno, dno → dname ⇒ eno → dname |

**Additional (derived) rules** with proofs from the axioms:

1. **Union**: X → Y, X → Z ⇒ X → YZ. Proof: augment X → Y by X: X → XY; augment X → Z by Y: XY → YZ; transitivity: X → YZ.
2. **Decomposition**: X → YZ ⇒ X → Y and X → Z. Proof: YZ → Y (reflexivity), transitivity with X → YZ.
3. **Pseudo-transitivity**: X → Y, WY → Z ⇒ WX → Z. Proof: augment X → Y by W: WX → WY; transitivity with WY → Z.
4. **Composition**: X → Y, A → B ⇒ XA → YB (augment each and use transitivity).

> **Example**: F = {A → B, B → C, CD → E}.  
>  A → C (transitivity of A → B, B → C);  
>  A → BC (union of A → B and A → C);  
>  AD → E (pseudo-transitivity: A → C and CD → E);  
>  AD → BE: AD → B (augment A → B, then decomposition) and AD → E, union.$a80d84d4a$, $a22a4ec19$State "sound and complete". Proving at least one derived rule (union or pseudo-transitivity) from the axioms gives the extra marks.$a22a4ec19$, $a57cf616d$[{"point": "Three axioms stated correctly", "marks": 1.5}, {"point": "Examples for the axioms", "marks": 1}, {"point": "Union, decomposition, pseudo-transitivity stated", "marks": 1.5}, {"point": "Derivation / proof example", "marks": 1}]$a57cf616d$::jsonb, 5, $a13c061c4$website$a13c061c4$, $af0ee1fdb$ea24-4b$af0ee1fdb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adc8df8b3$8078292c-014a-45aa-bc18-8d4f62809548$adc8df8b3$::uuid, $a46c9e44e$**Answer: B**

```
{ T | ∃S ∈ Student ∃F ∈ Faculty ∃T1 ∈ Teach ∃D ∈ Domain
      ( S.roll = T1.roll ∧ T1.fid = F.fid ∧ F.specialization = D.specialization
        ∧ S.city = 'BBSR' ∧ D.subject = 'DBMS' ∧ T.fname = F.fname ) }
```

We need **some** student from BBSR taught by the faculty, and **some** domain row saying that faculty's specialization covers DBMS: every variable is **existentially** quantified, and T.fname = F.fname returns the name.

- A uses ∀S: it would demand that *every* student is from BBSR and taught by F.
- C uses ∀S and ∀F: impossible condition.
- D uses ∀F and never assigns T.fname, so the result is not defined.$a46c9e44e$, $a5395a9cb$'Find X who does Y with some Z' needs ∃; ∀ is used only for 'all' (division) queries.$a5395a9cb$, null, 1, $a921553b0$written$a921553b0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab0bc403b$22bcf472-d451-4827-a620-46d78f8d520a$ab0bc403b$::uuid, $aea5c5b5d$**Assumptions**: names are not unique, so surrogate ids are used (artist\_id, album\_id, track\_id). Every playback is a separate event (needed to count plays), so PLAYBACK is a **weak entity** of TRACK, identified by the start time played\_at (partial key). Counts per artist / album / track are derived by following TRACK → ALBUM → ARTIST, so they are not stored.

![Music database: double lines = total participation; PLAYBACK is a weak entity identified by TRACK (partial key played_at, dashed underline)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679326/focus_fox/pyq_answers/dbms/ea22-3b-8a363719f8.png)

*Music database: double lines = total participation; PLAYBACK is a weak entity identified by TRACK (partial key played\_at, dashed underline)*

| Relationship | Cardinality | Participation |
|---|---|---|
| ARTIST – makes – ALBUM | 1 : N (an album by exactly one artist; an artist makes many albums) | ALBUM total (exactly one artist), ARTIST total (one or more albums) |
| ALBUM – contains – TRACK | 1 : N | TRACK total (exactly one album), ALBUM total (one or more tracks) |
| TRACK – played (identifying) – PLAYBACK | 1 : N | PLAYBACK total (weak entity), TRACK partial (a track may never be played) |

| Entity | Attributes | Key |
|---|---|---|
| ARTIST | artist\_id, name | Primary key artist\_id |
| ALBUM | album\_id, name | Primary key album\_id |
| TRACK | track\_id, name, length\_sec | Primary key track\_id |
| PLAYBACK (weak) | played\_at (date-time to the second) | Partial key played\_at; full key (track\_id, played\_at) |

Relational view (for reference): ARTIST(<u>artist\_id</u>, name), ALBUM(<u>album\_id</u>, name, artist\_id FK), TRACK(<u>track\_id</u>, name, length\_sec, album\_id FK), PLAYBACK(<u>track\_id, played\_at</u>), track\_id FK. "Last played" = MAX(played\_at) per track; play counts = COUNT(\*) grouped by track / album / artist.$aea5c5b5d$, $a179f3788$Storing only a "last\_played" attribute on TRACK loses marks: the requirement also asks for the number of plays, so each playback must be recorded (weak entity or a multivalued attribute).$a179f3788$, $a036735db$[{"point": "Entities and attributes (artist, album, track, playback)", "marks": 1}, {"point": "Relationships including weak entity / identifying relationship for playback", "marks": 1}, {"point": "Keys of every entity (partial key for weak entity)", "marks": 1}, {"point": "Cardinality and participation for each relationship", "marks": 1}]$a036735db$::jsonb, 4, $a3f21ad33$website$a3f21ad33$, $a01716a7c$ea22-3b$a01716a7c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3cb44019$c7248258-8a89-4dd4-adb7-832f9d3860e1$a3cb44019$::uuid, $ae1bb2c73$**Answer: A** (D gives the same result)

```
π_sname( σ_cost>2000 ( SUPPLIER ⋈ PART ⋈ CATALOG ) )
```

SUPPLIER ⋈ PART has no common attribute (a Cartesian product), and joining with CATALOG on (sid, pid) keeps exactly the matching supplier–part–catalog rows; selecting cost > 2000 and projecting sname gives the required supplier names.

- B projects all attributes, not the names.
- C has no sname / address after PART ⋈ CATALOG, so it is invalid.
- D, π_sname(σ_cost>2000(SUPPLIER ⋈ CATALOG)), is also correct and cheaper, because PART is not needed.

> **Note:** As printed, both A and D return the same relation. A is the expected key (it uses all three relations); state that D is equivalent if asked to justify.$ae1bb2c73$, $aba0c2718$Check every option for missing attributes after a projection or join; an unnecessary join (PART in A) does not change the result.$aba0c2718$, null, 1, $ad01e847f$written$ad01e847f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1ab6705c$5217d6a4-61c1-4bc0-8917-5d7c322cb58d$a1ab6705c$::uuid, $ae9f92705$**Answer: C.** The agency names of agencies located in the same city as the passenger with passenger id 234.

Reading inside out:
1. σ<sub>pid=234</sub>(passenger): the single passenger 234 (with pcity).
2. agency ⋈<sub>acity=pcity</sub> …: theta join, keeps agencies whose city equals that passenger's city.
3. π<sub>aname</sub>: only the agency names.

A says "details" (but only aname is projected); B and D ignore the join condition or the selection.$ae9f92705$, $a89f01aaf$Read relational algebra from the innermost σ outwards, and match the final π to the wording ('names', not 'details').$a89f01aaf$, null, 1, $a84830e1a$adapted$a84830e1a$, $adafb41db$mid25-4a$adafb41db$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af0aba833$aa578f4e-3624-428b-a347-a4b6198c1beb$af0aba833$::uuid, $a0c1a2d89$Column names are written as Book\_id, Book\_name, Cost, Author.

**1) Five most costly books by 'ABC'**

```
SELECT Book_id
FROM   Book
WHERE  Author = 'ABC'
ORDER  BY Cost DESC
FETCH  FIRST 5 ROWS ONLY;          -- MySQL: LIMIT 5   Oracle (old): WHERE ROWNUM <= 5 on the ordered sub-query
```

Version without row limiting (correlated sub-query: a book is in the top 5 if fewer than 5 books of ABC cost more):

```
SELECT B1.Book_id
FROM   Book B1
WHERE  B1.Author = 'ABC'
  AND  (SELECT COUNT(*) FROM Book B2
        WHERE B2.Author = 'ABC' AND B2.Cost > B1.Cost) < 5;
```

**2) Second most costly book of each author, no aggregate functions**

Idea: a book B1 is the second costliest of its author if **at least one** book of the same author costs more (so it is not the first), and there are **no two different cost levels** above it (so it is not third or lower).

```
SELECT B1.Author, B1.Book_id
FROM   Book B1
WHERE  EXISTS (SELECT *
               FROM  Book B2
               WHERE B2.Author = B1.Author
                 AND B2.Cost > B1.Cost)
  AND  NOT EXISTS (SELECT *
                   FROM  Book B2, Book B3
                   WHERE B2.Author = B1.Author
                     AND B3.Author = B1.Author
                     AND B2.Cost > B3.Cost
                     AND B3.Cost > B1.Cost);
```

> **Example:** Author ABC has books costing 500, 400, 400, 300. For the 400 books: a 500 book exists above and no chain "x > y > 400" exists, so both 400 books are returned. For 300: 500 > 400 > 300 exists, so it is rejected. For 500: nothing costs more, rejected.$a0c1a2d89$, $a456ab7c4$"Second costly" is usually taken as the second highest distinct cost; mention how ties are treated. Using MAX() in part 2 gets zero marks because the question forbids aggregates.$a456ab7c4$, $a55b7ec3f$[{"point": "Query 1: filter on author, ORDER BY Cost DESC, limit 5", "marks": 2}, {"point": "Query 2: correct correlated EXISTS / NOT EXISTS logic without aggregates", "marks": 2}]$a55b7ec3f$::jsonb, 4, $a1f7b36a9$website$a1f7b36a9$, $a9f25e36b$ea22-4a$a9f25e36b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeb463625$1352ada0-c93c-4756-9910-6999653183d8$aeb463625$::uuid, $af0c1c063$**Answer: C. 15**

A, B, C and D are each a candidate key, so **any non-empty set** of attributes contains at least one key and is a super key:

```
Super keys = 2^4 − 1 = 15   (all non-empty subsets of {A, B, C, D})
```

Only the empty set is excluded.$af0c1c063$, $adf5aa1ef$When every attribute alone is a key, the count is simply 2^n − 1; otherwise use inclusion–exclusion over the candidate keys.$adf5aa1ef$, null, 1, $a664a73f0$written$a664a73f0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7c86ebe$188c4213-b4be-4c04-9b4a-d85ded6e9cda$ad7c86ebe$::uuid, $a7513d65b$**1) Names of students enrolled in exactly two courses**: there exist two enrolments of the student with different courses, and there is **no third** enrolment with a course different from both.

```
{ t | ∃s ∈ Student ( t.Sname = s.Sname ∧
        ∃e1 ∈ Enroll ∃e2 ∈ Enroll ( e1.Sid = s.Sid ∧ e2.Sid = s.Sid ∧ e1.Cid ≠ e2.Cid ∧
            ¬∃e3 ∈ Enroll ( e3.Sid = s.Sid ∧ e3.Cid ≠ e1.Cid ∧ e3.Cid ≠ e2.Cid ) ) ) }
```

**2) Students enrolled in all courses taught by Korth and in at least one course taught by Navathe** (the whole Student tuple is returned):

```
{ s | s ∈ Student
      ∧ ∀c ∈ Course ( c.Faculty ≠ 'Korth' ∨
            ∃e ∈ Enroll ( e.Sid = s.Sid ∧ e.Cid = c.Cid ) )
      ∧ ∃c2 ∈ Course ∃e2 ∈ Enroll ( c2.Faculty = 'Navathe' ∧
            e2.Sid = s.Sid ∧ e2.Cid = c2.Cid ) }
```

- The **∀ part** is the "all Korth courses" (division) condition: for every course, either it is not Korth's or s is enrolled in it (c.Faculty = 'Korth' ⇒ enrolled).
- The **∃ part** is the "at least one Navathe course" condition.

> **Also know:** Equivalent relational algebra for (2): Student ⋈ ((Enroll ÷ π<sub>Cid</sub>(σ<sub>Faculty='Korth'</sub>(Course))) ∩ π<sub>Sid</sub>(Enroll ⋈ σ<sub>Faculty='Navathe'</sub>(Course)))$a7513d65b$, $a2cb5bab2$'Exactly two' needs both halves: at least two (two ∃ with different Cid) AND not three (¬∃ a third). 'All' is written with ∀ and an implication (¬P ∨ Q).$a2cb5bab2$, $a011ef253$[{"point": "Query 1: two distinct enrolments and no third (¬∃)", "marks": 2}, {"point": "Query 2: ∀ over Korth's courses and ∃ for a Navathe course", "marks": 2}]$a011ef253$::jsonb, 4, $ad6606a50$adapted$ad6606a50$, $a283c4871$ea22-4b$a283c4871$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aad09a874$59a2a57f-f87d-4229-8121-c7b297e69f08$aad09a874$::uuid, $a06d0e1af$**Answer: D. 8**

Every super key must contain the candidate key AB; each of the remaining n − 2 = 3 attributes (C, D, E) may be included or not:

```
Super keys = 2^(5 − 2) = 2^3 = 8
AB, ABC, ABD, ABE, ABCD, ABCE, ABDE, ABCDE
```$a06d0e1af$, $aad328f95$With a single candidate key of k attributes in an n-attribute relation, the number of super keys is 2^(n−k).$aad328f95$, null, 1, $a6eeb1fb3$written$a6eeb1fb3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7eff371a$39182e98-9379-4968-9dd4-bef238116a08$a7eff371a$::uuid, $a9adfa852$**Answer: B. A→C and B→E**

An FD is redundant if it can be derived from the remaining FDs:

```
A→C : without it, A⁺ = {A, B, D, C, E}  (A→B, B→C)   ⇒ contains C → redundant
B→E : without it, B⁺ = {B, C, E}         (B→C, C→E)   ⇒ contains E → redundant
A→B : without it, A⁺ = {A, C, D, E}      no B           → needed
B→C : without it, B⁺ = {B, E}            no C           → needed
C→E : without it, C⁺ = {C}               no E           → needed
```

Removing both A→C and B→E together still leaves them derivable (by transitivity), so F<sub>min</sub> = {A→B, A→D, B→C, C→E}.$a9adfa852$, $af0144e2f$Test each FD by computing the LHS closure with that FD removed; if the RHS is still reached, the FD is redundant.$af0144e2f$, null, 1, $a23fdc026$written$a23fdc026$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab456da23$7bd93955-1ae7-4b25-84a1-696a78df35d5$ab456da23$::uuid, $a06720934$**Answer: B. Both I and II are true**

- **I.** All values are atomic, so R is in **1NF**. (Key of R: {AB}⁺ = ABCDE, so AB is the candidate key.)
- **Lossless:** R1 ∩ R3 = B and B → D, so B is a key of R1(B, D): R1 ⋈ R3 = (A, B, C, D) is lossless. Then (ABCD) ∩ R2 = C and C → E, a key of R2(C, E): lossless.
- **Dependency preserving:** projections give B→D (R1), C→E (R2), AB→C (R3). From these, AB→C, C→E and B→D give AB→CDE, so F is preserved. Hence **II is true, III is false**.
- **IV** is also true (R1, R2 are 2-attribute relations; R3 has only AB→C with AB its key), but no option lists I, II and IV together, so the best answer is **B**.$a06720934$, $ae12c3e64$Check lossless join pairwise (common attribute must be a key of one side) and dependency preservation by taking the union of the projected FDs.$ae12c3e64$, null, 1, $a78bf3aa7$written$a78bf3aa7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7291d0ae$0f4f2387-634b-451b-82ab-e0a31a57ce43$a7291d0ae$::uuid, $abd6709fb$**Two-Phase Locking (2PL)** is a lock-based concurrency control protocol that guarantees **conflict serializability**. Each transaction obtains shared (S) locks to read and exclusive (X) locks to write, and issues its lock and unlock requests in **two phases**:

1. **Growing phase**: the transaction may obtain locks (and upgrade S → X) but may **not release** any lock.
2. **Shrinking phase**: once it releases its first lock, it may release locks (and downgrade X → S) but may **not obtain** any new lock.

The moment it acquires its last lock is the **lock point**. Conflicting transactions are serialized in the order of their lock points.

![Number of locks held under 2PL](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730705/focus_fox/pyq_answers/dbms/ea22-5a-b3b3989580.png)

*Number of locks held under 2PL*

**Example**: transfer 50 from A to B (T1) while T2 displays A + B.

| T1 | T2 |
|---|---|
| lock-X(A)<br>read(A); A := A − 50; write(A) |  |
|  | lock-S(A) (waits: A is X-locked by T1) |
| lock-X(B) ← lock point of T1<br>unlock(A) |  |
|  | (granted) read(A) |
| read(B); B := B + 50; write(B)<br>unlock(B) |  |
|  | lock-S(B); read(B); display(A + B)<br>unlock(A); unlock(B) |

T1 releases A only after it has acquired every lock it needs, so T2 can never see the moment "A debited, B not yet credited" in a way that breaks serializability; the schedule is equivalent to T1 → T2. If T1 released A **before** locking B (not 2PL), T2 could read the new A and old B and display a wrong total.

**Properties and variants**

- Ensures conflict serializability, but **not freedom from deadlock** (T1 holds A wants B, T2 holds B wants A).
- Basic 2PL allows **cascading rollback** (others may read data unlocked before commit).
- **Strict 2PL**: X locks held until commit/abort → cascadeless, strict schedules.
- **Rigorous 2PL**: all locks held until commit → transactions serialize in commit order.
- **Conservative 2PL**: all locks obtained before the transaction starts → deadlock-free.$abd6709fb$, $a98ab72b6$In the example, show that no lock is requested after the first unlock; mark the lock point explicitly.$a98ab72b6$, $ac05854db$[{"point": "Growing / shrinking phases and lock point", "marks": 1.5}, {"point": "Worked example schedule with lock/unlock", "marks": 1.5}, {"point": "Properties (serializability, deadlock, cascading rollback) and variants", "marks": 1}]$ac05854db$::jsonb, 4, $a189058b4$website$a189058b4$, $aeb7b6773$ea22-5a$aeb7b6773$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad033d491$7538ee50-b85f-4e99-8e69-85ed8dc0d640$ad033d491$::uuid, $a7260b82d$**Answer: C. ABCE**

A super key must contain a key. The primary key is **AD**, so every super key must include **both A and D**.

| Option | Contains A and D? | Super key? |
|---|---|---|
| ACDE | yes | yes |
| ABCD | yes | yes |
| ABCE | no D | **no** |
| ABCDE | yes | yes |$a7260b82d$, $a88ee79d7$A super key is any superset of a candidate key; just check which option misses an attribute of the key.$a88ee79d7$, null, 1, $a8d6bbeac$written$a8d6bbeac$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($add0259d6$be126fdf-cf43-4772-8fe1-89439bd7ad0a$add0259d6$::uuid, $aca50d5a2$A **timestamp TS(Ti)** is a unique, increasing number the DBMS gives each transaction when it starts (system clock or a logical counter). If Ti started before Tj then TS(Ti) < TS(Tj). The **timestamp-ordering protocol** makes the schedule equivalent to the serial schedule in timestamp order (older first), without locks.

For every data item Q the system keeps **W-timestamp(Q)** (largest TS of a transaction that wrote Q successfully) and **R-timestamp(Q)** (largest TS that read Q).

1. **Ti issues read(Q):** if TS(Ti) < W-TS(Q), Ti would read a value already overwritten by a younger transaction → **reject, roll back Ti**. Else execute the read and set R-TS(Q) = max(R-TS(Q), TS(Ti)).
2. **Ti issues write(Q):** if TS(Ti) < R-TS(Q), a younger transaction already read the old value → **reject, roll back Ti**. If TS(Ti) < W-TS(Q), Ti would write an obsolete value → **reject, roll back Ti** (Thomas' write rule instead just ignores this write). Else execute and set W-TS(Q) = TS(Ti).
3. A rolled-back transaction restarts with a **new (larger) timestamp**.

> **Example**: TS(T1) = 10, TS(T2) = 20, initially R-TS(A) = W-TS(A) = 0.
>
> | Step | Operation | Check | Result |
> |---|---|---|---|
> | 1 | T1: R(A) | 10 ≥ W-TS 0 | OK, R-TS(A) = 10 |
> | 2 | T2: R(A) | 20 ≥ 0 | OK, R-TS(A) = 20 |
> | 3 | T2: W(A) | 20 ≥ R-TS 20, 20 ≥ W-TS 0 | OK, W-TS(A) = 20 |
> | 4 | T1: W(A) | 10 < R-TS(A) = 20 | **T1 rolled back** |
>
> T1 is older, so in the equivalent serial order T1 → T2 its write should have come before T2 read A; it arrives too late and is aborted.

**Properties:** guarantees conflict serializability (all edges go from older to younger, so the precedence graph has no cycle); **deadlock-free** (no waiting). Disadvantages: possible **starvation** of long transactions that keep restarting, cascading rollback unless commits are delayed (strict TO), overhead of storing two timestamps per item.$aca50d5a2$, $a35976b36$Write the two rules as inequalities (TS(Ti) < W-TS(Q) etc.); trace a small example in a table. Mentioning Thomas' write rule earns credit.$a35976b36$, $a1b06b26d$[{"point": "Definition of timestamp and of R-TS / W-TS", "marks": 1}, {"point": "Read rule", "marks": 1}, {"point": "Write rules (both cases) and restart", "marks": 1}, {"point": "Worked example with a rollback", "marks": 1.5}, {"point": "Properties: serializable, deadlock-free, starvation", "marks": 0.5}]$a1b06b26d$::jsonb, 5, $a44eae24f$website$a44eae24f$, $a5a27ea2f$ea24-3b$a5a27ea2f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a99af465f$975df5e4-d938-43f8-a31d-b02228a405ff$a99af465f$::uuid, $ac1f01484$**Answer: D. EC**

E and C never appear on a right-hand side, so they must be in every key. Their closure:

```
{EC}⁺ = EC → F (C→F) → A (E→A) → D (EC→D) → B (A→B)
      = {A, B, C, D, E, F} = R
```

So **EC is the (only) candidate key**. The others fail: {AC}⁺ = ABCF, {AE}⁺ = ABE, {CD}⁺ = CDF (none contains both E and C).$ac1f01484$, $a9efab450$Start from the attributes that appear on no RHS; if their closure is R, that is the unique candidate key.$a9efab450$, null, 1, $aa12ee418$written$aa12ee418$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a058ee756$7c578b79-36e2-47e7-9d25-96a0345866cd$a058ee756$::uuid, $a81fba269$E, F and H never appear on the right-hand side of any FD, so they must be in every key. Their closure:

```
{EFH}⁺ = EFH
      → G   (EF→G)
      → IJ  (F→IJ)
      → KL  (EH→KL)
      → M   (K→M)
      → N   (L→N)
{EFH}⁺ = {E,F,G,H,I,J,K,L,M,N} = R
```

No proper subset works (each of E, F, H is essential), so the **only candidate key is EFH**.$a81fba269$, $a3a2586ce$Start with the attributes that never appear on any RHS: they are in every key. If their closure is already R, that is the unique candidate key.$a3a2586ce$, null, 1, $ab797eb7b$website$ab797eb7b$, $a321ac38e$es25-1e$a321ac38e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8826faec$3e8c5b08-76de-4a00-be12-c98d66d7841d$a8826faec$::uuid, $ab5713f9a$**Answer: B** (and, as printed, A is also false)

```
{AB}⁺ : AB→CD ⇒ ABCD;  C→G ⇒ ABCDG;  G→A (no change)        = {A,B,C,D,G}
{AF}⁺ : AF→D ⇒ ADF;  F→E ⇒ ADEF;  DE→F (no change)          = {A,D,E,F}
{CF}⁺ : C→G ⇒ CFG;  G→A ⇒ ACFG;  F→E ⇒ ACEFG;  AF→D ⇒ ACDEFG = {A,C,D,E,F,G}
{BG}⁺ : G→A ⇒ ABG;  AB→CD ⇒ ABCDG                             = {A,B,C,D,G}
```

| Option | Claimed | Actual | Verdict |
|---|---|---|---|
| A | {ABCDE} | {ABCDG} | false |
| B | {ACDEFG} | {ADEF} | **false** |
| C | {ACDEFG} | {ACDEFG} | true |
| D | {ABCDG} | {ABCDG} | true |

> **Note:** In the original GATE question option A reads {AB}⁺ = {ABCDG} (true) and the key is the {AF}⁺ option, i.e. **B** here. As printed, A is also false, so mention both.$ab5713f9a$, $a19559380$Compute every closure fully; AF cannot reach C or G because nothing on the right of an FD with LHS inside ADEF produces them.$a19559380$, null, 1, $afa5b781d$written$afa5b781d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8c465c46$66714f54-4f12-4dee-80c4-b466e24e829c$a8c465c46$::uuid, $a56269dc9$**Answer: A. Both deadlock-free and starvation-free**

This is the **wound–wait** scheme: if the requester T2 is **older** (TS(T2) < TS(T1)) it *wounds* (kills) the younger holder T1; if T2 is **younger** it waits.

- **Deadlock-free:** a transaction only ever waits for an **older** one, so the wait-for graph edges all go young → old and no cycle can form.
- **Starvation-free:** a killed transaction restarts with its **same (old) timestamp**, so it keeps getting older relative to new arrivals; eventually it is the oldest and is never killed again.$a56269dc9$, $a797c0d0c$Identify the scheme first (older kills younger = wound-wait, older waits = wait-die); both are deadlock-free and, with timestamps kept on restart, starvation-free.$a797c0d0c$, null, 1, $ab02cd015$written$ab02cd015$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab24af044$3e16a37c-f2fa-405e-aee9-cbce5ffe5ccf$ab24af044$::uuid, $a9ec67643$1. **Attributes on no right-hand side**: RHS attributes are {G, B, C, F, H, A, E}. **D** never appears on a RHS, so D must be in **every** candidate key. D⁺ = {D}, so D alone is not a key.
2. **Closures of single attributes**:
   ```
   A⁺ : A → BC ⇒ ABC;  B → CFH ⇒ ABCFH;  F → EG ⇒ ABCEFGH;  E → A ✓  = ABCEFGH
   B⁺ : B → CFH ⇒ BCFH;  F → EG ⇒ BCEFGH;  E → A ⇒ ABCEFGH  (A → BC)       = ABCEFGH
   E⁺ : E → A ⇒ AE;  A → BC ⇒ ABCE;  B → CFH ⇒ ABCEFH;  F → EG ⇒ ABCEFGH = ABCEFGH
   F⁺ : F → EG ⇒ EFG;  E → A ⇒ AEFG;  A → BC ⇒ ABCEFG;  B → CFH ⇒ ABCEFGH = ABCEFGH
   C⁺ = C,  H⁺ = H,  G⁺ = G,  CH⁺ = CGH
   ```
   Each of A, B, E, F determines every attribute except D.
3. **Add D**: AD⁺ = BD⁺ = DE⁺ = DF⁺ = ABCDEFGH. Each is minimal (D⁺ and A⁺, B⁺, E⁺, F⁺ alone are not all of R).
4. Any other key would have to contain D and none of A, B, E, F, i.e. be a subset of {C, D, G, H}; but CDGH⁺ = CDGH ≠ R. So there are no more keys.

**Candidate keys: AD, BD, DE, DF.** Prime attributes {A, B, D, E, F}; non-prime {C, G, H}.$a9ec67643$, $a5215ebd5$Start with the attributes that never appear on a right side: they belong to every key. Then show why no key can avoid A, B, E and F (only C, G, H remain).$a5215ebd5$, $a467ebb4d$[{"point": "D identified as essential (not on any RHS)", "marks": 1}, {"point": "Closures of A, B, E, F (and failing sets) shown", "marks": 1.5}, {"point": "All four candidate keys listed", "marks": 0.5}]$a467ebb4d$::jsonb, 3, $af4d59378$website$af4d59378$, $ae956f6b3$ea22-6b$ae956f6b3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0821402e$27b98f04-cdec-4dc1-9307-e9ccef73baa5$a0821402e$::uuid, $a0b247684$**Answer: D. A transaction reads a data item after it is written by an uncommitted transaction**

This is a **dirty read**. If the reader T<sub>j</sub> commits and the writer T<sub>i</sub> later aborts, T<sub>j</sub> has committed a value that never existed and cannot be rolled back: the schedule is **non-recoverable**.

> **Example:** W1(A) R2(A) C2 A1: T2 has already committed using T1's value.

In A and B no transaction consumes uncommitted (dirty) data, and C reads committed data, which is always safe.$a0b247684$, $aec497f7e$Recoverable schedule: if Tj reads from Ti, Ti must commit before Tj commits; a dirty read followed by an early commit breaks it.$aec497f7e$, null, 1, $ae183098a$written$ae183098a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c8895af$dfa78294-0ba1-41ce-ae1c-5f3f38e13c30$a0c8895af$::uuid, $a3450ef09$1. **Singleton right sides**: A → C, AB → C, C → D, C → I, CD → I, EC → A, EC → B, EI → C.
2. **Extraneous left-side attributes**:
   ```
   AB → C : A⁺ = {A, C, D, I} ∋ C  ⇒ B extraneous, becomes A → C (duplicate, drop)
   CD → I : C⁺ = {C, D, I} ∋ I     ⇒ D extraneous, becomes C → I (duplicate, drop)
   EC → A : E⁺ = {E}, C⁺ = {C, D, I}: neither gives A  ⇒ keep EC
   EC → B : same, keep EC
   EI → C : E⁺ = {E}, I⁺ = {I}  ⇒ keep EI
   ```
3. **Redundant FDs** (closure of LHS without the FD itself):
   ```
   A → C  : A⁺ = {A}            no C  → needed
   C → D  : C⁺ = {C, I}         no D  → needed
   C → I  : C⁺ = {C, D}         no I  → needed
   EC → A : EC⁺ = {E,C,D,I,B}   no A  → needed
   EC → B : EC⁺ = {E,C,D,I,A}   no B  → needed
   EI → C : EI⁺ = {E, I}        no C  → needed
   ```

**Minimal cover**: { A → C, C → D, C → I, EC → A, EC → B, EI → C }, written compactly as { A → C, C → DI, EC → AB, EI → C }.$a3450ef09$, $aa1207ff8$Remove extraneous LHS attributes before testing redundant FDs; both AB → C and CD → I disappear because they collapse to FDs already present.$aa1207ff8$, null, 2, $a7282a44c$website$a7282a44c$, $a7e93f27b$ea22-6c$a7e93f27b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af655987c$65f14658-a945-4d96-9f33-6d445f007dce$af655987c$::uuid, $a1e6c7bc0$**Answer: B. Atomicity problem**

**Atomicity** means a transaction is *all or nothing*. If a failure (power cut, crash) happens in the middle, e.g. after debiting account A but before crediting account B, only part of the updates are on disk and the database becomes inconsistent. File-processing systems suffer from this; a DBMS solves it with the **recovery manager** (log + undo of incomplete transactions).$a1e6c7bc0$, $acb439981$Partial updates after a failure = atomicity; wrong values violating rules = integrity; duplicated data = redundancy.$acb439981$, null, 1, $a2a1df63f$written$a2a1df63f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af44057ed$78cf896b-8ada-4b34-816c-5e56da3051d7$af44057ed$::uuid, $ac8e98c5e$**Order 5** = at most 5 pointers per node → **at most 4 keys** per node (min 2 keys in a non-root node). When a node overflows with 5 keys it splits; **left biasing** means the left node keeps the extra key: leaf split 3 | 2 with the **first key of the right leaf copied up** to the parent (it stays in the leaf); an internal split would push the middle key up. Leaves are linked left to right.

| Insert | Action | Tree after insertion |
|---|---|---|
| 10 | empty tree: new leaf/root | [10] |
| 3 | fits | [3 10] |
| 8 | fits | [3 8 10] |
| 20 | fits (leaf full) | [3 8 10 20] |
| 30 | [3 8 10 20 30] overflows → split [3 8 10] \| [20 30], copy 20 up, new root | [20] → [3 8 10] [20 30] |
| 15 | 15 < 20 → left leaf | [20] → [3 8 10 15] [20 30] |
| 25 | ≥ 20 → right leaf | [20] → [3 8 10 15] [20 25 30] |
| 5 | left leaf [3 5 8 10 15] overflows → [3 5 8] \| [10 15], copy 10 up | [10 20] → [3 5 8] [10 15] [20 25 30] |
| 13 | 10 ≤ 13 < 20 → middle leaf | [10 20] → [3 5 8] [10 13 15] [20 25 30] |
| 12 | middle leaf | [10 20] → [3 5 8] [10 12 13 15] [20 25 30] |
| 9 | 9 < 10 → first leaf | [10 20] → [3 5 8 9] [10 12 13 15] [20 25 30] |
| 11 | middle leaf [10 11 12 13 15] overflows → [10 11 12] \| [13 15], copy 13 up; root [10 13 20] has 3 keys, no further split | [10 13 20] → [3 5 8 9] [10 11 12] [13 15] [20 25 30] |

**Trees at each split:**

![After inserting 10, 3, 8, 20: one leaf (= root) holding the maximum 4 keys](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679350/focus_fox/pyq_answers/dbms/ea24-6b-a094849ad7.png)

*After inserting 10, 3, 8, 20: one leaf (= root) holding the maximum 4 keys*

![Insert 30: leaf (3,8,10,20,30) overflows, split 3 | 2 (left-biased), 20 copied up to a new root](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679349/focus_fox/pyq_answers/dbms/ea24-6b-82f67fe211.png)

*Insert 30: leaf [3,8,10,20,30] overflows, split 3 | 2 (left-biased), 20 copied up to a new root*

![Insert 5: leaf (3,5,8,10,15) overflows, split (3,5,8) | (10,15), 10 copied up](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679352/focus_fox/pyq_answers/dbms/ea24-6b-df3e52c0dd.png)

*Insert 5: leaf [3,5,8,10,15] overflows, split [3,5,8] | [10,15], 10 copied up*

![Insert 11: leaf (10,11,12,13,15) overflows, split (10,11,12) | (13,15), 13 copied up. Final B+ tree](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679354/focus_fox/pyq_answers/dbms/ea24-6b-e934ae379a.png)

*Insert 11: leaf [10,11,12,13,15] overflows, split [10,11,12] | [13,15], 13 copied up. Final B+ tree*

**Final B+ tree**: root [10 | 13 | 20]; leaves [3 5 8 9] → [10 11 12] → [13 15] → [20 25 30]. Height 2; every key appears in a leaf, the root only routes (key k goes to the child whose range contains it, ≥ separator goes right).$ac8e98c5e$, $a915499ff$In a B+ tree a leaf split COPIES the separator up (it stays in the right leaf); only an internal-node split MOVES the key up. Draw the leaf links. State your order convention (order = max pointers) because some texts use order = min keys.$a915499ff$, $af1e8e7b2$[{"point": "Order interpretation: max 4 keys, left-biased split rule", "marks": 1}, {"point": "Split on inserting 30 (root 20)", "marks": 1}, {"point": "Split on inserting 5 (root 10, 20)", "marks": 1}, {"point": "Split on inserting 11 (root 10, 13, 20)", "marks": 1}, {"point": "Correct final tree with linked leaves and all intermediate steps", "marks": 1}]$af1e8e7b2$::jsonb, 5, $aefb9cb71$website$aefb9cb71$, $a13387911$ea24-6b$a13387911$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2bea7ff8$fc8e9e13-0b01-4ac3-b4ba-9289ad075030$a2bea7ff8$::uuid, $a7271b239$**Answer: C.** The data records of the file are organized in the same order as the data entries of the index.

In a **clustered index** the physical order of records on disk follows the index search key, so records with nearby key values sit in the same or adjacent blocks; range queries read few blocks. A file can have **at most one** clustered index. An index on a candidate key or primary key (A, B) is not necessarily clustered, and D defines an **unclustered** (secondary) index.$a7271b239$, $a4e591bd9$Clustered = file sorted on the index key; it is about physical order, not about whether the key is unique.$a4e591bd9$, null, 1, $a24ea8616$written$a24ea8616$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abd8f2d36$6789d6e1-0ab0-4028-ad7e-d46a37d7fec0$abd8f2d36$::uuid, $a7fcb7ae4$**Answer: C. Non-key and ordering**

A **clustering index** is built on the **ordering field** of a file (the file is physically sorted on it) when that field is a **non-key** (values repeat). It has one entry per **distinct value**, pointing to the first block containing that value.

| Index | Field type |
|---|---|
| Primary index | key + ordering |
| Clustering index | **non-key + ordering** |
| Secondary index | non-ordering (key or non-key) |$a7fcb7ae4$, $ac691941b$Remember the Navathe 2×2: ordering-key → primary, ordering-nonkey → clustering, non-ordering → secondary.$ac691941b$, null, 1, $ac36a0d4a$written$ac36a0d4a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8b8ae8c5$3064bd57-d2fa-40bc-a9ee-60a01b129b42$a8b8ae8c5$::uuid, $a291ded81$**Answer: A. Hashed file**

In a **hashed (direct) file organisation** a **hash function** h(key) is applied to the key field and the result gives the **bucket / block address** where the record is stored. Searching for a key needs just one computation and usually **one block access**, so equality searches are very fast; range queries are poor because records are not kept in key order.

> **Example:** h(K) = K mod 7 sends the record with key 23 to bucket 2.$a291ded81$, $a2d48fd80$'Formula transforms key into location' is the textbook definition of hashing.$a2d48fd80$, null, 1, $a3185de58$written$a3185de58$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2d6a2831$0bbf590c-205f-45d3-89d2-491fdd7c88ed$a2d6a2831$::uuid, $a7248902a$**Answer: C. Size of blocks and size of address**

With indexed allocation the index block stores the addresses of the file's data blocks, so

```
pointers in an index block = block size / address size
max file size              = (block size / address size) × block size
```

Both the **block size** and the **size of a block address** decide the maximum file size (if several index blocks are used, their number also counts).

> **Note:** The original GATE version lists "size of blocks, number of index blocks and size of address" as the full answer; among these options C is the closest.$a7248902a$, $a3d390984$Write the formula (block size / pointer size) × block size; it shows which quantities matter.$a3d390984$, null, 1, $aee5730e7$written$aee5730e7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac814b484$e2463e69-08db-46ca-bbe6-464e20d5ee90$ac814b484$::uuid, $a3c9dd486$**Step 1: conflicting pairs** (different transactions, same item, at least one write; earlier → later):

| Item | Conflicting pairs | Edges |
|---|---|---|
| B | W1(B)–R2(B), W1(B)–W3(B), W1(B)–R4(B), W1(B)–W5(B), R2(B)–W3(B), R2(B)–W5(B), W3(B)–R4(B), W3(B)–W5(B), R4(B)–W5(B) | T1→T2, T1→T3, T1→T4, T1→T5, T2→T3, T2→T5, T3→T4, T3→T5, T4→T5 |
| C | W2(C)–R5(C) | T2→T5 |
| E | W4(E)–R5(E) | T4→T5 |
| A, D | only read once, no conflict | none |

**Step 2: precedence graph**

![Precedence graph of S: every edge goes Ti → Tj with i < j, so there is no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730707/focus_fox/pyq_answers/dbms/ea22-8a-a1a9600602.png)

*Precedence graph of S: every edge goes Ti → Tj with i < j, so there is no cycle*

The graph has **no cycle** (all edges go from a lower to a higher index), so S is **conflict serializable**, with the unique topological order T1 → T2 → T3 → T4 → T5. Every conflict-serializable schedule is view serializable, hence **S is view serializable**.

**Step 3: view conditions of S** (needed to find all view-equivalent serial orders):

| Condition | In S |
|---|---|
| Initial reads | R1(A), R3(D) read initial values (nobody writes A or D) |
| Reads-from | R2(B) reads from W1(B); R4(B) reads from W3(B); R5(C) reads from W2(C); R5(E) reads from W4(E) |
| Final writes | B: T5, C: T2, E: T4 |

**Step 4: constraints on a serial order** (writers of B are T1, T3, T5):

1. T5 is the final writer of B and reads C from T2 and E from T4 → **T5 is last**.
2. T2 reads B from T1 → T1 before T2 with no other B-writer (T3) between them.
3. T4 reads B from T3 → T3 before T4 with no other B-writer (T1) between them.
4. So the pairs (T1, T2) and (T3, T4) cannot interleave: either T1 T2 T3 T4 or T3 T4 T1 T2.

Checking all 120 serial orders gives exactly these two:

```
S1 = T1 → T2 → T3 → T4 → T5    (conflict equivalent and view equivalent)
S2 = T3 → T4 → T1 → T2 → T5    (view equivalent only)
```

Check S2: T3 writes B; T4 reads B from T3 ✓; T1 writes B; T2 reads B from T1 ✓, writes C; T5 reads C from T2 ✓ and E from T4 ✓ and writes B last ✓; R1(A), R3(D) read initial values ✓. S2 is possible only because W1(B) and W3(B) are **blind writes** (T1 and T3 never read B).

**Answer**: S is view serializable; equivalent serial orders **T1 T2 T3 T4 T5** and **T3 T4 T1 T2 T5**.$a3c9dd486$, $a19137de9$Most answers stop at the topological order T1→T2→T3→T4→T5. Because T1 and T3 write B blindly, a second view-equivalent order T3→T4→T1→T2→T5 exists; checking reads-from and final writes finds it.$a19137de9$, $adee5ab0e$[{"point": "Conflict pairs and precedence graph", "marks": 1.5}, {"point": "Acyclic → conflict serializable → view serializable, with reads-from / final-write conditions", "marks": 1}, {"point": "All equivalent serial orders (T1T2T3T4T5 and T3T4T1T2T5) justified", "marks": 1.5}]$adee5ab0e$::jsonb, 4, $a7eb95c6e$website$a7eb95c6e$, $a0c268646$ea22-8a$a0c268646$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afe22b96c$2f249148-78b6-42be-a58f-0fd851990be6$afe22b96c$::uuid, $a4c868a6f$**Reading the diagram**: A is the key of E1, D the key of E2; C and F are multivalued. The arrow points to E1, so each E2 entity is related to at most one E1: R is **one (E1) to many (E2)**, and R has no attributes. So R is absorbed into E2 by adding A as a foreign key: FDs A → B and D → E, A.

**(i) 1NF: minimum 2 tables.** 1NF only needs atomic values, so each multivalued attribute is flattened into extra rows of its own entity's table:

```
T1 (A, C, B)          one row per value of C
T2 (D, F, E, A)       one row per value of F;  A refers to E1's A
```

These are in 1NF but not 2NF: A → B (in T1) and D → E, D → A (in T2) are partial dependencies on the composite keys. (A cannot be a formal FOREIGN KEY here, since A alone is not a key of T1.)

**(ii) 2NF: minimum 4 tables.** Remove the partial dependencies by moving each multivalued attribute to its own table:

```
E1   (A, B)                    PK A
E1_C (A, C)                    PK (A, C),  FK A → E1(A)
E2   (D, E, A)                 PK D,       FK A → E1(A)   (R absorbed)
E2_F (D, F)                    PK (D, F),  FK D → E2(D)
```

**(iii) 3NF: minimum 4 tables**, the same four. In each table every non-prime attribute depends only on the whole key (A → B, D → E A) and there is no transitive dependency, so they are already in 3NF (in fact BCNF).

| Normal form | 1NF | 2NF | 3NF |
|---|---|---|---|
| Minimum tables | **2** | **4** | **4** |$a4c868a6f$, $a8f0b55af$The standard ER-to-relational mapping (separate table per multivalued attribute) directly gives 4 tables; the 1NF minimum is smaller because flattening a multivalued attribute into the entity's own table is allowed in 1NF, it only breaks 2NF.$a8f0b55af$, $a579eff0c$[{"point": "Correct reading of cardinality (R 1:N, absorbed into E2)", "marks": 0.5}, {"point": "1NF: 2 tables with keys", "marks": 1.5}, {"point": "2NF: 4 tables with PK/FK", "marks": 1}, {"point": "3NF: 4 tables with justification", "marks": 1}]$a579eff0c$::jsonb, 4, $a88cb1b38$website$a88cb1b38$, $aa31a2982$ea22-8b$aa31a2982$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a40e2b5df$fa445058-be50-4505-b5dd-de1151c81be3$a40e2b5df$::uuid, $acc88bd29$**Assumptions**
1. A builder offers many projects; each project is offered by exactly one builder.
2. A customer may avail many projects (of different builders) and a project (e.g. an apartment block) may be availed by many customers: **M:N**.
3. Plot and Apartment share location and price, so they are generalised into a superclass **PROJECT** with a **disjoint (d), total** specialization: every project is either a plot or an apartment, never both. plid / apid is the project's id in its category (same value as proj_id).
4. A builder can have several contact numbers (**multivalued**); customer address is **composite** (street, city, pin).

![Real-estate ER diagram: double line = total participation; d = disjoint specialization](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679412/focus_fox/pyq_answers/dbms/fa445058-1.png)
*Real-estate ER diagram: double line = total participation; d = disjoint specialization*

| Relationship | Cardinality | Participation |
|---|---|---|
| BUILDER – offers – PROJECT | 1 : N | PROJECT total, BUILDER partial |
| CUSTOMER – avails – PROJECT | M : N | both partial |
| PROJECT → PLOT / APARTMENT | disjoint specialization | total |

**Relational schema** (PK underlined, FK marked)

```
BUILDER         (bid, bname, city)                      PK bid
BUILDER_CONTACT (bid, contact)                          PK (bid, contact), FK bid → BUILDER
CUSTOMER        (cid, cname, contact, street, city, pin) PK cid
PROJECT         (proj_id, location, price, ptype, bid)  PK proj_id, FK bid → BUILDER (NOT NULL)
PLOT            (plid, size)                            PK plid, FK plid → PROJECT(proj_id)
APARTMENT       (apid, no_of_flats)                     PK apid, FK apid → PROJECT(proj_id)
AVAILS          (cid, proj_id)                          PK (cid, proj_id),
                                                        FK cid → CUSTOMER, proj_id → PROJECT
```

- The multivalued contact goes to its own table; the composite address is flattened into street, city, pin.
- **offers (1:N)** is absorbed into PROJECT as the foreign key bid; **avails (M:N)** gets its own table.
- ptype ('PLOT' / 'APARTMENT') with a CHECK enforces the disjointness.

> **Note:** Without generalisation, PLOT(<u>plid</u>, size, location, price, bid) and APARTMENT(<u>apid</u>, no_of_flats, location, price, bid) with two avail tables is also accepted, if the assumptions are stated.$acc88bd29$, $a0c699d31$State assumptions first, show the disjoint specialization (d) and total participation clearly, and map multivalued and composite attributes correctly; examiners check every PK/FK.$a0c699d31$, $a5998f25d$[{"point": "Entities with attributes (multivalued contact, composite address)", "marks": 1}, {"point": "Relationships with cardinality and participation", "marks": 1}, {"point": "Disjoint specialization Plot / Apartment", "marks": 1}, {"point": "Relational schema with all PKs and FKs", "marks": 1.5}, {"point": "Assumptions stated", "marks": 0.5}]$a5998f25d$::jsonb, 5, $a8c266c6c$written$a8c266c6c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a52e9f6f8$e39a4252-bba2-4885-ae2b-5b9e0faa3abb$a52e9f6f8$::uuid, $a65df03b4$**Assumptions**
1. Professors and graduate students are identified by SSN; projects by project number (pid); departments by dept number (dno).
2. Each department is run by exactly one professor and a professor runs at most one department (1:1).
3. The professor who supervises a graduate on a project is attached to the **(graduate, project)** pair, so WORK_ON is **aggregated** and SUPERVISES links PROFESSOR to it (one supervisor per pair).
4. ADVISOR is a recursive relationship on GRADUATE with roles *senior (advisor)* and *advisee*; one advisor per student.

![University ER diagram: relationships, cardinalities and participation (double line = total)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679319/focus_fox/pyq_answers/dbms/e39a4252-1.png)
*University ER diagram: relationships, cardinalities and participation (double line = total)*

![Attributes of the four entity sets (key attributes underlined)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679321/focus_fox/pyq_answers/dbms/e39a4252-2.png)
*Attributes of the four entity sets (key attributes underlined)*

| Relationship | Cardinality | Participation |
|---|---|---|
| manages (Professor–Project) | 1 : N | Project total (each project has one manager) |
| work_in (Professor–Project) | M : N | Project total (one or more professors) |
| work_on (Graduate–Project) | M : N | Project total (one or more graduates) |
| supervises (Professor–[work_on]) | 1 : N | aggregation total (every pair has a supervisor) |
| runs (Professor–Dept) | 1 : 1 | Dept total |
| work_dept (Professor–Dept), attribute pc_time | M : N | Professor total (one or more depts) |
| major (Graduate–Dept) | N : 1 | Graduate total |
| advisor (Graduate–Graduate) | N : 1 (advisee : senior) | partial |

**Relational schema**

```
PROFESSOR (prof_ssn, name, age, rank, specialty)              PK prof_ssn
DEPT      (dno, dname, office, head_ssn)                      PK dno
             head_ssn → PROFESSOR, NOT NULL, UNIQUE           (runs)
WORK_DEPT (prof_ssn, dno, pc_time)                            PK (prof_ssn, dno)
             prof_ssn → PROFESSOR, dno → DEPT
PROJECT   (pid, sponsor, start_date, end_date, budget, mgr_ssn) PK pid
             mgr_ssn → PROFESSOR, NOT NULL                    (manages)
WORK_IN   (prof_ssn, pid)                                     PK (prof_ssn, pid)
             prof_ssn → PROFESSOR, pid → PROJECT
GRADUATE  (grad_ssn, name, age, deg_prog, major_dno, advisor_ssn) PK grad_ssn
             major_dno → DEPT, NOT NULL                       (major)
             advisor_ssn → GRADUATE(grad_ssn)                 (advisor)
WORK_ON   (grad_ssn, pid, supervisor_ssn)                     PK (grad_ssn, pid)
             grad_ssn → GRADUATE, pid → PROJECT,
             supervisor_ssn → PROFESSOR, NOT NULL             (supervises)
```

- 1:N and 1:1 relationships (manages, runs, major, advisor) are absorbed as foreign keys on the "many"/total side.
- M:N relationships (work_in, work_dept, work_on) get their own tables; pc_time stays with work_dept.
- Because each (graduate, project) has exactly one supervisor, SUPERVISES is absorbed into WORK_ON as supervisor_ssn.$a65df03b4$, $ab54e883c$The tricky part is the supervisor: it depends on the (student, project) pair, so use aggregation or a ternary relationship; also show pc_time on work_dept and role names on the recursive advisor relationship.$ab54e883c$, $a6d5bb659$[{"point": "Entities with attributes and keys", "marks": 1}, {"point": "Relationships with cardinality and participation (incl. recursive advisor)", "marks": 1.5}, {"point": "Supervision modelled via aggregation / ternary", "marks": 0.5}, {"point": "Relational schema with PKs and FKs", "marks": 1.5}, {"point": "Assumptions stated", "marks": 0.5}]$a6d5bb659$::jsonb, 5, $a65e51f26$written$a65e51f26$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7f3666f6$34b7189c-5b74-4ea7-93d5-82f2c9aaed3f$a7f3666f6$::uuid, $ad1dd89fe$Natural join ⋈ joins on the common attribute (starname, moviename or studioname).

**a.** Star details (all attributes of Star):

```
Star ⋈ π_{starname}(σ_{moviename = 'ABC'}(Act))
```

**b.** makedate is a date; take its year (equivalently makedate between 01-01-2000 and 31-12-2000):

```
π_{starname}( Act ⋈ σ_{year(makedate) = 2000}(Movie) )
```

**c.**

```
π_{starname}( Act ⋈ Produce ⋈ σ_{city = 'Bhubaneswar'}(Studio) )
```

**d.**

```
π_{studioname}( σ_{moviename = 'ABC'}(Produce) )
```

Using step-wise assignment for (c): T1 ← σ<sub>city='Bhubaneswar'</sub>(Studio); T2 ← π<sub>moviename</sub>(Produce ⋈ T1); Result ← π<sub>starname</sub>(Act ⋈ T2).$ad1dd89fe$, $a0a6aea16$Push selections inside the joins (σ before ⋈). In (a) "details" means all Star attributes, so do not project only starname. In (d) no join is needed.$a0a6aea16$, $a55497cf0$[{"point": "(a) correct expression", "marks": 1.25}, {"point": "(b) correct expression with year condition", "marks": 1.25}, {"point": "(c) three-way join with selection", "marks": 1.5}, {"point": "(d) correct expression", "marks": 1}]$a55497cf0$::jsonb, 5, $a1a24385e$website$a1a24385e$, $adb5ae518$es24-5a$adb5ae518$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f010089$3d27d3b1-921e-4a09-8b13-116d1d1bd589$a5f010089$::uuid, $a3777a2a3$Joins are on the common columns (starname, moviename, studioname). makedate is a DATE, so its year is taken with EXTRACT (Oracle/MySQL: EXTRACT(YEAR FROM makedate); MySQL also YEAR(makedate)).

**a.** Details of stars in 'ABC':

```
SELECT S.*
FROM   Star S JOIN Act A ON S.starname = A.starname
WHERE  A.moviename = 'ABC';
```

**b.** Stars in movies made in 2000:

```
SELECT DISTINCT A.starname
FROM   Act A JOIN Movie M ON A.moviename = M.moviename
WHERE  EXTRACT(YEAR FROM M.makedate) = 2000;
```

**c.** Stars in movies produced by studios in Bhubaneswar:

```
SELECT DISTINCT A.starname
FROM   Act A
       JOIN Produce P ON A.moviename  = P.moviename
       JOIN Studio  T ON P.studioname = T.studioname
WHERE  T.city = 'Bhubaneswar';
```

**d.** Studios where 'ABC' was made (no join needed):

```
SELECT studioname
FROM   Produce
WHERE  moviename = 'ABC';
```

**e.** Stars who appeared in **all** movies made in 2000 (division, double NOT EXISTS: there is no 2000 movie the star did not act in):

```
SELECT S.starname
FROM   Star S
WHERE  NOT EXISTS (SELECT *
                   FROM   Movie M
                   WHERE  EXTRACT(YEAR FROM M.makedate) = 2000
                     AND  NOT EXISTS (SELECT *
                                      FROM   Act A
                                      WHERE  A.starname  = S.starname
                                        AND  A.moviename = M.moviename));
```

Alternative with counting:

```
SELECT A.starname
FROM   Act A JOIN Movie M ON A.moviename = M.moviename
WHERE  EXTRACT(YEAR FROM M.makedate) = 2000
GROUP  BY A.starname
HAVING COUNT(DISTINCT A.moviename) =
       (SELECT COUNT(*) FROM Movie WHERE EXTRACT(YEAR FROM makedate) = 2000);
```

**f.** Stars aged at least 30 who appeared in 'ABC':

```
SELECT S.*
FROM   Star S JOIN Act A ON S.starname = A.starname
WHERE  A.moviename = 'ABC' AND S.age >= 30;
```$a3777a2a3$, $aaba14202$Part (e) is the division query: use double NOT EXISTS or GROUP BY with a COUNT comparison. Use DISTINCT where a star can match several movies.$aaba14202$, $aa6714f16$[{"point": "(a) join Star–Act with filter", "marks": 0.75}, {"point": "(b) year condition on makedate", "marks": 0.75}, {"point": "(c) three-table join with city filter", "marks": 1}, {"point": "(d) simple selection on Produce", "marks": 0.5}, {"point": "(e) division with NOT EXISTS / COUNT", "marks": 1.25}, {"point": "(f) age and movie condition", "marks": 0.75}]$aa6714f16$::jsonb, 5, $a300c7534$adapted$a300c7534$, $a94eb6b75$es24-5a$a94eb6b75$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae86658b1$2fd84a9d-f45c-4538-83c6-eb81671472ae$ae86658b1$::uuid, $a2c74e5bc$**Tuple relational calculus (TRC)** writes a query as { t | P(t) }: the result is every tuple t for which the formula P is true. ∃ ("there exists") expresses a join, ∀ ("for all") expresses division. *makedate* is a date, so "made in 2000" is written year(m.makedate) = 2000.

**a.** Details of stars who acted in 'ABC':

```
{ s | s ∈ Star ∧ ∃a ∈ Act ( a.starname = s.starname ∧ a.moviename = 'ABC' ) }
```

**b.** Stars who acted in movies made in 2000:

```
{ t | ∃a ∈ Act ∃m ∈ Movie ( a.moviename = m.moviename
        ∧ year(m.makedate) = 2000 ∧ t.starname = a.starname ) }
```

**c.** Star names in movies produced by studios in 'Bhubaneswar':

```
{ t | ∃a ∈ Act ∃p ∈ Produce ∃st ∈ Studio ( a.moviename = p.moviename
        ∧ p.studioname = st.studioname ∧ st.city = 'Bhubaneswar'
        ∧ t.starname = a.starname ) }
```

**d.** Studios where 'ABC' was made (no join needed):

```
{ t | ∃p ∈ Produce ( p.moviename = 'ABC' ∧ t.studioname = p.studioname ) }
```

**e.** Stars who acted in **all** movies made in 2000 (universal quantifier; "every 2000 movie has an Act tuple for this star"):

```
{ t | ∃s ∈ Star ( t.starname = s.starname
        ∧ ∀m ∈ Movie ( year(m.makedate) ≠ 2000
              ∨ ∃a ∈ Act ( a.starname = s.starname ∧ a.moviename = m.moviename ) ) ) }
```

The ∨ form is the same as "if m was made in 2000 then the star acted in m" (P ⇒ Q ≡ ¬P ∨ Q). In relational algebra this is division: π<sub>starname, moviename</sub>(Act) ÷ π<sub>moviename</sub>(σ<sub>year(makedate)=2000</sub>(Movie)).

**f.** Details of stars aged at least 30 who acted in 'ABC':

```
{ s | s ∈ Star ∧ s.age ≥ 30
        ∧ ∃a ∈ Act ( a.starname = s.starname ∧ a.moviename = 'ABC' ) }
```

> **Note:** In **domain relational calculus** the same queries use one variable per attribute, e.g. (a): { ⟨n, g⟩ | ⟨n, g⟩ ∈ Star ∧ ∃m ( ⟨n, m⟩ ∈ Act ∧ m = 'ABC' ) } and (f) adds g ≥ 30.

> **Common mistake:** In (e), writing ∀m ∈ Movie ( year(m.makedate) = 2000 ∧ … ) demands that *every* movie was made in 2000, which is almost always false. Use ¬P ∨ Q (implication) inside ∀.$a2c74e5bc$, $ade0d0dee$Use ∃ for every join and keep the result variable free; for "all movies" (e) use ∀ with an implication (¬P ∨ Q). "Details" in (a) and (f) means return the whole Star tuple, not just starname.$ade0d0dee$, $a09b045f4$[{"point": "(a) TRC with ∃ over Act", "marks": 0.75}, {"point": "(b) join of Act and Movie with year condition", "marks": 0.75}, {"point": "(c) three relations linked with ∃ and city condition", "marks": 1}, {"point": "(d) studio names from Produce", "marks": 0.5}, {"point": "(e) universal quantifier / implication (division)", "marks": 1.25}, {"point": "(f) age ≥ 30 added to (a)", "marks": 0.75}]$a09b045f4$::jsonb, 5, $a4344354f$adapted$a4344354f$, $a572a1df3$es24-5a$a572a1df3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8d777012$53a9bc33-16ac-4155-b3dc-2f6af8a01a7d$a8d777012$::uuid, $ac94914bb$A database is **inconsistent** when its data violates the integrity rules / business constraints it is supposed to satisfy (e.g. a total that no longer adds up), typically because a transaction ran only partially or concurrent transactions interfered.

> **Example:** **Example** (transfer ₹100 from X to Y; before: X = 500, Y = 200, sum = 700):
>
> ```
> T: read(X); X := X − 100; write(X);   ← crash here
>    read(Y); Y := Y + 100; write(Y)
> ```
>
> If the system fails after write(X) but before write(Y), X = 400 and Y = 200: the sum is 600, ₹100 has vanished and the database is inconsistent. Atomicity (undo using the log) restores X = 500.$ac94914bb$, $a36b84315$Half mark for the definition, half for an example that clearly shows a violated constraint (X + Y not preserved).$a36b84315$, null, 1, $af079724e$website$af079724e$, $a15135412$es23-1b$a15135412$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a468ec9cb$9dbdc457-f830-4178-a3bd-765988c108a2$a468ec9cb$::uuid, $ae24edf7e$The **physical (internal) level**, the lowest level of abstraction. It describes *how* the data are actually stored: a record is described as a block of consecutive bytes/words, along with record placement, file organisation, indexes and access paths. (The logical level says *what* is stored, the view level shows only part of the database to a user.)$ae24edf7e$, $a58c8a438$Answer in one phrase ("physical / internal level") then justify with "how data is stored: blocks of bytes, indexes".$a58c8a438$, null, 1, $abbf817db$website$abbf817db$, $a212e9e84$ea23-1b$a212e9e84$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8e8b5e4a$3db22942-a00f-448d-92a6-d953540ccad5$a8e8b5e4a$::uuid, $ad787c556$n = 4 attributes. A superkey is any superset of a candidate key. Use inclusion-exclusion:

```
Supersets of {FlightNo}                    = 2^(4-1) = 8
Supersets of {Source, Destination, Duration} = 2^(4-3) = 2
Supersets of both (all 4 attributes)       = 2^(4-4) = 1
Superkeys = 8 + 2 - 1 = 9
```$ad787c556$, $a8b89603d$Do not forget to subtract the common superset (the full attribute set is counted in both terms).$a8b89603d$, null, 1, $a904bb834$website$a904bb834$, $a50afea0b$ea23-1c$a50afea0b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a092e8294$0b79ef7b-369e-4927-8933-d785449db79c$a092e8294$::uuid, $abb903f93$A schedule is **recoverable** if, for every pair of transactions T<sub>i</sub> and T<sub>j</sub> such that T<sub>j</sub> reads a data item previously written by T<sub>i</sub>, the **commit of T<sub>i</sub> appears before the commit of T<sub>j</sub>**. Then if T<sub>i</sub> aborts, T<sub>j</sub> has not yet committed and can still be rolled back.

```
W1(A)  R2(A)  C1  C2   → recoverable
W1(A)  R2(A)  C2  C1   → NOT recoverable (T2 committed on a value T1 may undo)
```$abb903f93$, $a9d6c9553$Always phrase it as "reader commits after the writer it read from" and give the two-line example.$a9d6c9553$, null, 1, $a87998ef7$website$a87998ef7$, $a7f819d04$ea23-1d$a7f819d04$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8c3a40f1$9c5bd339-2c62-4703-86de-642987e18f49$a8c3a40f1$::uuid, $a80fe3e99$Both conditions must be true. Male students: rollNum 1 (62) and 4 (82). 62 > 65 is false, 82 > 65 is true.

| rollNum | name | gender | marks |
|---|---|---|---|
| 4 | James | M | 82 |

**Number of rows returned = 1.**$a80fe3e99$, $a8c8a9796$Watch the strict ">": a student with exactly 65 (Swati) would not qualify anyway, and she is female.$a8c8a9796$, null, 1, $af57001c4$website$af57001c4$, $afc70087f$es23-1e$afc70087f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4099c6e$d0dbe158-eb05-4787-aff3-d817e49493f6$ab4099c6e$::uuid, $ae2dc4bb2$An FD X → Y is **trivial** if Y ⊆ X; it is satisfied by every relation instance (follows from Armstrong's reflexivity rule).

```
{roll, name} → name      ,   A → A   ,   AB → B     (trivial)
roll → name                                     (non-trivial: name ⊄ {roll})
```$ae2dc4bb2$, $ab0451aaf$Mention the condition "Y ⊆ X" explicitly; that is what earns the mark.$ab0451aaf$, null, 1, $a619075a7$website$a619075a7$, $aca05697f$ea23-1e$aca05697f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a50b20688$6f1921db-add9-4663-9fb1-6c9b52fe6a5e$a50b20688$::uuid, $a733d1088$- **A**tomicity: all operations of a transaction happen or none do (recovery manager, undo log).
- **C**onsistency: a transaction run alone takes the database from one consistent state to another (programmer + integrity constraints).
- **I**solation: concurrent transactions do not see each other's uncommitted intermediate results; the result equals some serial order (concurrency-control manager).
- **D**urability: once committed, changes survive failures (recovery manager, log on stable storage).

> **Example:** **Isolation example.** X = 500, Y = 500. T: read(X); X := X·100; write(X); read(Y); Y := Y − 50; write(Y). T′: read(X); read(Y); Z := X + Y; write(Z).  
>  If T′ runs between T's write(X) and write(Y), it reads X = 50 000 (new) and Y = 500 (old) and computes Z = 50 500, but after T finishes X + Y = 50 450. T′ saw a half-done T: isolation is violated. Under isolation T′ would see either both old values (1000) or both new values (50 450).$a733d1088$, $ae777abe6$List all four with one line each (0.5) and give a concrete interleaving where a reader sees a partial update (0.5).$ae777abe6$, null, 1, $a8b4f40f5$website$a8b4f40f5$, $a48544d2d$es23-1f$a48544d2d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($add88679b$92821e16-3604-4e0e-ab72-a210089da99c$add88679b$::uuid, $acf7bdc3d$The Cartesian product concatenates every tuple of A with every tuple of B, so degrees add and cardinalities multiply:

```
Attributes (degree)      = 5 + 12    = 17
Tuples (cardinality)     = 200 × 500 = 1,00,000
```$acf7bdc3d$, $a7def953d$Degrees add, cardinalities multiply: do not mix them up.$a7def953d$, null, 1, $a5b9079fc$website$a5b9079fc$, $a11ecf2e5$ea23-1f$a11ecf2e5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a803afa8d$31974543-4b5e-4915-8ed7-5e52045f00c3$a803afa8d$::uuid, $a662d991e$**Only (iv) is true.**

- (i) False: "every non-prime attribute fully functionally dependent on every key" is the definition of **2NF**; 3NF additionally forbids transitive dependencies.
- (ii) False: e.g. R(A, B, C) with AB → C, C → B is in 3NF (B is prime) but not BCNF (C is not a superkey).
- (iii) False: every BCNF relation is also in 3NF, so many relations are in both.
- (iv) True: BCNF requires every non-trivial X → Y to have X a superkey; that already satisfies the 3NF condition (superkey LHS), so BCNF ⊂ 3NF.$a662d991e$, $a9a07c715$The paper prints "statement(s)": check each option and say why the others are false.$a9a07c715$, null, 1, $a80869285$website$a80869285$, $ab1bf8859$es23-1g$ab1bf8859$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a07643bbf$f7c25c80-da10-4045-a9d7-38a611944a5b$a07643bbf$::uuid, $ae722d667$**True.** If S is conflict equivalent to a serial schedule S', every pair of conflicting operations is in the same order in both, so each read reads-from the same write and the final write of every item is the same: S is also view equivalent to S'. The converse is false: a view serializable schedule with **blind writes** may not be conflict serializable, e.g.

```
R1(A)  W2(A)  W1(A)  W3(A)   → view equivalent to T1 T2 T3, but graph has T1 ⇄ T2 cycle
```$ae722d667$, $a94c54c2b$Give the one-line reason (same reads-from and final writes) and the blind-write counterexample for the converse.$a94c54c2b$, null, 1, $ae920e508$website$ae920e508$, $ae4af6c73$ea23-1g$ae4af6c73$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aff9875a3$2db08242-8ba6-4523-ad8b-95404b65721b$aff9875a3$::uuid, $a37f3c326$**(b) YZ → X and Y → Z.**

Y values 4, 5, 6, 2 are all **distinct**, so any FD with Y (or YZ) on the left holds trivially in this instance: Y → Z, Y → X and YZ → X hold.

- Z → Y fails: Z = 2 gives Y = 4 and Y = 2 → (a) out.
- X → Z fails: X = 1 gives Z = 2 and Z = 3 → (c) out.
- XZ → Y fails: (1, 3) gives Y = 5 and Y = 6 → (d) out.$a37f3c326$, $a61e6ce7f$To refute an FD find two tuples that agree on the LHS and differ on the RHS. An instance can only disprove an FD, never prove it holds on the schema.$a61e6ce7f$, null, 1, $a28fa044f$website$a28fa044f$, $a75695ede$es23-1h$a75695ede$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a93b06c37$d547abe1-5285-4211-9537-47daeb8e9851$a93b06c37$::uuid, $a437139a3$Storing the same fact many times leads to (any two):

- **Wasted storage** and larger files.
- **Update anomaly / inconsistency**: changing a department's building in one tuple but not the others leaves contradictory copies.
- **Insertion anomaly**: cannot store a new department until it has an employee.
- **Deletion anomaly**: deleting the last employee of a department loses the department's details.$a437139a3$, $af8f1ec3e$"Inconsistency (update anomaly)" plus "storage wastage" is the safest pair.$af8f1ec3e$, null, 1, $a3c5cf4e3$website$a3c5cf4e3$, $a7336614f$ea23-1h$a7336614f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9f168bfc$d6f37444-3518-4c27-b378-79a6edbac416$a9f168bfc$::uuid, $a0375e59b$**(iv) AEH, BEH, DEH.**

E and H never appear on a right side, so every key contains EH. EH⁺ = {E, H, C}: not a key. Add one more attribute:

```
AEH⁺ = A E H → B (A→B), C (E→C), D (BC→D)  = ABCDEH ✓
BEH⁺ = B E H → C, D (BC→D), A (D→A)          = ABCDEH ✓
DEH⁺ = D E H → A, C, B                      = ABCDEH ✓
CEH⁺ = C E H                                ✗
```

None of AEH, BEH, DEH contains another key, so they are all candidate keys (options i and ii miss H; BCH lacks E).$a0375e59b$, $a0b38075c$Shortcut: attributes that never appear on any RHS (here E, H) must be in every candidate key, which eliminates options i, ii and iii immediately.$a0b38075c$, null, 1, $ac97de0ac$website$ac97de0ac$, $a18c88174$es23-1i$a18c88174$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04a267f9$8dc2d11a-e42a-4e3a-b963-ef9d1f271101$a04a267f9$::uuid, $ab783acc6$Concurrency-control protocols in which a transaction must **acquire a lock** on a data item before accessing it: **lock-S** (shared) to read, **lock-X** (exclusive) to write. The lock manager grants a lock only if it is **compatible** with locks held by other transactions (S with S only); otherwise the transaction waits. Rules on when locks are requested and released (e.g. **two-phase locking**: growing then shrinking phase) guarantee serializability.

|  | S | X |
|---|---|---|
| S | yes | no |
| X | no | no |$ab783acc6$, $a55566bc6$Name the two lock modes and the compatibility rule; mentioning 2PL as the standard lock-based protocol is a bonus.$a55566bc6$, null, 1, $a4e143309$website$a4e143309$, $a75029cbc$ea23-1i$a75029cbc$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac094de24$9e081dfa-fc83-4575-9e77-88a0e4235735$ac094de24$::uuid, $a31ac7ca0$To use the fewest internal nodes, every internal node is filled with the maximum P = 8 child pointers:

```
level above leaves : ⌈1000 / 8⌉ = 125 nodes
next level         : ⌈125 / 8⌉  = 16 nodes
next level         : ⌈16 / 8⌉   = 2 nodes
root               : ⌈2 / 8⌉    = 1 node
Minimum internal nodes = 125 + 16 + 2 + 1 = 144
```$a31ac7ca0$, $a634b8383$The official answer lists the levels (125, 16, 2, 1) but never adds them up and writes 1000/8 and 16/8 without ceilings; the asked number is the total, **144**. Always apply the ceiling at every level.$a634b8383$, null, 1, $a2847c7d5$website$a2847c7d5$, $a8eb42dfe$es23-1j$a8eb42dfe$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a19b6591e$aab5da48-b57d-4f3a-90b5-35ea1f6ca0bf$a19b6591e$::uuid, $a04263aa1$A **clustering index** is an index on a file whose records are **physically ordered on a non-key field** (the clustering field, which may repeat). It has **one index entry for each distinct value** of the clustering field, pointing to the first block containing that value, so it is a **sparse** index. (Elmasri; Korth uses "clustering index" as a synonym of primary index: search key defines the sequential order of the file.)

```
Dept_no (file sorted on it): 1 1 1 | 2 2 | 3 3 3 3
Index: (1 → block 1), (2 → block 2), (3 → block 2)
```$a04263aa1$, $aa77053f9$Key words: ordered file, non-key ordering field, one entry per distinct value, sparse.$aa77053f9$, null, 1, $a800eafdd$website$a800eafdd$, $ad0cbe48b$ea23-1j$ad0cbe48b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a526974de$748fd188-2d80-4efe-90ef-d2e05f46ab92$a526974de$::uuid, $a4771cfc7$The standard database system architecture is the **ANSI/SPARC three-schema (three-level) architecture**. Its goal is to **separate the users' view of the data from the way it is physically stored**. The description of the database at each level is a **schema**.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730746/focus_fox/pyq_answers/dbms/mid25-3-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

1. **Internal (physical) level**: one internal schema describing **how** data is stored: record layouts, file organisation, indexes, access paths, compression. Significance: storage can be tuned for performance without disturbing anyone above.
2. **Conceptual (logical) level**: one conceptual schema describing **what** data is stored for the whole organisation: entities, data types, relationships, constraints, security, hiding storage details. Used by the DBA and designers. Significance: a single, integrated, consistent description of the database.
3. **External (view) level**: many external schemas (user views / subschemas); each describes only the part of the database a user group needs and hides the rest. Significance: simplicity and **security** (e.g. a student sees grades, not salaries).

**Mappings**: requests and results are transformed between levels. The **external/conceptual mapping** relates each view to the conceptual schema; the **conceptual/internal mapping** relates the conceptual schema to stored records.

| Logical data independence | Physical data independence |
|---|---|
| Change the **conceptual** schema (add a column or table, split a table) without changing external schemas or programs; only the external/conceptual mapping changes | Change the **internal** schema (new index, different file organisation, move to SSD) without changing the conceptual schema; only the conceptual/internal mapping changes |
| Harder to achieve (programs depend on structure) | Easier to achieve |

> **Note:** Overall system structure (query processor + storage manager + disk storage) is the module view of the same DBMS; see Mid-Sem 2026 Q6 for that diagram.$a4771cfc7$, $ac702ef79$"Significance of each level" = say what each level hides and who uses it. Draw the diagram first.$ac702ef79$, $a38ce5421$[{"point": "Three-level diagram with mappings", "marks": 1.5}, {"point": "Each level explained with its significance", "marks": 2}, {"point": "Mappings and logical / physical data independence", "marks": 1.5}]$a38ce5421$::jsonb, 5, $ab0293d58$website$ab0293d58$, $a5a0187c9$mid25-3$a5a0187c9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a46508332$71d0e49b-1723-4bcb-ad0a-6f5cd203c818$a46508332$::uuid, $ae2ca2383$**Why needed.** Concurrent execution improves throughput and response time (CPU and disk overlap, short transactions do not wait behind long ones). But if the operations of transactions interleave without control, they can interfere and leave the database inconsistent. **Concurrency control** (locking, timestamp ordering, validation protocols) restricts the interleaving so that every schedule is **serializable** (isolation) and **recoverable**.

**1. Lost update (W-W conflict).** Two transactions read the same item and both write it; the second write overwrites the first. A = 100.

| T1 | T2 |
|---|---|
| read(A) [100] |  |
|  | read(A) [100] |
| A := A − 50; write(A) [50] |  |
|  | A := A + 20; write(A) [120] |

Correct value is 70, final value is 120: T1's update is **lost**.

**2. Dirty read / temporary update (W-R conflict).** T2 reads a value written by T1 that is not yet committed, then T1 aborts.

| T1 | T2 |
|---|---|
| read(X); X := X + 1; write(X) |  |
|  | read(X); X := X + 1; write(X) |
| read(Y) … **fails / abort** |  |

X is rolled back to its old value, but T2 has already used the uncommitted ("dirty") value.

**3. Incorrect summary.** T2 computes an aggregate while T1 is updating the items it sums.

| T1 (transfer N from X to Y) | T2 (sum) |
|---|---|
|  | sum := 0; read(A); sum := sum + A |
| read(X); X := X − N; write(X) |  |
|  | read(X); sum := sum + X (new X) |
|  | read(Y); sum := sum + Y (old Y) |
| read(Y); Y := Y + N; write(Y) |  |

T2 counts X after the debit but Y before the credit, so its total is short by N.$ae2ca2383$, $aa9e434bc$The official answer gives no example for the lost update problem even though the question asks for it; the example above fills that gap. For every problem show the interleaving as a two-column table and state the wrong final value.$aa9e434bc$, $afa58abfb$[{"point": "Need for concurrency control (interference, serializability, protocols)", "marks": 1}, {"point": "Lost update with interleaved example", "marks": 1}, {"point": "Dirty read with interleaved example", "marks": 1}, {"point": "Incorrect summary with interleaved example", "marks": 1}]$afa58abfb$::jsonb, 4, $ab471b41a$website$ab471b41a$, $ab7fcdcd6$es23-2a$ab7fcdcd6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d5fc1c5$93b7238b-6cd9-465f-885f-922d128c9d02$a6d5fc1c5$::uuid, $af7373825$**2PL**: every transaction obtains all its locks (growing phase) before it releases any lock (shrinking phase). The **lock point** LP(T) is the instant T acquires its final lock (end of growing phase).

**Claim.** If every transaction in schedule S obeys 2PL, then for every edge T<sub>i</sub> → T<sub>j</sub> of the precedence graph, LP(T<sub>i</sub>) < LP(T<sub>j</sub>).

1. An edge T<sub>i</sub> → T<sub>j</sub> exists because T<sub>i</sub> performed an operation on some item Q before a **conflicting** operation of T<sub>j</sub> on Q (at least one is a write).
2. Conflicting operations need incompatible locks (S–X or X–X), so T<sub>j</sub> could get its lock on Q only **after T<sub>i</sub> released** its lock on Q.
3. Under 2PL T<sub>i</sub> releases a lock only in its shrinking phase, i.e. after LP(T<sub>i</sub>). T<sub>j</sub> acquires the lock on Q at or before LP(T<sub>j</sub>). Hence LP(T<sub>i</sub>) < unlock<sub>i</sub>(Q) < lock<sub>j</sub>(Q) ≤ LP(T<sub>j</sub>).
4. **No cycle**: suppose the graph had a cycle T<sub>1</sub> → T<sub>2</sub> → … → T<sub>k</sub> → T<sub>1</sub>. Then LP(T<sub>1</sub>) < LP(T<sub>2</sub>) < … < LP(T<sub>k</sub>) < LP(T<sub>1</sub>), a contradiction. So the precedence graph is **acyclic** and S is **conflict serializable**.
5. **Serial order = lock-point order**: since every edge goes from a smaller to a larger lock point, sorting the transactions by lock point is a topological order of the graph, hence an equivalent serial schedule.

> **Example:** **Example** (both 2PL):
>
> | T1 | T2 |
> |---|---|
> | lock-X(A); R(A); W(A) |  |
> | lock-X(B) ← LP(T1) |  |
> | unlock(A) |  |
> |  | lock-X(A); R(A); W(A) |
> | R(B); W(B); unlock(B) |  |
> |  | lock-X(B) ← LP(T2); R(B); W(B); unlock(A); unlock(B) |
>
> Conflicts on A and B both give T1 → T2, LP(T1) < LP(T2), equivalent serial schedule **T1, T2**.

> **Common mistake:** 2PL guarantees conflict serializability but **not** freedom from deadlock or cascading rollback (strict / rigorous 2PL fix the latter).$af7373825$, $a66a3d956$This is the Korth exercise proof: the whole argument rests on "Tj can lock Q only after Ti unlocks Q, and Ti unlocks only after its lock point". Write the inequality chain explicitly.$a66a3d956$, $a25d8ab8e$[{"point": "2PL phases and lock point defined", "marks": 1}, {"point": "Edge Ti→Tj implies LP(Ti) &lt; LP(Tj) argued", "marks": 1.5}, {"point": "Cycle contradiction ⇒ conflict serializable; lock-point order is the serial order", "marks": 1}, {"point": "Example schedule", "marks": 0.5}]$a25d8ab8e$::jsonb, 4, $a17a14bf6$website$a17a14bf6$, $a81ceed56$ea23-2b$a81ceed56$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a55b4fffe$0c8f657f-9094-4e9e-a90f-99fae5396434$a55b4fffe$::uuid, $a91155928$Rules used: reflexivity, augmentation, transitivity (axioms); union, decomposition, pseudo-transitivity (derived: if X → Y and WY → Z then WX → Z).

1. **P → T**: P → Q (given) and Q → T (given) ⇒ **P → T** by **transitivity**.
2. **PR → S**: P → Q (given) and QR → S (given) ⇒ **PR → S** by **pseudo-transitivity** (with W = R). (Via axioms: augment P → Q with R: PR → QR; then transitivity with QR → S.)
3. **QR → SU**: QR → S and QR → U (both given) ⇒ **QR → SU** by the **union** rule.
4. **PR → SU**: PR → S (step 2) and PR → U (given) ⇒ **PR → SU** by the **union** rule.$a91155928$, $a57142c54$Correction: for part 4 the official solution names **pseudo-transitivity**, but the step it performs (PR → S and PR → U give PR → SU) is the **union** rule. Always name the rule that matches the step you write.$a57142c54$, $abfc2fd57$[{"point": "P → T by transitivity", "marks": 1}, {"point": "PR → S by pseudo-transitivity (or augmentation + transitivity)", "marks": 1}, {"point": "QR → SU by union", "marks": 1}, {"point": "PR → SU by union of PR → S and PR → U", "marks": 1}]$abfc2fd57$::jsonb, 4, $a1e6c1534$website$a1e6c1534$, $ad254cdfd$es23-3a$ad254cdfd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ace2aaf62$489e71ef-1aca-44ea-8401-5a9ca1dd3046$ace2aaf62$::uuid, $a5893fd58$A **transaction** is a unit of program execution that accesses and possibly updates data items. To keep the database correct the DBMS guarantees the **ACID** properties (example: transfer ₹50 from A to B: R(A); A := A − 50; W(A); R(B); B := B + 50; W(B)).

| Property | Meaning | In the example | Ensured by |
|---|---|---|---|
| **Atomicity** | All operations are reflected in the database or none are | If the system crashes after W(A) but before W(B), the debit of A must be undone | Recovery system (log, undo) |
| **Consistency** | A transaction run alone on a consistent database leaves it consistent | A + B is the same before and after | Programmer + integrity constraints |
| **Isolation** | Concurrent transactions do not see each other's intermediate results; the result equals some serial execution | Another transaction must not read A after the debit but before the credit (it would see A + B short by 50) | Concurrency-control manager (locking, timestamps) |
| **Durability** | Once committed, updates survive system failures | After "transfer complete" the new balances persist even if the system crashes | Recovery system (log, redo, stable storage) |

**Transaction state diagram**

![Transaction states (Korth): active → partially committed → committed, or → failed → aborted](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730709/focus_fox/pyq_answers/dbms/ea23-3a-16028f67e0.png)

*Transaction states (Korth): active → partially committed → committed, or → failed → aborted*

- **Active**: initial state while executing.
- **Partially committed**: after the final statement; output may still be in the buffer.
- **Failed**: normal execution can no longer proceed.
- **Aborted**: rolled back, database restored to the state before the transaction; it can be *restarted* or *killed*.
- **Committed**: after successful completion; committed and aborted are the **terminated** states.$a5893fd58$, $a344f5c20$Use one running example (fund transfer) for all four properties and say which component enforces each one; that is how full marks are given. Do not skip the partially committed state.$a344f5c20$, $a9038dfee$[{"point": "Four ACID properties explained with example", "marks": 2}, {"point": "State diagram with all five states and transitions", "marks": 1.5}, {"point": "Meaning of each state", "marks": 0.5}]$a9038dfee$::jsonb, 4, $a186738b6$website$a186738b6$, $a4e285ba5$ea23-3a$a4e285ba5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a078ae96c$3900b140-52f6-4ada-ae0d-d5171c4ce504$a078ae96c$::uuid, $ae9428ffd$**(i) Salary > 100000**

```
RA : π_{person_name}( σ_{salary > 100000}( works ) )
DRC: { ⟨p⟩ | ∃c, s ( ⟨p, c, s⟩ ∈ works ∧ s > 100000 ) }
```

(Joining with employee as in the official answer is also correct, just unnecessary: works already has person\_name.)

**(ii) Lives in Mumbai and works for a company located in Delhi**

Careful: employee and company both have an attribute **city**, so a plain natural join of all three would force employee.city = company.city. Use explicit conditions (or intersect two sub-results):

```
RA : π_{employee.person_name}( σ_{employee.city = 'Mumbai' ∧ company.city = 'Delhi'}(
        employee ⋈_{employee.person_name = works.person_name} works
                 ⋈_{works.company_name = company.company_name} company ) )

 or : π_{person_name}(σ_{city = 'Mumbai'}(employee)) ∩ π_{person_name}( works ⋈ σ_{city = 'Delhi'}(company) )

DRC: { ⟨p⟩ | ∃st, ct ( ⟨p, st, ct⟩ ∈ employee ∧ ct = 'Mumbai'
              ∧ ∃cn, s ( ⟨p, cn, s⟩ ∈ works
              ∧ ∃cc ( ⟨cn, cc⟩ ∈ company ∧ cc = 'Delhi' ) ) ) }
```$ae9428ffd$, $a9037ccd8$Correction: the official DRC answers are malformed: they write "{x | (∃x) …}" (quantifying the free result variable), use domain variables y, z, n that are never quantified, and write employee(xyz) instead of ⟨x, y, z⟩ ∈ employee. In DRC the result variables stay free, every other variable is bound by ∃, and joins are expressed by **reusing the same variable** (p, cn) in two relations.$a9037ccd8$, $aa81009d0$[{"point": "(i) RA expression", "marks": 1}, {"point": "(i) DRC expression", "marks": 1}, {"point": "(ii) RA with correct join conditions (city clash handled)", "marks": 1}, {"point": "(ii) DRC with shared domain variables linking the relations", "marks": 1}]$aa81009d0$::jsonb, 4, $ac1784010$website$ac1784010$, $ab815a90d$es23-3b$ab815a90d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a93f0b62a$18f1af1f-60ee-4fcd-8ebd-816713b6d2c7$a93f0b62a$::uuid, $af29b3b18$Linear form: **S: R2(X), W3(X), R3(Y), W1(Y), R1(X), R4(X), W4(X), R5(Y)**

**Step 1: conflicting pairs** (same item, different transactions, at least one write), in schedule order:

| Item | Conflicting pair | Edge |
|---|---|---|
| X | R2(X) … W3(X) | T2 → T3 |
| X | R2(X) … W4(X) | T2 → T4 |
| X | W3(X) … R1(X) | T3 → T1 |
| X | W3(X) … R4(X), W3(X) … W4(X) | T3 → T4 |
| X | R1(X) … W4(X) | T1 → T4 |
| Y | R3(Y) … W1(Y) | T3 → T1 |
| Y | W1(Y) … R5(Y) | T1 → T5 |

**(i) Precedence graph**

![Precedence graph of S: no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730711/focus_fox/pyq_answers/dbms/ea23-3b-79225a7044.png)

*Precedence graph of S: no cycle*

**(ii) Conflict serializability.** The graph has **no cycle** (T2 has no incoming edge, then T3, then T1, then T4 and T5), so S is **conflict serializable**. Topological sorts give the equivalent serial schedules:

```
T2 → T3 → T1 → T4 → T5
T2 → T3 → T1 → T5 → T4
```

**View serializability.** Every conflict serializable schedule is view serializable, so S is **view serializable** too. Check against T2 T3 T1 T4 T5:

| Condition | In S | In T2 T3 T1 T4 T5 |
|---|---|---|
| Initial reads | R2(X), R3(Y) read initial values | same (T2 first; T1 writes Y only after T3) |
| Reads-from | R1(X) ← W3(X), R4(X) ← W3(X), R5(Y) ← W1(Y) | same |
| Final writes | X: T4, Y: T1 | same |

**Answer: S is both conflict serializable and view serializable**, equivalent to T2 T3 T1 T4 T5 (or T2 T3 T1 T5 T4).$af29b3b18$, $adbc1df24$Two reads never conflict: R3(Y) and R5(Y) give no edge. Many students miss T1 → T4 (R1(X) before W4(X)); it does not change the verdict but costs the "correct graph" mark.$adbc1df24$, $a22dce7bb$[{"point": "All conflicting pairs identified", "marks": 1}, {"point": "Correct precedence graph", "marks": 1}, {"point": "Acyclic ⇒ conflict serializable, serial order(s)", "marks": 1}, {"point": "View serializable with justification", "marks": 1}]$a22dce7bb$::jsonb, 4, $ae6985c8a$website$ae6985c8a$, $a704f33bb$ea23-3b$a704f33bb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a80af95fc$b4dba911-6f00-4098-95d0-61cbe35e0c6d$a80af95fc$::uuid, $a269406f1$> **Common mistake:** "R2(M, MP, C)" is a misprint: R2 must cover the remaining attributes X and C, so R2 = (M, X, C).

**Lossless-join test (binary decomposition).** D = {R1, R2} is lossless iff (R1 ∩ R2) → (R1 − R2) or (R1 ∩ R2) → (R2 − R1) is in F⁺, i.e. the common attributes form a superkey of R1 or of R2.

1. R1 ∪ R2 = {M, Y, P, X, C} = R ✓ (no attribute lost).
2. R1 ∩ R2 = {M}; R2 − R1 = {X, C}; R1 − R2 = {Y, P}.
3. Compute M⁺ under F: M → X (given), X → C (given) ⇒ M⁺ = {M, X, C}.
4. M⁺ ⊇ R2, i.e. M → XC ∈ F⁺ (transitivity gives M → C, union gives M → XC). So M is a key of R2.
5. Hence **(R1 ∩ R2) → (R2 − R1)** holds and the decomposition is **lossless**.

> **Example:** Cross-check (chase): rows R1 = (a<sub>M</sub>, a<sub>Y</sub>, a<sub>P</sub>, b<sub>1X</sub>, b<sub>1C</sub>), R2 = (a<sub>M</sub>, b<sub>2Y</sub>, b<sub>2P</sub>, a<sub>X</sub>, a<sub>C</sub>). M → X makes b<sub>1X</sub> = a<sub>X</sub>, X → C makes b<sub>1C</sub> = a<sub>C</sub>: row R1 becomes all a's ⇒ lossless. (The candidate key of R is MY, which lies inside R1, also consistent with losslessness.)$a269406f1$, $a2057b847$The official handwritten answer itself notes that R2(M, MP, C) is a typo for R2(M, X, C); say so explicitly in the exam before answering.$a2057b847$, $a5ab64b35$[{"point": "States the lossless condition (common attributes → R1 or R2)", "marks": 1}, {"point": "Finds R1 ∩ R2 = M and R2 − R1 = XC (typo corrected)", "marks": 1}, {"point": "Computes M⁺ = MXC / derives M → XC", "marks": 1}, {"point": "Concludes lossless", "marks": 1}]$a5ab64b35$::jsonb, 4, $adbfbb0f6$website$adbfbb0f6$, $ad893efd2$es23-4a$ad893efd2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afbbf2ebf$8665ced6-4c9e-4719-8cf0-d8e5e4855aa4$afbbf2ebf$::uuid, $a18952c83$Short names: H = Champion, C = Category, P = Participants, J = Judges, D = Day. F = { CD → H, CH → PJ, D → JC }.

**Step 1: singleton right-hand sides**

```
CD → H,  CH → P,  CH → J,  D → J,  D → C
```

**Step 2: extraneous LHS attributes** (only CD → H, CH → P, CH → J have 2 attributes on the left)

```
CD → H : D⁺ = {D, J, C, H, P}  contains H  ⇒ C is extraneous  ⇒  D → H
CH → P : C⁺ = {C},  H⁺ = {H}             ⇒ nothing extraneous
CH → J : C⁺ = {C},  H⁺ = {H}             ⇒ nothing extraneous
```

**Step 3: redundant FDs** (compute LHS⁺ without the FD itself). Current set: D → H, CH → P, CH → J, D → J, D → C

```
D → H  : without it D⁺ = {D, J, C}          no H  ⇒ keep
CH → P : without it CH⁺ = {C, H, J}        no P  ⇒ keep
CH → J : without it CH⁺ = {C, H, P}        no J  ⇒ keep
D → J  : without it D⁺ = {D, H, C, P, J}   has J ⇒ redundant, remove  (D → C, D → H, CH → J)
D → C  : without it D⁺ = {D, H}            no C  ⇒ keep
```

**Canonical cover** (combine same LHS):

```
F_c = { Day → {Category, Champion} ,  {Category, Champion} → {Participants, Judges} }
```

**Candidate key.** Day never appears on a right-hand side, so it is in every key. Day⁺ = {Day, Category, Champion, Judges, Participants} = all attributes. Hence **{Day}** is the only candidate key (any other key would have to contain Day and so would not be minimal).

Check: F<sub>c</sub> ⊨ F (D⁺ under F<sub>c</sub> gives J and C; CD⁺ gives H) and F ⊨ F<sub>c</sub> (D⁺ under F gives C, H), so F<sub>c</sub> ≡ F.$a18952c83$, $a0d0894c3$The trap is Day → Judges: it is implied by Day → Category, Champion and {Category, Champion} → Judges, so it must go. Always remove extraneous LHS attributes before testing redundancy.$a0d0894c3$, $a169164d6$[{"point": "RHS split into single attributes", "marks": 0.5}, {"point": "Extraneous attribute C removed from {Category, Day} → Champion", "marks": 1}, {"point": "Redundant Day → Judges removed, final canonical cover", "marks": 1.5}, {"point": "Candidate key {Day} with closure", "marks": 1}]$a169164d6$::jsonb, 4, $a78290050$website$a78290050$, $a41184175$ea23-4a$a41184175$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0985353a$bb9bcf3c-94b2-4b01-886e-71bb8af70493$a0985353a$::uuid, $ad1d970a4$**Multivalued dependency.** X →→ Y holds in R if, whenever two tuples agree on X, the tuples obtained by swapping their Y values (keeping the rest, R − X − Y) are also in R; i.e. the set of Y values for an X is independent of the other attributes.

**4NF.** R is in Fourth Normal Form with respect to a set D of FDs and MVDs if for every **non-trivial** MVD X →→ Y in D⁺ (Y ⊄ X and X ∪ Y ≠ R), **X is a superkey** of R. Every 4NF relation is in BCNF (every FD is also an MVD).

**Example.** EMP(ENAME, PNAME, DNAME): an employee works on several projects and has several dependents, and the two are independent.

| ENAME | PNAME | DNAME |
|---|---|---|
| Smith | X | John |
| Smith | Y | Anna |
| Smith | X | Anna |
| Smith | Y | John |

- Dependencies: ENAME →→ PNAME and ENAME →→ DNAME (written ENAME →→ PNAME | DNAME); **no non-trivial FDs**.
- Key = {ENAME, PNAME, DNAME} (all attributes). With no non-trivial FD, R is trivially in **BCNF**.
- ENAME →→ PNAME is non-trivial and ENAME is **not a superkey** ⇒ **not in 4NF**. Redundancy: adding a new project for Smith needs one tuple per dependent.
- 4NF decomposition: EMP\_PROJ(ENAME, PNAME), EMP\_DEP(ENAME, DNAME); lossless because ENAME →→ PNAME holds (R1 ∩ R2 →→ R1 − R2).$ad1d970a4$, $af69cf00f$The official definition is cut off in the source; the full 4NF condition is: for every non-trivial MVD X →→ Y, X is a superkey. Showing the 4NF decomposition earns the last mark safely.$af69cf00f$, $a23dc503b$[{"point": "Definition of MVD and 4NF (superkey condition)", "marks": 1}, {"point": "Example relation with instance and the MVDs", "marks": 1}, {"point": "Shows it is in BCNF (no non-trivial FD)", "marks": 1}, {"point": "Shows 4NF violation (and decomposition)", "marks": 1}]$a23dc503b$::jsonb, 4, $a86749de7$website$a86749de7$, $adf6ff9fd$es23-4b$adf6ff9fd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d4be067$fbc1ff85-451c-4275-9882-4fd919a0e2d3$a6d4be067$::uuid, $a33d90f29$**Armstrong's axioms** are inference rules for FDs; they are **sound** (generate only FDs that really hold) and **complete** (generate all of F⁺). For attribute sets α, β, γ:

| Axiom | Rule | Example |
|---|---|---|
| Reflexivity | If β ⊆ α then α → β | {roll, name} → name |
| Augmentation | If α → β then γα → γβ | roll → name ⇒ roll, course → name, course |
| Transitivity | If α → β and β → γ then α → γ | roll → dept, dept → hod ⇒ roll → hod |

Derived (additional) rules: **union** (α → β, α → γ ⇒ α → βγ), **decomposition** (α → βγ ⇒ α → β and α → γ), **pseudo-transitivity** (α → β, γβ → δ ⇒ αγ → δ).

**Proof of pseudo-transitivity**: given α → β and γβ → δ, show αγ → δ.

1. α → β (given)
2. γα → γβ (augmentation of 1 with γ)
3. γβ → δ (given)
4. γα → δ (transitivity on 2 and 3), i.e. **αγ → δ** ∎

> **Example:** Example: roll → dept and {dept, semester} → advisor give {roll, semester} → advisor.$a33d90f29$, $a627a4133$Name the rule used at every line of the proof; an unjustified line loses the mark even if correct.$a627a4133$, $a82cb84f8$[{"point": "Three axioms stated correctly", "marks": 1.5}, {"point": "Pseudo-transitivity stated", "marks": 0.5}, {"point": "Proof: augmentation then transitivity, each step justified", "marks": 2}]$a82cb84f8$::jsonb, 4, $af2c0276a$website$af2c0276a$, $acb3ffb95$ea23-4b$acb3ffb95$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a50d5ce80$0f45fc6d-4ad3-40c4-a9b1-6a0710aae792$a50d5ce80$::uuid, $ac91614d4$1. **Singleton right sides:** V → W, VW → X, Y → V, Y → W, Y → X.
2. **Extraneous LHS attributes** (only VW → X has two): is W extraneous? V⁺ under F = {V, W, X} contains X, so V → X already follows: replace VW → X by **V → X**. (V is not extraneous either way: W⁺ = {W}.)  
   Now: V → W, V → X, Y → V, Y → W, Y → X.
3. **Redundant FDs** (drop one, check if still implied):
   ```
   Y → W : without it, Y⁺ = {Y, V, W, X} ∋ W  ⇒ redundant, remove
   Y → X : without it, Y⁺ = {Y, V, W, X} ∋ X  ⇒ redundant, remove
   Y → V : without it, Y⁺ = {Y}             ⇒ needed
   V → W : without it, V⁺ = {V, X}          ⇒ needed
   V → X : without it, V⁺ = {V, W}          ⇒ needed
   ```
4. **Combine by union:**

```
Canonical cover F_c = { V → WX,  Y → V }
```

Check equivalence: under F<sub>c</sub>, V⁺ = VWX and Y⁺ = YVWX, the same closures as under F, so F<sub>c</sub> ≡ F.$ac91614d4$, $aa92e33f7$The official answer reaches the right cover but its working column is garbled (it lists "V→WV", "W→X" and Y→V twice). Show each closure check clearly as above. Z appears in no FD, it does not affect the cover.$aa92e33f7$, $af43224bb$[{"point": "Decompose RHS into single attributes", "marks": 1}, {"point": "Remove extraneous W from VW → X", "marks": 1}, {"point": "Remove redundant Y → W and Y → X (closure checks shown)", "marks": 1}, {"point": "Final cover V → WX, Y → V", "marks": 1}]$af43224bb$::jsonb, 4, $ad328bdc7$website$ad328bdc7$, $a4b9f05cb$es23-5a$a4b9f05cb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab91f8ead$c14a3de7-0dee-4264-8922-6b2911dd020e$ab91f8ead$::uuid, $ad3c787ba$Short names: G = GallerySection, A = ArtistID, T = ArtID, S = Sold, M = Theme. F = { GA → T, T → S, TA → M }.

**Key of Gallery**: GA⁺ = {G, A, T, S, M} = all attributes, so **{GallerySection, ArtistID}** is the candidate key.

> **Common mistake:** Gallery1 ∪ Gallery2 = {G, A, T, S}: **Theme appears in neither relation**. As printed, this is not a complete decomposition of Gallery, so Theme values cannot be recovered by any join. State this first, then test the two relations on the attributes they do cover (this is what the question intends).

**Lossless-join test** (binary decomposition): lossless iff (R1 ∩ R2) → R1 or (R1 ∩ R2) → R2 is in F⁺.

```
R1 ∩ R2 = {GallerySection, ArtistID}
{GallerySection, ArtistID}⁺ = {G, A, T, S, M}  ⊇ R1 and ⊇ R2
⇒ the common attributes form a superkey of both  ⇒  lossless join
```

**Dependency preservation.** Project F⁺ on each relation:

```
F1 (on G, A, T) = { GA → T }
F2 (on G, A, S) = { GA → S }    (GA → S holds in F⁺ via GA → T → S)
```

- GA → T: in F1, preserved.
- T → S: test with F1 ∪ F2: T⁺ = {T} (no FD has T alone on the left), S ∉ T⁺ ⇒ **not preserved** (T and S are never in the same relation).
- TA → M: Theme is in no relation ⇒ **not preserved**.

**Answer**: the join of Gallery1 and Gallery2 is **lossless** (common attributes {GallerySection, ArtistID} are a key), but the decomposition is **not dependency preserving**: ArtID → Sold (and {ArtID, ArtistID} → Theme) cannot be checked without a join. Even if Theme were added to Gallery1, ArtID → Sold would still be lost.$ad3c787ba$, $ab68ada4a$For lossless always write the intersection and its closure. For dependency preservation do not just say "lost": show that T⁺ computed using only F1 ∪ F2 does not contain Sold. Mentioning that Theme is missing shows care.$ab68ada4a$, $accef195f$[{"point": "Candidate key / closure of common attributes", "marks": 1}, {"point": "Lossless verdict with the (R1 ∩ R2) → R1 or R2 test", "marks": 1.5}, {"point": "Dependency preservation tested FD by FD, ArtID → Sold lost", "marks": 1.5}]$accef195f$::jsonb, 4, $adab1a660$website$adab1a660$, $a09da0345$ea23-5a$a09da0345$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac1a67860$317b46e4-2d98-4e50-9d33-8056d74eb577$ac1a67860$::uuid, $a4bf62f43$**Third Normal Form (3NF)** is considered adequate.

- It removes partial and transitive dependencies of non-prime attributes, so most redundancy and insertion/deletion/update anomalies disappear.
- A 3NF decomposition that is **both lossless-join and dependency preserving** can **always** be found (3NF synthesis algorithm). BCNF is stricter but a BCNF decomposition may lose dependencies (e.g. R(A,B,C) with AB→C, C→B).

So the usual design goal is BCNF when it is dependency preserving, otherwise 3NF.$a4bf62f43$, $a91cfc0f2$The justification mark is for "3NF always gives lossless + dependency-preserving decomposition", not just "it removes anomalies".$a91cfc0f2$, null, 1, $a647ca823$website$a647ca823$, $ae3d74480$es25-1d$ae3d74480$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a196a551c$125dade9-bd0d-41c8-8caf-d742af9eb14f$a196a551c$::uuid, $a6e784c3f$**Step 1: candidate keys** (closures):

```
C⁺  = C → A, D;  D → B;  B → E;  E → F          = ABCDEF  ⇒ C is a key
AB⁺ = AB → CDEF                                  = ABCDEF  ⇒ AB is a key (A⁺ = A, B⁺ = BEF)
AD⁺ = AD → B (D → B), then AB → CDEF              = ABCDEF  ⇒ AD is a key (D⁺ = BDEF)
BD⁺ = BDEF, E⁺ = EF                              ⇒ not keys
```

Candidate keys: **C, AB, AD**. Prime attributes: {A, B, C, D}; non-prime: {E, F}.

**Step 2: check every FD**

| FD | LHS superkey? | BCNF | 3NF | 2NF |
|---|---|---|---|---|
| AB → CDEF | yes | ✓ | ✓ | ✓ |
| C → A | yes | ✓ | ✓ | ✓ |
| C → D | yes | ✓ | ✓ | ✓ |
| D → B | no | ✗ | ✓ (B prime) | ✓ |
| E → F | no | ✗ | ✗ (transitive) | ✓ (E not part of a key) |
| B → E | no | ✗ | ✗ | ✗ B ⊂ key AB, E non-prime |

**Step 3: conclusion.** B → E makes the non-prime attribute E depend on a **proper subset (B) of the candidate key AB**: a **partial dependency**, so R violates 2NF. All values are atomic, so **R is in 1NF only** (highest normal form = 1NF).

> **Note:** To normalise, move B → E and E → F out (e.g. R1(B, E), R2(E, F)) and keep the rest with the keys C, AB, AD.$a6e784c3f$, $a8cf01305$Find all candidate keys first (here C, AB, AD), then test 2NF/3NF/BCNF FD by FD. The decisive FD is B → E: a non-prime attribute depending on part of key AB, so the answer is 1NF.$a8cf01305$, $abf3ab571$[{"point": "Candidate keys C, AB, AD with closures", "marks": 1}, {"point": "Prime / non-prime and FD-by-FD check", "marks": 1}, {"point": "Partial dependency B → E ⇒ 1NF", "marks": 1}]$abf3ab571$::jsonb, 3, $a90983949$adapted$a90983949$, $aaa912cdd$es23-5b$aaa912cdd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af48431db$250ec14e-28b3-4413-9fb7-328f9ffcc82e$af48431db$::uuid, $a8960ffe4$**Definition (Korth).** A relation schema R is in **3NF** with respect to F if for every non-trivial FD α → β in F⁺ at least one holds:

- α is a **superkey** of R, or
- each attribute of β − α is **prime** (contained in some candidate key).

Equivalent textbook form (Elmasri): R is in 2NF and **no non-prime attribute is transitively dependent** on a candidate key (no key → X → A with X not a key and A non-prime).

![Student(roll, name, dept_id, dept_name) violates 3NF](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730712/focus_fox/pyq_answers/dbms/ea23-5b-2ce79023dc.png)

*Student(roll, name, dept\_id, dept\_name) violates 3NF*

**Example.** Student(roll, name, dept\_id, dept\_name) with roll → name, roll → dept\_id, dept\_id → dept\_name. Key = {roll}. It is in 2NF (single-attribute key, no partial dependency), but dept\_id → dept\_name has a non-superkey LHS and a non-prime RHS: dept\_name is **transitively dependent** on roll. Consequences: dept\_name repeated for every student (redundancy), update anomaly when a department is renamed, a department with no students cannot be stored.

**3NF decomposition** (lossless and dependency preserving):

```
Student(roll, name, dept_id)      dept_id → Department
Department(dept_id, dept_name)
```

Now every FD has a key on its left side. Note: 3NF allows α → β with β prime, e.g. R(student, course, teacher), {student, course} → teacher, teacher → course is in 3NF (course is prime) but not BCNF.

> **Exam tip:** 3NF is the practical target: a lossless, dependency-preserving 3NF decomposition always exists (synthesis algorithm), whereas BCNF may lose dependencies.$a8960ffe4$, $a1096fb0b$Give the formal definition, not just "no transitive dependency": the prime-attribute clause is what separates 3NF from BCNF.$a1096fb0b$, $af4126e8d$[{"point": "Correct definition (superkey or prime RHS / no transitive dependency)", "marks": 1.5}, {"point": "Example relation showing the transitive dependency and anomalies", "marks": 1.5}, {"point": "Decomposition into 3NF", "marks": 1}]$af4126e8d$::jsonb, 4, $a10c88105$website$a10c88105$, $a83d4f41f$ea23-5b$a83d4f41f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7425b661$eaf0d36b-7131-4dc1-9cfa-22a34819f9ba$a7425b661$::uuid, $aceea54f3$**2PL rule:** a transaction acquires all its locks (growing phase) before it releases any (shrinking phase). T1 only reads A and writes B, so it needs S(A) and X(B); T2 needs S(B) and X(A).

| T1 | T2 |
|---|---|
| lock-S(A)<br>read(A)<br>lock-X(B)<br>read(B)<br>if A = 0 then B := B + 1<br>write(B)<br>unlock(A)<br>unlock(B) | lock-S(B)<br>read(B)<br>lock-X(A)<br>read(A)<br>if B = 0 then A := A + 1<br>write(A)<br>unlock(B)<br>unlock(A) |

Each transaction requests both locks before its first unlock, so both are two-phase (lock point = the lock-X). (Releasing the locks only after commit gives strict 2PL.)

**Deadlock: yes, it can occur.** 2PL guarantees serializability but not freedom from deadlock. Interleaving:

| Step | T1 | T2 | Effect |
|---|---|---|---|
| 1 | lock-S(A); read(A) |  | T1 holds S(A) |
| 2 |  | lock-S(B); read(B) | T2 holds S(B) |
| 3 | lock-X(B) |  | T1 **waits** for T2 (S(B) held) |
| 4 |  | lock-X(A) | T2 **waits** for T1 (S(A) held) |

![Wait-for graph has a cycle ⇒ deadlock](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730720/focus_fox/pyq_answers/dbms/es23-6a-931bd4c6c1.png)

*Wait-for graph has a cycle ⇒ deadlock*

Neither can proceed, so the system must detect the cycle and roll one back (or prevent it with wait-die / wound-wait, or conservative 2PL that locks A and B together at the start).$aceea54f3$, $a91be1982$Two corrections to the official answer: (1) it gives T1 lock-X(A) although T1 writes **B**: T1 must take lock-X(B) (and T2 lock-X(A)); (2) it says "no deadlock" by looking only at the serial run T1 then T2. The question asks whether execution **can** deadlock, and the interleaving above shows it can: 2PL never prevents deadlock by itself.$a91be1982$, $a8b65cc87$[{"point": "Correct lock-S / lock-X placement for both transactions", "marks": 1}, {"point": "Shows both obey 2PL (all locks before first unlock)", "marks": 1}, {"point": "States deadlock is possible", "marks": 1}, {"point": "Interleaving / wait-for cycle that causes it", "marks": 1}]$a8b65cc87$::jsonb, 4, $acb0f434d$website$acb0f434d$, $a436e0122$es23-6a$a436e0122$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4dcd9dca$27fadb23-ddc7-42e9-93fa-0ac086266ea7$a4dcd9dca$::uuid, $a508de938$**Step 1: conflicting pairs** (same item, different transactions, at least one write, in schedule order):

| Item | Pair | Edge |
|---|---|---|
| X | R₂(X) … W₃(X) | T2 → T3 |
| X | W₃(X) … R₄(X) | T3 → T4 |
| Y | W₁(Y) … R₂(Y) | T1 → T2 |
| Y | W₁(Y) … R₄(Y) | T1 → T4 |
| Z | only W₂(Z) | none |

(R₂(X) and R₄(X), R₂(Y) and R₄(Y) are read-read pairs: no conflict.)

![Precedence graph: T1→T2, T2→T3, T3→T4, T1→T4 (no cycle)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730722/focus_fox/pyq_answers/dbms/es23-6b-bc0dc5ad89.png)

*Precedence graph: T1→T2, T2→T3, T3→T4, T1→T4 (no cycle)*

**A)** The graph has **no cycle**, so S is **conflict serializable**.

**B)** Equivalent serial schedules = topological orders. T1 has in-degree 0 and must be first; then T2 (needs T1), then T3 (needs T2), then T4 (needs T3 and T1). The chain T1 → T2 → T3 → T4 fixes every position, so there is exactly **one** equivalent serial schedule:

```
T1 → T2 → T3 → T4
```$a508de938$, $a12439669$The official answer is correct (re-checked by enumerating all 24 orders): only T1-T2-T3-T4 respects every edge. When asked for "all possible" serial schedules, say explicitly why no other order exists (the path T1→T2→T3→T4 covers all four nodes).$a12439669$, $a15c20e65$[{"point": "All conflicting pairs identified", "marks": 1}, {"point": "Correct precedence graph", "marks": 1}, {"point": "Acyclic ⇒ conflict serializable", "marks": 1}, {"point": "All topological orders (only T1 T2 T3 T4) with reasoning", "marks": 1}]$a15c20e65$::jsonb, 4, $a3dfc090c$website$a3dfc090c$, $a127097b3$es23-6b$a127097b3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a524c75a4$ea8886e9-34e2-4f7a-a844-36e2cf7fa5cf$a524c75a4$::uuid, $aad5e6608$**Assumptions**

- Every customer owns at least one car; each car has exactly one owner (owns is 1 : N, total on both sides).
- An accident may involve several cars and a car may have 0..\* accidents (participated is M : N, total for Accident); the damage of each car in an accident is an attribute of the relationship.
- A policy covers one or more cars; a car is covered by at most one policy at a time (covers is 1 : N, total for Policy).
- A premium payment has no meaning without its policy: **Payment is a weak entity** identified by policy\_id + payment\_no (discriminator).

![Car insurance ER diagram (double line = total participation, double rectangle/diamond = weak entity / identifying relationship, dashed underline = discriminator)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679339/focus_fox/pyq_answers/dbms/ea23-6b-12d59da61f.png)

*Car insurance ER diagram (double line = total participation, double rectangle/diamond = weak entity / identifying relationship, dashed underline = discriminator)*

| Relationship | Cardinality | Participation |
|---|---|---|
| Customer owns Car | 1 : N | Customer total (owns ≥ 1 car), Car total (has an owner) |
| Car participated Accident (damage\_amt) | M : N | Car partial (0..\* accidents), Accident total |
| Policy covers Car | 1 : N | Policy total (covers ≥ 1 car), Car partial |
| Policy pays Payment (identifying) | 1 : N | Payment total (weak), Policy total (≥ 1 payment) |

**Keys**: Customer: cust\_id; Car: license\_no; Accident: report\_no; Policy: policy\_id; Payment (weak): {policy\_id, payment\_no}; participated: {license\_no, report\_no}.$aad5e6608$, $a70d59efc$"Zero to any number of accidents" means partial participation of Car; "one or more cars / payments" means total participation of Customer and Policy. Payment depending on Policy is the classic weak-entity case (Korth exercise 6.1).$a70d59efc$, $aab9d8f96$[{"point": "Entities with attributes and primary keys", "marks": 1.5}, {"point": "Relationships with correct cardinalities and participation", "marks": 1.5}, {"point": "Payment modelled as weak entity with identifying relationship", "marks": 0.5}, {"point": "Assumptions stated", "marks": 0.5}]$aab9d8f96$::jsonb, 4, $adc2d82eb$website$adc2d82eb$, $aa6f84cda$ea23-6b$aa6f84cda$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aab0698f0$5ec30ac6-0b49-43bc-856c-1b2b555b33f4$aab0698f0$::uuid, $a419b7beb$**Assumptions.** (1) A match gets a surrogate key match\_id (two teams may meet several times). (2) The venue is not stored: it is the host team's stadium\_name. (3) Runs and wicket belong to a player *in a match*, so they are attributes of the M:N relationship Plays\_In. (4) An umpire can take different roles in different matches, so the role is an attribute of Officiates (not a fixed subclass). (5) A substitution involves a match, the player going out and the player coming in, with the time.

![IPL ER diagram (Chen notation). Underlined = key, double oval = multivalued, dashed oval = derived, double line = total participation.](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679371/focus_fox/pyq_answers/dbms/es23-7a-4acbfeadb1.png)

*IPL ER diagram (Chen notation). Underlined = key, double oval = multivalued, dashed oval = derived, double line = total participation.*

| Relationship | Between | Cardinality / participation |
|---|---|---|
| Belongs | PLAYER – TEAM | N : 1; every player belongs to a team (total on PLAYER) |
| Hosts | TEAM – MATCH | 1 : N; every match has exactly one host (total on MATCH) |
| Guest | TEAM – MATCH | 1 : N; every match has exactly one guest (total on MATCH) |
| Plays\_In (runs, took\_wicket) | PLAYER – MATCH | M : N |
| Substitutes (time) | MATCH, PLAYER (out), PLAYER (in) | ternary, one substitution per outgoing player per match |
| Officiates (role) | UMPIRE – MATCH | M : N, each match (3,3) umpires, one per role |

**Primary keys:** TEAM.team\_id, PLAYER.number, MATCH.match\_id, UMPIRE.umpire\_id.$a419b7beb$, $af7371b1b$The official diagram models the three umpire roles as a disjoint IS-A specialization; that only works if an umpire always plays the same role. Putting **role** on Officiates is cleaner and is how most textbooks model it; either is accepted if the assumption is written. Do not store the match venue: it is derivable from the host team.$af7371b1b$, $a62ac3711$[{"point": "Entities TEAM, PLAYER, MATCH, UMPIRE with keys and attribute types (multivalued, derived)", "marks": 1}, {"point": "Host and guest relationships (two 1:N roles) and Belongs N:1", "marks": 1}, {"point": "Plays_In M:N with runs / wicket, substitution with time", "marks": 1}, {"point": "Umpire relationship with exactly three umpires / roles, cardinalities and assumptions stated", "marks": 1}]$a62ac3711$::jsonb, 4, $a251d640d$website$a251d640d$, $af64edb08$es23-7a$af64edb08$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae0e92202$d3f37633-ea6c-4172-8345-7ed464a69745$ae0e92202$::uuid, $a839eb885$**Parameters**: n = 4 pointers per node, so a node holds at most **3 keys**. Leaf: at least ⌈(n−1)/2⌉ = **2 keys**; internal non-root: at least ⌈n/2⌉ = 2 pointers (1 key). Splits follow Korth: an overflowing leaf with 4 keys keeps the first ⌈n/2⌉ = 2 and **copies** the first key of the new right leaf up; an overflowing internal node with 4 keys (5 pointers) keeps 2 keys, **moves** the 3rd key up, and the right node gets 1 key.

**Building the tree**

```
insert 2, 3, 5   : [2|3|5]
insert 7         : [2|3|5|7] overflow → leaves [2|3] [5|7], copy 5 up       root [5]
insert 11        : [5|7|11]
insert 17        : [5|7|11|17] overflow → [5|7] [11|17], copy 11 up        root [5|11]
insert 19        : [11|17|19]
insert 23        : [11|17|19|23] overflow → [11|17] [19|23], copy 19 up    root [5|11|19]
insert 29        : [19|23|29]
insert 31        : [19|23|29|31] overflow → [19|23] [29|31], copy 29 up
                   root [5|11|19|29] overflow → left [5|11], move 19 up, right [29]
                   new root [19]  (height 3)
```

![B+ tree (n = 4 pointers) after inserting 2, 3, 5, 7, 11, 17, 19, 23, 29, 31](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679341/focus_fox/pyq_answers/dbms/ea23-7a-14d43efd7e.png)

*B+ tree (n = 4 pointers) after inserting 2, 3, 5, 7, 11, 17, 19, 23, 29, 31*

**insert(9)**: search 9 → root 19 (9 < 19, go left) → [5|11] (5 ≤ 9 < 11, middle) → leaf [5|7] has room.

![After insert(9): leaf (5|7) has room, becomes (5|7|9); no split](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679346/focus_fox/pyq_answers/dbms/ea23-7a-cb0cd641fa.png)

*After insert(9): leaf [5|7] has room, becomes [5|7|9]; no split*

**insert(20)**: 20 ≥ 19 → right child [29] → 20 < 29 → leaf [19|23] has room.

![After insert(20): leaf (19|23) becomes (19|20|23); no split](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679342/focus_fox/pyq_answers/dbms/ea23-7a-641d8bc1b9.png)

*After insert(20): leaf [19|23] becomes [19|20|23]; no split*

**delete(19)**: leaf [19|20|23] → [20|23]: still 2 keys ≥ minimum 2, so **no underflow, no merge or redistribution**. 19 was also a separator in the root; it is replaced by the new smallest key of that subtree, **20** (keeping 19 would also route searches correctly, as Korth's algorithm allows, but replacing it is the usual exam answer).

![After delete(19): leaf keeps 2 keys (= minimum), no underflow; separator 19 in the root replaced by 20](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679344/focus_fox/pyq_answers/dbms/ea23-7a-7c6fdfaec5.png)

*After delete(19): leaf keeps 2 keys (= minimum), no underflow; separator 19 in the root replaced by 20*$a839eb885$, $ae194638f$"Four pointers" means 3 keys per node, not 4. Leaf splits COPY the key up (it stays in the leaf); internal splits MOVE it up. Draw the leaf chain arrows. This is Korth exercise 14.3 (n = 4).$ae194638f$, $ad5b07081$[{"point": "Correct node capacity (max 3 keys, min keys) for n = 4", "marks": 0.5}, {"point": "Insertion steps with leaf and internal splits, final tree of 10 keys", "marks": 2}, {"point": "insert(9) and insert(20) placed correctly", "marks": 0.5}, {"point": "delete(19) handled (no underflow, separator updated)", "marks": 1}]$ad5b07081$::jsonb, 4, $ac045dd0f$website$ac045dd0f$, $a6c9218a4$ea23-7a$a6c9218a4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af3f46201$610c022c-6069-4844-be48-8fe2b5164614$af3f46201$::uuid, $a87c899db$Rules: each strong entity → table; N:1 relationships → FK on the N side; M:N and ternary relationships → own table with the participating keys; multivalued attribute → separate table; derived attribute (age) not stored.

```
TEAM      ( team_id, name, stadium_name, city )
PLAYER    ( number, player_name, dob, start_year, shirt_no,
            team_id → TEAM.team_id  NOT NULL )
MATCH     ( match_id, match_date, result,
            host_team_id  → TEAM.team_id  NOT NULL,
            guest_team_id → TEAM.team_id  NOT NULL,  CHECK (host_team_id <> guest_team_id) )
UMPIRE    ( umpire_id, name, dob, years_exp )
UMPIRE_CONTACT ( umpire_id → UMPIRE, contact_no )
OFFICIATES ( match_id → MATCH, umpire_id → UMPIRE, role,
             UNIQUE (match_id, role),
             CHECK (role IN ('BOWLERS_END', 'SQUARE_LEG', 'THIRD')) )
PLAYS_IN  ( match_id → MATCH, number → PLAYER, runs, took_wicket )
SUBSTITUTION ( match_id, player_out, player_in, sub_time,
               (match_id, player_out) → PLAYS_IN,
               (match_id, player_in)  → PLAYS_IN )
```

- Referential integrity: every arrow "→" is a FOREIGN KEY; e.g. a PLAYS\_IN row cannot name a match or player that does not exist; deleting a TEAM with players is restricted.
- Age is computed from dob when needed (derived attribute). The venue of a match = stadium\_name of its host team (join MATCH with TEAM on host\_team\_id).
- UNIQUE (match\_id, role) with the three-value CHECK means at most three umpires per match, one per role ("exactly three" is enforced by the application or a trigger).$a87c899db$, $a477f6576$Corrections to the official mapping: it repeats the Team table, stores "player participated" as a column of Match (that is a multivalued fact: it needs the PLAYS\_IN table), stores the derived attribute age, and has no foreign keys at all although the question asks for referential integrity constraints.$a477f6576$, $aea3cae83$[{"point": "Entity tables with primary keys (TEAM, PLAYER, MATCH, UMPIRE)", "marks": 1}, {"point": "FKs for Belongs and the two host / guest roles in MATCH", "marks": 1}, {"point": "Relationship tables PLAYS_IN, OFFICIATES, SUBSTITUTION with composite keys", "marks": 1}, {"point": "Multivalued contact_no table, derived age not stored, referential constraints stated", "marks": 1}]$aea3cae83$::jsonb, 4, $a0d038e6e$website$a0d038e6e$, $aa465830a$es23-7b$aa465830a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2718fc2e$03f2cad7-a446-40af-a3e5-093f3c526017$a2718fc2e$::uuid, $a62cbce53$An index is a separate ordered structure (B+ tree or hash) on a search key. It makes lookups on that key fast, but every index has costs, so building indices on all attributes and all combinations is wasteful:

1. **Update overhead**: every INSERT and DELETE must also insert/delete an entry in **every** index of the relation, and every UPDATE of an indexed attribute must change that index (possibly splitting / merging B+ tree nodes). With many indices, writes become several times slower and lock more pages, reducing concurrency.
2. **Storage overhead**: each index occupies disk space (often comparable to the data for dense indices). For n attributes there are 2<sup>n</sup> − 1 attribute combinations (and n! orderings for composite keys): 10 attributes already give 1023 combinations.
3. **Buffer / memory pressure**: index pages compete with data pages for the buffer pool, so useful pages get evicted.
4. **Most indices are rarely or never used**: the query optimizer picks only one or two access paths per query; low-selectivity attributes (gender, status) do not benefit, since a full scan is cheaper than following many pointers.
5. **Optimizer cost**: more candidate access paths means a larger search space during query optimization, and more statistics to maintain.
6. **Maintenance**: bulk loads, reorganisation and backup/recovery all take longer.

> **Exam tip:** Good practice: index the primary key (automatic), foreign keys used in joins, and attributes that appear frequently in selective WHERE / ORDER BY clauses; choose based on the workload (ratio of queries to updates).$a62cbce53$, $a36860562$The key word is "update cost": every modification must maintain every index. Quantify the combinations (2^n − 1) to show depth.$a36860562$, $ac69de264$[{"point": "Update/insert/delete overhead on every index", "marks": 1.5}, {"point": "Storage overhead and combinatorial explosion", "marks": 1}, {"point": "Other points: unused indices, buffer, optimizer, maintenance", "marks": 1}, {"point": "What should be indexed instead", "marks": 0.5}]$ac69de264$::jsonb, 4, $ab22ef5a5$website$ab22ef5a5$, $a351fba78$ea23-7b$a351fba78$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a26c6a61e$0597ed16-397c-4163-891d-6877793decb6$a26c6a61e$::uuid, $a32432009$**Order 3** (max pointers per node): max 3 children / 2 keys per node; non-root internal node ≥ 2 children; leaf ≥ 1 key. Leaf split (3 keys): left leaf keeps ⌈3/2⌉ = 2 keys (left biasing), right gets 1, and the **first key of the right leaf is copied** up. Internal split (3 keys): the middle key **moves** up.

```
Insert 13, 2  : [2 | 13]
Insert 5      : leaf [2 5 13] overflows → [2 | 5]  [13] ; copy 13 up
                        [13]
                  [2 | 5]    [13]
Insert 63     : [13 | 63] (fits)
                        [13]
                  [2 | 5]    [13 | 63]
Insert 23     : leaf [13 23 63] overflows → [13 | 23]  [63] ; copy 63 up
                      [13 | 63]
              [2 | 5]  [13 | 23]  [63]
Insert 11     : leaf [2 5 11] overflows → [2 | 5]  [11] ; copy 11 up
                root [11 13 63] overflows → move middle 13 up
                          [13]
                   [11]          [63]
              [2 | 5]  [11]  [13 | 23]  [63]
Insert 74     : leaf [63 | 74] (fits)
```

![Final B+ tree of order 3 (left-biased splits); dashed arrows = leaf chain](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679372/focus_fox/pyq_answers/dbms/es23-8a-74b6b4ae6a.png)

*Final B+ tree of order 3 (left-biased splits); dashed arrows = leaf chain*

All 7 keys are in the leaves, linked left to right; the tree has height 3 and every node satisfies the order-3 limits.$a32432009$, $a95a8cc44$The official solution splits with **right biasing** (left leaf gets 1 key, e.g. [2] [5 | 13]) and ends with root [13], internal nodes [5] and [23 | 63], leaves [2] [5 | 11] [13] [23] [63 | 74]. That tree is also valid. Either convention earns full marks if stated and applied consistently; this site uses left biasing (Korth). Never move a key out of a leaf: in a B+ tree leaf splits copy the separator up.$a95a8cc44$, $a1fe17984$[{"point": "Order-3 limits stated (max 2 keys, split rule, copy-up vs move-up)", "marks": 1}, {"point": "Leaf splits on 5 and 23 correct", "marks": 1}, {"point": "Insert 11: leaf split plus root split, new root 13", "marks": 1}, {"point": "Final tree with leaf links", "marks": 1}]$a1fe17984$::jsonb, 4, $afec573de$website$afec573de$, $a262509b7$es23-8a$a262509b7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aff78289d$d64de51f-63a2-4df6-9dc3-8ad1790ec90c$aff78289d$::uuid, $a013d227a$**(i)** Take all employees and subtract those who work for BigBank ("NOT" pattern = set difference):

```
π_{ID, person_name}(employee)  −  π_{ID, person_name}(employee ⋈ σ_{company_name = 'BigBank'}(works))
```

This also returns employees with no works tuple (unemployed people). If every employee is assumed to work for exactly one company (ID is the key of works), an equivalent answer is π<sub>ID, person\_name</sub>(employee ⋈ σ<sub>company\_name ≠ 'BigBank'</sub>(works)).

**(ii)** "Max without aggregation": find the IDs of employees who earn **less than somebody**, and remove them.

```
temp   ← π_{w.ID}( σ_{w.salary < w2.salary}( ρ_w(works) × ρ_{w2}(works) ) )
result ← π_{ID, person_name}( employee ⋈ ( π_{ID}(works) − temp ) )
```

temp contains everyone who is beaten by at least one other salary; what remains earns ≥ every salary (the maximum earners, all of them if tied).

> **Example:** Alternative with the aggregate operator (if allowed): m ← ρ<sub>m(max\_sal)</sub>(𝒢<sub>max(salary)</sub>(works)); result ← π<sub>ID, person\_name</sub>(employee ⋈ π<sub>ID</sub>(σ<sub>salary = max\_sal</sub>(works × m))). The self-join / difference form above is what the question expects, since basic RA has no aggregation.$a013d227a$, $a48f06b74$For (i) σ<sub>company\_name ≠ 'BigBank'</sub> alone is only correct if every employee has exactly one job; state the assumption or use set difference. For (ii) remember ρ: a self-join without renaming is ambiguous.$a48f06b74$, $a0b22f17b$[{"point": "(i) set difference of all employees minus BigBank employees", "marks": 2}, {"point": "(ii) self-join with rename to find those earning less than someone", "marks": 1.5}, {"point": "(ii) difference and join with employee for names", "marks": 0.5}]$a0b22f17b$::jsonb, 4, $a36e7522e$website$a36e7522e$, $aedf6cb14$ea23-8a$aedf6cb14$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0e231aa8$b9fdc42b-df6c-4295-85e5-d0bdf50cdc35$a0e231aa8$::uuid, $ab62ca7b3$**1. Candidate keys.** No single attribute is a key (A⁺ = A, B⁺ = BD, C⁺ = C, D⁺ = D, E⁺ = EG). Pairs:

```
AB⁺ = AB → C, D (B→D), E (AD→E), G   = ABCDEG ✓
AC⁺ = AC → B, D, E, G                = ABCDEG ✓
BC⁺ = BC → A, D, E, G                = ABCDEG ✓
AD⁺ = ADEG ✗   BD⁺ = BD ✗   CD⁺ = CD ✗   AE⁺ = AEG ✗  (others similar)
```

Candidate keys: **AB, AC, BC**.

**2. Lossless? Chase (tableau) test.** a = distinguished, b = subscripted.

|  | A | B | C | D | E | G |
|---|---|---|---|---|---|---|
| R1(ABC) | a1 | a2 | a3 | b14 | b15 | b16 |
| R2(ACDE) | a1 | b22 | a3 | a4 | a5 | b26 |
| R3(ADG) | a1 | b32 | b33 | a4 | b35 | a6 |

1. AB → C: no two rows agree on AB, no change.
2. AC → B: R1, R2 agree on A, C ⇒ R2.B: b22 → **a2**.
3. AD → E: R2, R3 agree on A, D ⇒ R3.E: b35 → **a5**.
4. B → D: R1, R2 agree on B = a2 ⇒ R1.D: b14 → **a4**.
5. BC → A: no change.
6. E → G: R2, R3 agree on E = a5 ⇒ R2.G: b26 → **a6**.

Row R2 is now (a1, a2, a3, a4, a5, a6), all distinguished ⇒ the decomposition is **lossless**.

**3. Dependency preserving?** Projected FDs: F<sub>1</sub> on ABC = {AB → C, AC → B, BC → A}; F<sub>2</sub> on ACDE = {AC → DE, AD → E}; F<sub>3</sub> on ADG = {AD → G}. Test each FD of F with the closure-over-projections algorithm (Z := X; repeat Z := Z ∪ ((Z ∩ R<sub>i</sub>)⁺ ∩ R<sub>i</sub>)):

```
AB → C, AC → B, BC → A : inside R1           preserved
AD → E                 : inside R2           preserved
B → D : Z = {B}; R1: (B)⁺ ∩ ABC = {B}; R2, R3: B ∉ Ri  → Z = {B}, D ∉ Z   ✗ lost
E → G : Z = {E}; R2: (E)⁺ ∩ ACDE = {E}; R1, R3: E ∉ Ri → Z = {E}, G ∉ Z  ✗ lost
```

B → D and E → G cannot be derived from F<sub>1</sub> ∪ F<sub>2</sub> ∪ F<sub>3</sub>, so the decomposition is **not dependency preserving**.$ab62ca7b3$, $a54b5b860$The printed paper gives 4 marks (the solution set weighted this 6 and Q8(a) 2). The official answers (keys AB, AC, BC; lossless; B→D and E→G lost) are correct and were re-checked by script, but the official answer only eyeballs the lost FDs: justify with the closure test, because an FD whose attributes are split across tables can still be preserved through other FDs.$a54b5b860$, $ac7a70f82$[{"point": "Candidate keys AB, AC, BC with closures", "marks": 1}, {"point": "Initial tableau and chase steps", "marks": 1}, {"point": "Conclusion lossless (row of all a)", "marks": 1}, {"point": "Dependency preservation test; B → D and E → G lost", "marks": 1}]$ac7a70f82$::jsonb, 4, $a8c998519$website$a8c998519$, $a1c611556$es23-8b$a1c611556$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3972150d$aab7c06f-dd6e-44e1-8802-937a56e9b28f$a3972150d$::uuid, $aa332c1e7$**Step 1: write the FDs**

```
F1: FurnitureNo → FurnitureType, Price
F2: FurnitureType, Width, Height, Weight → DeliveryCharge
F3: FurnitureNo, Weight → Width, Height
```

**Step 2: attributes that never appear on a right-hand side**: FurnitureNo and Weight. They must be in every candidate key.

**Step 3: closure**

```
{FurnitureNo, Weight}⁺
  = {FurnitureNo, Weight}
  ∪ {FurnitureType, Price}          (F1)
  ∪ {Width, Height}                  (F3)
  ∪ {DeliveryCharge}                 (F2: Type, Width, Height, Weight all present)
  = all 7 attributes
```

FurnitureNo⁺ = {FurnitureNo, FurnitureType, Price} and Weight⁺ = {Weight}, so neither alone is a key: **{FurnitureNo, Weight}** is the **only candidate key** (every key must contain both).

**Prime attributes**: FurnitureNo, Weight.  
**Non-prime attributes**: **FurnitureType, Price, Width, Height, DeliveryCharge**.

> **Note:** Follow-up: FurnitureNo → FurnitureType, Price is a partial dependency on the key, so the relation is only in 1NF.$aa332c1e7$, $a5c7ff4e1$Translate each sentence into an FD carefully: "Width and Height are dependent on FurnitureNo and Weight together" means {FurnitureNo, Weight} → {Width, Height}, not the reverse.$a5c7ff4e1$, $acf04a099$[{"point": "FDs written correctly from the English description", "marks": 1}, {"point": "Closure showing {FurnitureNo, Weight} is the candidate key (and minimal)", "marks": 2}, {"point": "Non-prime attributes listed", "marks": 1}]$acf04a099$::jsonb, 4, $a21fe805f$website$a21fe805f$, $ac518694e$ea23-8b$ac518694e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa216a938$8744120e-9a37-45d0-9a68-5f00ad63f6a5$aa216a938$::uuid, $ac61478f6$A **data model** is a collection of conceptual tools for describing **data, data relationships, data semantics and consistency constraints**. Its importance in design:

- It gives a precise, shared **blueprint** of the database that users, designers and programmers can all understand (e.g. an ER diagram).
- It captures **business rules** (keys, cardinalities, constraints) before any table is built, so errors are cheap to fix.
- It leads to a simplified, **non-redundant** logical design that reduces storage and gives efficient retrieval; it is then mapped to the implementation (relational) model.$ac61478f6$, $a24213938$Official scheme: minimum two points for 1 mark. Start with the textbook definition.$a24213938$, null, 1, $affdbaa2c$website$affdbaa2c$, $a73e9c43a$mid23-1a$a73e9c43a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a45c54b6a$fe708a03-bbeb-430c-a4e9-0392d88af153$a45c54b6a$::uuid, $a235a51d8$**Entity integrity**: no attribute of the primary key may be NULL. Important because the primary key is the only way to **identify and reference a tuple**; a NULL key would make the row unidentifiable and could create duplicates.

**Referential integrity**: every foreign-key value must match an existing primary-key value in the referenced relation (or be NULL). Important because it keeps **links between tables valid**: no orphan rows, and joins return correct results.

> **Example:** Department(<u>dno</u>, dname) = {(10, Sales)}; Employee(<u>eid</u>, name, dno).   
> INSERT (NULL, 'Asha', 10) → rejected (entity integrity).   
> INSERT (5, 'Ravi', 40) → rejected, department 40 does not exist (referential integrity).   
> DELETE department 10 while employees refer to it → rejected, or cascaded / set NULL if declared.$a235a51d8$, $acd700d2e$Give one violating INSERT for each constraint.$acd700d2e$, $a937641b0$[{"point": "Entity integrity: definition, importance, example", "marks": 1}, {"point": "Referential integrity: definition, importance, example", "marks": 1}]$a937641b0$::jsonb, 2, $a7467595c$website$a7467595c$, $ab223db3c$mid23a-1a$ab223db3c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af1b97039$4d734e81-d3b6-44b5-8b49-0b5cadfb6585$af1b97039$::uuid, $a37cf6b21$```
ALTER TABLE Emp ADD CONSTRAINT chk_salary CHECK (salary > 10000);
```

Naming the constraint (chk\_salary) lets it be dropped later with ALTER TABLE Emp DROP CONSTRAINT chk\_salary. The command fails if existing rows already violate the condition.$a37cf6b21$, $ab27c6efe$ALTER TABLE … ADD CONSTRAINT … CHECK (…) is the exact form expected.$ab27c6efe$, null, 1, $ad8580a30$website$ad8580a30$, $a4b1dc393$mid23-1b$a4b1dc393$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a420803d4$e37e5b35-2376-4a9b-82d1-a3fb654af9b5$a420803d4$::uuid, $a0021495a$![M:N relationship Order with a multivalued attribute cust_contact (double ellipse)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679425/focus_fox/pyq_answers/dbms/mid23a-1b-a25aefa661.png)

*M:N relationship Order with a multivalued attribute cust\_contact (double ellipse)*

**Minimum number of tables = 4**:

```
Customer         (cus_id, cus_name)
Customer_contact (cus_id, contact_no)          (multivalued attribute needs its own table)
Product          (prod_id, prod_name)
Order            (cus_id, prod_id)                (M:N relationship needs its own table)
```

**Multivalued vs composite**: a **multivalued** attribute can hold **several values** of the same kind for one entity (a customer's many phone numbers; double ellipse; mapped to a separate table). A **composite** attribute holds **one value made of parts** (address = street, city, pin; mapped to one column per component in the same table).$a0021495a$, $a23ec57b3$M:N → 1 extra table; each multivalued attribute → 1 extra table. Composite attributes never add a table.$a23ec57b3$, $aad1120b7$[{"point": "Correct count (4) with the tables", "marks": 1}, {"point": "Multivalued vs composite difference", "marks": 1}]$aad1120b7$::jsonb, 2, $ab2c6c59f$website$ab2c6c59f$, $a95ace6df$mid23a-1b$a95ace6df$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aab511207$856b0b49-54f3-4528-b287-3e32a1e7bba1$aab511207$::uuid, $a89707e30$| CHAR(n) | VARCHAR(n) |
|---|---|
| Fixed-length string of exactly n characters | Variable-length string of up to n characters |
| Shorter values are **padded with blanks** to n | Stored as entered, no padding |
| Always uses n bytes (1 byte per character) | Uses actual length + 1-2 bytes to store the length |
| Slightly faster; good for fixed-size codes (PIN, gender, state code) | Saves space for values of varying length (names, addresses) |$a89707e30$, $a8e581f98$Two rows of the table (fixed vs variable, padding vs no padding) are enough for 1 mark.$a8e581f98$, null, 1, $ab70957e0$website$ab70957e0$, $a52425475$mid23-1c$a52425475$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad2179ac9$4b1b7684-997a-44e8-b913-4639ed96b7ed$ad2179ac9$::uuid, $a98b08a3e$**(iii) is incorrect.** The relational model requires **atomic** values (first normal form): each attribute of a tuple holds exactly one value from its domain or NULL, so (iv) is correct. In the ER model, multivalued (i) and composite (ii) attributes are allowed; they are flattened into separate columns / tables when mapped to relations.$a98b08a3e$, $a99e64dcf$ER allows multivalued and composite attributes; tables do not.$a99e64dcf$, null, 1, $af72035c2$website$af72035c2$, $a2f9d693e$mid23-1d$a2f9d693e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adebd39f5$b55f221a-25f4-403a-9b67-3ca04e3b893a$adebd39f5$::uuid, $ac5dc4b12$```
ALTER TABLE student
ADD CONSTRAINT pk_student PRIMARY KEY (Stud_id, Stud_name);
```

Both columns must be NOT NULL and the pair must be unique in the existing rows; the table must not already have a primary key (drop it first with ALTER TABLE student DROP PRIMARY KEY / DROP CONSTRAINT …).$ac5dc4b12$, $a10a6cd51$The keyword sequence ADD CONSTRAINT name PRIMARY KEY (col1, col2) is what is marked.$a10a6cd51$, null, 2, $aad3473c1$website$aad3473c1$, $a12095995$mid23a-1d$a12095995$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a21bbad89$1929c76e-f01d-434e-9a0a-73055f00d420$a21bbad89$::uuid, $a7332f958$**(iii) 1:M, partial, total.** One employee manages many customers and each customer has one employee → **1:M** (employee : customer). Not every employee manages a customer → Employee participation **partial**; every customer must be assigned → Customer participation **total**.$a7332f958$, $a2ebcf988$Read the order of the options: (cardinality, employee side, customer side).$a2ebcf988$, null, 1, $ac108b734$website$ac108b734$, $ae4df3365$mid23-1e$ae4df3365$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3353b05d$1ca30ceb-e9c4-4aab-ad93-ff2defd5a4f4$a3353b05d$::uuid, $a7f76bc6f$### (a) ER diagram

**Entities**: Book\_Club(<u>club\_id</u>, club\_name, location), Member(<u>member\_id</u>, member\_name, address), Book(<u>isbn</u>, title), Order(<u>order\_id</u>, date), Author(<u>author\_id</u>, name), Publisher(<u>publisher\_name</u>, address).

**Relationships (with assumptions)**

- **Member\_of**: Book\_Club 1 : N Member; a member belongs to one club (assumed), total.
- **Sells**: Book\_Club M : N Book ("the club sells many books"; a book can be sold by several clubs).
- **Places**: Member 1 : N Order; Member **partial** (may place no order), Order **total**.
- **Contains**: Order M : N Book; Order total ("one or more books"); attribute quantity.
- **Fulfills**: Book\_Club 1 : N Order, Order total.
- **Writes**: Author M : N Book; every book has an author (total).
- **Publishes**: Publisher 1 : N Book; a book has exactly one publisher (total).

![ER diagram: book clubs](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679428/focus_fox/pyq_answers/dbms/mid23a-2a-40d15e2b86.png)

*ER diagram: book clubs*

### (b) Relations with primary and foreign keys

Primary keys are the first attribute(s) of each table; foreign keys are shown with →.

```
Book_Club (club_id, club_name, location)
Member    (member_id, member_name, address, club_id)        club_id → Book_Club
Publisher (publisher_name, address)
Book      (isbn, title, publisher_name)                     publisher_name → Publisher, NOT NULL
Author    (author_id, name)
Writes    (author_id, isbn)                                 → Author, → Book
Sells     (club_id, isbn)                                   → Book_Club, → Book
Orders    (order_id, date, member_id, club_id)              member_id → Member (NOT NULL), club_id → Book_Club
Contains  (order_id, isbn, quantity)                        → Orders, → Book
```

| Table | Primary key | Foreign keys |
|---|---|---|
| Member | member\_id | club\_id |
| Book | isbn | publisher\_name |
| Orders | order\_id | member\_id, club\_id |
| Writes | (author\_id, isbn) | author\_id, isbn |
| Sells | (club\_id, isbn) | club\_id, isbn |
| Contains | (order\_id, isbn) | order\_id, isbn |

**Rules applied**: strong entity → table; 1:N (Member\_of, Publishes, Places, Fulfills) → foreign key on the N side (NOT NULL where participation is total); M:N (Writes, Sells, Contains) → new table keyed by both foreign keys. The table is named Orders because ORDER is an SQL keyword. Total: 9 tables.$a7f76bc6f$, $adde4a0f3$Each sentence of the scenario gives one cardinality or participation; tick them off one by one ("can choose not to place an order" = partial participation of Member). In the mapping, say which table every foreign key points to.$adde4a0f3$, $a78addd65$[{"point": "Six entities with keys and attributes", "marks": 1.5}, {"point": "Places (partial member / total order) and Contains M:N", "marks": 2}, {"point": "Writes M:N, Publishes 1:N, Member_of, Sells, Fulfills with cardinalities", "marks": 2.5}, {"point": "Entity tables with primary keys", "marks": 1.5}, {"point": "1:N relationships as foreign keys on the many side", "marks": 1}, {"point": "M:N relationships as separate tables with composite keys", "marks": 1.5}]$a78addd65$::jsonb, 10, $ad5f5d2c5$adapted$ad5f5d2c5$, $af46b0183$mid23a-2a$af46b0183$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b0a3072$dd699dbe-399b-4959-99e5-058884a4b80e$a4b0a3072$::uuid, $adbb7911d$**(i) Suppliers of some red part**

```
π_{sname} ( Supplier ⋈ Catalog ⋈ σ_{color = 'red'} (Parts) )
```

```
SELECT DISTINCT S.sname
FROM   Supplier S, Catalog C, Parts P
WHERE  S.sid = C.sid AND C.pid = P.pid AND P.color = 'red';
```

**(ii) Parts supplied by at least two different suppliers**: only Catalog is needed. Pair Catalog with a renamed copy of itself:

```
π_{C1.pid} ( σ_{C1.pid = C2.pid ∧ C1.sid ≠ C2.sid} ( ρ_{C1}(Catalog) × ρ_{C2}(Catalog) ) )
```

Equivalent with the aggregation operator: π<sub>pid</sub> ( σ<sub>n ≥ 2</sub> ( <sub>pid</sub>G<sub>count(sid) as n</sub> (Catalog) ) ).

```
SELECT   pid
FROM     Catalog
GROUP BY pid
HAVING   COUNT(DISTINCT sid) >= 2;
```

> **Example:** Catalog = {(S1, P1), (S2, P1), (S1, P2)} → the self-join finds (P1 from S1, P1 from S2) with different sids → result {P1}; P2 has only S1.$adbb7911d$, $a14967946$**Correction to the official solution** for (ii): its SQL puts WHERE after HAVING (a syntax error) and joins Supplier and Parts for no reason; the correct form is FROM Catalog GROUP BY pid HAVING COUNT(DISTINCT sid) >= 2. The self-join version in pure RA is what most examiners expect.$a14967946$, $a0c675455$[{"point": "(i) relational algebra", "marks": 1}, {"point": "(i) SQL", "marks": 1}, {"point": "(ii) relational algebra (self-join with ≠ or aggregation)", "marks": 1}, {"point": "(ii) SQL with GROUP BY / HAVING", "marks": 1}]$a0c675455$::jsonb, 4, $a2a59b5a5$website$a2a59b5a5$, $ab3aa216c$mid23-2a$ab3aa216c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aee293dea$10a52f82-5e13-428e-b25e-115a8f0e7059$aee293dea$::uuid, $a22594e0d$- **Equi join**: theta join whose condition uses only **=**; the joined columns may have **different names**, and **both** columns appear in the result.
- **Natural join (⋈)**: equi join on **all attributes with the same name**, with the duplicate column **kept only once**; no condition is written.

```
Emp(eid, name, dno) = {(1, Asha, 10)}        Dept(dno, dname) = {(10, Sales)}
Emp ⋈_{Emp.dno = Dept.dno} Dept  →  (1, Asha, 10, 10, Sales)      (equi join: dno twice)
Emp ⋈ Dept                         →  (1, Asha, 10, Sales)          (natural join: dno once)
```$a22594e0d$, $a97b0394a$The example with the repeated column is what earns the mark.$a97b0394a$, null, 1, $a0a5b0dcc$website$a0a5b0dcc$, $a10a7309e$mid23-2b$a10a7309e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3ae93d4a$fd5b254e-04cc-4273-9a9d-e23a0cf67aa5$a3ae93d4a$::uuid, $a7c257495$**Create tables** (parents first, then Deal):

```
CREATE TABLE Employee (
  empno  INT          PRIMARY KEY,
  ename  VARCHAR(30)  NOT NULL,
  dept   VARCHAR(20),
  doj    DATE,
  mob    CHAR(10)
);
CREATE TABLE Customer (
  cno      INT          PRIMARY KEY,
  cname    VARCHAR(30)  NOT NULL,
  city     VARCHAR(20),
  mobno    CHAR(10),
  interest VARCHAR(30)
);
CREATE TABLE Deal (
  empno     INT,
  cno       INT,
  deal_date DATE,
  category  VARCHAR(20),
  PRIMARY KEY (empno, cno),
  FOREIGN KEY (empno) REFERENCES Employee(empno),
  FOREIGN KEY (cno)   REFERENCES Customer(cno)
);
```

The column date is named deal\_date because DATE is a reserved word in many DBMSs (or write it in double quotes). In the relational algebra below, *date* refers to this column.

> **Note:** Customers deal with employees, not with other customers, so parts (b)-(d) as printed are read as queries on the employees (the intended meaning); the literal reading is also given.

### (a) Employees dealing in the 'Fashion' category

```
π_{ename} ( Employee ⋈ σ_{category = 'Fashion'} (Deal) )
```

```
SELECT DISTINCT e.ename
FROM   Employee e JOIN Deal d ON e.empno = d.empno
WHERE  d.category = 'Fashion';
```

### (b) Employees who deal with all the customers (division)

```
π_{ename} ( Employee ⋈ ( π_{empno, cno} (Deal) ÷ π_{cno} (Customer) ) )
```

```
SELECT e.ename FROM Employee e
WHERE NOT EXISTS ( SELECT c.cno FROM Customer c
                   WHERE NOT EXISTS ( SELECT * FROM Deal d
                                      WHERE d.empno = e.empno AND d.cno = c.cno ) );
```

SQL has no division, so it is written as a double NOT EXISTS: "there is no customer with whom this employee has no deal". Alternative: GROUP BY empno HAVING COUNT(DISTINCT cno) = (SELECT COUNT(\*) FROM Customer).

### (c) Employees dealing with customers whose interest is 'Designer Handbags'

```
π_{empno, ename} ( Employee ⋈ Deal ⋈ σ_{interest = 'Designer Handbags'} (Customer) )
```

```
SELECT DISTINCT e.empno, e.ename
FROM   Employee e JOIN Deal d     ON e.empno = d.empno
                  JOIN Customer c ON d.cno = c.cno
WHERE  c.interest = 'Designer Handbags';
```

Literal reading (customers with that interest who have a deal): π<sub>cno, cname</sub> ( σ<sub>interest = 'Designer Handbags'</sub> (Customer) ⋈ Deal ).

### (d) Employees dealing with 'BBSR' customers in 2023

```
π_{ename} ( Employee ⋈ σ_{date ≥ '2023-01-01' ∧ date ≤ '2023-12-31'} (Deal) ⋈ σ_{city = 'BBSR'} (Customer) )
```

```
SELECT DISTINCT e.ename
FROM   Employee e, Deal d, Customer c
WHERE  e.empno = d.empno AND d.cno = c.cno
  AND  c.city = 'BBSR' AND EXTRACT(YEAR FROM d.deal_date) = 2023;
```

Literal reading (BBSR customers who had a deal in 2023): π<sub>cname</sub> ( σ<sub>city = 'BBSR'</sub> (Customer) ⋈ σ<sub>date ≥ '2023-01-01' ∧ date ≤ '2023-12-31'</sub> (Deal) ).

The three tables share only empno and cno, so the natural joins are safe.$a7c257495$, $a8ff67848$Create the referenced tables before Deal, and write your interpretation of the oddly worded parts (b)-(d) in one line before answering. Part (b) is the classic division ("for all") query.$a8ff67848$, $a1db53c17$[{"point": "CREATE TABLE Employee and Customer with PKs and NOT NULL names", "marks": 1}, {"point": "CREATE TABLE Deal with composite PK and two FKs", "marks": 1}, {"point": "(a) relational algebra and SQL", "marks": 2}, {"point": "(b) division in RA and double NOT EXISTS / HAVING COUNT in SQL", "marks": 2}, {"point": "(c) relational algebra and SQL", "marks": 2}, {"point": "(d) relational algebra and SQL with the year condition", "marks": 2}]$a1db53c17$::jsonb, 10, $a4912036f$adapted$a4912036f$, $a9785696e$mid23a-3$a9785696e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af460e0f4$45bfcf54-54f8-4ed7-8697-c4350cd500f4$af460e0f4$::uuid, $acc47c728$**Data abstraction** hides irrelevant storage details from users; the DBMS provides three levels.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730740/focus_fox/pyq_answers/dbms/mid23-3a-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

1. **Physical (internal) level**: *how* library data is stored, e.g. Book records stored in blocks of a file ordered on ISBN with a B+-tree index on title, Issue records hashed on member\_id.
2. **Logical (conceptual) level**: *what* is stored and how it is related: Book(<u>isbn</u>, title, author, publisher), Member(<u>member\_id</u>, name, type), Issue(<u>isbn, member\_id, issue\_date</u>, return\_date), with keys and constraints. Used by the librarian-DBA and designers.
3. **View (external) level**: different users see different parts: a student sees "books available / my issued books and due dates"; the librarian sees "overdue books and fines"; an accountant sees only fine totals.

**Data independence**: changing the schema at one level without changing the schema at the next higher level.

- **Physical data independence**: adding a new index on author or moving the files to a new disk changes only the internal schema and the conceptual/internal mapping; the Book/Member/Issue tables remain the same.
- **Logical data independence**: adding a column email to Member or splitting Book into Book and Publisher changes the conceptual schema; the student's "available books" view is redefined on the new tables, so the student application is unaffected.$acc47c728$, $ab7f49c46$The question says "with respect to Library": give a library example at every level, which the official answer omits.$ab7f49c46$, $a9ec43666$[{"point": "Three levels named and explained (with diagram)", "marks": 1.5}, {"point": "Library examples at each level", "marks": 0.5}, {"point": "Physical and logical data independence with library examples", "marks": 1}]$a9ec43666$::jsonb, 3, $a03745116$website$a03745116$, $af0a9ed5d$mid23-3a$af0a9ed5d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9ca3234$47ff87d2-1ba1-49bc-8c4a-9978b9985323$ae9ca3234$::uuid, $ad54ef9dc$**Storage manager**: the interface between the low-level data stored on disk and the application programs / queries. It translates DML statements into file-system commands and is responsible for storing, retrieving and updating data efficiently and safely. Components:

- **Authorization and integrity manager**: checks access rights and integrity constraints.
- **Transaction manager**: keeps the database consistent despite system failures and runs concurrent transactions without conflicts.
- **File manager**: allocates disk space and manages on-disk data structures.
- **Buffer manager**: fetches data from disk into main memory and decides what to cache.

It implements the data files, data dictionary and indices.

**Query processor**: turns user requests into an efficient sequence of low-level operations and executes them. Components:

- **DDL interpreter**: interprets DDL and records definitions in the data dictionary.
- **DML compiler**: translates DML queries into an evaluation plan and performs **query optimisation** (chooses the cheapest plan).
- **Embedded DML pre-compiler**: converts DML embedded in host programs into procedure calls.
- **Query evaluation engine**: executes the low-level instructions produced by the DML compiler.$ad54ef9dc$, $aaf3299f1$**Correction to the official solution**: it says the "query optimizer executes the instruction generated by the DML compiler". The optimiser only *chooses* the plan (part of the DML compiler); the **query evaluation engine** executes it.$aaf3299f1$, $ae03df682$[{"point": "Storage manager: purpose and components", "marks": 1}, {"point": "Query processor: purpose and components", "marks": 1}]$ae03df682$::jsonb, 2, $af5fceb7e$website$af5fceb7e$, $a04daeac3$mid23-3b$a04daeac3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($add9bedd6$67ac0af1-fd10-4031-a7b8-f42cd08c94b6$add9bedd6$::uuid, $a5d90e744$### (a) EER diagram

**Specialisation**: Staff(<u>SSN</u>, job\_type, birth\_date) ISA Faculty / Admin\_Staff / Worker, **attribute-defined on job\_type**, hence **disjoint**; assumed **total** (every staff member has one of the three job types). Faculty inherits SSN; faculty\_id is kept as an alternate key.

- Faculty attributes: faculty\_id, faculty\_name, {phone} (multivalued), doj, specialization.
- **Belongs\_to**: Faculty M : N Department. **Directs**: Faculty 1 : 1 Department, total on Department (each department has one Director).
- **Teaches**: Faculty N : 1 Subject, total on Faculty (a faculty teaches exactly one subject).
- **Consists\_of**: Course M : N Subject. **Registers**: Student M : N Course.
- **Manages**: Faculty 1 : N Student, total on Student ("all students are managed").
- Student: roll (key), name, dob, age (**derived** from dob, dashed), hobby, address (**composite**: door\_no, street\_name, city, state, pin).

![EER diagram: university (attribute-defined, disjoint specialization of Staff on job_type)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679431/focus_fox/pyq_answers/dbms/mid23a-4a-f927a989e4.png)

*EER diagram: university (attribute-defined, disjoint specialization of Staff on job\_type)*

### (b) Relational schema

Primary key = first attribute(s) of each table; → marks a foreign key.

```
Staff          (SSN, job_type, birth_date)
Faculty        (SSN, faculty_id UNIQUE, faculty_name, doj, specialization, subject_id)
                   SSN → Staff, subject_id → Subject NOT NULL
Faculty_phone  (SSN, phone)                       → Faculty
Admin_Staff    (SSN)                              → Staff
Worker         (SSN)                              → Staff
Department     (dept_id, dept_name, director_ssn) director_ssn → Faculty, NOT NULL, UNIQUE
Belongs_to     (SSN, dept_id)                     → Faculty, → Department
Subject        (subject_id, subject_name, duration)
Course         (course_id, course_name)
Consists_of    (course_id, subject_id)            → Course, → Subject
Student        (roll, name, dob, hobby, door_no, street_name, city, state, pin, mgr_ssn)
                   mgr_ssn → Faculty, NOT NULL
Registers      (roll, course_id)                  → Student, → Course
```

**Rules applied**: specialisation → one table per subclass keyed by the superclass key (also a FK); multivalued phone → separate table; composite address → its component columns; derived age is **not stored** (computed from dob); 1:1 Directs → FK on the total side (Department); N:1 Teaches and Manages → FK on the N side; M:N → separate tables.

> **Note:** Since the specialisation is total and disjoint, an alternative is to drop Staff and keep only Faculty, Admin\_Staff and Worker, each with SSN, job\_type, birth\_date (no table for the superclass).$a5d90e744$, $a95441e93$"Attribute-defined specialisation" means the subclass is decided by job_type: write job_type next to the ISA triangle. In the schema, say explicitly that the derived age is not stored and that the multivalued phone gets its own table.$a95441e93$, $aff6121bf$[{"point": "Staff specialisation (attribute-defined, disjoint, total) with inherited key", "marks": 1.5}, {"point": "Faculty with multivalued phone; Department with Belongs_to and Directs", "marks": 1.5}, {"point": "Student with composite address and derived age", "marks": 1}, {"point": "Teaches, Consists_of, Registers, Manages with cardinalities", "marks": 2}, {"point": "Specialisation mapped to superclass + subclass tables", "marks": 1}, {"point": "Multivalued, composite and derived attributes handled", "marks": 1}, {"point": "M:N relationships as tables; 1:1 and 1:N as foreign keys", "marks": 2}]$aff6121bf$::jsonb, 10, $aba372de8$adapted$aba372de8$, $a699dac9c$mid23a-4a$a699dac9c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a78f5b9da$8c1f0826-bb6b-43a7-95e1-bf5959345ef3$a78f5b9da$::uuid, $aff3d6a29$**(i) Exactly two projects**: at least two different projects, and every Supply tuple of that part is for one of those two.

```
{ t | ∃s1 ∈ Supply ∃s2 ∈ Supply ( t[pno] = s1[pno] ∧ s2[pno] = s1[pno] ∧ s1[jno] ≠ s2[jno]
        ∧ ∀s3 ∈ Supply ( s3[pno] = s1[pno]  ⇒  ( s3[jno] = s1[jno] ∨ s3[jno] = s2[jno] ) ) ) }
```

**(ii) Supplied by every supplier** (universal quantifier):

```
{ t | ∃p ∈ Parts ( t[pno] = p[pno]
        ∧ ∀s ∈ Supplier ∃u ∈ Supply ( u[sno] = s[sno] ∧ u[pno] = p[pno] ) ) }
```

**(iii) Projects supplied by S12 only**: S12 supplies the project and no other supplier does.

```
{ t | ∃j ∈ Project ( t[jname] = j[jname]
        ∧ ∃u ∈ Supply ( u[jno] = j[jno] ∧ u[sno] = 'S12' )
        ∧ ¬∃v ∈ Supply ( v[jno] = j[jno] ∧ v[sno] ≠ 'S12' ) ) }
```

> **Note:** Domain calculus version of (ii): { <p> | ∃n ( <p, n> ∈ Parts ) ∧ ∀s ( ∃sn (<s, sn> ∈ Supplier) ⇒ ∃j ( <s, p, j> ∈ Supply ) ) }.$aff3d6a29$, $ac1d9a00b$**Corrections to the official solution**: (i) its condition ¬∃s3 (s1[pno] = s3[pno]) can never hold (s1 itself is such an s3) and it never limits the count to two; (ii) t must be bound to a Parts tuple (else the expression is unsafe); (iii) it ignores the word "only". The versions above fix all three.$ac1d9a00b$, $a85310c43$[{"point": "(i) two distinct projects plus \"no third project\" condition", "marks": 1}, {"point": "(ii) ∀ supplier ∃ supply tuple, bound to a Parts tuple", "marks": 1}, {"point": "(iii) supplied by S12 and by no other supplier", "marks": 1}]$a85310c43$::jsonb, 3, $a42e63839$website$a42e63839$, $aa7f01924$mid23-4a$aa7f01924$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a381f89db$f1f8441c-517a-459c-8aa1-b3ea515d0578$a381f89db$::uuid, $a017d411d$A **foreign key** is an attribute (or set of attributes) of a relation r<sub>1</sub> whose values must match the **primary key** values of a relation r<sub>2</sub> (or be NULL). The **foreign key constraint** declares this:

```
CREATE TABLE Employee ( eid INT PRIMARY KEY, name VARCHAR(30),
   dno INT REFERENCES Department(dno) ON DELETE SET NULL );
```

**Importance**: it prevents actions that would destroy links between tables: inserting an employee with a non-existent department, or deleting a department that employees still refer to. The values of the foreign key are thus restricted to the domain of the referenced key, so joins never lose or invent data.

**Referential integrity**: the rule that if a value of one relation **refers to** a value in another relation, the referenced value **must exist**. Violations can be handled by rejecting the operation, cascading the delete/update, or setting the foreign key to NULL / default.$a017d411d$, $a729da072$Include a one-line CREATE TABLE … REFERENCES … example.$a729da072$, $a93eb6f58$[{"point": "Foreign key definition (with example)", "marks": 0.75}, {"point": "Why important", "marks": 0.5}, {"point": "Referential integrity definition and handling", "marks": 0.75}]$a93eb6f58$::jsonb, 2, $ad910cbfa$website$ad910cbfa$, $ad9e6682b$mid23-4b$ad9e6682b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae57ee49c$71864176-4cd0-4018-b4f9-fd2ea8f1b379$ae57ee49c$::uuid, $ac14e5589$**Assumptions**: a reviewer reviews a paper at most once; an author may write many papers; topics of interest are simple values (multivalued attribute).

- **Author**(<u>a\_email</u>, first\_name, last\_name), **Paper**(<u>paper\_id</u>, title, abstract, file\_name), **Reviewer**(<u>r\_email</u>, first\_name, last\_name, phone, affiliation, {topics}).
- **Writes**: Author M : N Paper; every paper has at least one author (total).
- **Contact\_author**: Author 1 : N Paper; each paper has exactly one contact author (total on Paper).
- **Reviews**: Reviewer M : N Paper with participation **2..4** on Paper. The scores, recommendation and two comments describe one (reviewer, paper) pair, so they are **attributes of Reviews**; the four ratings are grouped as a composite attribute scores.

![ER diagram: conference review database (2..4 = each paper has between 2 and 4 reviewers)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679423/focus_fox/pyq_answers/dbms/mid23-5a-5152802631.png)

*ER diagram: conference review database (2..4 = each paper has between 2 and 4 reviewers)*$ac14e5589$, $a1deac541$The official solution models REVIEW as a weak entity of PAPER linked to REVIEWER and TOPIC as an entity; that is also accepted, but a weak REVIEW then needs the reviewer as part of its identification. Modelling the review as the M:N relationship Reviews with descriptive attributes is simpler and gives the same tables.$a1deac541$, $a64f6bda8$[{"point": "Author, Paper, Reviewer with keys and attributes (topics multivalued)", "marks": 1}, {"point": "Writes M:N and contact-author relationship", "marks": 0.75}, {"point": "Reviews with 2..4 constraint", "marks": 0.5}, {"point": "Ratings, recommendation and both comments placed on the review", "marks": 0.75}]$a64f6bda8$::jsonb, 3, $ac41a26e3$website$ac41a26e3$, $ae2581f27$mid23-5a$ae2581f27$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7a7eac3d$a3cb9bf4-3e4b-434b-920e-1508596dcf4b$a7a7eac3d$::uuid, $a57cf1891$**Specialisation** (top-down) divides an entity set into sub-groups; **generalisation** (bottom-up) combines entity sets with common features into a higher-level set. Both are drawn with an **ISA** triangle; lower-level sets **inherit** the attributes and relationships of the higher-level set. Designers can place these constraints on them:

1. **Membership (condition / predicate-defined vs user-defined)**
   - **Condition-defined**: membership is decided by a predicate on an attribute of the superclass, e.g. Account with account\_type = 'savings' → Savings\_Account. If all subclasses use the same attribute it is **attribute-defined**.
   - **User-defined**: the user assigns the entity to a subclass (e.g. employees assigned to work teams).
2. **Disjointness**
   - **Disjoint**: an entity belongs to at most one lower-level set (an employee is either Instructor or Secretary).
   - **Overlapping**: an entity may belong to several (a person can be both Student and Employee).
3. **Completeness**
   - **Total**: every higher-level entity must belong to at least one lower-level set (double line from the superclass).
   - **Partial** (default): some higher-level entities belong to no lower-level set (single line).

![Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png)

*Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)*

Disjointness and completeness are independent, giving four combinations: disjoint-total, disjoint-partial, overlapping-total, overlapping-partial. They affect insertion and deletion: with a total constraint, inserting a Person forces an insertion into a subclass; deleting a superclass entity deletes it from all subclasses.$a57cf1891$, $a3dd89de4$Mid-sem notes p.27-28 list exactly these constraints; total = double line.$a3dd89de4$, $aa8899020$[{"point": "Specialisation / generalisation and inheritance introduced", "marks": 1}, {"point": "Condition-defined vs user-defined", "marks": 1}, {"point": "Disjoint vs overlapping with example", "marks": 1}, {"point": "Total vs partial with notation", "marks": 1}, {"point": "Diagram and the four combinations", "marks": 1}]$aa8899020$::jsonb, 5, $a9b129fd0$website$a9b129fd0$, $a532e5952$mid23a-5a$a532e5952$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9ec91d09$f4ef315a-b4cb-4019-8d30-62f708af60ff$a9ec91d09$::uuid, $a7edbdecb$```
Author         (a_email, first_name, last_name)
Paper          (paper_id, title, abstract, file_name, contact_email)     contact_email → Author(a_email), NOT NULL
Writes         (a_email, paper_id)                                 → Author, → Paper
Reviewer       (r_email, first_name, last_name, phone, affiliation)
Reviewer_topic (r_email, topic)                                     → Reviewer   (multivalued attribute)
Review         (r_email, paper_id, tech_merit, readability, originality, relevance,
                recommendation, comment_committee, comment_author)            → Reviewer, → Paper
```

Contact\_author (1:N, total on Paper) is absorbed into Paper as a NOT NULL foreign key. The four ratings get CHECK (tech\_merit BETWEEN 1 AND 10) etc. The "2 to 4 reviewers per paper" rule cannot be expressed by keys; it needs an assertion or trigger.$a7edbdecb$, $a02fe60ef$The official handwritten schema leaves REVIEW without any key or foreign keys (and has the typo "titlename"); a review must be keyed by (reviewer, paper).$a02fe60ef$, null, 2, $a9e08d02e$website$a9e08d02e$, $a23bc53d8$mid23-5b$a23bc53d8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad2bf7d2a$643ffc15-6d32-43f5-8880-768a63491072$ad2bf7d2a$::uuid, $afee25b6a$For STUDENT(roll, email, name, dept\_id):

- **Super key**: any attribute set that uniquely identifies a tuple, e.g. {roll}, {roll, name}, {email}.
- **Candidate key**: a minimal super key, e.g. {roll}, {email}.
- **Primary key**: the candidate key chosen by the designer, e.g. roll (not NULL, unique).
- **Alternate key**: candidate keys not chosen as primary, e.g. email.
- **Foreign key**: attribute referring to the primary key of another (or the same) relation, e.g. dept\_id → DEPT(dept\_id).
- **Composite key**: a key made of 2+ attributes, e.g. ENROLL(roll, course\_id).
- **Surrogate key**: system-generated key with no business meaning (auto-increment id).$afee25b6a$, $ab117132e$List at least super, candidate, primary, alternate and foreign key, each with a one-line example on the same table.$ab117132e$, null, 1, $a281e662e$website$a281e662e$, $a0114ca87$es24-1a$a0114ca87$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a70c8d189$ab20f667-79ff-4b30-8eca-ab93d219235c$a70c8d189$::uuid, $aa55937f2$Test: a binary decomposition R1, R2 is lossless if (R1 ∩ R2) → R1 or (R1 ∩ R2) → R2 is in F⁺. B⁺ = {B, C, D} (B→C, C→D).

1. Join (B, C) and (B, D): common attribute B, and B → C, B → D, so B is a key of both → lossless, giving (B, C, D).
2. Join (A, B) with (B, C, D): common attribute B, and B⁺ = BCD ⊇ (B, C, D), so B is a key of (B, C, D) → lossless, giving (A, B, C, D) = R.

**The decomposition is lossless.**$aa55937f2$, $a3c275774$With three fragments, merge two at a time (or use the chase table); each merge must be lossless.$a3c275774$, null, 1, $aeae2e9fb$website$aeae2e9fb$, $a69a78d21$ea24-1b$a69a78d21$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9e6984cd$73cea862-826f-4738-80a6-0f436eb2ce50$a9e6984cd$::uuid, $a09b70daa$A **self-referential integrity constraint** is a referential (foreign key) constraint in which the foreign key refers to the primary key of the **same relation**. Every non-NULL value of the FK must exist as a PK value in that same table.

```
CREATE TABLE Employee (
  emp_id  INT PRIMARY KEY,
  name    VARCHAR(30),
  mgr_id  INT REFERENCES Employee(emp_id)   -- self-referencing FK
);
```

Inserting (5, 'Ravi', 9) is rejected unless employee 9 exists; mgr\_id may be NULL for the top manager.$a09b70daa$, $ab96746a3$Mention that the FK may be NULL (the CEO has no manager) and that it models a recursive (unary) relationship.$ab96746a3$, null, 1, $a1de9ec15$website$a1de9ec15$, $ae394383a$es24-1d$ae394383a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad25d0b48$40946435-628f-47aa-af0d-6caa978f1cdb$ad25d0b48$::uuid, $a58fba206$| Data | Database | DBMS |
|---|---|---|
| Raw, unprocessed facts that can be recorded (e.g. "21", "Riya") | An organised, logically related collection of data about an enterprise (e.g. a university's student records) | Software to define, create, store, query, update and protect a database (e.g. MySQL, Oracle) |

Database + DBMS software together form the **database system**.$a58fba206$, $a114d19d4$One line each plus an example.$a114d19d4$, null, 1, $a22751f23$website$a22751f23$, $aa53f891e$ea24-1e$aa53f891e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a66c2072d$4da1275b-24c9-4621-91cf-3729b7e7536b$a66c2072d$::uuid, $a1a1ba407$**DML commands**: INSERT, UPDATE, DELETE (and SELECT), e.g. **INSERT INTO EMP VALUES (1, 'Asha', 10);** **UPDATE EMP SET dno = 20 WHERE eno = 1;**

**No, the query fails** (error "not a GROUP BY expression"). With GROUP BY dno, each output row stands for a whole group of employees, so the SELECT list may contain only grouping attributes or aggregate functions. **empname** is neither: one department has many names, so no single value can be shown.

```
Correct forms:  SELECT dno, COUNT(empname) FROM EMP GROUP BY dno;
           or  SELECT empname, dno FROM EMP GROUP BY dno, empname;
```$a1a1ba407$, $a1f0a43c3$MySQL with ONLY\_FULL\_GROUP\_BY switched off returns an arbitrary name, but in standard SQL (Oracle, PostgreSQL) it is an error: write the standard answer.$a1f0a43c3$, null, 1, $afb8237cd$website$afb8237cd$, $aa120220a$es24-1f$aa120220a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae7a5a8cb$ee3e1353-1d74-45b5-b58e-3a1dafb9e300$ae7a5a8cb$::uuid, $a9d4dc836$**Partial functional dependency**: a non-prime attribute depends on a **proper subset** of a candidate key. In ENROLL(roll, course\_id, sname, grade) with key {roll, course\_id}, **roll → sname** is partial (violates 2NF).

**Multivalued dependency** X →→ Y: for one X value there is a **set** of Y values that is independent of the remaining attributes Z, so for tuples t1, t2 agreeing on X, tuples t3, t4 with swapped Y values must also exist. In EMP(ename, project, hobby): **ename →→ project** and ename →→ hobby (violates 4NF).$a9d4dc836$, $a12fa6f5b$Give one small example for each; say which normal form each violates (2NF and 4NF).$a12fa6f5b$, null, 1, $aebe792e7$website$aebe792e7$, $adcf63137$es24-1g$adcf63137$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a219e66ad$7b457a2e-7a8c-444e-8ca1-1639f7aa472d$a219e66ad$::uuid, $a3edba035$- **Atomicity**: all operations of a transaction happen or none (recovery manager, undo).
- **Consistency**: a transaction takes the database from one consistent state to another (programmer + integrity constraints).
- **Isolation**: concurrent execution gives the same result as some serial execution (concurrency-control manager).
- **Durability**: once committed, changes survive failures (recovery manager, log on stable storage).

> **Atomicity example**: transfer ₹100 from A (500) to B (200): R(A), A = A − 100, W(A), R(B), B = B + 100, W(B). If the system crashes after W(A) but before W(B), A = 400 and B = 200 and ₹100 vanishes. Atomicity makes the recovery manager **undo** W(A) using the log, restoring A = 500.$a3edba035$, $a3b9ed091$Name who ensures each property for a fuller answer.$a3b9ed091$, null, 1, $aebf4c710$website$aebf4c710$, $ae556fd33$ea24-1h$ae556fd33$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a167405fa$92a1f9e7-29ac-4368-b1df-f7cfcae2712f$a167405fa$::uuid, $a7f8fe419$1. X → Y (given)
2. Y → Z (given)
3. X → Z from 1 and 2 by **transitivity**
4. X → YZ from 1 and 3 by the **union** rule (itself derived: augment X → Y with X to get X → XY, augment X → Z with Y to get XY → YZ, then transitivity gives X → YZ).$a7f8fe419$, $a282fae09$Name the rule at every step. If asked to use only the three axioms, expand the union step as shown in brackets.$a282fae09$, null, 1, $a07ff7fc4$website$a07ff7fc4$, $a156973b5$es24-1i$a156973b5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac5f66b4a$a0223062-07d3-4d80-8aad-7d26536ade71$ac5f66b4a$::uuid, $a6c61ba0d$A **view** is a virtual relation defined by a stored query (CREATE VIEW v AS SELECT …); it holds no data of its own and is computed when used.

- **Security**: users see only permitted rows/columns (e.g. hide salary).
- **Simplicity**: a complex join/aggregate is written once and queried like a table.
- **Logical data independence**: if base tables are restructured, redefine the view and old programs still work.
- **Customised external schemas** for different user groups (three-schema architecture).

```
CREATE VIEW emp_public AS SELECT eno, ename, dno FROM EMP;
```$a6c61ba0d$, $a7f089710$Security and logical data independence are the two points expected.$a7f089710$, null, 1, $a8b03bb38$website$a8b03bb38$, $a4a2b0d3f$ea24-1i$a4a2b0d3f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af54dd05c$efb269b2-b94f-44cf-9483-583d1fd09a31$af54dd05c$::uuid, $ab80f0c0d$| Data integrity | Data security |
|---|---|
| Data is **correct, valid and consistent** | Data is **protected from unauthorised access** or misuse |
| Enforced by constraints: domain, key, NOT NULL, CHECK, referential integrity | Enforced by authentication, GRANT/REVOKE privileges, views, encryption |
| e.g. age cannot be -5; dept\_id must exist in DEPT | e.g. a clerk cannot read the salary column |$ab80f0c0d$, $ab6924bf3$Integrity guards against wrong data (even from authorised users); security guards against wrong users.$ab6924bf3$, null, 1, $adca3156e$website$adca3156e$, $a4106dfa6$es24-1j$a4106dfa6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b3c0317$79911df7-37ef-42ea-bb4f-1e3fb42d40f5$a4b3c0317$::uuid, $aed40d5b2$A transaction enters the **partially committed** state after executing its **last statement**; its updates may still be only in main-memory buffers. In this state the DBMS still has a chance to **verify** (integrity checks, concurrency-control validation) and to **force the log records to stable storage**. If that succeeds it moves to **committed**; if a failure or check fails it moves to **failed → aborted** and is rolled back. So the state separates "finished executing" from "permanently durable", protecting atomicity and durability.

```
active → partially committed → committed → terminated
               ↘ failed → aborted ↙
```$aed40d5b2$, $a581121fe$Key words: last statement executed, output still in buffer, log flushed before commit.$a581121fe$, null, 1, $a45d2c78d$website$a45d2c78d$, $a9b7175f6$ea24-1j$a9b7175f6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4f1fb891$7c9dfcf3-9ca3-49a3-9266-a408632cb4e1$a4f1fb891$::uuid, $ac62af2a8$**(a) Candidate keys.** G appears only on a right side, so it is never in a key. Every attribute A-E appears on some right side, so test closures:

```
DE⁺  = {D, E} → (DE→ABCG) ABCG       = ABCDEG  ✔  (D⁺ = D, E⁺ = EC: neither alone)
ABC⁺ = ABC → (ABC→DE) DE → (DE→G) G = ABCDEG  ✔  (AB⁺ = ABD, AC⁺ = AC, BC⁺ = BC)
ABE⁺ = ABE → (E→C) C → (ABC→DE) D  → G = ABCDEG  ✔  (AE⁺ = AEC, BE⁺ = BEC)
```

No other minimal combination works (checked all subsets). **Candidate keys: DE, ABC, ABE.**

Prime attributes = {A, B, C, D, E}; non-prime = {G}.

**(b) Normal form.**

| FD | LHS superkey? | RHS prime? | BCNF | 3NF |
|---|---|---|---|---|
| ABC → DE | yes | - | ✔ | ✔ |
| AB → D | no (AB⁺ = ABD) | D prime | ✘ | ✔ |
| DE → ABCG | yes | - | ✔ | ✔ |
| E → C | no (E⁺ = EC) | C prime | ✘ | ✔ |

2NF: the only non-prime attribute G is not determined by any proper subset of a key (AB⁺, AC⁺, BC⁺, AE⁺, BE⁺, D⁺, E⁺ do not contain G), so no partial dependency. 3NF: every FD has a superkey LHS or a prime RHS. BCNF fails (AB → D, E → C).

**Best normal form = 3NF** (not BCNF).

**(c)** R is already in 3NF, so **no decomposition is needed**. (If BCNF were required: split on E → C giving R1(E, C) and R2(A, B, D, E, G), then AB → D in R2 gives (A, B, D) and (A, B, E, G); this is lossless but loses ABC → DE and DE → ABCG, which is why 3NF is preferred here.)$ac62af2a8$, $ace257f1d$Many students stop at DE and call AB → D a partial dependency: D is prime, so it is not a 2NF violation. Always find ALL candidate keys before judging the normal form.$ace257f1d$, $a3c5d5392$[{"point": "Closures shown and all three candidate keys DE, ABC, ABE found", "marks": 2}, {"point": "Prime / non-prime attributes and FD-by-FD check", "marks": 1}, {"point": "Highest normal form = 3NF with reason (AB→D, E→C violate BCNF only)", "marks": 1}, {"point": "Part (c): already 3NF, no decomposition (with note on BCNF)", "marks": 1}]$a3c5d5392$::jsonb, 5, $afcdf8c64$website$afcdf8c64$, $a282a1acc$ea24-2a$a282a1acc$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0165ceab$708004ed-2d18-4ef7-8bc4-3924719b742f$a0165ceab$::uuid, $a341ef008$A **canonical (minimal) cover** Fc of F is a set of FDs equivalent to F (Fc⁺ = F⁺) in which no FD contains an **extraneous attribute** (on the left or right) and no FD is **redundant**; in the minimal-cover form every RHS is a single attribute (canonical form then merges FDs with the same LHS).

**Step 1: single attribute on the right** (X → X is trivial, dropped)

```
X → W,  X → Y,  XW → Z,  Z → Y,  XY → Z
```

**Step 2: remove extraneous LHS attributes**

```
XW → Z : X⁺ = {X, W, Y, Z} (X → W, then XW → Z)  contains Z  → W extraneous → X → Z
XY → Z : X⁺ contains Z                                → Y extraneous → X → Z (duplicate)
Set now: X → W, X → Y, X → Z, Z → Y
```

**Step 3: remove redundant FDs** (compute LHS⁺ without that FD)

```
X → W : without it X⁺ = {X, Y, Z}       no W   → keep
X → Y : without it X⁺ = {X, W, Z, Y}    has Y  → redundant, remove (X → Z → Y)
X → Z : without it X⁺ = {X, W}          no Z   → keep
Z → Y : without it Z⁺ = {Z}             no Y   → keep
```

**Step 4: combine same LHS**

```
Fc = { X → WZ,  Z → Y }
```

Check: under Fc, X⁺ = {X, W, Z, Y}, so X → XWY, XW → Z and XY → Z all follow; Z → Y is kept. Fc ≡ F.$a341ef008$, $a2279dfa5$Remove extraneous LHS attributes before testing redundancy; doing it in the other order can leave a non-minimal answer. X → Y looks essential but is implied by X → Z and Z → Y.$a2279dfa5$, $ad51cd9ea$[{"point": "Definition of canonical / minimal cover", "marks": 1}, {"point": "Decompose RHS to single attributes, drop trivial X → X", "marks": 1}, {"point": "Extraneous W in XW → Z and Y in XY → Z removed", "marks": 1.5}, {"point": "Redundant X → Y removed via closure", "marks": 1}, {"point": "Final Fc = {X → WZ, Z → Y}", "marks": 0.5}]$ad51cd9ea$::jsonb, 5, $a485cee32$website$a485cee32$, $a89aeb09f$es24-2b$a89aeb09f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8c80d557$9b196266-f6b4-44e3-b174-0b0142ea1399$a8c80d557$::uuid, $a419643a6$**Step 1: singleton right-hand sides.**

```
K→L, K→M, L→M, N→O, N→P, O→P, M→N, K→N, KM→N, KN→P   (duplicate K→L, K→M removed)
```

**Step 2: remove extraneous LHS attributes.**

```
KM→N : K⁺ = {K,L,M,N,O,P} contains N  → M extraneous → K→N (already present)
KN→P : K⁺ contains P                   → N extraneous → K→P
```

Set now: K→L, K→M, L→M, N→O, N→P, O→P, M→N, K→N, K→P.

**Step 3: remove redundant FDs** (compute LHS⁺ without the FD):

| FD | closure without it | verdict |
|---|---|---|
| K→M | K⁺ = K L M N O P (via K→L, L→M) | redundant |
| K→N | K⁺ = K L M N O P (via M→N) | redundant |
| K→P | K⁺ = K L M N O P (via N→O→P) | redundant |
| N→P | N⁺ = N O P (via O→P) | redundant |
| K→L | K⁺ = K | needed |
| L→M | L⁺ = L | needed |
| M→N | M⁺ = M | needed |
| N→O | N⁺ = N | needed |
| O→P | O⁺ = O | needed |

**Canonical cover F<sub>c</sub> = { K→L, L→M, M→N, N→O, O→P }** (a chain). Check: it implies every original FD (e.g. K⁺ = KLMNOP gives K→LM, K→N, KN→P) and no FD in it is redundant. Candidate key of R: **K**.$a419643a6$, $aa16ad597$Do the LHS-reduction before the redundancy test, and always show the closure you used. A wrong answer keeps N→P or K→N; check them against the chain.$aa16ad597$, $a5fadced8$[{"point": "Right-hand sides split into single attributes", "marks": 1}, {"point": "Extraneous LHS attributes removed (KM→N, KN→P) with closures", "marks": 1.5}, {"point": "Redundant FDs removed with closure justification", "marks": 1.5}, {"point": "Correct final cover K→L, L→M, M→N, N→O, O→P", "marks": 1}]$a5fadced8$::jsonb, 5, $aab82d90e$website$aab82d90e$, $ab2803403$ea24-2b$ab2803403$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af110bf9d$a8166ec5-37da-48e6-aec7-fa54f8a717fc$af110bf9d$::uuid, $ab61f2acb$**1. Two-Phase Locking (2PL)**

Each transaction takes shared (S, for read) or exclusive (X, for write) locks, with the compatibility S-S only. 2PL requires every transaction to lock and unlock in two phases:

- **Growing phase**: may obtain locks, may not release any.
- **Shrinking phase**: may release locks, may not obtain any new one.

The moment of the last lock acquisition is the **lock point**; transactions are serializable in lock-point order, so 2PL guarantees **conflict serializability**.

![Two phases of a 2PL transaction](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730727/focus_fox/pyq_answers/dbms/es24-3b-88286b602b.png)

*Two phases of a 2PL transaction*

```
T1: lock-X(A); read(A); A := A-50; write(A); lock-X(B); unlock(A); read(B); B := B+50; write(B); unlock(B)
```

Variants: **strict 2PL** holds X-locks till commit (cascadeless), **rigorous 2PL** holds all locks till commit, **conservative 2PL** locks everything at the start (deadlock free). Basic 2PL can still deadlock and cause cascading rollback.

**2. Timestamp-ordering protocol**

Each transaction gets a unique timestamp TS(Ti) when it starts (older = smaller). Each item Q keeps **W-TS(Q)** and **R-TS(Q)**, the largest timestamps of transactions that wrote / read it. Conflicting operations must run in timestamp order:

- **Ti issues read(Q)**: if TS(Ti) < W-TS(Q) → reject, roll back Ti (it would read a value already overwritten by a younger transaction); else read and set R-TS(Q) = max(R-TS(Q), TS(Ti)).
- **Ti issues write(Q)**: if TS(Ti) < R-TS(Q) or TS(Ti) < W-TS(Q) → reject, roll back Ti; else write and set W-TS(Q) = TS(Ti).

Example: TS(T1) = 5, TS(T2) = 10. T2 reads A (R-TS(A) = 10), then T1 tries write(A): 5 < 10, so T1 is rolled back and restarted with a new timestamp.

Timestamp ordering is **deadlock free** (no waiting) and conflict serializable in timestamp order, but may cause **starvation** and cascading rollback; Thomas' write rule ignores obsolete writes for more concurrency.$ab61f2acb$, $ae5bc420c$Write both timestamp rules exactly with the inequality direction; the classic slip is rejecting a read when TS(Ti) < R-TS(Q) (reads never conflict with reads).$ae5bc420c$, $a204791b7$[{"point": "2PL: growing/shrinking phases, lock point, guarantees serializability", "marks": 2}, {"point": "2PL example or variants", "marks": 0.5}, {"point": "Timestamp protocol: TS, R-TS / W-TS and the read and write rules", "marks": 2}, {"point": "Timestamp example / properties", "marks": 0.5}]$a204791b7$::jsonb, 5, $ad6fb2c8c$website$ad6fb2c8c$, $aa58bc7a3$es24-3b$aa58bc7a3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5daab302$b7b9affb-7123-4d32-8859-8d1930fccabd$a5daab302$::uuid, $a80be7bcf$**ACID properties** (example: transfer ₹100 from A to B):

| Property | Meaning | Ensured by |
|---|---|---|
| Atomicity | All operations happen or none (no debit without credit) | Recovery manager (undo log) |
| Consistency | A correct transaction takes the DB from one consistent state to another (A + B unchanged) | Programmer + integrity constraints |
| Isolation | Concurrent execution gives the same result as some serial order | Concurrency-control manager |
| Durability | Committed changes survive crashes | Recovery manager (redo log, stable storage) |

**Why 2PL guarantees serializability**

1. Under 2PL each transaction has a **lock point** (end of growing phase). Order the transactions by their lock points.
2. Suppose Ti → Tj in the precedence graph: Ti and Tj conflict on item Q and Ti accessed Q first. Tj could lock Q only after Ti released it, and Ti releases only in its shrinking phase, i.e. after its lock point. Tj then gets the lock before (or at) its own lock point, so **LP(Ti) < LP(Tj)**.
3. Every edge therefore goes from an earlier to a later lock point, so a cycle T1 → T2 → … → T1 would need LP(T1) < LP(T1), impossible. The graph is acyclic, so the schedule is **conflict serializable**, equivalent to the serial order of lock points.

**Example**

| T1 | T2 |
|---|---|
| lock-X(A); read(A); write(A) |  |
| lock-X(B) ← lock point of T1 |  |
| unlock(A) |  |
|  | lock-X(A); read(A); write(A) |
| read(B); write(B); unlock(B) |  |
|  | lock-X(B) ← lock point of T2; read(B); write(B); unlock(A); unlock(B) |

Conflicts: T1 → T2 on A and on B; LP(T1) < LP(T2). The schedule is equivalent to the serial schedule **T1, T2**. A non-2PL T1 that released B before locking A again could allow T2 in between and create a cycle.$a80be7bcf$, $a10e6af46$2PL guarantees serializability but NOT freedom from deadlock or cascading rollback; say so if asked to compare.$a10e6af46$, $a21ad840d$[{"point": "Four ACID properties explained", "marks": 2}, {"point": "Lock-point argument why 2PL gives conflict serializability", "marks": 2}, {"point": "Example schedule following 2PL", "marks": 1}]$a21ad840d$::jsonb, 5, $a810b7651$website$a810b7651$, $a8a789886$es24-4a$a8a789886$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9f9db406$92ee6b1b-75f4-4332-bb42-3c12a323ce9b$a9f9db406$::uuid, $a189fadf6$**Assumptions:** (1) an employee works in at most one department, a department has many employees (WORKS\_IN N:1); (2) a customer may visit many departments and a department has many customers (VISITS M:N); (3) one employee manages many customers, each customer is managed by one employee (MANAGES 1:N); (4) every customer is exactly one of Preferred / General: **disjoint, total** specialization; (5) year\_of\_experience is derived from doj.

![Shopping-mall ER diagram (Chen notation): double oval = multi-valued, dashed oval = derived, double line = total participation in the ISA](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679348/focus_fox/pyq_answers/dbms/ea24-5b-4b09e607fb.png)

*Shopping-mall ER diagram (Chen notation): double oval = multi-valued, dashed oval = derived, double line = total participation in the ISA*

**Relational schema with keys** (PK underlined in the exam; here marked PK / FK):

```
DEPARTMENT (did PK, dname, location, strength)
EMPLOYEE   (empid PK, ename, doj, did FK → DEPARTMENT.did)         -- WORKS_IN (N:1) absorbed
EMP_CONTACT(empid FK → EMPLOYEE, contactno)   PK (empid, contactno)  -- multi-valued attribute
CUSTOMER   (cid PK, cname, state, street_address, city, zip,
            empid FK → EMPLOYEE.empid)                             -- MANAGES (1:N) absorbed
PREFERRED_CUST (cid PK, FK → CUSTOMER.cid, membership)
GENERAL_CUST   (cid PK, FK → CUSTOMER.cid, shopping_habits)
VISITS     (cid FK → CUSTOMER, did FK → DEPARTMENT)   PK (cid, did)  -- M:N
```

year\_of\_experience is derived (computed from doj), so it is not stored.$a189fadf6$, $a93c84cca$Use the proper symbols: double oval for contactno, dashed oval for year\_of\_experience, sub-ovals for the composite address, and a triangle (ISA) for Preferred/General. Always write the assumptions you make about cardinalities.$a93c84cca$, $aea140ec2$[{"point": "Entities with correct attribute types (key, multi-valued, derived, composite)", "marks": 1.5}, {"point": "Relationships WORKS_IN, VISITS, MANAGES with cardinalities", "marks": 1.5}, {"point": "Specialization of CUSTOMER (ISA, disjoint/total)", "marks": 1}, {"point": "Assumptions + primary and foreign keys identified", "marks": 1}]$aea140ec2$::jsonb, 5, $a4dc1dc04$website$a4dc1dc04$, $a3f436205$ea24-5b$a3f436205$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a32474254$e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d$a32474254$::uuid, $aa7a3c7ae$An **index** is an auxiliary structure on a search key that speeds up retrieval. The two main families:

**1. Hash-based indexing**

A **hash function** h(K) maps the search-key value to a **bucket** (one or more disk blocks) that holds the entries (K, record pointer). To find K: compute h(K), read that bucket.

![Hash index: key → hash function → bucket](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679384/focus_fox/pyq_answers/dbms/es24-6b-9bb177e7e5.png)

*Hash index: key → hash function → bucket*

- **Static hashing**: fixed number of buckets; overflow chains grow as data grows.
- **Dynamic hashing** (extendible, linear): buckets split/merge as the file grows.
- Pros: **equality search** in about 1-2 block accesses. Cons: useless for **range queries** (a < K < b) and ordered scans; collisions and skew cause overflow.

**2. Tree-based indexing**

Index entries are kept **sorted** in a balanced multilevel tree, typically a **B+ tree**: internal nodes hold separator keys and child pointers; all data pointers are in the leaves, which are linked left-to-right.

![Tree-based (B+ tree) index](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730731/focus_fox/pyq_answers/dbms/es24-6b-971206ee23.png)

*Tree-based (B+ tree) index*

- Search cost = height = ⌈log<sub>fan-out</sub> n⌉ + 1, small because fan-out is large (tens to hundreds).
- Pros: supports **equality and range** queries and sorted output; self-balancing on insert/delete. Cons: a few more I/Os than hashing for equality, node splits/merges on update.

| Aspect | Hash index | Tree (B+) index |
|---|---|---|
| Best for | Equality (K = v) | Range and equality, ORDER BY |
| Search cost | ≈ 1-2 I/Os | height of tree (3-4 I/Os) |
| Order kept? | No | Yes (sorted leaves) |
| Growth | Overflow / rehash | Split and merge, always balanced |$aa7a3c7ae$, $abee443ba$The one-line exam point: hashing is best for equality, B+ tree for range queries. A small diagram of each fetches the presentation marks.$abee443ba$, $a30160f43$[{"point": "Hash-based indexing: hash function, buckets, static/dynamic, pros/cons", "marks": 2}, {"point": "Tree-based indexing: B+ tree structure, search cost, pros/cons", "marks": 2}, {"point": "Comparison / diagrams", "marks": 1}]$a30160f43$::jsonb, 5, $aade6081d$website$aade6081d$, $ab6212c22$es24-6b$ab6212c22$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6addd436$2bee1f28-54a2-4a6b-b015-75f5179771a7$a6addd436$::uuid, $aadbbe94b$Adding the identifying (owner's) primary key as an attribute would make the weak entity strong, but it is undesirable:

- It **duplicates information**: the owner key is already implied by the identifying relationship, so storing it in the entity too is redundant.
- It loses the **existence dependency**: a weak entity (Payment of a Loan, Dependent of an Employee, Section of a Course) cannot exist without its owner; the weak-entity notation (double rectangle, total participation) records that it must be deleted with the owner.
- The **discriminator** (payment\_no) is unique only within one owner; the weak entity models that naturally.

![Strong entity Building, weak entity Apartment (double rectangle), identifying relationship Contains (double diamond); apt_no is the discriminator (dashed underline)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679434/focus_fox/pyq_answers/dbms/mid24-1a-96edd7cf5d.png)

*Strong entity Building, weak entity Apartment (double rectangle), identifying relationship Contains (double diamond); apt\_no is the discriminator (dashed underline)*$aadbbe94b$, $adf7e6f4e$"Redundancy + existence dependency" in one or two lines gets the mark.$adf7e6f4e$, null, 1, $afa0fc7ef$website$afa0fc7ef$, $ab3927d82$mid24-1a$ab3927d82$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a419585c9$e602da5f-6f6d-4e74-919e-90ae0c7a4c64$a419585c9$::uuid, $aedf580dd$- **Schema**: the **logical design** (structure) of the database: relation names, attributes, domains and constraints. Defined with DDL, stored in the data dictionary, and changes **rarely**. Like a variable's *type* in a program.
- **Instance**: the **actual data** stored in the database **at a particular moment** (a snapshot). Changes **frequently** with every insert, update or delete. Like the *value* of a variable.

| Schema | Instance |
|---|---|
| Structure / design (intension) | Data at a given time (extension) |
| Static, changed by ALTER / CREATE | Dynamic, changed by INSERT / UPDATE / DELETE |
| e.g. Student(<u>roll</u>, name, cgpa) | e.g. {(101, Asha, 8.7), (102, Ravi, 7.9)} |$aedf580dd$, $a60448487$Use the words "logical design, changes rarely" for schema and "snapshot of data at a moment, changes often" for instance, with one example on the same table.$a60448487$, null, 1, $a2df33ab5$written$a2df33ab5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae7cf3082$80b30200-ade0-45d4-9ac0-8e94acadf39a$ae7cf3082$::uuid, $afa1d22d0$The user needs the **REFERENCES privilege** on r2 (on the referenced attributes):

```
GRANT REFERENCES (dept_name) ON department TO user1;
```

**Why it must be controlled**: a foreign key from r1 **restricts what the owner of r2 can do**. Rows of r2 that are referenced can no longer be deleted, and their key values cannot be updated (or the action cascades into r1). Without the privilege any user could, by creating a referencing table, **block deletions/updates on someone else's relation** (a denial of service), and could also probe which values exist in r2.$afa1d22d0$, $a7750286a$Answer = "REFERENCES privilege"; reason = a foreign key constrains future deletes/updates on the referenced relation.$a7750286a$, null, 1, $a0ac59ab6$website$a0ac59ab6$, $a3f253a9a$mid24-1b$a3f253a9a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a052a8321$36cd6f48-bdfe-4d70-8876-a8b6e928ea8e$a052a8321$::uuid, $abe98257d$They are called **descriptive attributes**. They describe the **association** itself, not either participating entity.

**Example**: Customer —Deposits— Account (M:N): the date and amount of a deposit depend on *which* customer deposited into *which* account, so they belong to Deposits. Similarly grade belongs to Takes (Student, Course).

![Descriptive attributes date and amount belong to the relationship Deposits, not to either entity](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679436/focus_fox/pyq_answers/dbms/mid24-1c-7cbab7e621.png)

*Descriptive attributes date and amount belong to the relationship Deposits, not to either entity*$abe98257d$, $a09f7f671$Explain why the attribute cannot sit in either entity: it depends on the pair.$a09f7f671$, null, 1, $a4ae6a2b3$website$a4ae6a2b3$, $adf18fb29$mid24-1c$adf18fb29$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa5bf3470$707406e2-e71f-44db-9c60-66fcfae89a8b$aa5bf3470$::uuid, $ad6310ea7$**Minimum 4 tables.**

```
Employee        (EmpId, EmpName, DeptID)        DeptID → Department   [Works, N:1]
Employee_Phone  (EmpId, Phone)                  EmpId → Employee      [multivalued]
Department      (DeptID, DeptName, MgrEmpId)    MgrEmpId → Employee   [Manages, 1:1]
Dept_Location   (DeptID, Location)              DeptID → Department   [multivalued]
```

- **Works (N:1)** is absorbed into the N side (Employee) as a foreign key.
- **Manages (1:1)** is absorbed into Department, the side with **total participation**, so MgrEmpId is never NULL.
- Each **multivalued attribute** (Phone, Location) always needs its own table.
- Employee and Department cannot be merged: Employee's participation in Manages is partial.$ad6310ea7$, $adb84a91d$Rules: 1:N and 1:1 relationships add no table; every multivalued attribute adds one; put a 1:1 relationship on the total-participation side.$adb84a91d$, null, 1, $ae3208e47$written$ae3208e47$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aefdac190$fee8b238-2da9-4841-9033-c9d632518ca8$aefdac190$::uuid, $a22ead6d1$Both are keys made of **two or more attributes**.

- **Composite key**: any key that needs more than one attribute to identify a tuple; the parts may be ordinary attributes. E.g. Section(<u>course\_id, sec\_id, semester, year</u>).
- **Compound key**: a composite key in which **every component is itself a key (foreign key) of another relation**, typically in an M:N relationship table. E.g. Enrolls(<u>student\_id, course\_id</u>), where student\_id → Student and course\_id → Course.

So every compound key is composite, but not every composite key is compound.$a22ead6d1$, $a87b92489$Many books use the two terms loosely; give the "each part is a foreign key" distinction with one example each.$a87b92489$, null, 1, $a187839b2$website$a187839b2$, $a595abd99$mid24-1d$a595abd99$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab58f4b14$5452ec7c-05b6-4d9c-8942-e89d1433aba4$ab58f4b14$::uuid, $ae05a041b$The count depends on which attributes form the key. With a single-attribute candidate key (say a₁, the usual assumption), a₁ must be present and each of the remaining n − 1 attributes can be in or out:

```
Super keys = 2^{n − 1}      (e.g. n = 5 → 16)
```

Bounds: if **every** single attribute is a candidate key, every non-empty subset is a super key: **2<sup>n</sup> − 1** (the maximum); if only the whole set is a key, there is exactly **1** super key (the minimum). With a key of k attributes: 2<sup>n − k</sup>.$ae05a041b$, $accd3de14$State the assumption (key = a₁) and give 2<sup>n−1</sup>; mention the 2<sup>n</sup> − 1 upper bound for completeness.$accd3de14$, null, 1, $a58d9db3e$website$a58d9db3e$, $a7c226113$mid24-1e$a7c226113$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a20c67a8e$426278c0-0b43-4eca-819b-20979f0b6e0e$a20c67a8e$::uuid, $a2047a65c$### (A) Using division

```
Π_{ID, course_id} (takes)  ÷  Π_{course_id} ( σ_{dept_name = 'Comp. Sci.'} (course) )
```

The dividend has attributes (ID, course\_id) and the divisor (course\_id), so the result is on R − S = {ID}: the students paired in takes with **every** Comp. Sci. course.

### (B) Without division

Use the identity r ÷ s = Π<sub>R−S</sub>(r) − Π<sub>R−S</sub>( (Π<sub>R−S</sub>(r) × s) − r ).

```
r  ← Π_{ID, course_id} (takes)
s  ← Π_{course_id} ( σ_{dept_name = 'Comp. Sci.'} (course) )
t1 ← Π_{ID}(r) × s                 (every student paired with every CS course)
t2 ← t1 − r                        (pairs (student, CS course) NOT taken)
result ← Π_{ID}(r) − Π_{ID}(t2)    (students with no missing CS course)
```

> **Example:** r = {(S1, CS101), (S1, CS315), (S2, CS101)}, s = {CS101, CS315}. t1 = {(S1,101), (S1,315), (S2,101), (S2,315)}; t2 = {(S2, CS315)}; result = {S1, S2} − {S2} = {**S1**}.

### (C) Efficient evaluation of r ÷ s

Idea: a group of r-tuples with the same (R − S) value qualifies if it covers **all** distinct divisor values. Hashing (or sorting) reads each relation only once.

```
DIVIDE(r, s):                          // result on attributes R − S
  H ← hash set of all tuples of s;  k ← |H|
  G ← empty hash map: (R−S value) → set of S-values
  for each tuple t in r:
      if t[S] ∈ H:                     // ignore S-values not in s
          G[t[R−S]].add(t[S])
  result ← ∅
  for each key g in G:
      if |G[g]| = k:  result ← result ∪ {g}
  if k = 0:  result ← Π_{R−S}(r)       // dividing by an empty relation
  return result
```

**Cost**: one scan of s and one of r, O(|r| + |s|) expected time with hashing, instead of the O(|r|·|s|) cross product of the definition. Sort-based variant: sort r on (R − S, S) and s, then merge each group of r with s and keep the group if it contains every s value.$a2047a65c$, $a79eb032b$In (A) project takes down to (ID, course_id) first, or sec_id, semester, year and grade stay in R − S and the division is wrong. In (C) keep a set per group (not a plain counter) so duplicate pairs are not counted twice.$a79eb032b$, $a0e93c2c7$[{"point": "(A) division with correct dividend Π(ID, course_id)(takes) and divisor", "marks": 1}, {"point": "(B) cross product, difference for missing pairs, final difference", "marks": 2}, {"point": "(C) hash/sort grouping on R − S, compare with |s|, cost remark", "marks": 2}]$a0e93c2c7$::jsonb, 5, $a96d1e775$adapted$a96d1e775$, $abe15cd9e$mid24-2a$abe15cd9e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3af35103$fc1b489a-51ac-476c-b688-589c0ac038ec$a3af35103$::uuid, $ad969c091$### A. ER diagram

**Entities**: Team(<u>team\_id</u>, name, stadium, city), Player(<u>number</u>, name, dob, start\_year, shirt\_no), Match(<u>match\_id</u>, date, result), Referee(<u>ref\_id</u>, name, dob, years\_exp).

**Relationships**

- **Plays\_for**: Team 1 : N Player, total on Player (each player belongs to one team).
- **Hosts** and **Guest**: two separate Team 1 : N Match relationships (roles host / guest), total on Match. The venue is the host's stadium, so it is **not stored** in Match (derivable).
- **Match\_players**: Player M : N Match with descriptive attributes goals, yellow\_card, red\_card.
- **Substitutes**: ternary relationship among Match, Player (role *out*) and Player (role *in*) with attribute time.
- **Officiates**: Referee M : N Match with attribute role (main / assistant); each match participates **exactly 3** times (3..3), total.

![ER diagram: soccer league (Substitutes is a ternary relationship with Player in two roles)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679438/focus_fox/pyq_answers/dbms/mid24-3a-c0f5e55eee.png)

*ER diagram: soccer league (Substitutes is a ternary relationship with Player in two roles)*

### B. Relational schemas (primary keys underlined)

- Team(<u>team\_id</u>, name, stadium, city)
- Player(<u>number</u>, name, dob, start\_year, shirt\_no, team\_id) — team\_id → Team
- Match(<u>match\_id</u>, date, result, host\_team\_id, guest\_team\_id) — both → Team(team\_id)
- Referee(<u>ref\_id</u>, name, dob, years\_exp)
- Match\_players(<u>match\_id, number</u>, goals, yellow\_card, red\_card) — → Match, → Player
- Substitution(<u>match\_id, player\_out</u>, player\_in, time) — player\_out, player\_in → Player(number)
- Officiates(<u>match\_id, ref\_id</u>, role) — → Match, → Referee

1:N relationships (Plays\_for, Hosts, Guest) are absorbed as foreign keys on the N side; M:N and the ternary relationship become their own tables. A player is substituted out at most once per match, so (match\_id, player\_out) is the key of Substitution. CHECK (host\_team\_id <> guest\_team\_id) can be added; "exactly 3 referees" and "exactly one main referee" need a trigger or an assertion.$ad969c091$, $a53251751$Two traps: host and guest are two different relationships between Team and Match (two foreign keys to Team with different names), and "exactly three referees" is a cardinality (3..3) while main/assistant is a relationship attribute.$a53251751$, $a0b279892$[{"point": "Entities with primary keys", "marks": 0.75}, {"point": "Host and guest as two Team–Match relationships", "marks": 0.5}, {"point": "Match_players M:N with goals / cards attributes", "marks": 0.75}, {"point": "Substitution with time, referees (exactly 3, role), cardinalities", "marks": 1}, {"point": "Relational schemas with PKs and FKs (1:N absorbed, M:N/ternary as tables)", "marks": 2}]$a0b279892$::jsonb, 5, $ae3c92ef5$adapted$ae3c92ef5$, $a5760e18a$mid24-3a$a5760e18a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae830732b$f92808d6-2616-4911-a840-2150b9bf7ed7$ae830732b$::uuid, $a27107fad$**Entity sets** (from the tables that have their own key):

- **CUSTOMER**(<u>customer\_name</u>)
- **LOAN**(<u>loan\_number</u>, amount)
- **ACCOUNT**(<u>account\_number</u>, balance)
- **BRANCH**(<u>branch\_name</u>): appears as a foreign key in loan and account, so it is modelled as an entity

**Relationship sets**

- **BORROWER**: CUSTOMER M : N LOAN (a customer can take many loans; a loan can be joint). This is the borrower table.
- **DEPOSITOR**: CUSTOMER M : N ACCOUNT (joint accounts allowed). This is the depositor table.
- **LOAN\_BR**: LOAN N : 1 BRANCH, total participation of LOAN (every loan is issued at one branch). Shown as branch\_name inside loan.
- **ACC\_BR**: ACCOUNT N : 1 BRANCH, total participation of ACCOUNT.

![ER diagram of the bank schema (double line = total participation; underlined = key)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679410/focus_fox/pyq_answers/dbms/f92808d6-1.png)

*ER diagram of the bank schema (double line = total participation; underlined = key)*

**Check against the given schema**: the M:N relationships BORROWER and DEPOSITOR map to borrower(customer\_name, loan\_number) and depositor(customer\_name, account\_number); the N:1 relationships are absorbed as branch\_name in loan and account. This gives back exactly the four given tables (plus customer and branch tables if they are stored separately).

> **Note:** Customer attributes such as street and city, and branch\_city / assets, are not in the given schema; they can be added to CUSTOMER and BRANCH if needed.$a27107fad$, $a97371ee5$Work backwards: a table whose key is two foreign keys (borrower, depositor) is an M:N relationship, and a foreign key inside an entity table (branch_name) is an N:1 relationship. Show cardinalities and underline keys.$a97371ee5$, $a9716c197$[{"point": "Entities CUSTOMER, LOAN, ACCOUNT, BRANCH with keys and attributes", "marks": 1}, {"point": "BORROWER and DEPOSITOR as M:N relationships", "marks": 1}, {"point": "Loan/account to branch as N:1 with participation, diagram", "marks": 1}]$a9716c197$::jsonb, 3, $a1d0c1555$written$a1d0c1555$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e372c73$b3de744f-bf08-42a0-b59c-c26ff0bfedb3$a4e372c73$::uuid, $acd2ff276$Each query in relational algebra, then SQL.

### I. Instructors in the Physics department

```
π_{ID, name} ( σ_{dept_name = 'Physics'} (instructor) )

SELECT ID, name FROM instructor WHERE dept_name = 'Physics';
```

### II. Courses taught in Autumn 2023, Spring 2021 or both

```
π_{course_id}(σ_{semester='Autumn' ∧ year=2023}(section)) ∪ π_{course_id}(σ_{semester='Spring' ∧ year=2021}(section))

(SELECT course_id FROM section WHERE semester = 'Autumn' AND year = 2023)
UNION
(SELECT course_id FROM section WHERE semester = 'Spring' AND year = 2021);
```

### III. Students who took at least one Comp. Sci. course

```
π_{ID, name} ( student ⋈ takes ⋈ π_{course_id}(σ_{dept_name = 'Comp. Sci.'}(course)) )

SELECT DISTINCT s.ID, s.name
FROM   student s JOIN takes t  ON s.ID = t.ID
                 JOIN course c ON t.course_id = c.course_id
WHERE  c.dept_name = 'Comp. Sci.';
```

course is projected to course\_id before the natural join: student and course both have dept\_name, and joining on it would wrongly force the student's own department to be Comp. Sci.

### IV. Comp. Sci. instructors with the courses they taught

```
π_{name, course_id} ( σ_{dept_name = 'Comp. Sci.'}(instructor) ⋈ teaches )

SELECT i.name, t.course_id
FROM   instructor i JOIN teaches t ON i.ID = t.ID
WHERE  i.dept_name = 'Comp. Sci.';
```

### V. Students who took no section in 2023

```
π_{ID, name}(student) − π_{ID, name}( student ⋈ σ_{year = 2023}(takes) )

SELECT ID, name FROM student
WHERE  ID NOT IN (SELECT ID FROM takes WHERE year = 2023);
```$acd2ff276$, $a10d055d2$"Or both" is union; "at least one" is a join; "not ... any" is set difference (NOT IN / NOT EXISTS). In III project course to course_id before the natural join, because student and course share dept_name.$a10d055d2$, $af5a72fcf$[{"point": "I selection + projection", "marks": 1}, {"point": "II union of two selections", "marks": 1}, {"point": "III join with projected Comp. Sci. courses", "marks": 1}, {"point": "IV join instructor–teaches with selection", "marks": 1}, {"point": "V set difference / NOT IN", "marks": 1}]$af5a72fcf$::jsonb, 5, $ab173864a$adapted$ab173864a$, $a606359d2$mid24-5i$a606359d2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4badb4a6$98248295-923d-4dd3-ab3f-cfb848767f37$a4badb4a6$::uuid, $a7caaf602$Each query in relational algebra, then SQL.

### a. Agencies in the same city as passenger 123

```
π_{aname} ( agency ⋈_{acity = pcity} σ_{pid = 123}(passenger) )

SELECT a.aname
FROM   agency a, passenger p
WHERE  p.pid = 123 AND a.acity = p.pcity;
```

A theta join on acity = pcity is needed: the column names differ, so a natural join would not work.

### b. All flights from Chennai to New Delhi

```
σ_{src = 'Chennai' ∧ dest = 'New Delhi'} (flight)

SELECT * FROM flight WHERE src = 'Chennai' AND dest = 'New Delhi';
```

### c. Flight numbers of passenger 123 to Chennai before 06/11/2020

```
π_{fid} ( σ_{pid = 123}(booking) ⋈ σ_{dest = 'Chennai' ∧ fdate < '2020-11-06'}(flight) )

SELECT DISTINCT b.fid
FROM   booking b JOIN flight f ON b.fid = f.fid AND b.fdate = f.fdate
WHERE  b.pid = 123 AND f.dest = 'Chennai' AND f.fdate < DATE '2020-11-06';
```

The natural join matches on both fid and fdate (the booking is for that flight on that date). 06/11/2020 is read as 6 November 2020 (dd/mm/yyyy).

### d. Passengers with at least one booking

```
π_{pname} ( passenger ⋈ booking )

SELECT DISTINCT pname FROM passenger
WHERE  pid IN (SELECT pid FROM booking);
```

### e. Passengers with no booking at all

```
π_{pname} ( passenger ⋈ ( π_{pid}(passenger) − π_{pid}(booking) ) )

SELECT pname FROM passenger p
WHERE  NOT EXISTS (SELECT * FROM booking b WHERE b.pid = p.pid);
```

Do the difference on pid, not on pname: two passengers can share a name.$a7caaf602$, $a3d88de90$Push selections inside joins, state your date format in (c), and in (e) subtract on the key pid before projecting names.$a3d88de90$, $af4409591$[{"point": "(a) theta join on acity = pcity", "marks": 1}, {"point": "(b) conjunctive selection", "marks": 1}, {"point": "(c) selections + join on fid/fdate + projection", "marks": 1}, {"point": "(d) join + projection", "marks": 1}, {"point": "(e) set difference on pid", "marks": 1}]$af4409591$::jsonb, 5, $a277930ba$adapted$a277930ba$, $ab70f01da$mid25-4a$ab70f01da$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9142b7d0$b315e9f1-c9b5-40a0-86c6-9a966551b3d8$a9142b7d0$::uuid, $af8825c10$A **join** combines related tuples of two relations. Every join is a Cartesian product followed by a selection: R ⋈<sub>θ</sub> S = σ<sub>θ</sub>(R × S).

Sample relations: **Emp**(eid, name, dno) = {(1, Asha, 10), (2, Ravi, 20), (3, Neha, NULL), (4, Amit, 10)}; **Dept**(dno, dname) = {(10, CSE), (20, ECE), (30, ME)}.

| Join | Definition | Result on the sample |
|---|---|---|
| Cartesian product Emp × Dept | Every pair of tuples; degree 3 + 2 = 5 | 4 × 3 = **12** tuples |
| Theta join Emp ⋈<sub>θ</sub> Dept, θ: Emp.dno &lt; Dept.dno | σ<sub>θ</sub>(Emp × Dept), θ any comparison (=, <, >, ≠ ...) | Asha–ECE, Asha–ME, Ravi–ME, Amit–ECE, Amit–ME: **5** |
| Equi join Emp ⋈<sub>Emp.dno = Dept.dno</sub> Dept | Theta join using only =; both dno columns kept | (1, Asha, 10, 10, CSE), (2, Ravi, 20, 20, ECE), (4, Amit, 10, 10, CSE): **3** |
| Natural join Emp ⋈ Dept | Equality on all common attributes; one copy of each kept | (1, Asha, 10, CSE), (2, Ravi, 20, ECE), (4, Amit, 10, CSE): **3** |
| Left outer join Emp ⟕ Dept | Natural join + unmatched Emp tuples padded with NULL | 3 + (3, Neha, NULL, NULL) = **4** |
| Right outer join Emp ⟖ Dept | Natural join + unmatched Dept tuples padded with NULL | 3 + (NULL, NULL, 30, ME) = **4** |
| Full outer join Emp ⟗ Dept | Both kinds of unmatched tuples | **5** |

- **Inner joins** (theta, equi, natural) keep only matching tuples, so information is lost: Neha (no department) and ME (no employees) disappear.
- **Outer joins** keep those tuples, padding the missing side with NULL. NULL never matches (NULL = 10 is UNKNOWN).

```
SELECT * FROM Emp NATURAL JOIN Dept;
SELECT * FROM Emp LEFT OUTER JOIN Dept ON Emp.dno = Dept.dno;
```$af8825c10$, $aad3a0a64$Show the result tuples on small sample tables; definitions alone score less. Point out that a natural join drops the duplicate column while an equi join keeps both.$aad3a0a64$, $af474759b$[{"point": "Cartesian product and theta join defined", "marks": 1}, {"point": "Equi join and natural join defined and contrasted", "marks": 1.5}, {"point": "Left, right and full outer joins", "marks": 1.5}, {"point": "Correct results on the sample relations", "marks": 1}]$af474759b$::jsonb, 5, $a8d010060$adapted$a8d010060$, $aa4bfebff$pred-25$aa4bfebff$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acbbcc8ae$3b1432d0-4e69-4341-ab5f-c13b9c12c6d9$acbbcc8ae$::uuid, $a9761aa50$**Partial** (optional) participation.

In (min, max) notation an entity's minimum cardinality in a relationship is the least number of relationship instances it must take part in. **min = 0** means an entity may exist without being related (e.g. an EMPLOYEE need not MANAGE a department: (0,1)). **min ≥ 1** means **total** participation (every entity must take part, e.g. every DEPARTMENT has a manager: (1,1)), drawn as a double line in Chen notation.$a9761aa50$, $a691e6ca0$Do not confuse minimum cardinality with the mapping cardinality (1:1, 1:N, M:N), which is fixed by the maximum values.$a691e6ca0$, null, 1, $a72b14c99$website$a72b14c99$, $a188746c0$es25-1a$a188746c0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac8d72042$e74e2a22-1a9d-456d-9fb0-b62b036398ab$ac8d72042$::uuid, $a5bc6c340$**Maximum = 8, minimum = 8.**

- The natural join matches on the only common attribute **roll**. roll is the primary key of Stud, so each Enroll tuple can match **at most one** Stud tuple → at most 8 result tuples.
- Enroll.roll is a **foreign key** referencing Stud.roll (an enrolment must belong to an existing student), so every Enroll tuple matches **exactly one** Stud tuple → at least 8 result tuples.

```
|Stud ⋈ Enroll| = |Enroll| = 8   (both max and min)
```$a5bc6c340$, $a59e8a0fc$If you do not assume referential integrity the minimum would be 0; state the foreign-key assumption explicitly (the standard GATE answer is 8, 8). Do not answer 120 × 8 = 960: that is the Cartesian product.$a59e8a0fc$, null, 1, $a6c71c209$website$a6c71c209$, $a343d3e68$es25-1c$a343d3e68$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a544a4c17$1b6f1191-81c1-4f24-a8f3-891d717d5f7e$a544a4c17$::uuid, $aa9a5da6a$A **view** is a **virtual relation** defined by a stored query; it holds no data of its own and is computed from the base tables when used:

```
CREATE VIEW cse_students AS
  SELECT roll, name FROM Student WHERE dept = 'CSE';
```

**Logical data independence**: if the conceptual schema changes (a table is split, a column added or renamed), the view definition is rewritten so that it still returns the **same columns**. Application programs and users that query the view (external level) need no change. Views are the external schemas of the three-level architecture.$aa9a5da6a$, $a9461ed57$Mention both parts: "virtual table from a query" and "external schema shields applications from conceptual changes".$a9461ed57$, null, 1, $a6216c26f$website$a6216c26f$, $afc257cf3$es25-1f$afc257cf3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1dfd1e0a$123fcf1a-c9ca-49e1-bab8-bc61dbc20dd8$a1dfd1e0a$::uuid, $a781cf8d9$```
Π_{a1, a2, …, am} ( σ_P ( R1 × R2 × … × Rn ) )
```

- FROM R1, …, Rn → Cartesian product ×
- WHERE P → selection σ<sub>P</sub>
- SELECT DISTINCT a1 … am → projection Π (RA is set-based, so duplicates are removed, matching DISTINCT)$a781cf8d9$, $aefc69436$Without DISTINCT the SQL query keeps duplicates (multiset semantics), so the RA expression is exact only because DISTINCT is used.$aefc69436$, null, 1, $a61339df3$website$a61339df3$, $a6334b55c$es25-1g$a6334b55c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aedaf51e6$3dd1f64e-b91d-462e-8e3b-979439617ad3$aedaf51e6$::uuid, $adf53e8f4$The log is a sequential record of updates written before the data (**write-ahead logging**): <T<sub>i</sub> start>, <T<sub>i</sub>, X, old, new>, <T<sub>i</sub> commit> / <T<sub>i</sub> abort>.

- **Rollback of one transaction**: scan the log **backwards** and for each <T<sub>i</sub>, X, old, new> restore X := old (**undo**), then write <T<sub>i</sub> abort>.
- **Crash recovery**: from the last checkpoint, **redo** every transaction that has <T<sub>i</sub> commit> in the log (set X := new) and **undo** every transaction that has <T<sub>i</sub> start> but no commit/abort (set X := old).$adf53e8f4$, $a96597690$Use the words undo (old value, backward scan) and redo (new value, forward scan), and name checkpoints as the point where recovery scanning starts.$a96597690$, null, 1, $a566e5123$website$a566e5123$, $a214cd81b$es25-1h$a214cd81b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa255e678$aa562fd7-4b28-4fd3-9632-a585ebb49010$aa255e678$::uuid, $a281792cc$**RAID** (Redundant Array of Independent Disks) uses several physical disks together as one logical disk.

- **Performance**: **striping** (RAID 0, 5) spreads blocks across disks, so one large request is served by many disks in parallel and many small requests are served simultaneously (higher transfer rate and I/O rate).
- **Reliability**: **redundancy**: **mirroring** (RAID 1: every block on two disks) or **parity** (RAID 5/6: parity block XOR of the data blocks) lets the data of a failed disk be rebuilt, so one (RAID 6: two) disk failure loses no data.$a281792cc$, $af1a75a01$Performance ↔ striping/parallelism, reliability ↔ redundancy (mirroring or parity). Naming one RAID level for each earns the mark.$af1a75a01$, null, 1, $aa5723ab8$website$aa5723ab8$, $a17e34a62$es25-1i$a17e34a62$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4c903619$422db765-2d65-4633-9a57-7ae5c0a24f82$a4c903619$::uuid, $a0f34af4e$```
max keys = 5  →  order p = max pointers = 6
min pointers in a non-root node = ⌈p/2⌉ = ⌈6/2⌉ = 3
min keys = 3 − 1 = 2     (equivalently ⌊5/2⌋ = 2)
```

So every non-root node must be at least half full: **2 keys**.$a0f34af4e$, $a6c9a4cf8$This is a GATE question and the accepted answer is 2. Strictly, in Korth's B+ tree a non-root **leaf** must hold ⌈(p−1)/2⌉ = 3 keys while an internal node needs ⌈p/2⌉ − 1 = 2; if the question says "any non-root node", give 2 and mention the leaf rule as a note.$a6c9a4cf8$, null, 1, $a22ad9789$website$a22ad9789$, $a15de175b$es25-1j$a15de175b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4e944c0$cd6f4664-cae1-4b28-9a65-3b336791d373$ae4e944c0$::uuid, $a90750c96$**Order m = 5** (maximum children per node):

```
max keys per node = m − 1 = 4
min keys per non-root node = ⌈m/2⌉ − 1 = ⌈5/2⌉ − 1 = 2
Overflow (5 keys) → split: median (3rd key) moves up, 2 keys stay left, 2 go right
```

**Insertion**

1. Insert 10, 25, 34, 23 → one node, kept sorted: **[10 23 25 34]** (full, 4 keys).
2. Insert 56 → [10 23 25 34 56] overflows. Median **25** moves up to a new root; left [10 23], right [34 56].
   ![After inserting 56: (10 23 25 34 56) overflows, median 25 moves up to a new root](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679385/focus_fox/pyq_answers/dbms/es25-2a-3fb8520670.png)
   *After inserting 56: [10 23 25 34 56] overflows, median 25 moves up to a new root*
3. Insert 45 → right leaf [34 45 56]. Insert 76 → [34 45 56 76] (full).
4. Insert 84 → [34 45 56 76 84] overflows. Median **56** moves up: root [25 56]; leaves [10 23] [34 45] [76 84].
   ![After inserting 84: (34 45 56 76 84) overflows, median 56 moves up](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679390/focus_fox/pyq_answers/dbms/es25-2a-f7e1b83bd8.png)
   *After inserting 84: [34 45 56 76 84] overflows, median 56 moves up*
5. Insert 41 (25 < 41 < 56) → middle leaf [34 41 45].
6. Insert 74 (> 56) → right leaf [74 76 84].
7. Insert 17 (< 25) → left leaf [10 17 23]. No more splits.

![Final B-tree of order 5 after all insertions](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679387/focus_fox/pyq_answers/dbms/es25-2a-6a2f79b625.png)

*Final B-tree of order 5 after all insertions*

**Deletion**

1. **Delete 17**: it is in a leaf [10 17 23]; removing it leaves [10 23] with 2 keys = minimum, so no restructuring.
   ![After deleting 17](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679392/focus_fox/pyq_answers/dbms/es25-2a-face1f5dbd.png)
   *After deleting 17*
2. **Delete 10**: leaf becomes [23], only 1 key < minimum 2 → **underflow**. Its right sibling [34 41 45] has 3 keys (more than the minimum), so **borrow (rotate)** through the parent: separator **25** comes down into the leaf → [23 25], and the sibling's smallest key **34** goes up to replace it → root [34 56], sibling [41 45].
   ![After deleting 10: borrow from the right sibling, 25 comes down, 34 goes up](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679389/focus_fox/pyq_answers/dbms/es25-2a-8976b68263.png)
   *After deleting 10: borrow from the right sibling, 25 comes down, 34 goes up*

```
Final: root [34 | 56];  leaves [23 25]  [41 45]  [74 76 84]
```$a90750c96$, $aa9a5b0e3$A B-tree (not B+) moves the median **up** and does not copy it into a leaf. On underflow, try borrowing from an adjacent sibling with more than the minimum **before** merging; merging [23] with [34 41 45] and 25 would give 5 keys, which overflows, so borrowing is the only correct move here.$aa9a5b0e3$, $a3cc921de$[{"point": "Order 5 → max 4 keys, min 2 keys, split rule stated", "marks": 0.5}, {"point": "Split at 56 (25 to root) and at 84 (56 to root) shown", "marks": 1.5}, {"point": "Correct final tree [25 56] / [10 17 23] [34 41 45] [74 76 84]", "marks": 1}, {"point": "Delete 17 without restructuring", "marks": 0.5}, {"point": "Delete 10: underflow, borrow via parent → [34 56] / [23 25] [41 45] [74 76 84]", "marks": 1.5}]$a3cc921de$::jsonb, 5, $a2be331aa$website$a2be331aa$, $ad9c6def9$es25-2a$ad9c6def9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae799b9d3$bdb146d4-b503-4025-b01b-18399dac0a2d$ae799b9d3$::uuid, $a268d15b7$**Assumptions**: an employee may work on zero, one or many projects (0..N, partial participation). A project has 1..N employees (total participation). EMP-ID and PROJ-ID are unique. Since BILL-RATE depends on the (employee, project) pair, it is an attribute of the **relationship** ASSIGNED\_TO, which is **M:N**.

![ER diagram: M:N ASSIGNED_TO with relationship attribute BILL-RATE; double line = PROJECT's total participation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679315/focus_fox/pyq_answers/dbms/bdb146d4-1.png)

*ER diagram: M:N ASSIGNED\_TO with relationship attribute BILL-RATE; double line = PROJECT's total participation*

**Reading the diagram**

- **EMPLOYEE**(<u>EMP-ID</u>, EMP-NAME, EMP-ADD, EMP-BDATE) and **PROJECT**(<u>PROJ-ID</u>, PROJ-NAME, START-DATE) are strong entity sets.
- **ASSIGNED\_TO** is M:N: EMPLOYEE participates partially (single line, 0..N), PROJECT totally (double line, 1..N).
- **BILL-RATE** is a descriptive attribute of ASSIGNED\_TO.

Mapping to tables gives EMPLOYEE(<u>EMP-ID</u>, EMP-NAME, EMP-ADD, EMP-BDATE), PROJECT(<u>PROJ-ID</u>, PROJ-NAME, START-DATE) and ASSIGNED\_TO(<u>EMP-ID, PROJ-ID</u>, BILL-RATE) with both foreign keys.$a268d15b7$, $a6dc933e9$BILL-RATE must not go on EMPLOYEE or PROJECT: it varies per (employee, project) pair. "A project must have at least one employee" = total participation, drawn as a double line or (1,N).$a6dc933e9$, $a61483f46$[{"point": "Entities EMPLOYEE and PROJECT with attributes and keys", "marks": 1.5}, {"point": "M:N relationship ASSIGNED_TO", "marks": 1}, {"point": "BILL-RATE placed on the relationship", "marks": 1}, {"point": "Participation (partial employee, total project) and assumptions", "marks": 1.5}]$a61483f46$::jsonb, 5, $ae6ceb24f$adapted$ae6ceb24f$, $aa5e19fc1$ea25-2a$aa5e19fc1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac29683c2$fff0e6a3-f13a-4678-ac66-d1d15fb5622c$ac29683c2$::uuid, $ad6427430$**(a) A table must have a key.** A relation is a **set** of tuples, so no two tuples are identical. Hence the set of **all attributes** is always a super key, and some minimal subset of it is a candidate key: every relation has at least one key. Practically, the primary key lets us identify, update and reference one row unambiguously; without it duplicates and update anomalies appear and no foreign key can point to the table (entity integrity).

```
STUDENT(roll, name):  two students both named 'Amit' are told apart only by roll (the key).
```

**(b) Weak entities do not have their own key attributes.** A weak entity set's own attributes are not enough to identify its entities; it depends on an **owner (identifying) entity** through an identifying relationship with total participation. It has only a **partial key / discriminator**; its primary key = owner's key + discriminator.

```
LOAN(loan_no, amount)  —PAYS (identifying)—  PAYMENT(pay_no, date, amount)
pay_no = 1, 2, 3 repeats for every loan  → PK of PAYMENT = (loan_no, pay_no)
```

**(c) Referential integrity is not a must for joining two tables.** A join (θ-join / natural join) only **compares attribute values** under a condition; the DBMS does not check whether a foreign-key constraint is declared. Any two attributes with compatible domains can be joined.

```
SELECT * FROM Employee E, Branch B WHERE E.city = B.city;   -- city is a FK in neither table
```

Referential integrity only guarantees that FK values exist in the referenced table (so joins do not "lose" rows); it is about data validity, not about the ability to join.$ad6427430$, $a42c0099b$For (a) the formal argument (relation = set, so all attributes together form a super key) earns more than "keys are useful". For (c) give a join on a non-FK attribute.$a42c0099b$, $aa53a1338$[{"point": "(a) set semantics: all attributes form a super key; role of key", "marks": 1.5}, {"point": "(b) weak entity: partial key + owner key, identifying relationship, example", "marks": 2}, {"point": "(c) join is a value comparison; example of join without FK", "marks": 1.5}]$aa53a1338$::jsonb, 5, $a683b8a2d$website$a683b8a2d$, $a3689ee34$ea25-2b$a3689ee34$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a087a5321$be25ee54-b639-4818-b7dc-ddc81f6540f5$a087a5321$::uuid, $a18075b82$⋈ is the natural join (on the common attribute names snum, cname, fid); γ is the grouping/aggregation operator of extended relational algebra.

**a.** Junior students in a class taught by Mihir:

```
Π_{sname} ( σ_{level = 'Junior'}(Student) ⋈ Enrolled ⋈ Class ⋈ σ_{fname = 'Mihir'}(Faculty) )
```

**b.** Classes in room A107 or with at least 5 students:

```
Count ← ρ_{C(cname, n)} ( _{cname}γ_{COUNT(snum)} (Enrolled) )
Π_{cname}( σ_{room = 'A107'}(Class) )  ∪  Π_{cname}( σ_{n ≥ 5}(Count) )
```

**c.** Students enrolled in two classes held at the same time (self-join on snum):

```
E1 ← ρ_{E1(snum, c1, t1)} ( Π_{snum, cname, time}(Enrolled ⋈ Class) )
E2 ← ρ_{E2(snum, c2, t2)} ( Π_{snum, cname, time}(Enrolled ⋈ Class) )
Π_{sname} ( Student ⋈ σ_{t1 = t2 ∧ c1 ≠ c2} (E1 ⋈ E2) )
```

**d.** Each level with the average age:

```
_{level}γ_{AVG(age)} (Student)
```

**e.** Students not enrolled in any class (set difference):

```
Π_{sname} ( Student ⋈ ( Π_{snum}(Student) − Π_{snum}(Enrolled) ) )
```$a18075b82$, $a84f34bc8$(c) without c1 ≠ c2 returns every enrolled student (a class matches itself). (e) Do **not** write Π<sub>sname</sub>(Student) − Π<sub>sname</sub>(Student ⋈ Enrolled): two students with the same name would be lost; subtract on the key snum first. (b) and (d) need extended RA (γ); say so.$a84f34bc8$, $ad960587a$[{"point": "(a) selection on level and fname with join chain", "marks": 1}, {"point": "(b) union of room selection and grouped count ≥ 5", "marks": 1}, {"point": "(c) self-join with t1 = t2 and c1 ≠ c2", "marks": 1}, {"point": "(d) grouping/aggregation on level", "marks": 1}, {"point": "(e) set difference on snum, then names", "marks": 1}]$ad960587a$::jsonb, 5, $ad14bc596$website$ad14bc596$, $a6d403d4c$es25-3a$a6d403d4c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac9adf989$82bb8fcd-a716-440b-8066-a6450196e9d5$ac9adf989$::uuid, $a4e10aaf9$Hyphens are not legal in SQL identifiers, so underscores are used (account\_number, branch\_name, ...).

**(a)**

```
SELECT loan_number
FROM   Loan
WHERE  branch_name = 'Bombay';
```

**(b)**

```
SELECT customer_name FROM Depositor
INTERSECT
SELECT customer_name FROM Borrower;

-- or, without INTERSECT:
SELECT DISTINCT customer_name FROM Depositor
WHERE  customer_name IN (SELECT customer_name FROM Borrower);
```

**(c)**

```
SELECT   branch_name, AVG(balance) AS avg_balance
FROM     Account
GROUP BY branch_name;
```

**(d)** A customer with two accounts in the same branch must be counted once:

```
SELECT   A.branch_name, COUNT(DISTINCT D.customer_name) AS num_depositors
FROM     Depositor D, Account A
WHERE    D.account_number = A.account_number
GROUP BY A.branch_name;
```

**(e)**

```
SELECT MAX(balance) AS max_balance
FROM   Account
WHERE  branch_name = 'Kolkata';
```$a4e10aaf9$, $a93eff68e$(d) needs a join because Depositor has no branch\_name; forgetting DISTINCT double-counts customers with several accounts. In (e) filter with WHERE (before aggregation), not HAVING.$a93eff68e$, $a1fe41fe9$[{"point": "(a) simple selection", "marks": 0.75}, {"point": "(b) INTERSECT or IN subquery", "marks": 1}, {"point": "(c) AVG with GROUP BY", "marks": 1}, {"point": "(d) join + COUNT(DISTINCT) + GROUP BY", "marks": 1.5}, {"point": "(e) MAX with WHERE", "marks": 0.75}]$a1fe41fe9$::jsonb, 5, $aca8ffc95$website$aca8ffc95$, $a2af115ab$ea25-3a$a2af115ab$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7bd08a12$fc64f080-471a-42fc-ade5-71a1a204bac6$a7bd08a12$::uuid, $a90ffe03a$**Selection σ<sub>P</sub>(R)** is a unary operator that returns the tuples of R satisfying predicate P (a horizontal subset). Degree unchanged, 0 ≤ |result| ≤ |R|. P uses =, ≠, <, ≤, >, ≥ combined with ∧, ∨, ¬. It is commutative: σ<sub>P1</sub>(σ<sub>P2</sub>(R)) = σ<sub>P2</sub>(σ<sub>P1</sub>(R)) = σ<sub>P1 ∧ P2</sub>(R).

**Join** is a binary operator combining related tuples of two relations: a Cartesian product followed by a selection.

- **Theta join**: R ⋈<sub>θ</sub> S = σ<sub>θ</sub>(R × S)
- **Equi-join**: θ uses only equality, e.g. Emp ⋈<sub>Emp.dno = Dept.dno</sub> Dept
- **Natural join** R ⋈ S: equi-join on all common attributes, one copy of each kept
- **Outer joins** (⟕ ⟖ ⟗) also keep unmatched tuples padded with NULL

> **Example**: Emp(eno, name, dno) = {(1, Asha, 10), (2, Ravi, 20)}, Dept(dno, dname) = {(10, CSE)}.  
> σ<sub>dno = 10</sub>(Emp) = {(1, Asha, 10)}; Emp ⋈ Dept = {(1, Asha, 10, CSE)}.

**Simulating a selection with a join**: put the constant of the condition into a one-tuple, one-column relation and join with it.

```
σ_{A θ c}(R)  =  Π_{attrs(R)} ( R ⋈_{A θ B} C )     where C(B) = { (c) }
σ_{A = c}(R)  =  R ⋈ ρ_{K(A)}({ (c) })               (natural join, nothing extra to project)
```

> **Example:** σ<sub>dno = 10</sub>(Emp) = Emp ⋈ ρ<sub>K(dno)</sub>({(10)}) = {(1, Asha, 10)}: only tuples whose dno matches the single tuple 10 survive, exactly as the selection would give.

A condition on two attributes of the same relation, σ<sub>A = B</sub>(R), can be simulated by joining R with a renamed copy of itself on the key and A = B, then projecting R's attributes.$a90ffe03a$, $a9feac257$The key idea examiners look for is the constant (one-tuple) relation. Do not write "join = selection": join needs two relations, so you must create the second one.$a9feac257$, $aef7270cc$[{"point": "Selection operator definition with notation/example", "marks": 1.5}, {"point": "Join operator: theta/equi/natural with example", "marks": 1.5}, {"point": "Simulation of selection with join on a constant relation, with justification", "marks": 2}]$aef7270cc$::jsonb, 5, $a084b3eee$website$a084b3eee$, $a703ffb57$es25-3b$a703ffb57$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1c337fdc$806250ae-ffa1-4218-8a90-bd8cee3350d8$a1c337fdc$::uuid, $a2354e527$**F⁺** is the set of all FDs logically implied by F (derivable by Armstrong's axioms). Method: for every subset α of the attributes {W, X, Y}, compute α⁺; then α → β ∈ F⁺ for every β ⊆ α⁺.

**Step 1: attribute closures**

```
W⁺   = {W} → (W → X) {W, X} → (X → Y) {W, X, Y}
X⁺   = {X} → (X → Y) {X, Y}
Y⁺   = {Y}
WX⁺  = {W, X, Y}
WY⁺  = {W, X, Y}
XY⁺  = {X, Y}
WXY⁺ = {W, X, Y}
```

**Step 2: FDs implied** (non-trivial ones, i.e. RHS not contained in LHS)

```
From W  : W → X, W → Y, W → XY, W → WX, W → WY, W → WXY      (6)
From X  : X → Y, X → XY                                      (2)
From WX : WX → Y, WX → WY, WX → XY, WX → WXY                 (4)
From WY : WY → X, WY → WX, WY → XY, WY → WXY                 (4)
From Y, XY, WXY : only trivial FDs (their closure adds nothing)
```

So F⁺ = {the 16 non-trivial FDs above} ∪ {all trivial FDs α → β with β ⊆ α}. Counting every FD with a non-empty LHS (trivial ones included): Σ 2<sup>|α⁺|</sup> = 8 + 4 + 2 + 8 + 8 + 4 + 8 = **42**.

**Derivations with Armstrong's rules** (examples): W → Y by transitivity of W → X and X → Y; W → XY by union (also given); WY → X by augmenting W → X with Y (WY → XY) and decomposition. Note W → X is itself implied by W → XY (decomposition), so it is redundant in F.$a2354e527$, $a52a9f4b5$F⁺ is a set of FDs, not of attributes: do not answer with just W⁺. Listing trivial FDs separately (or stating that they are included) avoids losing marks for an "incomplete" F⁺.$a52a9f4b5$, $a18b03e32$[{"point": "Definition of F⁺ and method (closure of every attribute subset)", "marks": 1}, {"point": "Correct attribute closures of all subsets", "marks": 2}, {"point": "Listing of implied non-trivial FDs / count", "marks": 1.5}, {"point": "Derivation using Armstrong rules", "marks": 0.5}]$a18b03e32$::jsonb, 5, $a153c6580$website$a153c6580$, $a1374da8c$ea25-3b$a1374da8c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39ecc3f5$4697f1f7-dec4-4764-b1d3-f68d2b597179$a39ecc3f5$::uuid, $adde6469d$**Step 1: candidate keys.** Course never appears on a right-hand side, so it is in every key. Course⁺ = {Course} only.

```
{Name, Course}⁺ = Name, Course → Roll (Name→Roll) → Grade = {Roll, Name, Course, Grade} ✓
{Roll, Course}⁺ = Roll, Course → Name (Roll→Name) → Grade = all ✓
Name⁺ = {Name, Roll},  Roll⁺ = {Roll, Name}   (not keys)
Candidate keys: {Name, Course} and {Roll, Course}
```

Prime attributes: **Roll, Name, Course**. Non-prime: **Grade**.

**Step 2: check each normal form.**

| FD | 2NF (no partial dep. of non-prime) | 3NF (LHS superkey or RHS prime) | BCNF (LHS superkey) |
|---|---|---|---|
| Name, Course → Grade | ✓ full key | ✓ LHS is a key | ✓ |
| Roll, Course → Grade | ✓ full key | ✓ LHS is a key | ✓ |
| Name → Roll | ✓ RHS is prime | ✓ RHS Roll is prime | ✗ Name not a superkey |
| Roll → Name | ✓ RHS is prime | ✓ RHS Name is prime | ✗ Roll not a superkey |

All values are atomic (1NF). The only non-prime attribute Grade depends on whole keys (2NF) and not transitively (3NF). But Name → Roll and Roll → Name have non-superkey left sides, so BCNF fails.

```
Highest normal form = 3NF (not BCNF)
```

(A BCNF decomposition would be R1(Roll, Name) and R2(Roll, Course, Grade); it is lossless since Roll is a key of R1.)$adde6469d$, $ad1be3cd4$Name → Roll looks like a partial dependency on key {Name, Course}, but 2NF only forbids partial dependencies of **non-prime** attributes; Roll is prime, so 2NF and 3NF still hold.$ad1be3cd4$, $a14d9c864$[{"point": "Both candidate keys found by closure", "marks": 1.5}, {"point": "Prime / non-prime attributes identified", "marks": 0.5}, {"point": "2NF and 3NF verified", "marks": 1.5}, {"point": "BCNF violation shown, conclusion 3NF", "marks": 1.5}]$a14d9c864$::jsonb, 5, $ad93ec879$website$ad93ec879$, $ac0658ca4$es25-4a$ac0658ca4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9b518e8$4680cef8-c81e-41a6-afbd-af13e953d2b0$ae9b518e8$::uuid, $a66d2465e$**Step 1: classify attributes**

```
Never on any RHS: A, C   → must be in every key
Only on RHS: D, E        → never needed in a key
Both sides: B
```

**Step 2: closure of the essential attributes**

```
AC⁺ = {A, C} → (A → B) {A, B, C} → (AC → D) {A, B, C, D} → (B → E) {A, B, C, D, E} = R
A⁺ = {A, B, E}      C⁺ = {C}       → neither alone is a key
```

AC is a super key and minimal, so the **only candidate key is AC** (any other key must contain A and C, hence contain AC).

**Step 3: super keys** = AC plus any subset of the other 3 attributes {B, D, E}: 2<sup>3</sup> = **8 super keys**

```
AC, ABC, ACD, ACE, ABCD, ABCE, ACDE, ABCDE
```

Prime attributes: A, C. Non-prime: B, D, E.$a66d2465e$, $a3586084a$Number of super keys with one candidate key of k attributes in an n-attribute relation = 2^(n-k). Do not forget AC itself and ABCDE in the list.$a3586084a$, $a373644b7$[{"point": "Identify A, C as essential attributes", "marks": 1}, {"point": "Closure AC⁺ = R and minimality", "marks": 2}, {"point": "Candidate key AC stated", "marks": 0.5}, {"point": "All 8 super keys listed", "marks": 1.5}]$a373644b7$::jsonb, 5, $abcb96d1a$website$abcb96d1a$, $a7dfed46b$ea25-4a$a7dfed46b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6fb5afb3$d2e06616-27b9-4f01-a435-d9d94948ac9a$a6fb5afb3$::uuid, $af7933de7$**1. Lossless-join test** (binary decomposition): lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺.

```
R1 ∩ R2 = {C}
C⁺ = C → E (C→E) → A (E→A)  = {A, C, E}
C⁺ ⊇ R2 = {A, C, E}   ⇒  C → R2,  C is a key of R2
⇒ the decomposition is LOSSLESS
```

Also R1 ∪ R2 = {A, B, C, D, E} = R, so no attribute is lost.

**2. Dependency preservation.** Project F onto each sub-relation (closures restricted to its attributes):

```
F1 = F on R1(B, C, D):  B → D   (C⁺ ∩ R1 = C; BC → D is implied by B → D)
F2 = F on R2(A, C, E):  C → E,  E → A   (C → A is implied)
G = F1 ∪ F2 = { B→D, C→E, E→A }
```

| FD of F | Inside one sub-relation? | Implied by G? |
|---|---|---|
| C → E | R2 | ✓ |
| E → A | R2 | ✓ |
| B → D | R1 | ✓ |
| AB → C | No (A only in R2, B only in R1) | AB⁺ under G = {A, B, D}; C ∉ AB⁺ ✗ |

```
AB → C is lost  ⇒  the decomposition is NOT dependency preserving
```

**Conclusion**: lossless-join, but not dependency preserving (checking AB → C would need a join of R1 and R2).$af7933de7$, $a251d0378$For dependency preservation use the projected closure, not just "is the FD written inside one table": here it gives the same answer, but an FD can be preserved indirectly. Candidate keys of R are AB, BC and BE (not needed here, but often asked as a follow-up).$a251d0378$, $a6de72d9d$[{"point": "Lossless condition stated", "marks": 0.5}, {"point": "C⁺ = ACE computed, C → R2 so lossless", "marks": 2}, {"point": "Projected FDs on R1 and R2", "marks": 1}, {"point": "AB → C shown not preserved (closure under G), conclusion", "marks": 1.5}]$a6de72d9d$::jsonb, 5, $a14a70d8d$website$a14a70d8d$, $a2e989000$es25-4b$a2e989000$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af7cd95bc$6418fe52-9f3f-4e04-8d02-622b4e86df25$af7cd95bc$::uuid, $a7c1a72d5$A **transaction** is a logical unit of work (a sequence of reads and writes) that must be executed as a whole. Example: transfer ₹50 from A to B:

```
T: read(A); A := A - 50; write(A); read(B); B := B + 50; write(B); commit
```

**A: Atomicity**: all operations of T are reflected in the database or none are. If the system fails after write(A) but before write(B), ₹50 vanishes; the **recovery manager** undoes the partial update using the log.

**C: Consistency**: a transaction run alone on a consistent database leaves it consistent (here A + B is unchanged). Ensured by the **application programmer** and integrity constraints.

**I: Isolation**: although transactions run concurrently, each must appear to run alone; the result equals some serial execution. If T2 reads A and B between write(A) and write(B) of T, it sees a total ₹50 short. Ensured by the **concurrency-control manager** (locking, timestamps).

**D: Durability**: after T commits, its changes persist even if the system crashes; ensured by the **recovery manager** (write-ahead log, redo, stable storage).

![Transaction state diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730714/focus_fox/pyq_answers/dbms/ea25-4b-9a6b6da3a6.png)

*Transaction state diagram*

| Property | Responsible component |
|---|---|
| Atomicity | Recovery manager (undo) |
| Consistency | Programmer / integrity constraints |
| Isolation | Concurrency-control manager |
| Durability | Recovery manager (redo) |$a7c1a72d5$, $aaf831dc6$Use one running example (fund transfer) for all four properties and name the DBMS component responsible for each.$aaf831dc6$, $ab8df94cf$[{"point": "Atomicity with example", "marks": 1.25}, {"point": "Consistency with example", "marks": 1.25}, {"point": "Isolation with example", "marks": 1.25}, {"point": "Durability with example", "marks": 1.25}]$ab8df94cf$::jsonb, 5, $aa9c1dcf2$website$aa9c1dcf2$, $adbd20ada$ea25-4b$adbd20ada$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6123e416$38738357-b057-4cff-8161-a606c8f0f2c9$a6123e416$::uuid, $ace05ba8b$**Method**: two operations conflict if they belong to different transactions, access the same item and at least one is a write (r-w, w-r, w-w). For every conflicting pair where T<sub>i</sub>'s operation comes first, draw an edge T<sub>i</sub> → T<sub>j</sub>. The schedule is conflict serializable iff the precedence graph has **no cycle**.

**Schedule S1**

| Item | Operations in order | Conflicting pairs | Edges |
|---|---|---|---|
| x | r1(x) r3(x) w1(x) | r3(x) … w1(x) | T3 → T1 |
| y | r3(y) r2(y) w3(y) | r2(y) … w3(y) | T2 → T3 |
| z | r2(z) w2(z) r1(z) w1(z) | r2(z)…w1(z), w2(z)…r1(z), w2(z)…w1(z) | T2 → T1 |

![S1: edges T2→T1, T2→T3, T3→T1: no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730733/focus_fox/pyq_answers/dbms/es25-5a-34425464e7.png)

*S1: edges T2→T1, T2→T3, T3→T1: no cycle*

S1's graph is **acyclic** ⇒ **S1 is conflict serializable**. Topological order: T2 (no incoming edge) → T3 → T1, so S1 is conflict equivalent to the serial schedule **T2 → T3 → T1** (the only one).

**Schedule S2**

| Item | Operations in order | Conflicting pairs | Edges |
|---|---|---|---|
| x | r1(x) r3(x) w1(x) | r3(x) … w1(x) | T3 → T1 |
| y | r3(y) r2(y) w3(y) | r2(y) … w3(y) | T2 → T3 |
| z | r1(z) r2(z) w2(z) w1(z) | r1(z)…w2(z); r2(z)…w1(z), w2(z)…w1(z) | T1 → T2, T2 → T1 |

![S2: cycle T1 → T2 → T1 (also T1 → T2 → T3 → T1)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730735/focus_fox/pyq_answers/dbms/es25-5a-a75c0b8148.png)

*S2: cycle T1 → T2 → T1 (also T1 → T2 → T3 → T1)*

S2's graph has a **cycle** T1 → T2 → T1 ⇒ **S2 is NOT conflict serializable**.

```
Answer: S1 is conflict serializable (≡ T2 → T3 → T1); S2 is not.
```$ace05ba8b$, $a391e6dd4$Read-read pairs (r1(x), r3(x)) never conflict. In S2 the cycle comes only from item z: r1(z) precedes w2(z) but w2(z) precedes w1(z). Always draw the edge from the transaction whose operation comes **first**.$a391e6dd4$, $a599d7e4d$[{"point": "Conflict rule and precedence-graph method stated", "marks": 1}, {"point": "S1 conflicting pairs and edges correct", "marks": 1}, {"point": "S1 graph acyclic, serial order T2 → T3 → T1", "marks": 1}, {"point": "S2 conflicting pairs and edges correct", "marks": 1}, {"point": "S2 cycle identified, not conflict serializable", "marks": 1}]$a599d7e4d$::jsonb, 5, $a7157774d$website$a7157774d$, $a098ad0ab$es25-5a$a098ad0ab$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a838a61db$d1154287-4d88-48c0-86c2-2371bb79d1f1$a838a61db$::uuid, $afb4a0b15$**1. Lossless-join test**: a binary decomposition is lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺.

```
R1 ∩ R2 = {A}
A⁺ = {A} → (A → BC) {A, B, C} → (B → D) {A, B, C, D} → (CD → E) {A, B, C, D, E}
A → ABC = R1 holds (A is a key of R1, in fact of R)  ⇒  lossless join
```

**2. Dependency preservation**: project F onto each part (F<sub>i</sub> = FDs of F⁺ with all attributes in R<sub>i</sub>) and check whether every FD of F follows from F1 ∪ F2.

```
F1 on (A, B, C): A → BC,  BC → A  (BC⁺ = ABCDE),  AB → C,  AC → B
F2 on (A, D, E): A → DE,  E → AD,  AD → E,  AE → D,  DE → A
```

| FD of F | Test (closure using only F1 ∪ F2) | Preserved? |
|---|---|---|
| A → BC | in F1 | Yes |
| E → A | in F2 | Yes |
| B → D | start {B}: R1 gives B⁺ ∩ R1 = {B}; B ∉ R2 → stays {B}, no D | **No** |
| CD → E | start {C, D}: R1 gives C⁺ ∩ R1 = {C}; R2 gives D⁺ ∩ R2 = {D}; no growth | **No** |

B → D and CD → E cannot be derived from the projected FDs (B and D never appear together in one relation, nor C, D, E), so the decomposition is **not dependency preserving**.

**Answer**: lossless-join, but not dependency preserving.$afb4a0b15$, $af1a01469$This is a Korth exercise. Check each FD with the restricted-closure algorithm; do not just look at whether the FD's attributes lie in one table (BC → A is implied in R1 even though it is not written in F).$af1a01469$, $a4c02b006$[{"point": "Lossless test: R1 ∩ R2 = A, A⁺ computed", "marks": 2}, {"point": "Conclusion lossless", "marks": 0.5}, {"point": "Projection of FDs / closure test for each FD", "marks": 1.5}, {"point": "B → D and CD → E lost: not dependency preserving", "marks": 1}]$a4c02b006$::jsonb, 5, $ae17f48a7$website$ae17f48a7$, $a56b33122$ea25-5a$a56b33122$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeb99f7b9$877bc67b-a9fa-4e1a-a07d-3cbdcd6fe5a1$aeb99f7b9$::uuid, $a4ad30714$Every transaction T<sub>i</sub> gets a unique, increasing **timestamp TS(T<sub>i</sub>)** when it starts (system clock or logical counter). The protocol makes the concurrent schedule equivalent to the **serial schedule in timestamp order**: an older transaction must appear to execute before a younger one. Each data item Q keeps:

```
W-TS(Q) = largest timestamp of any transaction that wrote Q successfully
R-TS(Q) = largest timestamp of any transaction that read Q successfully
```

**Timestamp-ordering (TO) rules**

1. **T<sub>i</sub> issues read(Q)**: if TS(T<sub>i</sub>) < W-TS(Q), T<sub>i</sub> would read a value already overwritten by a younger transaction → **reject, roll back T<sub>i</sub>**. Otherwise execute and set R-TS(Q) = max(R-TS(Q), TS(T<sub>i</sub>)).
2. **T<sub>i</sub> issues write(Q)**: if TS(T<sub>i</sub>) < R-TS(Q), a younger transaction has already read the old value → **roll back T<sub>i</sub>**. If TS(T<sub>i</sub>) < W-TS(Q), T<sub>i</sub> is writing an obsolete value → **roll back T<sub>i</sub>**. Otherwise execute and set W-TS(Q) = TS(T<sub>i</sub>).
3. A rolled-back transaction restarts with a **new (larger) timestamp**.

Since every conflicting pair is executed in timestamp order, all precedence-graph edges go from older to younger: the graph cannot have a cycle, so schedules are **conflict serializable** and there is **no deadlock** (no transaction ever waits).

> **Example**: TS(T1) = 10, TS(T2) = 20; initially R-TS = W-TS = 0 for A and B.
>
> | Step | Operation | Check | Result |
> |---|---|---|---|
> | 1 | R1(A) | 10 ≥ W-TS(A)=0 | OK, R-TS(A) = 10 |
> | 2 | W2(A) | 20 ≥ R-TS(A)=10, 20 ≥ W-TS(A)=0 | OK, W-TS(A) = 20 |
> | 3 | W1(A) | 10 ≥ R-TS(A)=10 but 10 < W-TS(A)=20 | Basic TO: **roll back T1**. Thomas: **ignore** the write, T1 continues |
> | 4 | W2(B) | 20 ≥ 0 | OK, W-TS(B) = 20 |
> | 5 | R1(B) | 10 < W-TS(B)=20 | **roll back T1** (it would read a "future" value) in both versions |

**Thomas' Write Rule** changes only the second write test: if TS(T<sub>i</sub>) < W-TS(Q) (and TS(T<sub>i</sub>) ≥ R-TS(Q)), the write is **obsolete**: in the timestamp-order serial schedule it would be overwritten by the younger write anyway and nobody reads it in between. So instead of rolling back T<sub>i</sub>, the write is simply **ignored** and T<sub>i</sub> continues.

- Fewer rollbacks and restarts → **more concurrency** and less wasted work.
- It accepts some schedules that are **view serializable but not conflict serializable** (blind writes), e.g. R1(A), W2(A), W1(A) above is view-equivalent to T1 → T2.$a4ad30714$, $a68864f3b$Thomas' rule only relaxes the W-TS check of a **write**. If TS(T<sub>i</sub>) < R-TS(Q) the write is still rejected, and the read rule is unchanged. Basic TO is deadlock-free but can cause starvation and cascading rollbacks (unless made strict).$a68864f3b$, $abf08a3e6$[{"point": "Timestamp assignment and W-TS / R-TS defined", "marks": 1}, {"point": "Read and write rules of basic TO", "marks": 1.5}, {"point": "Worked example with checks", "marks": 1}, {"point": "Thomas write rule and why it improves concurrency", "marks": 1.5}]$abf08a3e6$::jsonb, 5, $a1a270a94$website$a1a270a94$, $a6d5fb760$es25-5b$a6d5fb760$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02afd789$fd6a508d-642b-4c34-841f-c70b81d81e78$a02afd789$::uuid, $a1eafa965$**Step 1: candidate keys**

```
A⁺  = ABCDE                                         → A is a key
E⁺  = E → (E → A) → ABCDE                           → E is a key
BC⁺ = BC → (B → D) BCD → (CD → E) BCDE → (E → A) ABCDE → BC is a key
CD⁺ = CD → (CD → E) CDE → (E → A) → ABCDE            → CD is a key
B⁺ = BD,  C⁺ = C,  D⁺ = D
Candidate keys: A, E, BC, CD
```

**Step 2: check BCNF** (LHS of every non-trivial FD must be a super key)

| FD | LHS super key? |
|---|---|
| A → BC | Yes |
| CD → E | Yes |
| E → A | Yes |
| **B → D** | **No** (B⁺ = BD): violates BCNF |

**Step 3: decompose on B → D**: R1 = B⁺ = (B, D), R2 = R − (D) = (A, B, C, E).

```
R1(B, D)        FD: B → D, key B                       → BCNF
R2(A, B, C, E)   projected FDs: A → BCE, E → ABC, BC → AE
                 keys of R2: A, E, BC; every determinant is a key  → BCNF
```

**Result**: { R1(B, D), R2(A, B, C, E) }.

**Lossless**: R1 ∩ R2 = {B} and B → D = R1 − R2, so B is a key of R1: lossless join. (CD → E is not preserved, which is acceptable for BCNF; a 3NF synthesis would keep it.)$a1eafa965$, $ade927f02$Check the projected FDs of (A, B, C, E): BC → A holds there through B → D, CD → E, E → A in the original R, so BC is a key and R2 is in BCNF. Mention that BCNF does not guarantee dependency preservation.$ade927f02$, $a7d88647f$[{"point": "Candidate keys A, E, BC, CD", "marks": 1.5}, {"point": "Identify B → D as the BCNF violation", "marks": 1}, {"point": "Decomposition into (B,D) and (A,B,C,E), each checked in BCNF", "marks": 1.5}, {"point": "Lossless-join justification", "marks": 1}]$a7d88647f$::jsonb, 5, $a4ff97797$website$a4ff97797$, $aab8f0db3$ea25-5b$aab8f0db3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a951a1b23$54a48b41-f2c8-484d-a306-657436d725ee$a951a1b23$::uuid, $ac2a517ff$**Entities and keys**

- **MODEL**(<u>model\_no</u>, capacity, weight)
- **AIRPLANE**(<u>reg\_no</u>)
- **EMPLOYEE**(<u>SSN</u>, name, address, phone, salary, union\_mem\_no): superclass of all airport employees
- **TECHNICIAN** and **TRAFFIC\_CONTROLLER**(exam\_date): subclasses of EMPLOYEE (inherit SSN)
- **TEST**(<u>FAA\_no</u>, name, max\_score)

**Relationships and cardinalities**

- **OF\_TYPE**: AIRPLANE N : 1 MODEL; total participation of AIRPLANE (every airplane has a model).
- **EXPERT\_ON**: TECHNICIAN M : N MODEL; total participation of TECHNICIAN (expert on one or more models).
- **TEST\_EVENT**: ternary relationship among AIRPLANE, TECHNICIAN and TEST, with attributes date, hours, score.
- **ISA**: EMPLOYEE specialised into TECHNICIAN / TRAFFIC\_CONTROLLER: **disjoint, partial** (other employees may be neither).

![ER diagram of the airport database (Chen notation; double line = total participation; underlined = key)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679399/focus_fox/pyq_answers/dbms/es25-6a-8710b45d44.png)

*ER diagram of the airport database (Chen notation; double line = total participation; underlined = key)*

**Assumptions**

- A test event is identified by (reg\_no, SSN of technician, FAA\_no, date): the same technician may repeat the same test on the same airplane on different dates (so date is part of the key of the event).
- Name, address, phone and salary are stored for every employee (the question asks them for technicians; storing them at EMPLOYEE lets both subclasses inherit them).
- union\_mem\_no is unique for each employee (a candidate key).$ac2a517ff$, $a3db4271a$Do not put date/hours/score on TEST or on AIRPLANE: they describe one testing event, so they belong to the ternary relationship (or an associative entity TEST\_EVENT). Using an associative entity with three 1:N relationships is also accepted.$a3db4271a$, $a00732afa$[{"point": "Entities with correct attributes and primary keys", "marks": 1.5}, {"point": "OF_TYPE N:1 and EXPERT_ON M:N with participation", "marks": 1}, {"point": "Ternary TEST_EVENT with date, hours, score", "marks": 1.25}, {"point": "EMPLOYEE specialisation (technician, traffic controller)", "marks": 0.75}, {"point": "Assumptions stated", "marks": 0.5}]$a00732afa$::jsonb, 5, $a416c1f4a$website$a416c1f4a$, $a4c4612a2$es25-6a$a4c4612a2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f0ee70a$d8cb96f1-3bf9-409d-a229-9ded4de41317$a5f0ee70a$::uuid, $af13de82a$**Step 1: conflicting pairs** (different transactions, same item, at least one write; edge from the earlier operation's transaction)

| Pair | Type | Edge |
|---|---|---|
| R₄(A) … W₂(A) | R-W on A | T4 → T2 |
| R₃(A) … W₂(A) | R-W on A | T3 → T2 |
| W₁(B) … R₃(B) | W-R on B | T1 → T3 |
| W₁(B) … R₂(B) | W-R on B | T1 → T2 |

(R₄(A), R₂(A), R₃(A) are all reads, as are R₃(B), R₂(B): no conflicts among them.)

**Step 2: precedence graph**

![Precedence graph of S: acyclic](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730716/focus_fox/pyq_answers/dbms/ea25-6a-355652532d.png)

*Precedence graph of S: acyclic*

**Step 3**: no cycle, so S is **conflict serializable**.

**Step 4: all serial orders** = all topological sorts. Constraints: T1 before T3, T3 before T2, T1 before T2, T4 before T2. T2 must be last; T4 can be placed anywhere before T2:

```
T1 → T3 → T4 → T2
T1 → T4 → T3 → T2
T4 → T1 → T3 → T2
```

So there are **3** equivalent serial schedules.$af13de82a$, $a8daf5001$"All possible serial schedules" means every topological order, not just one: T4 has no incoming edge and can float anywhere before T2.$a8daf5001$, $a5031a5d1$[{"point": "All conflicting pairs identified", "marks": 1.5}, {"point": "Precedence graph drawn", "marks": 1}, {"point": "Acyclic: conflict serializable", "marks": 0.5}, {"point": "All three topological orders", "marks": 2}]$a5031a5d1$::jsonb, 5, $a22ecd086$website$a22ecd086$, $a4f68d989$ea25-6a$a4f68d989$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abbaca316$8e598c4d-f525-4b1e-97e0-168b4f352e59$abbaca316$::uuid, $afb521c6a$Mapping rules used: each strong entity → a table; N:1 → foreign key on the N side; M:N and ternary relationships → their own table whose key combines the participating keys; specialisation → one table per subclass with the superclass key as PK and FK.

```
MODEL           ( model_no, capacity, weight )
AIRPLANE        ( reg_no, model_no )
                  model_no → MODEL(model_no), NOT NULL       [OF_TYPE, N:1, total]
EMPLOYEE        ( SSN, name, address, phone, salary, union_mem_no UNIQUE )
TECHNICIAN      ( SSN )
                  SSN → EMPLOYEE(SSN)
TRAFFIC_CONTROLLER ( SSN, exam_date )
                  SSN → EMPLOYEE(SSN)
EXPERT_ON       ( SSN, model_no )                          [M:N]
                  SSN → TECHNICIAN(SSN),  model_no → MODEL(model_no)
TEST            ( FAA_no, name, max_score )
TEST_EVENT      ( reg_no, SSN, FAA_no, test_date, hours, score )   [ternary]
                  reg_no → AIRPLANE(reg_no)
                  SSN    → TECHNICIAN(SSN)
                  FAA_no → TEST(FAA_no)
```

| Table | Primary key | Foreign keys (referential integrity) |
|---|---|---|
| MODEL | model\_no | - |
| AIRPLANE | reg\_no | model\_no → MODEL |
| EMPLOYEE | SSN | - (union\_mem\_no is an alternate key) |
| TECHNICIAN | SSN | SSN → EMPLOYEE |
| TRAFFIC\_CONTROLLER | SSN | SSN → EMPLOYEE |
| EXPERT\_ON | (SSN, model\_no) | SSN → TECHNICIAN, model\_no → MODEL |
| TEST | FAA\_no | - |
| TEST\_EVENT | (reg\_no, SSN, FAA\_no, test\_date) | reg\_no → AIRPLANE, SSN → TECHNICIAN, FAA\_no → TEST |

```
CREATE TABLE TEST_EVENT (
  reg_no    VARCHAR(10) REFERENCES AIRPLANE(reg_no),
  SSN       CHAR(9)     REFERENCES TECHNICIAN(SSN),
  FAA_no    INT         REFERENCES TEST(FAA_no),
  test_date DATE,
  hours     DECIMAL(4,1),
  score     INT,
  PRIMARY KEY (reg_no, SSN, FAA_no, test_date)
);
```

8 tables in total. (TECHNICIAN could be merged into EMPLOYEE with a type column, but then EXPERT\_ON and TEST\_EVENT could reference non-technicians, so a separate table keeps the constraint.)$afb521c6a$, $af696f27c$The N:1 OF\_TYPE must not become a separate table: put model\_no in AIRPLANE. The ternary relationship's key must include all three participating keys (plus date if repeat tests are allowed); writing only reg\_no as key is a common mistake.$af696f27c$, $a504385eb$[{"point": "Entity tables MODEL, AIRPLANE, TEST, EMPLOYEE with PKs", "marks": 1.5}, {"point": "Subclass tables TECHNICIAN, TRAFFIC_CONTROLLER with PK = FK", "marks": 1}, {"point": "EXPERT_ON (M:N) table with composite PK and FKs", "marks": 1}, {"point": "TEST_EVENT (ternary) table with composite PK and three FKs", "marks": 1.5}]$a504385eb$::jsonb, 5, $af158483b$website$af158483b$, $a59f818ec$es25-6b$a59f818ec$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c2447fd$585349bc-ebbd-4be3-9883-77ea7a2e7e37$a0c2447fd$::uuid, $a76e21d48$Storage media are classified by **speed, cost per byte** and **reliability**; whether data survives a power failure separates **volatile** from **non-volatile** storage.

![Storage hierarchy](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730717/focus_fox/pyq_answers/dbms/ea25-6b-6bc179fd50.png)

*Storage hierarchy*

**1. Primary storage** (volatile, directly used by the CPU)

- **Cache**: fastest and costliest, managed by hardware.
- **Main memory (RAM)**: holds the data being operated on (DBMS buffer pool); nanosecond access; contents lost on power failure or crash.

**2. Secondary storage** (non-volatile, on-line)

- **Flash memory / SSD**: no moving parts, fast reads (tens of µs), limited erase cycles.
- **Magnetic disk (HDD)**: main medium for the database; platters, tracks, sectors, read-write heads. Access time = seek time + rotational latency + transfer time (a few ms). Data is read in blocks.

**3. Tertiary storage** (non-volatile, off-line, slowest, cheapest)

- **Optical disks** (CD, DVD, Blu-ray): write-once or rewritable, used for distribution and archives.
- **Magnetic tape**: sequential access only, very cheap, used for backup and archival.

> **Also know:** **Stable storage** (used by recovery): information is never lost; approximated by keeping copies on several non-volatile devices (RAID, remote backup). The write-ahead log is kept on stable storage.

| Type | Volatile? | Speed | Use in DBMS |
|---|---|---|---|
| Primary | Yes | Fastest | Buffer pool, query processing |
| Secondary | No | Medium | Database files, indexes, logs |
| Tertiary | No | Slowest | Backup, archives |$a76e21d48$, $a6627adb6$Draw the pyramid and label the three classes; mention disk access time = seek + rotational latency + transfer, which examiners like to see.$a6627adb6$, $ae3d1669e$[{"point": "Classification primary / secondary / tertiary with volatility", "marks": 1.5}, {"point": "Description of each medium (cache, RAM, flash, disk, optical, tape)", "marks": 2}, {"point": "Hierarchy diagram (speed / cost / capacity trade-off)", "marks": 1}, {"point": "Stable storage or comparison table", "marks": 0.5}]$ae3d1669e$::jsonb, 5, $a49ea6503$website$a49ea6503$, $a9db9c4db$ea25-6b$a9db9c4db$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa13a4d0c$605fc019-d08d-43d5-9000-7ca0b6b5d867$aa13a4d0c$::uuid, $a8f9c81b5$```
1. A → B            (given)
2. AC → BC          (augmentation of 1 with C)
3. BC → D           (given)
4. AC → D           (transitivity of 2 and 3)   ∎
```

This derived rule is called **pseudo-transitivity**: if α → β and γβ → δ then αγ → δ.$a8f9c81b5$, $a33e0c10a$Name the axiom at every step; marks are for the justification, not the final line.$a33e0c10a$, null, 1, $ab68731fe$website$ab68731fe$, $a5593fe29$mid25-1a$a5593fe29$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a70a49067$54f8d77a-30ab-4d82-9503-431ce660bbb0$a70a49067$::uuid, $a55bded23$| Two-tier | Three-tier |
|---|---|
| Client (UI + business logic) talks **directly** to the database server through ODBC/JDBC | Client has only the UI; it talks to an **application server**, which holds the business logic and talks to the database |
| Simple, fast for small LANs; less secure (clients see the DB); hard to scale and to update every client | More secure (DB hidden), scalable (add app servers), logic updated in one place |

![Left: two-tier (client talks to the database server through ODBC/JDBC). Right: three-tier (client → application server → database server)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730744/focus_fox/pyq_answers/dbms/mid25-1d-929ece9a17.png)

*Left: two-tier (client talks to the database server through ODBC/JDBC). Right: three-tier (client → application server → database server)*

**Three-tier** is better suited to web applications: the browser is a thin client, the web/application server runs the logic, and the database server is never exposed to the Internet.$a55bded23$, $affd49ae1$One-line contrast + "3-tier for web" + reason (security / scalability).$affd49ae1$, null, 1, $ad6f7cbe6$website$ad6f7cbe6$, $aa940b7e7$mid25-1d$aa940b7e7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9f1cbf2b$085ce091-5dd3-43b9-b134-1d29079fb7c0$a9f1cbf2b$::uuid, $a630cff00$A **DML** lets users retrieve, insert, delete and modify data. There are two types:

- **Procedural DML**: the user says **what** data is needed **and how** to get it (the sequence of operations). Example: relational algebra, π<sub>name</sub>(σ<sub>dept = 'CSE'</sub>(student)), or a PL/SQL cursor loop.
- **Declarative (non-procedural) DML**: the user says only **what** data is needed; the DBMS chooses how. Example: SQL

```
SELECT name FROM student WHERE dept = 'CSE';
```

Declarative DMLs are easier to learn; the query optimizer finds an efficient access path.$a630cff00$, $aa290e9ba$Name both types with "what" vs "what and how" and give one example each; SQL's DML statements (SELECT, INSERT, UPDATE, DELETE) can be added as a bonus.$aa290e9ba$, null, 1, $ab1537f50$written$ab1537f50$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad905843b$121a9726-2fc3-4edd-8df1-60b703b6daac$ad905843b$::uuid, $a25a70ff7$**Specialization** is a **top-down** design process in which a higher-level entity set is divided into **lower-level entity sets (subclasses)** that have extra attributes or relationships of their own. Each subclass **inherits** all attributes and relationships of the superclass (ISA relationship).

> **Example:** EMPLOYEE(<u>emp\_id</u>, name) is specialised by job type into SECRETARY (typing\_speed), ENGINEER (eng\_type) and TECHNICIAN (t\_grade). Every secretary is an employee and also has emp\_id and name.

![Specialization of EMPLOYEE by job type (ISA triangle)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679292/focus_fox/pyq_answers/dbms/121a9726-1.png)

*Specialization of EMPLOYEE by job type (ISA triangle)*

Constraints: **disjoint / overlapping** and **total / partial**. The reverse, bottom-up process is generalization.$a25a70ff7$, $a4da46fb5$Say "top-down, subclasses with their own attributes, inherit from the superclass" and draw the ISA triangle with one example.$a4da46fb5$, null, 1, $a913679c6$written$a913679c6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a49b278db$d8819e25-6bb8-483c-908c-77298ff205f3$a49b278db$::uuid, $ad5151287$**Aggregate functions** take a collection of values (a column) and return a **single value**. SQL has five: COUNT, SUM, AVG, MAX, MIN.

Using instructor(ID, name, dept\_name, salary):

1. **AVG()**: average of the values.
```
SELECT AVG(salary) FROM instructor WHERE dept_name = 'Comp. Sci.';
```
2. **COUNT()**: number of rows / values.
```
SELECT dept_name, COUNT(*) FROM instructor GROUP BY dept_name;
```

All aggregates except COUNT(*) ignore NULL values.$ad5151287$, $ab4791291$Name the function, say what it returns, and write a correct SQL query for each; using GROUP BY in one of them shows extra understanding.$ab4791291$, null, 1, $ac6eadda1$written$ac6eadda1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afa6a894b$628e5c56-7a8e-473b-9ccd-3ae93dd1fff0$afa6a894b$::uuid, $ad2f55bea$A super key is any set of attributes that contains a key. Every super key must contain a₄; each of the other 4 attributes may be either in or out:

```
Number of super keys = 2^{(n − 1)} = 2^{(5 − 1)} = 2^4 = 16
```

(a₄ itself, the 4 pairs {a₄, aᵢ}, 6 triples, 4 quadruples and all five: 1 + 4 + 6 + 4 + 1 = 16.)$ad2f55bea$, $a14e663ae$Assumes a₄ is the only candidate key. If there were two single-attribute keys A and B: 2<sup>n−1</sup> + 2<sup>n−1</sup> − 2<sup>n−2</sup>.$a14e663ae$, null, 1, $ad56768ca$website$ad56768ca$, $af7b14634$mid25-1e$af7b14634$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04b1e8f7$44736e88-4d64-4b73-a1c4-3fc04b43f059$a04b1e8f7$::uuid, $a11f54c0c$- **Total participation**: **every** entity of E must take part in at least one relationship of R; drawn with a **double line** between E and R. E.g. every Loan must have a Borrower.
- **Partial participation**: **some** entities of E may take part in no relationship of R; drawn with a single line. E.g. a Customer need not have a loan.

In the **l..h (min..max)** notation on the line between E and R, l is the minimum and h the maximum number of relationships each entity of E takes part in. **l = 1** means every entity must appear **at least once** in R, i.e. **total participation** (l = 0 means partial).

![Partial (single line, 0..*) and total (double line, 1..1) participation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679451/focus_fox/pyq_answers/dbms/mid26-1b-7bc665ee13.png)

*Partial (single line, 0..\*) and total (double line, 1..1) participation*$a11f54c0c$, $a585dec03$Link the two parts: minimum 1 = total (double line), minimum 0 = partial. h (\* or 1) says nothing about participation; it gives the cardinality.$a585dec03$, null, 1, $afdc15797$adapted$afdc15797$, $ab355a284$mid26-1b$ab355a284$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abab218a9$65eb3d0c-f983-4ab9-a0ec-7eaf17e3daa1$abab218a9$::uuid, $aa6649405$### (i) ER diagram

**Reading the requirements**

- Faculty M : N Department (**Works\_in**): many faculty per department, a faculty member teaches in more than one department.
- Faculty M : N Project (**Works\_on**): faculty work on different projects; a project can have many faculty (assumed).
- Department 1 : N Project (**Controls**): a project belongs to **at most one** department, so Project's participation is partial.
- Faculty 1 : 1 Department (**HOD\_of**): each department has exactly one HOD (total on Department); a faculty member heads at most one department.
- **Child** is a **weak entity**: identified by child\_name only within its parent, and deleted when the parent leaves. Identifying relationship **Has** (Faculty 1 : N Child, total on Child); child\_name is the **discriminator**.

![ER diagram: educational institute (Child is a weak entity; child_name is its discriminator)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679446/focus_fox/pyq_answers/dbms/mid25-2i-2b80b8574f.png)

*ER diagram: educational institute (Child is a weak entity; child\_name is its discriminator)*

### (ii) Relations with primary and foreign keys

```
Faculty    (faculty_id, faculty_name, doj, specialization)
Department (dept_id, dept_name, hod_id)                 hod_id → Faculty(faculty_id), NOT NULL, UNIQUE
Project    (proj_id, proj_name, proj_location, dept_id)  dept_id → Department(dept_id), NULL allowed
Works_in   (faculty_id, dept_id)                    → Faculty, → Department
Works_on   (faculty_id, proj_id)                    → Faculty, → Project
Child      (faculty_id, child_name, child_age)          faculty_id → Faculty ON DELETE CASCADE
```

Primary keys: Faculty(<u>faculty\_id</u>), Department(<u>dept\_id</u>), Project(<u>proj\_id</u>), Works\_in(<u>faculty\_id, dept\_id</u>), Works\_on(<u>faculty\_id, proj\_id</u>), Child(<u>faculty\_id, child\_name</u>).

**Mapping rules used**: each strong entity → a table; M:N relationships (Works\_in, Works\_on) → separate tables whose key is the union of both keys; 1:N Controls → foreign key dept\_id on the N side (Project); 1:1 HOD\_of → foreign key on the total side (Department), so it is never NULL; weak entity Child → table with key = owner key + discriminator, with ON DELETE CASCADE because children are not kept after the parent leaves.$aa6649405$, $abfca671a$"Identified uniquely by name when the parent is known" and "not interested once the parent leaves" are the signals for a weak entity; its table key is faculty\_id + child\_name. Put hod\_id in Department (the total side) to avoid NULLs.$abfca671a$, $a6a4fa3e7$[{"point": "Entities with keys/attributes; Child as weak entity with identifying relationship", "marks": 1.5}, {"point": "Works_in, Works_on, Controls, HOD_of with correct cardinality and participation", "marks": 1.5}, {"point": "Relations for entities and M:N relationships with primary keys", "marks": 1}, {"point": "Foreign keys correctly placed (dept_id in Project, hod_id in Department, weak-entity key)", "marks": 1}]$a6a4fa3e7$::jsonb, 5, $a6fc17dc9$adapted$a6fc17dc9$, $abd8c3732$mid25-2i$abd8c3732$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a40d99e3c$64f52564-e6cd-4006-871f-9b3ec102a173$a40d99e3c$::uuid, $a3820b388$### a. E-R diagram

**Assumptions about mapping constraints**

- **Prereq**: recursive M:N relationship on Course (a course may have many prerequisites and be a prerequisite of many courses), roles *course* and *prereq*.
- **Course\_Offering** exists only for a course and is identified by (course\_no, year, semester, sec\_no): a **weak entity** with discriminator {year, semester, sec\_no}; identifying relationship **Offers** is Course 1 : N offering, total on the offering side. Timings and classroom are attributes of the offering.
- **Teaches**: M:N between Instructor and Course\_Offering (an offering may have several instructors; an instructor teaches several offerings).
- **Enrolls**: M:N between Student and Course\_Offering (students enrol in a particular offering, not in the abstract course); **grade** is a descriptive attribute of Enrolls, because it belongs to the (student, offering) pair.
- Instructor's department is kept as an attribute (no Department entity was asked for).

![ER diagram: university registrar (Course_Offering is weak, identified by Course + year, semester, sec_no)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679466/focus_fox/pyq_answers/dbms/rmid20-3a-97109e23f5.png)

*ER diagram: university registrar (Course\_Offering is weak, identified by Course + year, semester, sec\_no)*

### b. Relational schema

```
Course          (course_no, title, credits, syllabus)
Prereq          (course_no, prereq_no)                       both → Course(course_no)
Course_Offering (course_no, year, semester, sec_no, timings, classroom)   course_no → Course
Student         (student_id, name, program)
Instructor      (instr_id, name, dept, title)
Teaches         (instr_id, course_no, year, semester, sec_no)   → Instructor, → Course_Offering
Enrolls         (student_id, course_no, year, semester, sec_no, grade)   → Student, → Course_Offering
```

Keys: Course(<u>course\_no</u>), Prereq(<u>course\_no, prereq\_no</u>), Course\_Offering(<u>course\_no, year, semester, sec\_no</u>), Student(<u>student\_id</u>), Instructor(<u>instr\_id</u>), Teaches(<u>instr\_id, course\_no, year, semester, sec\_no</u>), Enrolls(<u>student\_id, course\_no, year, semester, sec\_no</u>).

Weak entity → key = owner key + discriminator; recursive M:N → table with two foreign keys to the same relation; M:N Teaches and Enrolls → tables keyed by both sides (the offering's 4-attribute key is a composite foreign key). The identifying relationship Offers needs no table.$a3820b388$, $af0dc2a5f$Grade must sit on Enrolls, not on Student or Course; model prerequisites as a recursive relationship and offerings as a weak entity. Underline the full composite keys: that is where most marks are lost.$af0dc2a5f$, $a0a754090$[{"point": "Entities with keys and attributes; stated mapping assumptions", "marks": 1}, {"point": "Course_Offering as weak entity and recursive Prereq", "marks": 1}, {"point": "Teaches and Enrolls (with grade) with cardinalities", "marks": 0.5}, {"point": "Relational schema: entity tables incl. weak-entity key and Prereq table", "marks": 1.5}, {"point": "Teaches / Enrolls tables with composite keys and foreign keys", "marks": 1}]$a0a754090$::jsonb, 5, $ad2365ed7$adapted$ad2365ed7$, $a03885c48$rmid20-3a$a03885c48$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7f91719$ef57ba1c-7bbc-4dee-8bf1-aa802b687531$ad7f91719$::uuid, $a5bdc9d27$### a. Entity sets and primary keys

| Entity set | Attributes | Primary key |
|---|---|---|
| author | name, address, URL | <u>name</u> |
| publisher | name, address, phone, URL | <u>name</u> |
| customer | email, name, address, phone | <u>email</u> |
| book | ISBN, title, year, price | <u>ISBN</u> |
| shopping\_basket | basketID | <u>basketID</u> |
| warehouse | code, address, phone | <u>code</u> |

(The relationship sets take the keys of their participants, e.g. contains(<u>ISBN, basketID</u>, number), stocks(<u>ISBN, code</u>, number).)

### b. Adding music cassettes and compact disks

The *music* (title, artist, year) is common to both formats, but each format has its **own price** and its own stock. So the shared facts are stored once and each format becomes a separate entity set:

- **MUSIC\_ITEM**(<u>item\_id</u>, title, artist, year).
- **CASSETTE**(<u>cassette\_id</u>, price) and **COMPACT\_DISK**(<u>cd\_id</u>, price), each related to its music item by **VERSION\_OF** (N : 1, total on the format side).
- Like books, each format is stocked in warehouses: **STOCKS\_C** and **STOCKS\_D** (M : N, attribute number).

![Music items: one MUSIC_ITEM, separately priced CASSETTE and COMPACT_DISK versions, both stocked in warehouses](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679361/focus_fox/pyq_answers/dbms/ef57ba1c-1.png)

*Music items: one MUSIC\_ITEM, separately priced CASSETTE and COMPACT\_DISK versions, both stocked in warehouses*

(Equivalent design: a weak entity VERSION owned by MUSIC\_ITEM with discriminator format ∈ {cassette, CD} and attribute price.)

### c. Generalization for shopping baskets

A basket may hold any mix of books, cassettes and CDs, so generalize them into a higher-level entity set **ITEM**(<u>item\_code</u>, price): BOOK, CASSETTE and COMPACT\_DISK are its subclasses (**disjoint**: an item is exactly one kind; **total**: every item is one of them). They inherit item\_code and price.

- **CONTAINS**(number) now relates SHOPPING\_BASKET to **ITEM** (M : N), replacing the book-only contains.
- **STOCKS**(number) relates ITEM to WAREHOUSE, replacing the three separate stocks relationships.
- BOOK keeps ISBN, title, year, written\_by and published\_by; CASSETTE and COMPACT\_DISK keep VERSION\_OF → MUSIC\_ITEM. basket\_of (customer) is unchanged.

![Generalization: BOOK, CASSETTE and COMPACT_DISK ISA ITEM; baskets and warehouses relate to ITEM](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679364/focus_fox/pyq_answers/dbms/ef57ba1c-2.png)

*Generalization: BOOK, CASSETTE and COMPACT\_DISK ISA ITEM; baskets and warehouses relate to ITEM*$a5bdc9d27$, $aa3b06185$This is Silberschatz's bookstore exercise. In (b) show that one music item can exist in two formats with different prices; in (c) the marks are for moving contains (and stocks) up to the generalized ITEM entity.$aa3b06185$, $aed72e110$[{"point": "(a) all six entity sets with correct primary keys", "marks": 1}, {"point": "(b) music item with separately priced cassette and CD versions, stocked in warehouses", "marks": 2}, {"point": "(c) ITEM generalization (ISA) with contains/stocks moved to ITEM", "marks": 2}]$aed72e110$::jsonb, 5, $ae8b738fb$written$ae8b738fb$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0dfc68ac$80cc97eb-44f2-471f-81ab-2f8d47ad5e0b$a0dfc68ac$::uuid, $aa2cf7032$Schema (hyphens written as underscores): lives(person\_name, street, city), works(person\_name, company\_name, salary), located\_in(company\_name, city), manages(person\_name, manager\_name). The amount 50,000 is written 50000.

**1. Persons working at City Bank earning more than 50000**

```
RA : π_{person_name}( σ_{company_name = 'City Bank' ∧ salary > 50000}(works) )
TRC: { t | ∃w ∈ works ( w[company_name] = 'City Bank' ∧ w[salary] > 50000
                       ∧ t[person_name] = w[person_name] ) }
DRC: { ⟨p⟩ | ∃c, s ( ⟨p, c, s⟩ ∈ works ∧ c = 'City Bank' ∧ s > 50000 ) }
```

**2. Name and city of those persons** (city where the person lives)

```
RA : π_{person_name, city}( σ_{company_name = 'City Bank' ∧ salary > 50000}(works) ⋈ lives )
TRC: { t | ∃w ∈ works ∃l ∈ lives ( w[person_name] = l[person_name]
           ∧ w[company_name] = 'City Bank' ∧ w[salary] > 50000
           ∧ t[person_name] = l[person_name] ∧ t[city] = l[city] ) }
DRC: { ⟨p, ct⟩ | ∃st ( ⟨p, st, ct⟩ ∈ lives
           ∧ ∃c, s ( ⟨p, c, s⟩ ∈ works ∧ c = 'City Bank' ∧ s > 50000 ) ) }
```

**3. Persons who live in the same city as the company they work for**

```
RA : π_{person_name}( lives ⋈ works ⋈ located_in )
     -- natural join on person_name, company_name and city does the "same city" test
TRC: { t | ∃l ∈ lives ∃w ∈ works ∃c ∈ located_in ( l[person_name] = w[person_name]
           ∧ w[company_name] = c[company_name] ∧ l[city] = c[city]
           ∧ t[person_name] = l[person_name] ) }
DRC: { ⟨p⟩ | ∃st, ct, cn, s ( ⟨p, st, ct⟩ ∈ lives ∧ ⟨p, cn, s⟩ ∈ works ∧ ⟨cn, ct⟩ ∈ located_in ) }
```

**4. Persons who work for City Bank and live in DC**

```
RA : π_{person_name}( σ_{company_name = 'City Bank'}(works) ) ∩ π_{person_name}( σ_{city = 'DC'}(lives) )
TRC: { t | ∃w ∈ works ∃l ∈ lives ( w[person_name] = l[person_name]
           ∧ w[company_name] = 'City Bank' ∧ l[city] = 'DC' ∧ t[person_name] = w[person_name] ) }
DRC: { ⟨p⟩ | ∃c, s ( ⟨p, c, s⟩ ∈ works ∧ c = 'City Bank' )
           ∧ ∃st, ct ( ⟨p, st, ct⟩ ∈ lives ∧ ct = 'DC' ) }
```

> **Note:** In DRC the join is made by **reusing the same domain variable** (p for the person, cn for the company, ct for the city in query 3); in TRC it is made by explicit equalities between tuple components. Result variables (t, or p and ct) stay free; all others are bound by ∃.$aa2cf7032$, $ad6f7831c$Query 3 is the classic natural-join trick: because lives and located\_in both call the attribute city, the three-way natural join forces the two cities to be equal. Always quantify every non-result variable with ∃ in calculus.$ad6f7831c$, $a0fed4255$[{"point": "Query 1: RA and calculus", "marks": 1.25}, {"point": "Query 2: join with lives, projection of name and city", "marks": 1.25}, {"point": "Query 3: three-way join matching person, company and city", "marks": 1.25}, {"point": "Query 4: intersection / join of City Bank workers and DC residents", "marks": 1.25}]$a0fed4255$::jsonb, 5, $a29c26128$adapted$a29c26128$, $a6d02e510$es23-3b$a6d02e510$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a548c2596$f77b7050-3412-4d0a-8af0-6971d46d88e6$a548c2596$::uuid, $a545d1288$### a. The two X's are completely unrelated

A.X and B.X mean different things that only happen to have the same name. The design is confusing, not redundant. **Rename** them to distinct, meaningful names (e.g. Student.name → student\_name, Course.name → course\_title), so that

- no one assumes a connection between A and B that does not exist;
- after mapping to tables, a **natural join** of A and B will not wrongly match on X;
- queries and the data dictionary are unambiguous.

No new entity or relationship is needed.

### b. The two X's are the same property applying to both A and B

**(i) X is the key of A but not of B.** X inside B is really a **reference to an A entity** (a foreign key hidden as an attribute). Show it as a **relationship**: remove X from B and add a relationship set R between B and A (usually B N : 1 A). When mapped, X reappears in B's table as a foreign key.

> **Example:** Employee(emp\_id, name, dept\_no) and Department(<u>dept\_no</u>, …) → drop dept\_no from Employee and add Employee —Works\_in— Department.

**(ii) X is the key of both A and B.** Both identify their entities by the same property, so an A-entity and a B-entity with the same X are the **same real-world object**. Either

- **merge** A and B into one entity set (if they have the same kind of attributes), or
- make one a **specialization** of the other (B ISA A), or both specializations of a common superclass keyed by X, so the shared key and common attributes are stored once (1 : 1 correspondence).

> **Example:** Person(<u>aadhaar\_no</u>, …) and Employee(<u>aadhaar\_no</u>, …) → Employee ISA Person.

**(iii) X is a key of neither.** X is a common descriptive property stored twice. **Generalize**: create a superclass C that holds X (and other shared attributes) with A and B as subclasses that inherit it. If X has properties of its own (e.g. an address with city, pin), it may instead become a separate **entity set** related to both A and B.

![Case (iii): X describes both A and B but is a key of neither: generalize into a superclass C that owns X](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679449/focus_fox/pyq_answers/dbms/mid25-5b-5b7401ee80.png)

*Case (iii): X describes both A and B but is a key of neither: generalize into a superclass C that owns X*$a545d1288$, $a35117bc9$Same name, different meaning → rename (the danger is an accidental natural join). Same meaning → relationship (key of one), merge / ISA (key of both), generalization (key of neither). One example per case makes the answer concrete.$a35117bc9$, $a07f08455$[{"point": "(a) rename unrelated attributes, with the reason", "marks": 2}, {"point": "(b)(i) replace attribute by a relationship to A (foreign key)", "marks": 1}, {"point": "(b)(ii) same real-world object: merge or ISA / 1:1", "marks": 1}, {"point": "(b)(iii) generalize into a superclass (or separate entity)", "marks": 1}]$a07f08455$::jsonb, 5, $a718abd62$adapted$a718abd62$, $a701f4349$mid25-5b$a701f4349$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2672515e$6fc20ba0-3c87-4c8a-96c9-1640e08c2984$a2672515e$::uuid, $a034d8e51$Schema: emp(<u>eno</u>, ename, bdate, title, salary, dno), proj(<u>pno</u>, pname, budget, dno), dept(<u>dno</u>, dname, mgreno), workson(<u>eno, pno</u>, resp, hours). Amounts are written without a currency sign.

```
-- 1) projects with budget > 100000
SELECT pno, pname
FROM   proj
WHERE  budget > 100000;

-- 2) workson records with hours < 10 and responsibility 'Manager'
SELECT *
FROM   workson
WHERE  hours < 10 AND resp = 'Manager';

-- 3) employees with title 'EE' or 'SA' earning more than 35000
SELECT eno, ename
FROM   emp
WHERE  title IN ('EE', 'SA') AND salary > 35000;

-- 4) total number of projects in department 2
SELECT COUNT(*) AS total_projects
FROM   proj
WHERE  dno = 2;

-- 5) departments (all fields) that have project 201
SELECT d.*
FROM   dept d JOIN proj p ON d.dno = p.dno
WHERE  p.pno = 201;

-- 6) employee name, department name and title
SELECT e.ename, d.dname, e.title
FROM   emp e JOIN dept d ON e.dno = d.dno;

-- 7) project name, hours and project number for workson records with hours > 10
SELECT p.pname, w.hours, w.pno
FROM   workson w JOIN proj p ON w.pno = p.pno
WHERE  w.hours > 10;

-- 8) project name, department name and budget for projects with budget < 50000
SELECT p.pname, d.dname, p.budget
FROM   proj p JOIN dept d ON p.dno = d.dno
WHERE  p.budget < 50000;
```

- In (3) the parentheses matter if OR is used: `(title = 'EE' OR title = 'SA') AND salary > 35000`; without them AND binds first and every 'EE' would be returned regardless of salary.
- (5)–(8) need a **join on the foreign key** (proj.dno → dept, emp.dno → dept, workson.pno → proj); the old style `FROM emp e, dept d WHERE e.dno = d.dno` is equally correct.
- (4) uses the aggregate COUNT(\*); no GROUP BY is needed because only one department is selected.$a034d8e51$, $a3dc0c051$Write each query against the given column names and always give the join condition on the foreign key; a missing join condition produces a Cartesian product. Watch the AND/OR precedence in query 3.$a3dc0c051$, $aa0b8635d$[{"point": "Queries 1-3: correct selections (incl. IN / bracketed OR)", "marks": 1.5}, {"point": "Query 4: COUNT aggregate", "marks": 0.5}, {"point": "Queries 5-6: joins with dept on dno", "marks": 1.5}, {"point": "Queries 7-8: joins with proj / dept and conditions on hours and budget", "marks": 1.5}]$aa0b8635d$::jsonb, 5, $aed656acd$written$aed656acd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af19e2724$205b4636-f67c-40ea-bbd6-c309ab28ff64$af19e2724$::uuid, $a0bc482da$| Strong entity set | Weak entity set |
|---|---|
| Has its own **primary key** | Has no primary key of its own, only a **discriminator (partial key)** |
| Exists independently | **Existence-dependent** on an identifying (owner) entity set; always **total** participation |
| Single rectangle; key underlined | **Double rectangle**, linked by a **double diamond** (identifying relationship); discriminator underlined with a dashed line |
| PK = own key | PK = owner's PK + discriminator |

> **Example:** EMPLOYEE(<u>emp\_id</u>, name) is strong. DEPENDENT(dep\_name, age) is weak: two employees may each have a dependent called "Riya", so it is identified as (emp\_id, dep\_name) through the identifying relationship HAS\_DEPENDENT.$a0bc482da$, $a6aab7545$Mention all three markers of a weak entity: double rectangle, double diamond, dashed-underlined discriminator, and that its key borrows the owner's key.$a6aab7545$, null, 1, $a8401c0da$website$a8401c0da$, $a1e1a0a8e$es26-1a$a1e1a0a8e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a556fa459$d84eb592-02bc-41db-a4ea-0e01f2e1ef8c$a556fa459$::uuid, $af7be8050$A **ternary relationship** (degree 3) TAKES associates one student, one course and one instructor at the same time ("student s takes course c from instructor i").

![Ternary relationship TAKES (Chen notation); its key = {roll, course_id, inst_id}](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679401/focus_fox/pyq_answers/dbms/es26-1b-1211b76ee3.png)

*Ternary relationship TAKES (Chen notation); its key = {roll, course\_id, inst\_id}*$af7be8050$, $af5176df0$One diamond with three lines, not three binary diamonds: three binary relationships cannot always reconstruct which instructor taught which student which course.$af5176df0$, null, 1, $a208a10c5$website$a208a10c5$, $ad6630e48$es26-1b$ad6630e48$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d743b07$ed45512d-5861-4288-ae2d-9a492cb2b640$a5d743b07$::uuid, $a9e15f4ef$R × S pairs **every** tuple of R with **every** tuple of S, so it always has |R| · |S| tuples. A natural join is R ⋈ S = π<sub>attrs</sub>(σ<sub>R.A = S.A for all common A</sub>(R × S)): the **selection** keeps only pairs that agree on all common attributes and discards the rest, so 0 ≤ |R ⋈ S| ≤ |R| · |S|. (It also has fewer columns, since common attributes appear once.)

> **Example:** EMP has 4 tuples, DEPT has 3: EMP × DEPT = 12 tuples, but EMP ⋈ DEPT (on dno) = 4 tuples, one per employee whose dno exists in DEPT. Only when R and S share no attribute does ⋈ equal ×.$a9e15f4ef$, $a7b05e57f$Say "join = Cartesian product followed by selection on equal common attributes (and projection)", and mention the special case of no common attributes.$a7b05e57f$, null, 1, $ab39e0d04$website$ab39e0d04$, $a5cdbbac6$es26-1c$a5cdbbac6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae9a7a6d7$2887f23b-db33-4b6a-8fed-9eb756763ce7$ae9a7a6d7$::uuid, $a4ea9a179$Assume EMPLOYEE(emp\_id, name, salary, dept\_id).

```
SELECT e.emp_id, e.name, e.salary, e.dept_id
FROM   employee e
WHERE  e.salary > ( SELECT AVG(e2.salary)
                     FROM   employee e2
                     WHERE  e2.dept_id = e.dept_id );
```

The inner query refers to **e.dept\_id** from the outer query, so it is **correlated**: it is re-evaluated for every outer row, computing that row's own department average.$a4ea9a179$, $a80a4e5fd$The WHERE e2.dept\_id = e.dept\_id link is what makes it correlated; without it you compare against the company-wide average.$a80a4e5fd$, null, 1, $ae93a5ddc$website$ae93a5ddc$, $a221ea15b$es26-1d$a221ea15b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04f4ac73$1106e44b-58e3-4113-8e39-9484cfae25dd$a04f4ac73$::uuid, $a37782545$**Augmentation**: if X → Y then XZ → YZ for any set of attributes Z.

```
A → B, augment with C:   AC → BC
(also AC → B, by decomposition of AC → BC)
```

> **Example:** Roll → Name, augmented with Course: (Roll, Course) → (Name, Course).$a37782545$, $aa7a4a5fd$Add the same attribute(s) to **both** sides; adding only to the left (AC → B) is a derived consequence, not the axiom itself.$aa7a4a5fd$, null, 1, $aba753d20$website$aba753d20$, $a24218f18$es26-1e$a24218f18$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a45888742$318128a3-cc06-48ad-b664-5d61e7718eee$a45888742$::uuid, $ab5a7c231$2NF removes only **partial** dependencies (non-prime attribute on part of a key). It still allows **transitive dependencies** key → X → Y where X is a non-key attribute, so the fact "X determines Y" is repeated in every tuple with the same X.

> **Example:** EMP(<u>emp\_id</u>, name, dept\_no, dept\_name) with emp\_id → dept\_no → dept\_name. The key is a single attribute, so it is in 2NF. But dept\_name is stored once per employee: renaming a department must update many rows (**update anomaly**), a new department with no employee cannot be stored (**insertion**), deleting the last employee loses the department (**deletion**). Fix: 3NF split EMP(emp\_id, name, dept\_no), DEPT(dept\_no, dept\_name).$ab5a7c231$, $a9f599c5b$Key phrase: "2NF still permits transitive dependency"; give the 3NF fix.$a9f599c5b$, null, 1, $a8db0481c$website$a8db0481c$, $a1f82b70b$es26-1f$a1f82b70b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a743593cf$c6972baa-6c53-4bb8-b491-00c79d9205af$a743593cf$::uuid, $a474bdc33$```
R(A, B, C),   F = { AB → C,  C → B }
Candidate keys: AB (AB⁺ = ABC) and AC (AC⁺ = ACB)
```

- **3NF**: every attribute A, B, C is prime, so for C → B the RHS B is prime: allowed. AB → C has a superkey LHS. ✔
- **Not BCNF**: in C → B, C⁺ = {C, B} ≠ R, so C is not a superkey. ✘

> **Example:** Real example: (Student, Course, Teacher) with {Student, Course} → Teacher and Teacher → Course (each teacher teaches one course).$a474bdc33$, $ad1f7f600$The pattern is always "a non-superkey determines a prime attribute"; check the RHS is part of some candidate key.$ad1f7f600$, null, 1, $a4c5d7a31$website$a4c5d7a31$, $abcc84261$es26-1g$abcc84261$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9d63cca5$3adc4e7b-2c75-4c55-acdf-2d724df7266f$a9d63cca5$::uuid, $a5831ac71$**Such a schedule cannot exist.** Every conflict-serializable schedule is also view serializable: if S is conflict equivalent to a serial schedule S', swapping non-conflicting operations never changes which write a read sees nor the final write of any item, so S is also view equivalent to S'. Hence conflict-serializable ⊂ view-serializable.

The **reverse** case exists (view serializable but not conflict serializable); it needs a **blind write** and at least three transactions:

```
S: R1(A)  W2(A)  W1(A)  W3(A)
Precedence graph: T1 → T2 (R1A, W2A), T2 → T1 (W2A, W1A)  ⇒ cycle ⇒ not conflict serializable
View equivalent to T1 → T2 → T3: T1 reads the initial A, final write by T3 in both  ⇒ view serializable
```$a5831ac71$, $ab8c57c34$Do not invent a schedule: the examiner checks you know the inclusion conflict ⊂ view. Then show the opposite case with the classic 3-transaction blind-write example (a schedule that is view but not conflict serializable always contains a blind write).$ab8c57c34$, null, 1, $a0d2b6581$website$a0d2b6581$, $a34740d1a$es26-1h$a34740d1a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aede1660e$3bf0cf66-68d1-48ee-8872-2c843c444ee1$aede1660e$::uuid, $a6006304d$When the **primary index itself becomes too large** to keep in memory or to binary-search cheaply. Binary search over b<sub>i</sub> index blocks costs ⌈log<sub>2</sub> b<sub>i</sub>⌉ + 1 accesses; a multilevel index treats the index as an ordered file and indexes it again, so the cost becomes (number of levels t) + 1, where t = ⌈log<sub>fo</sub> b<sub>i</sub>⌉ and fo = index blocking factor (fan-out).

> **Example:** b<sub>i</sub> = 196 index blocks, fo = 64: single-level binary search = ⌈log<sub>2</sub>196⌉ + 1 = 9 accesses; multilevel (196 → 4 → 1, t = 3) = 4 accesses.

So it is preferred for large files with frequent searches (and is what B/B+ trees implement dynamically); for a small file whose index fits in one or two blocks a single-level index is enough.$a6006304d$, $a17f276c5$Compare log<sub>2</sub> (binary search) with log<sub>fan-out</sub> (multilevel): that is the whole argument.$a17f276c5$, null, 1, $aba213fe1$website$aba213fe1$, $af222f8f7$es26-1i$af222f8f7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8413606c$569066aa-16f5-436a-9c95-7bba3565ba3e$a8413606c$::uuid, $ae4047163$**RAID 1** writes every block to **two disks** (a mirrored pair). If one disk fails, the identical copy on the other disk is used and the failed disk is rebuilt from it, so data is lost only if **both** disks of a pair fail before repair.

```
Mean time to data loss ≈ MTTF² / (2 × MTTR)
e.g. MTTF = 100 000 h, MTTR = 10 h  ⇒  10¹⁰ / 20 = 5 × 10⁸ h (≈ 57 000 years)
```

Bonus: reads can be served from either disk (higher read rate). Cost: 100% storage overhead (usable capacity = half).$ae4047163$, $a1dc0e5d6$Use the words "redundancy" and "both copies must fail"; the MTTF² / 2·MTTR formula is from Silberschatz and earns full credit.$a1dc0e5d6$, null, 1, $a15c79806$website$a15c79806$, $a00900e50$es26-1j$a00900e50$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2c65310f$56bfe369-f9ac-44c0-9d0b-81e2843f37c3$a2c65310f$::uuid, $a7e919f7d$**Assumptions**: a course is offered by exactly one department; a section is identified only within its course (weak entity SECTION, discriminator sec\_id + semester + year); each section is taught by exactly one instructor, an instructor may teach many sections; a student may enroll in many sections and a section has many students; the grade is an attribute of the enrollment.

![University ERD (Chen). Double lines = total participation; SECTION is weak (double rectangle, identifying relationship SEC_OF as double diamond, discriminator sec_id + semester + year)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679402/focus_fox/pyq_answers/dbms/es26-2a-f3f7795036.png)

*University ERD (Chen). Double lines = total participation; SECTION is weak (double rectangle, identifying relationship SEC\_OF as double diamond, discriminator sec\_id + semester + year)*

**Mapping to relations** (PK underlined, FK in italics):

| Relation | Rule used |
|---|---|
| DEPARTMENT(<u>dept\_id</u>, dname, building) | strong entity |
| INSTRUCTOR(<u>inst\_id</u>, iname, salary, *dept\_id* NOT NULL → DEPARTMENT) | 1:N BELONGS merged into the N side |
| COURSE(<u>course\_id</u>, title, credits, *dept\_id* NOT NULL → DEPARTMENT) | 1:N OFFERS merged into the N side |
| SECTION(<u>*course\_id*, sec\_id, semester, year</u>, room, *inst\_id* → INSTRUCTOR) | weak entity: PK = owner key + discriminator; 1:N TEACHES merged |
| STUDENT(<u>roll</u>, sname, email) | strong entity |
| ENROLLS(<u>*roll*, *course\_id*, *sec\_id*, *semester*, *year*</u>, grade) | M:N relationship: own table, PK = keys of both sides |

**Foreign keys**: COURSE.dept\_id → DEPARTMENT; INSTRUCTOR.dept\_id → DEPARTMENT; SECTION.course\_id → COURSE (ON DELETE CASCADE, weak entity); SECTION.inst\_id → INSTRUCTOR; ENROLLS.roll → STUDENT; ENROLLS.(course\_id, sec\_id, semester, year) → SECTION. Total: **6 relations** (OFFERS, BELONGS, TEACHES and SEC\_OF need no table of their own).$a7e919f7d$, $a616b4f55$Common mistakes: making a separate table for each 1:N relationship (merge it into the N side instead), forgetting the owner key in the weak entity's PK, and putting grade in STUDENT instead of ENROLLS. Modelling SECTION as a strong entity with its own section\_id is also accepted if stated.$a616b4f55$, $a5414abba$[{"point": "Entities with keys and attributes, stated assumptions", "marks": 1}, {"point": "Relationships with correct cardinalities/participation (weak SECTION, M:N ENROLLS)", "marks": 1.5}, {"point": "Relational schema: all relations with attributes and PKs", "marks": 1.5}, {"point": "Foreign keys / referential integrity correctly placed", "marks": 1}]$a5414abba$::jsonb, 5, $aed172f44$website$aed172f44$, $a55d018f9$es26-2a$a55d018f9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac230159f$1afb7cee-d0db-44b2-8404-07d6be9e519f$ac230159f$::uuid, $a7742068b$```
CREATE TABLE Members (
    member_id   INT          PRIMARY KEY,
    name        VARCHAR(50)  NOT NULL,
    email       VARCHAR(80)  NOT NULL UNIQUE,
    phone       VARCHAR(15),
    join_date   DATE         DEFAULT CURRENT_DATE,
    max_books   INT          DEFAULT 3 CHECK (max_books BETWEEN 1 AND 10)
);

CREATE TABLE Books (
    book_id     INT           PRIMARY KEY,
    isbn        CHAR(13)      NOT NULL UNIQUE,
    title       VARCHAR(100)  NOT NULL,
    author      VARCHAR(60),
    price       DECIMAL(8,2)  CHECK (price >= 0),
    copies      INT           DEFAULT 1 CHECK (copies >= 0)
);

CREATE TABLE Loans (
    member_id    INT   NOT NULL,
    book_id      INT   NOT NULL,
    loan_date    DATE  NOT NULL,
    due_date     DATE  NOT NULL,
    return_date  DATE,
    fine         DECIMAL(6,2) DEFAULT 0 CHECK (fine >= 0),
    CONSTRAINT pk_loans   PRIMARY KEY (member_id, book_id, loan_date),
    CONSTRAINT fk_member  FOREIGN KEY (member_id) REFERENCES Members(member_id)
                          ON DELETE CASCADE,
    CONSTRAINT fk_book    FOREIGN KEY (book_id)   REFERENCES Books(book_id)
                          ON DELETE CASCADE,
    CONSTRAINT chk_dates  CHECK (due_date > loan_date)
);
```

| Requirement | Where it is met |
|---|---|
| PK on every table | Members.member\_id, Books.book\_id, Loans(member\_id, book\_id, loan\_date) |
| Composite PK | Loans(member\_id, book\_id, loan\_date): the same member may borrow the same book again on another date |
| Foreign keys | Loans.member\_id → Members, Loans.book\_id → Books (1 member : N loans, 1 book : N loans) |
| ON DELETE CASCADE | deleting a member (or book) deletes its loan rows automatically, so no dangling references remain |
| UNIQUE | Members.email, Books.isbn (alternate keys) |
| NOT NULL | name, title, isbn, email, loan\_date, due\_date |
| CHECK | price ≥ 0, copies ≥ 0, max\_books in 1..10, due\_date > loan\_date |$a7742068b$, $acd9288e4$Create the parent tables (Members, Books) before Loans, otherwise the REFERENCES clause fails. A PK of only (member\_id, book\_id) wrongly forbids borrowing the same book twice; including loan\_date fixes that.$acd9288e4$, $a14489819$[{"point": "Members and Books tables with sensible attributes and PKs", "marks": 1.5}, {"point": "Loans table with composite PK", "marks": 1}, {"point": "Foreign keys with ON DELETE CASCADE", "marks": 1.5}, {"point": "UNIQUE, NOT NULL and CHECK constraints used correctly", "marks": 1}]$a14489819$::jsonb, 5, $ab16eb3e5$website$ab16eb3e5$, $acbe97580$es26-2b$acbe97580$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acfba3c4f$11263ed1-0960-4ad8-bec6-9741a5247177$acfba3c4f$::uuid, $ae936fc43$**Step 1: single attribute on the right (decomposition rule).**

```
F = { L → M,  LM → N,  O → L,  O → N,  O → P }
```

**Step 2: remove extraneous LHS attributes.** Only LM → N has a composite LHS.

```
Is M extraneous?  L⁺ under F = {L, M, N}  contains N  ⇒ yes, replace LM → N by L → N
Is L extraneous?  M⁺ = {M}  does not contain N  ⇒ no
F = { L → M,  L → N,  O → L,  O → N,  O → P }
```

**Step 3: remove redundant FDs** (compute the LHS closure without the FD; if the RHS is still reached, the FD is redundant).

| FD tested | Closure without it | Redundant? |
|---|---|---|
| L → M | L⁺ = {L, N} | No |
| L → N | L⁺ = {L, M} | No |
| O → L | O⁺ = {O, N, P} | No |
| O → N | O⁺ = {O, L, P, M, N} (via O → L → N) | **Yes, remove** |
| O → P | O⁺ = {O, L, M, N} | No |

**Step 4: combine by union.**

```
Minimal (canonical) cover   F_c = { L → MN,   O → LP }
```

**Check equivalence**: under F<sub>c</sub>, L⁺ = {L, M, N} (gives L → M and LM → N), O⁺ = {O, L, P, M, N} (gives O → LNP). So every FD of F follows from F<sub>c</sub> and vice versa: F ≡ F<sub>c</sub>. (Also, O is the only candidate key of R: O⁺ = LMNOP and O appears on no RHS.)$ae936fc43$, $a56ce0b18$Do the extraneous-attribute step before the redundant-FD step and then re-check: O → N is redundant through O → L → N. Writing the answer uncombined, {L → M, L → N, O → L, O → P} (Elmasri's minimal-cover form), is also accepted.$a56ce0b18$, $a77c6e555$[{"point": "Splitting RHS into single attributes", "marks": 1}, {"point": "Detecting M extraneous in LM → N using L⁺", "marks": 1.5}, {"point": "Detecting O → N redundant (closure test for every FD)", "marks": 1.5}, {"point": "Final combined cover {L → MN, O → LP}", "marks": 1}]$a77c6e555$::jsonb, 5, $a60a9c9a5$website$a60a9c9a5$, $ad72b3645$es26-3a$ad72b3645$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a14d33810$7c37c423-551f-4717-a714-a68a203af8f5$a14d33810$::uuid, $a3516dbe4$**Example**: TEACH(Student, Course, Teacher): each teacher teaches exactly one course, and a student takes a given course from only one teacher.

```
R(S, C, T),    F = { SC → T,   T → C }
```

**Candidate keys**: S appears on no RHS, so it is in every key; S⁺ = {S}. SC⁺ = {S, C, T} ✔, ST⁺ = {S, T, C} ✔. Keys: **SC and ST**. Prime attributes: S, C, T (all); non-prime: none.

**Why 3NF**: for each non-trivial X → A, either X is a superkey or A is prime. SC → T: SC is a key ✔. T → C: T is not a superkey, but C is **prime** (part of key SC) ✔. So R is in 3NF.

**Why not BCNF**: BCNF needs the LHS of every non-trivial FD to be a superkey. T⁺ = {T, C} ≠ R, so **T → C violates BCNF**. (Anomaly: "teacher t teaches course c" is repeated for every student of t.)

**BCNF decomposition** on the violating FD T → C: R1 = T⁺ = (T, C), R2 = R − {C} = (S, T).

```
R1(T, C)   with T → C, key T       ⇒ BCNF
R2(S, T)    no non-trivial FD        ⇒ BCNF
```

**Lossless?** R1 ∩ R2 = {T} and T → C, i.e. T → R1: the common attribute is a key of R1 ⇒ **lossless** join.

**Dependency preserving?** F<sub>1</sub> = {T → C}, F<sub>2</sub> = only trivial FDs. Test SC → T using F<sub>1</sub> ∪ F<sub>2</sub>: SC⁺ = {S, C} (T → C does not fire) and does not contain T. So **SC → T is lost: not dependency preserving**; it can be checked only by joining R1 and R2.

> **Exam tip:** The textbook point: BCNF decomposition is always lossless but not always dependency preserving, while 3NF synthesis always gives both. Here no BCNF decomposition can preserve SC → T, because no BCNF fragment can hold S, C and T together.$a3516dbe4$, $a89e4b1e7$Students often claim the decomposition is dependency preserving: SC → T is lost; show SC⁺ = {S, C} to prove it. Decomposing into (S, C) and (C, T) is wrong: C is not a key of either fragment, so that join is lossy.$a89e4b1e7$, $acd5aa750$[{"point": "Valid example schema with FDs and candidate keys", "marks": 1}, {"point": "Justification of 3NF (RHS prime) and BCNF violation (LHS not superkey)", "marks": 1.5}, {"point": "Correct BCNF decomposition", "marks": 1}, {"point": "Lossless and dependency-preservation checks with reasoning", "marks": 1.5}]$acd5aa750$::jsonb, 5, $a9f8ab67d$website$a9f8ab67d$, $af9e966ce$es26-3b$af9e966ce$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4d5e203$ba6f1c68-ef2d-41a8-9525-337e7bdd26fb$ab4d5e203$::uuid, $af2b6a1ac$**Multivalued dependency (MVD)** X →→ Y holds in R if, whenever two tuples agree on X, the tuples obtained by swapping their Y values also exist; i.e. the set of Y values for an X is independent of the remaining attributes Z = R − X − Y. It is trivial if Y ⊆ X or X ∪ Y = R. Every FD is also an MVD.

**4NF**: R is in 4NF if for every non-trivial MVD X →→ Y in F⁺, **X is a superkey** of R. (4NF ⇒ BCNF.)

> **4NF example**: EMP(Ename, Project, Dependent). An employee's projects and dependents are independent facts: Ename →→ Project and Ename →→ Dependent.
>
> | Ename | Project | Dependent |
> |---|---|---|
> | Smith | X | John |
> | Smith | Y | Anna |
> | Smith | X | Anna |
> | Smith | Y | John |
>
> No FDs hold, the only key is all three attributes, so EMP is in BCNF. But Ename is not a superkey for Ename →→ Project, so it is **not in 4NF** (adding one project needs one row per dependent). Decompose into EMP\_PROJ(Ename, Project) and EMP\_DEP(Ename, Dependent): both 4NF, and lossless because Ename →→ Project.

**Join dependency (JD)** \*(R1, R2, …, Rn) holds on R if every legal instance equals the natural join of its projections on R1, …, Rn. An MVD X →→ Y is the special JD \*(XY, X(R − Y)) with two components.

**5NF (Project-Join NF)**: R is in 5NF if every non-trivial JD that holds on R is **implied by the candidate keys** (each Ri is a superkey). It removes redundancy that can be eliminated only by splitting into **three or more** relations.

> **5NF example**: SUPPLY(Agent, Company, Product) with the rule "if agent a represents company c, a sells product p, and c makes p, then a sells p for c". No non-trivial MVD holds, so it is in 4NF, but the JD \*((Agent, Company), (Agent, Product), (Company, Product)) holds and is not implied by the key (all three attributes). Decompose into AC(Agent, Company), AP(Agent, Product), CP(Company, Product): the 3-way join returns SUPPLY exactly, while joining any two of them gives spurious tuples.

|  | 4NF | 5NF (PJNF) |
|---|---|---|
| Dependency handled | Multivalued dependency (MVD) | Join dependency (JD) |
| Condition | LHS of every non-trivial MVD is a superkey | Every non-trivial JD is implied by the candidate keys |
| Problem removed | Two independent multi-valued facts stored in one table | Cyclic n-way constraint that no MVD can express |
| Decomposition | Into 2 relations (lossless by the MVD) | Into 3 or more relations |
| Strength | BCNF ⊃ 4NF | 4NF ⊃ 5NF (5NF is stricter) |
| In practice | Fairly common | Rare, mostly theoretical |$af2b6a1ac$, $acea1b86b$Do not define 4NF as "no MVD": trivial MVDs and MVDs whose LHS is a superkey are allowed. For 5NF stress that the decomposition is into three or more tables and that any two-way split is lossy.$acea1b86b$, $a90eff368$[{"point": "Definition of MVD and 4NF", "marks": 1}, {"point": "Definition of JD and 5NF", "marks": 1}, {"point": "4NF example with violation and decomposition", "marks": 1}, {"point": "5NF example with 3-way decomposition", "marks": 1}, {"point": "Comparison table", "marks": 1}]$a90eff368$::jsonb, 5, $a1e1c78e3$website$a1e1c78e3$, $a1d8000c5$es26-4a$a1d8000c5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61a93267$34738a2d-334c-4453-bccb-dade0ddfaf77$a61a93267$::uuid, $a28b749ed$**Concurrency control** is the DBMS component (concurrency-control manager) that coordinates the interleaved execution of transactions so that the result equals that of some **serial** execution (serializability). It enforces the **I** of ACID and thereby protects **consistency**.

**Why it is important**: uncontrolled interleaving causes

- **Lost update** (W-W conflict): two transactions read the same value and the second write overwrites the first.
- **Dirty read / temporary update** (W-R): T2 reads a value written by T1, then T1 aborts, so T2 used a value that never existed.
- **Unrepeatable read** (R-W): T1 reads X twice and gets different values because T2 updated X in between.
- **Incorrect summary and phantoms**: an aggregate sees some rows before and some after another transaction's update, or newly inserted rows appear.

> **Example:** **Lost update**, A = 1000: T1 R(A) → A = A − 100 · T2 R(A) → A = A + 200 · T1 W(A) = 900 · T2 W(A) = 1200. The correct result is 1100: T1's debit is lost.

**Mechanisms**: lock-based (2PL, strict 2PL), timestamp ordering (Thomas' write rule), validation (optimistic), multiversion (MVCC), plus deadlock handling (wait-die, wound-wait, wait-for graph).

**Advantages (of controlled concurrent execution)**

- Higher **throughput** and resource utilisation: the CPU runs one transaction while another waits for disk I/O.
- Lower **average response and waiting time**: short transactions need not queue behind long ones.
- Results remain **consistent and isolated** (serializable), and schedules can be kept **recoverable / cascadeless**.
- Many users share one database simultaneously (banking, reservations, e-commerce).

**Challenges**

- **Deadlock** (lock-based) and **starvation**: need prevention, detection or timeouts.
- **Cascading rollback** when uncommitted data is read; strict protocols that prevent it reduce concurrency.
- **Overhead**: lock tables, timestamps, validation, extra CPU and memory; unnecessary aborts and restarts in timestamp/optimistic schemes.
- Trade-off between **concurrency and correctness**: choosing lock granularity (row/page/table) and isolation level.
- **Phantoms** need predicate or index locking; distributed databases need distributed locking and commit protocols.$a28b749ed$, $a16e02080$Keep apart the advantages of *concurrency* (throughput, response time) and the job of *concurrency control* (keeping it correct). One worked lost-update example earns the illustration marks.$a16e02080$, $a4d283573$[{"point": "Definition and purpose (serializability, isolation)", "marks": 1}, {"point": "Problems without control, with an example", "marks": 1.5}, {"point": "Advantages", "marks": 1}, {"point": "Challenges (deadlock, starvation, overhead, cascading rollback)", "marks": 1.5}]$a4d283573$::jsonb, 5, $a496919b8$website$a496919b8$, $a5b292412$es26-4b$a5b292412$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acb63ce0e$8ef7a079-043f-4105-8057-36e1fa8e23ba$acb63ce0e$::uuid, $a37543a2c$**2PL rule**: a transaction acquires all its locks before it releases any. **Growing phase**: may obtain S/X locks, may not release any. **Shrinking phase**: may release, may not obtain. The moment the last lock is acquired is the **lock point**; conflicting transactions are serialized in lock-point order, so every 2PL schedule is conflict serializable.

![Basic 2PL: number of locks held over time](https://res.cloudinary.com/y5uz1na7/image/upload/v1796730736/focus_fox/pyq_answers/dbms/es26-5a-7c450434e6.png)

*Basic 2PL: number of locks held over time*

**1. Basic 2PL**: locks may be released any time after the lock point.

```
T1: X(A) R(A) W(A) X(B) U(A)            R(B) W(B) U(B) Commit
T2:                           X(A) R(A) W(A) ...      (reads A before T1 commits)
```

Serializable (T1 before T2), but T2 reads A written by uncommitted T1: if T1 aborts, T2 must roll back too (**cascading rollback**); if T2 commits first, the schedule is **not recoverable**. Deadlock is possible: T1 holds X(A) and waits for B while T2 holds X(B) and waits for A.

**2. Conservative (static) 2PL**: a transaction **pre-declares its read/write set and locks everything before it begins**; if any lock is unavailable it takes none and waits.

```
T1: X(A) X(B) | R(A) W(A) R(B) W(B) | U(A) U(B) Commit
T2: requests X(A), X(B) together; waits until both are free
```

**Deadlock-free** (no hold-and-wait), but needs the data items in advance and gives low concurrency; cascading rollback is still possible if locks are released before commit.

**3. Strict 2PL**: basic 2PL + all **exclusive (X) locks are held until commit/abort**; shared locks may be released earlier.

```
T1: S(A) R(A) X(B) R(B) W(B) U(A) Commit U(B)
T2:                                   S(A) R(A) ...  X(B) granted only after T1 commits
```

No transaction reads or overwrites uncommitted data ⇒ schedules are **strict, cascadeless and recoverable**. Deadlock still possible.

**4. Rigorous 2PL**: **all locks (S and X) are held until commit/abort**.

```
T1: S(A) R(A) X(B) R(B) W(B) Commit U(A) U(B)
```

Strict and cascadeless, and transactions serialize in **commit order**. Deadlock still possible; slightly less concurrency than strict 2PL.

| Variant | Deadlock | Recoverable | Cascading rollback | Concurrency |
|---|---|---|---|---|
| Basic 2PL | Possible | Not guaranteed | Possible | Highest |
| Conservative 2PL | Free | Not guaranteed | Possible (unless locks kept till commit) | Lowest |
| Strict 2PL | Possible | Yes (strict) | None | Good |
| Rigorous 2PL | Possible | Yes (strict) | None | Slightly less than strict |

**Most useful: Strict 2PL** (rigorous 2PL being its simpler form). It gives conflict serializability **and** strict, cascadeless, recoverable schedules (which log-based recovery needs) while still releasing shared locks early. Deadlocks are uncommon and are handled cheaply by detection (wait-for graph) or wait-die / wound-wait. Conservative 2PL avoids deadlock but needs advance knowledge of all data items, which is impractical for interactive queries. This is why commercial DBMSs (Oracle, DB2, SQL Server, MySQL InnoDB) use strict/rigorous 2PL.$a37543a2c$, $a92810121$Strict = only X locks held to commit; rigorous = all locks held to commit. Only conservative 2PL is deadlock-free; strict and rigorous can still deadlock.$a92810121$, $a53dfb8ce$[{"point": "2PL rule, growing/shrinking phases, lock point", "marks": 1}, {"point": "Four variants explained with schedules", "marks": 2}, {"point": "Comparison on deadlock, recoverability, cascading rollback", "marks": 1}, {"point": "Choice of the most useful variant with justification", "marks": 1}]$a53dfb8ce$::jsonb, 5, $a958d29cd$website$a958d29cd$, $aa1a21afd$es26-5a$aa1a21afd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abfc03af6$8d25ae2a-bc15-497f-9730-c13243b266a5$abfc03af6$::uuid, $a74d22485$**Timestamp-ordering rules** (every item Q keeps R-TS(Q) and W-TS(Q), initially 0):

- **Ti reads Q**: if TS(Ti) < W-TS(Q), reject (Ti would read a value already overwritten by a younger transaction) and roll Ti back; else execute, R-TS(Q) = max(R-TS(Q), TS(Ti)).
- **Ti writes Q**: if TS(Ti) < R-TS(Q) or TS(Ti) < W-TS(Q), reject and roll Ti back; else execute, W-TS(Q) = TS(Ti).

| # | Operation | Check | Result | R-TS / W-TS after |
|---|---|---|---|---|
| 1 | R1(x) | 2 ≥ W-TS(x)=0 | OK | x: 2 / 0 |
| 2 | W2(y) | 4 ≥ R-TS(y)=0, 4 ≥ W-TS(y)=0 | OK | y: 0 / 4 |
| 3 | R3(z) | 8 ≥ W-TS(z)=0 | OK | z: 8 / 0 |
| 4 | R2(z) | 4 ≥ W-TS(z)=0 | OK | z: max(8,4)=8 / 0 |
| 5 | W1(x) | 2 ≥ R-TS(x)=2, 2 ≥ W-TS(x)=0 | OK | x: 2 / 2 |
| 6 | R3(x) | 8 ≥ W-TS(x)=2 | OK | x: 8 / 2 |
| 7 | R2(x) | 4 ≥ W-TS(x)=2 | OK | x: max(8,4)=8 / 2 |
| 8 | W2(x) | **4 < R-TS(x)=8** | **Rejected: T2 rolled back** | unchanged |
| 9 | R3(y) | 8 ≥ W-TS(y)=4 | OK | y: 8 / 4 |
| 10 | W3(z) | 8 ≥ R-TS(z)=8, 8 ≥ W-TS(z)=0 | OK | z: 8 / 8 |
| 11 | R1(y) | **2 < W-TS(y)=4** | **Rejected: T1 rolled back** | unchanged |
| 12 | W2(x) | T2 already aborted (would also fail: 4 < R-TS(x)=8) | not executed | - |

**Conclusion: not all transactions succeed.**

- **T2 is aborted at step 8**: it tries to write x, but the younger T3 (TS 8) has already read x. Writing now would make T3's read wrong in timestamp order.
- **T1 is aborted at step 11**: it tries to read y, but y was already written by the younger T2 (TS 4 > 2); T1 should have seen the older value, which no longer exists.
- **Only T3 completes** (its operations always come in timestamp order). T1 and T2 are restarted later with new, larger timestamps.

> **Common mistake:** Basic timestamp ordering is conflict serializable and deadlock-free but does not guarantee recoverability: T3 read x written by T1 at step 6 (and T2 read it at step 7). When T1 is rolled back, T3 must also be rolled back (cascading rollback) if it has not committed; if T3 has already committed, the schedule is not recoverable. Strict timestamp ordering (delay reads of uncommitted writes) avoids this.$a74d22485$, $a7780ecd5$Track R-TS as the **maximum** timestamp that read the item, not the latest reader: at step 7 R-TS(x) stays 8. The usual exam convention keeps W-TS(y) = 4 even after T2 rolls back; if your teacher resets it to 0 when T2 rolls back, R1(y) would succeed, so state the convention you use.$a7780ecd5$, $a589f366e$[{"point": "Statement of read and write rules of the TO protocol", "marks": 1.5}, {"point": "Step-by-step trace with R-TS / W-TS values", "marks": 2}, {"point": "Identification of T2 abort (step 8) and T1 abort (step 11) with reasons", "marks": 1}, {"point": "Conclusion: only T3 succeeds; cascading rollback remark", "marks": 0.5}]$a589f366e$::jsonb, 5, $a5232b972$website$a5232b972$, $a7d8dbe93$es26-5b$a7d8dbe93$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4aab221c$0380529e-1a40-455b-81e7-e22dd2910edc$a4aab221c$::uuid, $aa79322cb$New values: A = 50 + 10 = **60**, C = 70 − 50 = **20**; B is only read (no log record, reads are not logged).

| Deferred update log (new values only) | Immediate update log (old and new values) |
|---|---|
| <T, start> | <T, start> |
| <T, A, 60> | <T, A, 50, 60> |
| <T, C, 20> | <T, C, 70, 20> |
| <T, commit> | <T, commit> |

**Deferred update**: all writes are recorded in the log only; the database is updated after the <T, commit> record is written (partially committed state). So it is a **NO-UNDO / REDO** scheme.

**(i) Deferred, committed**: on recovery the log has both <T, start> and <T, commit>, so perform **redo(T)**: write A = 60, C = 20 in log order. Redo is idempotent, so it is safe even if some writes had already reached disk. Final: A = 60, B = 60, C = 20.

**(ii) Deferred, failure after W(C) but before commit**: the log has <T, start> but no <T, commit>. The database was never touched, so **nothing to undo or redo**; simply ignore T's log records (and restart T). Database stays A = 50, B = 60, C = 70.

**Immediate update**: writes may reach the database before commit, but the log record (with the old value) is always written first (write-ahead logging). It is an **UNDO / REDO** scheme.

**(iii) Immediate, committed**: log has <T, start> and <T, commit> ⇒ **redo(T)** forward: A = 60, C = 20. Final: A = 60, B = 60, C = 20.

**(iv) Immediate, failure after W(C) but before commit**: log has <T, start> and no commit/abort ⇒ **undo(T)**, scanning the log **backwards** and restoring old values: C = 70 first, then A = 50. Redo-only (compensation) records <T, C, 70> and <T, A, 50> and finally <T, abort> are written. Database returns to A = 50, B = 60, C = 70.

| Case | Action | Final A, B, C |
|---|---|---|
| (i) Deferred, committed | REDO | 60, 60, 20 |
| (ii) Deferred, not committed | No action (ignore) | 50, 60, 70 |
| (iii) Immediate, committed | REDO | 60, 60, 20 |
| (iv) Immediate, not committed | UNDO (reverse order) | 50, 60, 70 |$aa79322cb$, $a73374324$Deferred logs need only the new value; immediate logs need old and new. Do not "undo" in the deferred case: the database was never changed. Reads (R(B)) are not logged.$a73374324$, $a9ff44110$[{"point": "Correct log records for deferred update (new values)", "marks": 1}, {"point": "Correct log records for immediate update (old and new values)", "marks": 1}, {"point": "Cases (i) and (ii): redo / no action with reasons", "marks": 1.5}, {"point": "Cases (iii) and (iv): redo / undo in reverse order with final values", "marks": 1.5}]$a9ff44110$::jsonb, 5, $a29750c19$website$a29750c19$, $a3aedf030$es26-6a$a3aedf030$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeb1429a0$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$aeb1429a0$::uuid, $a6f392b16$**Order 4** (order = maximum number of child pointers): every node holds at most **3 keys**. Non-root leaves hold at least ⌈(4−1)/2⌉ = 2 keys, internal nodes at least ⌈4/2⌉ = 2 children.

**Splitting procedure**

- **Leaf split**: when a leaf gets 4 keys, split it into two leaves of ⌈4/2⌉ = 2 keys each, link them (leaf chain), and **copy** the smallest key of the new right leaf up into the parent (the key stays in the leaf).
- **Internal split**: when an internal node gets 4 keys, keep 2 on the left, **move** (push) the 3rd key up to the parent and put the rest on the right; the pushed key does not stay in either child.
- If the root splits, a new root is created and the height grows by one.

**Insert 5, 15, 25**: one leaf/root [5 | 15 | 25] (full, no split).

**Insert 35** → leaf [5 15 25 35] overflows → split into [5 | 15] and [25 | 35], copy 25 up to a new root.

![After inserting 35 (first split)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679407/focus_fox/pyq_answers/dbms/es26-6b-84f7e08872.png)

*After inserting 35 (first split)*

**Insert 45** → [25 | 35 | 45] (no split).

**Insert 55** → [25 35 45 55] overflows → [25 | 35] and [45 | 55], copy 45 up: root [25 | 45].

![After inserting 55 (second split)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679408/focus_fox/pyq_answers/dbms/es26-6b-98f3bb81b2.png)

*After inserting 55 (second split)*

**Insert 65** → [45 | 55 | 65] (no split).

**Insert 75** → [45 55 65 75] overflows → [45 | 55] and [65 | 75], copy 65 up: root [25 | 45 | 65] (3 keys = maximum, so the root does **not** split).

![Final B+ tree of order 4 (height 2, dashed arrows = leaf chain)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679405/focus_fox/pyq_answers/dbms/es26-6b-4aa89ab343.png)

*Final B+ tree of order 4 (height 2, dashed arrows = leaf chain)*

Splits happened only on inserting **35, 55 and 75**. All 8 keys appear in the leaves; 25, 45, 65 are also copied into the root as separators. Search for 55: 45 ≤ 55 < 65 → third leaf.$a6f392b16$, $abf244439$In a B+ tree the separator copied up from a leaf stays in the leaf (unlike a B-tree). Do not split the root when it holds 3 keys: order 4 allows 3 keys per node; it would split only at a 4th key. Ascending insertion always leaves half-full left leaves.$abf244439$, $aa0308691$[{"point": "Order 4 limits (max 3 keys, min keys) stated", "marks": 0.5}, {"point": "Explanation of leaf split (copy up) and internal split (push up)", "marks": 1.5}, {"point": "Correct trees after the splits at 35 and 55", "marks": 1.5}, {"point": "Correct final tree with leaf links", "marks": 1.5}]$aa0308691$::jsonb, 5, $a3c0e8c5f$website$a3c0e8c5f$, $ad0a2213c$es26-6b$ad0a2213c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afae139b6$696d7f34-174f-46c7-9a78-df7f9ecc76af$afae139b6$::uuid, $aab7f9bc2$**Data inconsistency**: different copies of the **same data** hold **different values**, so the database gives conflicting answers. It is a result of uncontrolled **redundancy**.

> **Example:** A student's address is updated in the hostel file but not in the library file; the two files now disagree.

**Why hard to detect in a file system**: each application keeps its own files with its own formats; there is no central schema or data dictionary that records that two fields are the same fact, and no integrity constraints are enforced. Nothing checks the copies against each other, so the mismatch is found only by writing a special program to compare files (or when a user notices a wrong result).$aab7f9bc2$, $a75e1a28b$Give the cause (redundant copies updated separately) and the reason it goes unnoticed (no central schema or constraints across separate files).$a75e1a28b$, null, 1, $a17ce92a6$written$a17ce92a6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af438cd71$6ce06581-8222-48b7-8e63-9765ef6e700a$af438cd71$::uuid, $a069fe0f2$Applications are written against the **logical (conceptual) schema**: table names, column names and relationships. They never refer to files, blocks or indexes.

- A **physical** change only alters the conceptual/internal mapping, which the DBMS maintains itself, so no program is affected: **physical data independence** is easy.
- A **logical** change alters exactly what programs refer to. Views can hide some changes, but not all (e.g. a dropped column that a program uses), so **logical data independence** is harder.

> **Example:** Adding a B+ tree index on Student(roll) or moving the file to an SSD needs no change to `SELECT name FROM Student WHERE roll = 5` (physical). Splitting Student into Student(roll, name) and Student\_Address(roll, city) breaks every query on Student.city unless a view is created (logical).$a069fe0f2$, $ac978d037$State the reason (programs depend on the logical structure, not on storage) and give one example of each kind of change.$ac978d037$, null, 1, $a399d44d6$adapted$a399d44d6$, $add3eab17$rdb23-1ii$add3eab17$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a328ab0fe$1965b66f-2040-40c6-ab27-64548d2f4e18$a328ab0fe$::uuid, $a570e5455$**Yes.** If B ⊆ A, then A → B is a **trivial functional dependency** and it holds in **every** relation instance. By Armstrong's **reflexivity** rule (if Y ⊆ X then X → Y): any two tuples that agree on all attributes of A certainly agree on the subset B.

```
{roll, name} → name      AB → A      A → A        (trivial, always valid)
roll → name                                        (non-trivial: name ⊄ {roll})
```

Such FDs are always valid but carry no information about the data, so they are ignored when testing normal forms.$a570e5455$, $a8fb9a24d$Name the rule (reflexivity) and the term (trivial FD); the condition B ⊆ A is what earns the mark.$a8fb9a24d$, null, 1, $a8a3d7d31$adapted$a8a3d7d31$, $a78d79d00$ea23-1e$a78d79d00$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a751e07cb$2b85aa28-4122-4fb9-bf37-5850d1ec3fa8$a751e07cb$::uuid, $ab6aacf62$Assume EMPLOYEE(emp\_id, name, doj, …).

```
SELECT *
FROM   employee
WHERE  doj IS NULL
   OR  doj < DATE '2026-01-12';
```

- **IS NULL** must be used: `doj = NULL` is never true (any comparison with NULL gives UNKNOWN), so such rows would be missed.
- The date literal follows standard SQL (YYYY-MM-DD). In Oracle write `doj < TO_DATE('12-01-2026', 'DD-MM-YYYY')`.$ab6aacf62$, $a732d7b83$The mark is for IS NULL (not = NULL) combined with OR, plus a correct date literal.$a732d7b83$, null, 1, $aaa9456b8$written$aaa9456b8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9510ce7d$84b36732-c63e-4024-8ba3-95fd93378fc7$a9510ce7d$::uuid, $a841b96fe$**Yes.** Two entity sets can take part in **several distinct relationship sets**, each with its own meaning, cardinality and participation.

> **Example:** EMPLOYEE and DEPARTMENT are related by **WORKS\_FOR** (N : 1, every employee works for a department) and by **MANAGES** (1 : 1, each department has one manager, with attribute start\_date). The same employee can appear in both: Asha works for Sales and also manages it.

![Two relationship sets between the same pair of entity sets](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679304/focus_fox/pyq_answers/dbms/84b36732-1.png)

*Two relationship sets between the same pair of entity sets*

In tables they become two separate foreign keys: Employee.dno → Department (WORKS\_FOR) and Department.mgr\_id → Employee (MANAGES).$a841b96fe$, $aab2eca40$Give one concrete pair of relationships with different cardinalities; WORKS\_FOR and MANAGES is the textbook example.$aab2eca40$, null, 1, $abf67b0be$written$abf67b0be$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abb3b548c$76a5217e-4cdd-4e72-82a9-27c9fb44b429$abb3b548c$::uuid, $aafa838e9$STUDENT(<u>Sid</u>, Sname, Dept, Year), COURSE(<u>Cid</u>, Cname, Credits, Dept), ENROLLMENT(<u>Sid, Cid, Semester</u>, Marks).

> **Common mistake:** STUDENT and COURSE both have an attribute **Dept**. A natural join STUDENT ⋈ ENROLLMENT ⋈ COURSE would also force STUDENT.Dept = COURSE.Dept and silently drop rows. Project the unwanted Dept away (or use a theta join) before joining.

**(i) Students not enrolled in any course** ("none" = all minus those who do)

```
π_{Sid}(STUDENT) − π_{Sid}(ENROLLMENT)
```

**(ii) Courses taken by final-year students** (assume final year = 4)

```
FY  ← π_{Sid}( σ_{Year = 4}(STUDENT) )
RES ← π_{Cid, Cname}( COURSE ⋈ π_{Cid}( FY ⋈ ENROLLMENT ) )
```

**(iii) Students enrolled in all courses** ("all" = division)

```
π_{Sid, Cid}(ENROLLMENT) ÷ π_{Cid}(COURSE)
```

Without ÷: π<sub>Sid</sub>(ENROLLMENT) − π<sub>Sid</sub>( (π<sub>Sid</sub>(ENROLLMENT) × π<sub>Cid</sub>(COURSE)) − π<sub>Sid, Cid</sub>(ENROLLMENT) ).

**(iv) Departments that offer courses but have no students enrolled** (in any of their courses)

```
π_{Dept}(COURSE) − π_{Dept}( COURSE ⋈ ENROLLMENT )
```

COURSE ⋈ ENROLLMENT joins on Cid only, so the second term is the set of departments with at least one enrolment. (If the question means departments with no students *belonging* to them: π<sub>Dept</sub>(COURSE) − π<sub>Dept</sub>(STUDENT).)

**(v) Student names with marks in each course**

```
π_{Sname, Cname, Marks}( π_{Sid, Sname}(STUDENT) ⋈ ENROLLMENT ⋈ COURSE )
```

Projecting STUDENT to (Sid, Sname) first removes its Dept, so the joins are on Sid and Cid only.$aafa838e9$, $a6e297b2e$Recognise the patterns: "not in any" = set difference, "all" = division, "names with marks" = join and project. Point out the Dept name clash; examiners reward it.$a6e297b2e$, $a42bf1489$[{"point": "(i) set difference", "marks": 1}, {"point": "(ii) selection on Year with joins to ENROLLMENT and COURSE", "marks": 1}, {"point": "(iii) division by π_Cid(COURSE)", "marks": 1}, {"point": "(iv) departments offering courses minus departments with enrolments", "marks": 1}, {"point": "(v) join and projection of Sname, course, Marks (Dept clash handled)", "marks": 1}]$a42bf1489$::jsonb, 5, $aa6907159$written$aa6907159$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7f397eda$a6d0a0df-bad8-44a0-b97d-49d6a0d2b3bc$a7f397eda$::uuid, $a917dc059$**Database constraints** (integrity constraints) are rules declared in the schema that every legal database state must satisfy. The DBMS checks them on every INSERT, UPDATE and DELETE and rejects (or repairs) operations that violate them, so wrong data never enters.

| Constraint | Rule | How it protects integrity | Example |
|---|---|---|---|
| **Domain** (type, CHECK) | value must come from the attribute's domain / satisfy a condition | no out-of-range or wrongly typed values | `age INT CHECK (age BETWEEN 17 AND 30)` |
| **NOT NULL** | value must be present | mandatory facts are never missing | `name VARCHAR(40) NOT NULL` |
| **Key: PRIMARY KEY / UNIQUE** | no two rows with the same key value | each real-world object stored once | `roll CHAR(8) PRIMARY KEY`, `email … UNIQUE` |
| **Entity integrity** | primary key never NULL | every row can be identified | implied by PRIMARY KEY |
| **Referential integrity (FOREIGN KEY)** | FK value must match an existing PK value or be NULL | no orphan rows; joins stay correct | `dept_id REFERENCES Dept(dept_id) ON DELETE CASCADE` |
| **DEFAULT** | value used when none is supplied | fills missing values sensibly | `status VARCHAR(10) DEFAULT 'Active'` |

> **Example:** inserting Student('S9', 'Ravi', age 45, dept 'D7') is rejected twice: age fails the CHECK, and D7 does not exist in Dept (referential integrity).

**Role of DEFAULT in minimizing NULLs**: when an INSERT omits a column, the DBMS stores the declared default instead of NULL, e.g. `join_date DATE DEFAULT CURRENT_DATE`, `fine DECIMAL(6,2) DEFAULT 0`. Rows therefore get meaningful values (0 fine, today's date) rather than "unknown", so arithmetic, comparisons and aggregates behave predictably. (DEFAULT does not stop an explicit NULL; combine it with NOT NULL for that.)$a917dc059$, $a942d4f55$Name each constraint with a one-line SQL example; examiners expect domain, key, entity and referential integrity at minimum, then a separate sentence answering the DEFAULT part.$a942d4f55$, $a6a03e165$[{"point": "Definition of constraints and their purpose", "marks": 0.5}, {"point": "Domain/NOT NULL/CHECK, key, entity and referential constraints with examples", "marks": 1.5}, {"point": "Role of DEFAULT in reducing NULLs", "marks": 0.5}]$a6a03e165$::jsonb, 2.5, $a8b21fff3$adapted$a8b21fff3$, $a500b3c16$mid26-7$a500b3c16$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b1d9c90$737acb6d-a305-4a6e-a6f5-0cbc6c6dd968$a1b1d9c90$::uuid, $acdb7507b$Take STUDENT(roll, email, name, dept\_id) and DEPARTMENT(dept\_id, dname).

| Key | Meaning | Example |
|---|---|---|
| **Super key** | any set of attributes that uniquely identifies a tuple | {roll}, {roll, name}, {email, dept\_id} |
| **Candidate key** | a *minimal* super key (no proper subset is a super key) | {roll}, {email} |
| **Primary key** | the candidate key chosen to identify tuples; unique and NOT NULL | <u>roll</u> |
| **Alternate key** | candidate keys not chosen as primary (declared UNIQUE) | email |
| **Composite key** | a key made of two or more attributes | ENROLL(<u>roll, course\_id</u>) |
| **Foreign key** | attribute(s) referring to the primary key of another (or the same) relation | STUDENT.dept\_id → DEPARTMENT.dept\_id |

**Significance of the foreign key**: it implements relationships between tables and enforces **referential integrity**: STUDENT.dept\_id must match an existing DEPARTMENT.dept\_id (or be NULL). Inserting a student with dept\_id = 'D9' when D9 does not exist is rejected, and deleting a department that still has students is rejected or handled by ON DELETE CASCADE / SET NULL. So there are no orphan students, and joins on dept\_id give correct results.

**Why a primary key cannot be NULL (entity integrity)**: the primary key is the only means of identifying a tuple. NULL means "unknown", and two NULLs cannot be compared as equal or unequal, so a tuple with a NULL key could not be distinguished from others, located, or referenced by a foreign key.$acdb7507b$, $a050f6f0e$Show the chain super key ⊇ candidate key → primary / alternate key on one schema, and use the term "entity integrity" for the NULL rule.$a050f6f0e$, $a5891621b$[{"point": "Types of keys explained with examples", "marks": 1}, {"point": "Significance of foreign key (referential integrity) with example", "marks": 0.75}, {"point": "Why primary key cannot be NULL (entity integrity)", "marks": 0.75}]$a5891621b$::jsonb, 2.5, $aef5f9526$written$aef5f9526$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a849114e0$4b3791c1-6685-4354-91db-9a9333179fcc$a849114e0$::uuid, $a859420d6$**Entities and attributes**

- **EMPLOYEE**(<u>Ssn</u>, Name, Address, Salary, Gender, Bdate).
- **DEPARTMENT**(<u>Dname</u>, {Locations}): Dname is unique; Locations is **multivalued** (double ellipse).
- **PROJECT**(<u>Pname</u>, <u>Pnumber</u>, Plocation): both name and number are unique (two keys); single location.
- **DEPENDENT**(Dep\_name, Bdate, Relationship): **weak entity**, identified only through its employee; Dep\_name is the **partial key** (dashed underline).

**Relationships, cardinality and participation**

| Relationship | Between | Cardinality | Participation | Attribute |
|---|---|---|---|---|
| WORKS\_FOR | Employee – Department | N : 1 | total on both (each employee is assigned to one department) | |
| MANAGES | Employee – Department | 1 : 1 | total on Department, partial on Employee | Start\_date |
| CONTROLS | Department – Project | 1 : N | total on Project | |
| WORKS\_ON | Employee – Project | M : N | total on both (textbook) | Hours (per week) |
| SUPERVISION | Employee – Employee (recursive) | 1 : N (supervisor : supervisee) | partial on both | |
| DEPENDENTS\_OF | Employee – Dependent (identifying) | 1 : N | total on Dependent | |

![COMPANY ER diagram (Chen): double lines = total participation, DEPENDENT is weak, Locations multivalued](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679294/focus_fox/pyq_answers/dbms/4b3791c1-1.png)

*COMPANY ER diagram (Chen): double lines = total participation, DEPENDENT is weak, Locations multivalued*

**Constraints shown**: key attributes underlined; Start\_date belongs to MANAGES (it describes the management, not the employee or department); Hours belongs to WORKS\_ON (it depends on the employee–project pair); SUPERVISION carries role names *supervisor* and *supervisee*; DEPENDENT is existence-dependent on EMPLOYEE (double rectangle and double diamond).$a859420d6$, $ad9b14425$This is Elmasri's COMPANY schema. Examiners check: Locations multivalued, DEPENDENT weak with partial key, recursive SUPERVISION with role names, and Start\_date / Hours on the relationships.$ad9b14425$, $ab586c0ed$[{"point": "Entities with attributes, keys and multivalued Locations", "marks": 1}, {"point": "DEPENDENT as weak entity with identifying relationship and partial key", "marks": 1}, {"point": "WORKS_FOR, MANAGES, CONTROLS, WORKS_ON with cardinality and participation", "marks": 1.5}, {"point": "Recursive SUPERVISION with roles; Start_date and Hours as relationship attributes", "marks": 1.5}]$ab586c0ed$::jsonb, 5, $afa172cab$written$afa172cab$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaf35a311$1c844448-3ea5-48c4-a815-f03f9b78f553$aaf35a311$::uuid, $a444afe93$An ordinary (inner) join r ⋈ s keeps only tuples that have a matching partner, so information about unmatched tuples is lost. The **outer join** is an extended relational-algebra operation that keeps the matching tuples **plus** the unmatched ones, padded with **NULL**s.

- **Left outer join r ⟕ s**: all tuples of r; unmatched r-tuples get NULL for s's attributes.
- **Right outer join r ⟖ s**: all tuples of s; unmatched s-tuples get NULL for r's attributes.
- **Full outer join r ⟗ s**: all tuples of both.

```
Emp(eid, name, dno) = {(1, Asha, 10), (2, Ravi, 20)}      Dept(dno, dname) = {(10, Sales), (30, HR)}

Emp ⋈ Dept   (inner)        (1, Asha, 10, Sales)
Emp ⟕ Dept   (left outer)   (1, Asha, 10, Sales), (2, Ravi, 20, NULL)
Emp ⟖ Dept   (right outer)  (1, Asha, 10, Sales), (NULL, NULL, 30, HR)
Emp ⟗ Dept   (full outer)   (1, Asha, 10, Sales), (2, Ravi, 20, NULL), (NULL, NULL, 30, HR)
```

It is not a fundamental operation; it can be written with basic ones:

```
r ⟕ s = (r ⋈ s) ∪ ( (r − π_R(r ⋈ s)) × {(null, …, null)} )
```

Use: listing all employees even without a department, or all departments even without employees (SQL: LEFT / RIGHT / FULL OUTER JOIN).$a444afe93$, $a0f77bffb$A two-row example with all three results is the quickest way to full marks; mention NULL padding and that it avoids loss of information.$a0f77bffb$, $a2cc8286e$[{"point": "Definition and purpose (no loss of unmatched tuples, NULL padding)", "marks": 0.75}, {"point": "Left, right and full outer join", "marks": 0.75}, {"point": "Worked example / expression using basic operations", "marks": 1}]$a2cc8286e$::jsonb, 2.5, $a1fc40c9c$adapted$a1fc40c9c$, $aeeb1738e$mid23a-5c$aeeb1738e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4e2f5361$24cbc1d6-ce33-4b09-950e-a3418e91f20b$a4e2f5361$::uuid, $a1a513aad$Both are early **record-based, navigational** data models in which records are linked by physical pointers (before the relational model).

- **Hierarchical model**: data is organised as a **tree** of record types. Each child record has **exactly one parent**, so only 1 : N relationships are direct; M : N needs duplicated (virtual) records. Access always starts at the root and follows the path down. Example: IBM IMS.
- **Network model** (CODASYL / DBTG): data is a **graph** of records linked by **owner–member sets**. A member record can have **several owners**, so M : N relationships are represented directly. Access is by navigating set pointers record by record. Example: IDMS.

![Tree of parent-child records, graph of owner-member sets, and flat tables linked by values](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679453/focus_fox/pyq_answers/dbms/mid26-4-b40644b97d.png)

*Tree of parent-child records, graph of owner-member sets, and flat tables linked by values*

| Aspect | Hierarchical | Network |
|---|---|---|
| Structure | Tree (parent–child) | Graph (owner–member sets) |
| Parents per record | Exactly one | Many |
| M : N relationship | Needs duplicate / virtual records | Direct |
| Data access | From the root down a fixed path | Navigate along any set |
| Redundancy | Higher | Lower |
| Complexity | Simpler, but rigid | More flexible, but complex to program |
| Data independence | Low | Low |

Both are fast for predefined access paths but hard to restructure; they were replaced by the relational model, which links tables by values and is queried declaratively with SQL.$a1a513aad$, $ae4af9fb8$The key difference is one parent (tree) versus many owners (graph), and hence how M:N relationships are handled; a small sketch of each scores well.$ae4af9fb8$, $a5dae69be$[{"point": "Hierarchical model: tree structure, one parent, access path", "marks": 0.75}, {"point": "Network model: graph of owner-member sets, many owners", "marks": 0.75}, {"point": "Comparison (M:N, redundancy, flexibility, examples)", "marks": 1}]$a5dae69be$::jsonb, 2.5, $a3729528a$adapted$a3729528a$, $ad1b7241f$mid26-4$ad1b7241f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a33239e3b$e3dccba0-0605-49bc-a15a-e9c697e258ab$a33239e3b$::uuid, $a2b266231$An **attribute** is a property that describes an entity (or a relationship). Each attribute has a **domain** (value set), e.g. age ∈ integers 17–30. In a Chen ER diagram it is drawn as an **ellipse** joined to its entity set.

**Types of attributes**

- **Simple vs composite**: a simple attribute cannot be divided (roll, age); a composite attribute has sub-parts with their own meaning: name → first\_name, last\_name; address → street, city, pin. Drawn as an ellipse with its component ellipses.
- **Single-valued vs multivalued**: one value per entity (dob) versus several values (phone\_numbers, a student's hobbies). Multivalued = **double ellipse**.
- **Stored vs derived**: a derived attribute is computed from others: age from dob, number\_of\_employees by counting. Derived = **dashed ellipse**.
- **Key attribute**: uniquely identifies an entity (roll); its name is **underlined**. A weak entity's **partial key (discriminator)** has a dashed underline.
- **Descriptive attribute of a relationship**: grade on ENROLLS, hours on WORKS\_ON.
- **NULL-valued**: an attribute may be NULL when the value does not apply or is unknown (apartment\_no).

![Attribute types: key (underlined), simple, composite (name), multivalued (double ellipse), derived (dashed)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679468/focus_fox/pyq_answers/dbms/rmid24-1d-87bff173a0.png)

*Attribute types: key (underlined), simple, composite (name), multivalued (double ellipse), derived (dashed)*

**In tables**: composite attributes are flattened into their components, a multivalued attribute becomes a separate table (entity key + value), and derived attributes are usually not stored.$a2b266231$, $ac1c8d813$List the types in pairs with one example and the ER symbol for each; the symbols (double ellipse, dashed ellipse, underline) are what examiners look for.$ac1c8d813$, $a0e9fafdf$[{"point": "Definition of attribute and domain", "marks": 0.5}, {"point": "Simple/composite, single/multivalued, stored/derived, key with examples", "marks": 1.5}, {"point": "ER notation (diagram) / mapping remarks", "marks": 0.5}]$a0e9fafdf$::jsonb, 2.5, $afd475b76$adapted$afd475b76$, $a6fb83e1d$rmid24-1d$a6fb83e1d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
delete from public.answer_images where question_id in ('f281b919-03e2-4be3-b5f6-e411be066d2a', '2c3bb88e-a8fc-4eca-a385-f273b9cf7e07', '0f57dc0f-33fc-4c77-978c-eff7f25f1086', '2633b1de-63a1-4716-8e8a-0c14a5570fbd', '1e0d182d-df6f-47e1-8896-119d7d6b4987', '884ef19b-385e-4926-870c-b305fb0fad8a', '58768f98-4bd4-4ae4-bb61-db49b1cf6a88', '042ee80b-27ae-4061-a56c-d7980e7089fe', '27760b42-0dc2-47b8-ab1e-735cfa277b27', '7ac68c4c-9e04-4004-9124-296f54fbca2d', 'c058ae26-8356-4da0-87ad-df9228ddfecc', 'b3acb58d-3bc7-4042-948b-d8d2a5088454', '949a85d3-1b4d-4d86-bb81-3bfa8466f871', '0478be89-c78f-4177-83ff-8bfdf876fbde', '31da556e-6a84-4f10-a87a-d5594dd62a95', '13a6ceb6-b255-4c82-9694-0841d516f18a', '145cfc80-7b9f-4d48-8d65-6a30c88ea516', '7eac848e-565b-4109-960e-b3b373511d44', 'db88ea30-7e6c-4231-9b80-428b9bc64433', '0285884c-e7cf-47cc-82e7-a3c2c1e9886e', '861f2ce3-f7ae-4bf1-9a8e-f24b50a59bc1', '698511d4-0d3b-4fba-98ee-0bb6863e5832', 'e7996481-1977-4e4e-b0ce-9faa66294f5f', 'bd87e946-d430-4d7e-a5fe-318f4dfb744d', 'a45b9495-a1f1-4ff9-96b5-5d56449c087a', '60f1c7f4-032b-476d-9643-04fbc1497ebb', '15f43f50-322d-4a77-997c-aee3d971653f', '96075df1-ae59-4711-9fca-627af09db1e1', '6235c99f-ab3a-44ad-a58e-746a685179be', '6e46dcbd-dfbb-4737-b740-93ecd63a6278', '5385e4f5-de2e-4854-8c7d-1526f6a9d135', '795d63b6-3bb1-45ec-bf32-c982a1afb8cc', 'e1703584-11f5-4257-8726-fb4c0e45eca1', 'f7856d91-564e-4771-8e09-b59b1c9bfd5c', 'c23dfcd9-a216-477f-ab7b-76d84839f0c4', '61f65f51-1d9f-48d8-bfd8-fe3d96237974', 'd4730852-ea72-433d-bddb-51f7172c6302', 'd445a668-23cf-452b-abd6-50caadc2005a', 'bf4e18e6-0950-4eb4-bc0b-be1ba963bfd8', 'cdd66e39-eb47-434c-8bfd-bed5723c64dd', '3cf7483c-096d-4575-808b-2087152c2652', '9473b846-f4f5-44a7-b001-2340b2f35774', 'cb99ef5f-92f6-4919-9188-e034c8b73d4a', '88783c05-e8da-4852-a90a-ea65a4b0f266', 'ce85c7ec-3dc3-489e-857c-8736f7cd62b4', '6f518db9-03b0-4499-afbe-c88723de64cd', '6f5e3592-7887-4c7f-ad0c-eb35ecbe710b', '0981e4af-c3ff-402b-988e-9620081addc2', '3ffa430a-d9a3-41e5-8d32-2636fb752b09', '7ae02118-bb38-4cef-b19e-990d18e76b5a', '6e83805e-207b-433e-b6df-7e76fe0c9466', 'c17c4c53-b4d7-45d9-86a6-1fbf5d42bc64', '67a85a02-e432-4561-8eb4-6472a653fdf9', 'e14a578f-cf67-4ecf-a0a1-4fd2cf927a87', 'b6174ef6-4678-4426-8df5-3bc628051d5a', 'c8d36302-70d8-4eb3-9140-618176223e72', 'cc4ac40c-03bc-48e0-bba6-939febddfca0', 'dcdcb368-5c2a-4191-8dd9-aa74aebbc53b', '6b29f04f-90f1-4138-a325-800a639ec935', 'def2198f-ea78-4ec1-8ee6-08269c0a730f', '239c66c6-0a29-4e20-bfbc-1d875a017d85', '57b65cd8-6e52-4124-90c8-3285dcf1655a', '48f841fa-e8f0-484a-9270-1507d5b0d761', 'c4746e3b-9d71-4d36-967f-0f8f4da1d8f5', '84f1cf48-6e5d-45a3-a40a-88dc95013d90', 'c118be43-aa16-43aa-8629-ade07dcfad8d', 'e6f3a752-7215-4cf5-b42d-a88519f04da1', '81776ce2-6744-457e-bcaa-6a7d27c425d7', '97b371d9-3f41-4223-b8e7-807a2c20e526', '90fd604c-51bd-4440-8e24-94572a2027c3', 'b70e4527-ba28-4505-b4a8-f2bce22e1a14', 'c076e94c-a86b-4ae0-bbe1-1e8a99c97be0', '8f5ed258-a074-465f-a592-1649aa287467', 'f5f255f2-4455-49b2-bebc-edf9d18cc787', '4d37ded5-a848-44ed-82ff-70c51661ecb9', 'b4f2eec4-49af-4cdf-a00f-8499a138d52d', 'ac1f6875-9dff-4ffc-9300-414e33807be8', 'ce6ec308-ef18-4a46-b576-37773eee1608', '07b9d3e8-a506-47d0-ba4f-cc6e7ea50d44', '56daaa2a-10c2-4aef-a27e-a5c5a37b5623', '18a79700-3d08-4786-90d3-397adc869210', 'd9ae0856-2434-4223-8f44-e525bec6a8bd', 'c46d464d-6241-4d2e-864d-ede515e1cb0a', 'f04515e9-f0ad-42bd-be2f-1f05bd7efcd2', '47779282-16f3-4326-9769-9f953a90d81a', 'dd45ac00-43d2-4b40-8de9-228cd7d7d1a8', '11a9c315-adcc-403c-987b-11017c025c5e', '496a791a-c39c-489b-b87b-9f81d874490a', '5a26a264-4410-4cf7-b251-119903a3e01a', 'f3948198-ad40-4cf7-8167-2ff5583e23b2', '4066ac23-d640-461b-a541-65eaef91e7c6', '1c37b225-7d75-4b33-bc99-4a950024cca8', '97f7cbde-e89a-4b43-bda1-36aa5901ffdd', '89080872-d8fa-4120-87ee-4650f9c037e9', '407e895b-d1cd-4ee5-b10f-677ea3333ee8', '942f30b9-66b4-400e-b757-f5b7ae528e74', '88d74cde-03ba-4bb2-aec4-c0f295c3717e', '9a4d4228-9a20-4cc9-8ea9-ab66e273b750', '9668ea7a-0b89-4a8b-8f5f-f0249db684fd', 'd76b3c10-4d5d-4cce-a76c-bdeccd7d09d1', '3d1e88b9-510a-442f-b4ba-ef07f7d8b275', '0822b691-3b89-43c7-b133-175f2b81246b', '6d2f5df7-53b2-489c-bcd8-69d60241adde', 'ac81f392-a5c3-471b-b0d8-aac0180dbe48', '5e51d078-54aa-4abb-9d96-9a77d0c6f0c4', 'd1dbbe7c-dc8a-47ec-a7ee-51108374878a', 'e485ab11-7c0d-40a6-9d3f-cee6ca372645', '4256141b-7037-4a7c-b0e8-724b9699346c', 'ba8d52dd-d490-468b-856f-bfedd2e210a8', '89127754-ce59-4e28-9e24-d43c63a5cc31', 'b90981ca-82bc-4fa3-a606-2b403243e52a', '6c34170e-93ef-4f4e-bb2d-d689441ace09', 'f8328998-22d1-4a4c-83de-78e092c91a8e', '7f6320d9-37d2-4288-9c30-f39e0db49869', '9891c57c-d5c9-4487-983e-7a2bcbdebc0b', '8c05709c-73f8-407a-b802-8e464c9cd1dc', '5288619a-a419-429e-a9fc-7843f37be19d', 'd7f4e7d5-8d07-4440-a2d8-6fc32adcf637', 'a95b60fe-05c3-43df-859f-bbe0c14a771a', '49a4d367-b907-4616-baf0-697d7b4f51d0', 'f9c96f63-ad28-4308-b8dd-b946434b2554', '0b718dfa-b299-417a-ad48-2c809e6a78df', 'c5f998e1-b858-4fa1-9c98-08649a718778', '8a9d2684-1397-4e02-a0b2-aed86ec83ef0', 'b2253299-98bf-4842-b70c-a2f476330a40', '8fb81859-c525-42ff-9eca-613e58ce482a', '34fcdbad-cb2a-4ff5-94b4-b6b895835af9', '43b98407-4a15-45b8-876b-11d0ffd245ce', 'c8e42002-d918-4727-ba24-9a8ee77d0a74', '2c94a164-35f7-4f0c-9ef1-307166e0b606', 'bb0e3e54-2577-4368-ae77-c8f234d8d135', 'd6e5049f-0de1-4846-856f-14273c520583', '1522ac08-43ed-47d1-ab79-629a1c53fc63', 'bd8677bb-80b8-444f-bdb1-46ad715b3d78', 'e34c8f76-f974-4df0-bf97-4da911940d58', 'e2604d7f-66c3-4c6e-8d45-5736561f1f63', '8078292c-014a-45aa-bc18-8d4f62809548', '22bcf472-d451-4827-a620-46d78f8d520a', 'c7248258-8a89-4dd4-adb7-832f9d3860e1', '5217d6a4-61c1-4bc0-8917-5d7c322cb58d', 'aa578f4e-3624-428b-a347-a4b6198c1beb', '1352ada0-c93c-4756-9910-6999653183d8', '188c4213-b4be-4c04-9b4a-d85ded6e9cda', '59a2a57f-f87d-4229-8121-c7b297e69f08', '39182e98-9379-4968-9dd4-bef238116a08', '7bd93955-1ae7-4b25-84a1-696a78df35d5', '0f4f2387-634b-451b-82ab-e0a31a57ce43', '7538ee50-b85f-4e99-8e69-85ed8dc0d640', 'be126fdf-cf43-4772-8fe1-89439bd7ad0a', '975df5e4-d938-43f8-a31d-b02228a405ff', '7c578b79-36e2-47e7-9d25-96a0345866cd', '3e8c5b08-76de-4a00-be12-c98d66d7841d', '66714f54-4f12-4dee-80c4-b466e24e829c', '3e16a37c-f2fa-405e-aee9-cbce5ffe5ccf', '27b98f04-cdec-4dc1-9307-e9ccef73baa5', 'dfa78294-0ba1-41ce-ae1c-5f3f38e13c30', '65f14658-a945-4d96-9f33-6d445f007dce', '78cf896b-8ada-4b34-816c-5e56da3051d7', 'fc8e9e13-0b01-4ac3-b4ba-9289ad075030', '6789d6e1-0ab0-4028-ad7e-d46a37d7fec0', '3064bd57-d2fa-40bc-a9ee-60a01b129b42', '0bbf590c-205f-45d3-89d2-491fdd7c88ed', 'e2463e69-08db-46ca-bbe6-464e20d5ee90', '2f249148-78b6-42be-a58f-0fd851990be6', 'fa445058-be50-4505-b5dd-de1151c81be3', 'e39a4252-bba2-4885-ae2b-5b9e0faa3abb', '34b7189c-5b74-4ea7-93d5-82f2c9aaed3f', '3d27d3b1-921e-4a09-8b13-116d1d1bd589', '2fd84a9d-f45c-4538-83c6-eb81671472ae', '53a9bc33-16ac-4155-b3dc-2f6af8a01a7d', '9dbdc457-f830-4178-a3bd-765988c108a2', '3db22942-a00f-448d-92a6-d953540ccad5', '0b79ef7b-369e-4927-8933-d785449db79c', '9c5bd339-2c62-4703-86de-642987e18f49', 'd0dbe158-eb05-4787-aff3-d817e49493f6', '6f1921db-add9-4663-9fb1-6c9b52fe6a5e', '92821e16-3604-4e0e-ab72-a210089da99c', '31974543-4b5e-4915-8ed7-5e52045f00c3', 'f7c25c80-da10-4045-a9d7-38a611944a5b', '2db08242-8ba6-4523-ad8b-95404b65721b', 'd547abe1-5285-4211-9537-47daeb8e9851', 'd6f37444-3518-4c27-b378-79a6edbac416', '8dc2d11a-e42a-4e3a-b963-ef9d1f271101', '9e081dfa-fc83-4575-9e77-88a0e4235735', 'aab5da48-b57d-4f3a-90b5-35ea1f6ca0bf', '748fd188-2d80-4efe-90ef-d2e05f46ab92', '71d0e49b-1723-4bcb-ad0a-6f5cd203c818', '93b7238b-6cd9-465f-885f-922d128c9d02', '0c8f657f-9094-4e9e-a90f-99fae5396434', '489e71ef-1aca-44ea-8401-5a9ca1dd3046', '3900b140-52f6-4ada-ae0d-d5171c4ce504', '18f1af1f-60ee-4fcd-8ebd-816713b6d2c7', 'b4dba911-6f00-4098-95d0-61cbe35e0c6d', '8665ced6-4c9e-4719-8cf0-d8e5e4855aa4', 'bb9bcf3c-94b2-4b01-886e-71bb8af70493', 'fbc1ff85-451c-4275-9882-4fd919a0e2d3', '0f45fc6d-4ad3-40c4-a9b1-6a0710aae792', 'c14a3de7-0dee-4264-8922-6b2911dd020e', '317b46e4-2d98-4e50-9d33-8056d74eb577', '125dade9-bd0d-41c8-8caf-d742af9eb14f', '250ec14e-28b3-4413-9fb7-328f9ffcc82e', 'eaf0d36b-7131-4dc1-9cfa-22a34819f9ba', '27fadb23-ddc7-42e9-93fa-0ac086266ea7', 'ea8886e9-34e2-4f7a-a844-36e2cf7fa5cf', '5ec30ac6-0b49-43bc-856c-1b2b555b33f4', 'd3f37633-ea6c-4172-8345-7ed464a69745', '610c022c-6069-4844-be48-8fe2b5164614', '03f2cad7-a446-40af-a3e5-093f3c526017', '0597ed16-397c-4163-891d-6877793decb6', 'd64de51f-63a2-4df6-9dc3-8ad1790ec90c', 'b9fdc42b-df6c-4295-85e5-d0bdf50cdc35', 'aab7c06f-dd6e-44e1-8802-937a56e9b28f', '8744120e-9a37-45d0-9a68-5f00ad63f6a5', 'fe708a03-bbeb-430c-a4e9-0392d88af153', '4d734e81-d3b6-44b5-8b49-0b5cadfb6585', 'e37e5b35-2376-4a9b-82d1-a3fb654af9b5', '856b0b49-54f3-4528-b287-3e32a1e7bba1', '4b1b7684-997a-44e8-b913-4639ed96b7ed', 'b55f221a-25f4-403a-9b67-3ca04e3b893a', '1929c76e-f01d-434e-9a0a-73055f00d420', '1ca30ceb-e9c4-4aab-ad93-ff2defd5a4f4', 'dd699dbe-399b-4959-99e5-058884a4b80e', '10a52f82-5e13-428e-b25e-115a8f0e7059', 'fd5b254e-04cc-4273-9a9d-e23a0cf67aa5', '45bfcf54-54f8-4ed7-8697-c4350cd500f4', '47ff87d2-1ba1-49bc-8c4a-9978b9985323', '67ac0af1-fd10-4031-a7b8-f42cd08c94b6', '8c1f0826-bb6b-43a7-95e1-bf5959345ef3', 'f1f8441c-517a-459c-8aa1-b3ea515d0578', '71864176-4cd0-4018-b4f9-fd2ea8f1b379', 'a3cb9bf4-3e4b-434b-920e-1508596dcf4b', 'f4ef315a-b4cb-4019-8d30-62f708af60ff', '643ffc15-6d32-43f5-8880-768a63491072', 'ab20f667-79ff-4b30-8eca-ab93d219235c', '73cea862-826f-4738-80a6-0f436eb2ce50', '40946435-628f-47aa-af0d-6caa978f1cdb', '4da1275b-24c9-4621-91cf-3729b7e7536b', 'ee3e1353-1d74-45b5-b58e-3a1dafb9e300', '7b457a2e-7a8c-444e-8ca1-1639f7aa472d', '92a1f9e7-29ac-4368-b1df-f7cfcae2712f', 'a0223062-07d3-4d80-8aad-7d26536ade71', 'efb269b2-b94f-44cf-9483-583d1fd09a31', '79911df7-37ef-42ea-bb4f-1e3fb42d40f5', '7c9dfcf3-9ca3-49a3-9266-a408632cb4e1', '708004ed-2d18-4ef7-8bc4-3924719b742f', '9b196266-f6b4-44e3-b174-0b0142ea1399', 'a8166ec5-37da-48e6-aec7-fa54f8a717fc', 'b7b9affb-7123-4d32-8859-8d1930fccabd', '92ee6b1b-75f4-4332-bb42-3c12a323ce9b', 'e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d', '2bee1f28-54a2-4a6b-b015-75f5179771a7', 'e602da5f-6f6d-4e74-919e-90ae0c7a4c64', '80b30200-ade0-45d4-9ac0-8e94acadf39a', '36cd6f48-bdfe-4d70-8876-a8b6e928ea8e', '707406e2-e71f-44db-9c60-66fcfae89a8b', 'fee8b238-2da9-4841-9033-c9d632518ca8', '5452ec7c-05b6-4d9c-8942-e89d1433aba4', '426278c0-0b43-4eca-819b-20979f0b6e0e', 'fc1b489a-51ac-476c-b688-589c0ac038ec', 'f92808d6-2616-4911-a840-2150b9bf7ed7', 'b3de744f-bf08-42a0-b59c-c26ff0bfedb3', '98248295-923d-4dd3-ab3f-cfb848767f37', 'b315e9f1-c9b5-40a0-86c6-9a966551b3d8', '3b1432d0-4e69-4341-ab5f-c13b9c12c6d9', 'e74e2a22-1a9d-456d-9fb0-b62b036398ab', '1b6f1191-81c1-4f24-a8f3-891d717d5f7e', '123fcf1a-c9ca-49e1-bab8-bc61dbc20dd8', '3dd1f64e-b91d-462e-8e3b-979439617ad3', 'aa562fd7-4b28-4fd3-9632-a585ebb49010', '422db765-2d65-4633-9a57-7ae5c0a24f82', 'cd6f4664-cae1-4b28-9a65-3b336791d373', 'bdb146d4-b503-4025-b01b-18399dac0a2d', 'fff0e6a3-f13a-4678-ac66-d1d15fb5622c', 'be25ee54-b639-4818-b7dc-ddc81f6540f5', '82bb8fcd-a716-440b-8066-a6450196e9d5', 'fc64f080-471a-42fc-ade5-71a1a204bac6', '806250ae-ffa1-4218-8a90-bd8cee3350d8', '4697f1f7-dec4-4764-b1d3-f68d2b597179', '4680cef8-c81e-41a6-afbd-af13e953d2b0', 'd2e06616-27b9-4f01-a435-d9d94948ac9a', '6418fe52-9f3f-4e04-8d02-622b4e86df25', '38738357-b057-4cff-8161-a606c8f0f2c9', 'd1154287-4d88-48c0-86c2-2371bb79d1f1', '877bc67b-a9fa-4e1a-a07d-3cbdcd6fe5a1', 'fd6a508d-642b-4c34-841f-c70b81d81e78', '54a48b41-f2c8-484d-a306-657436d725ee', 'd8cb96f1-3bf9-409d-a229-9ded4de41317', '8e598c4d-f525-4b1e-97e0-168b4f352e59', '585349bc-ebbd-4be3-9883-77ea7a2e7e37', '605fc019-d08d-43d5-9000-7ca0b6b5d867', '54f8d77a-30ab-4d82-9503-431ce660bbb0', '085ce091-5dd3-43b9-b134-1d29079fb7c0', '121a9726-2fc3-4edd-8df1-60b703b6daac', 'd8819e25-6bb8-483c-908c-77298ff205f3', '628e5c56-7a8e-473b-9ccd-3ae93dd1fff0', '44736e88-4d64-4b73-a1c4-3fc04b43f059', '65eb3d0c-f983-4ab9-a0ec-7eaf17e3daa1', '64f52564-e6cd-4006-871f-9b3ec102a173', 'ef57ba1c-7bbc-4dee-8bf1-aa802b687531', '80cc97eb-44f2-471f-81ab-2f8d47ad5e0b', 'f77b7050-3412-4d0a-8af0-6971d46d88e6', '6fc20ba0-3c87-4c8a-96c9-1640e08c2984', '205b4636-f67c-40ea-bbd6-c309ab28ff64', 'd84eb592-02bc-41db-a4ea-0e01f2e1ef8c', 'ed45512d-5861-4288-ae2d-9a492cb2b640', '2887f23b-db33-4b6a-8fed-9eb756763ce7', '1106e44b-58e3-4113-8e39-9484cfae25dd', '318128a3-cc06-48ad-b664-5d61e7718eee', 'c6972baa-6c53-4bb8-b491-00c79d9205af', '3adc4e7b-2c75-4c55-acdf-2d724df7266f', '3bf0cf66-68d1-48ee-8872-2c843c444ee1', '569066aa-16f5-436a-9c95-7bba3565ba3e', '56bfe369-f9ac-44c0-9d0b-81e2843f37c3', '1afb7cee-d0db-44b2-8404-07d6be9e519f', '11263ed1-0960-4ad8-bec6-9741a5247177', '7c37c423-551f-4717-a714-a68a203af8f5', 'ba6f1c68-ef2d-41a8-9525-337e7bdd26fb', '34738a2d-334c-4453-bccb-dade0ddfaf77', '8ef7a079-043f-4105-8057-36e1fa8e23ba', '8d25ae2a-bc15-497f-9730-c13243b266a5', '0380529e-1a40-455b-81e7-e22dd2910edc', 'ec88cdb8-2f13-4c96-82f7-c1055e1acc1e', '696d7f34-174f-46c7-9a78-df7f9ecc76af', '6ce06581-8222-48b7-8e63-9765ef6e700a', '1965b66f-2040-40c6-ab27-64548d2f4e18', '2b85aa28-4122-4fb9-bf37-5850d1ec3fa8', '84b36732-c63e-4024-8ba3-95fd93378fc7', '76a5217e-4cdd-4e72-82a9-27c9fb44b429', 'a6d0a0df-bad8-44a0-b97d-49d6a0d2b3bc', '737acb6d-a305-4a6e-a6f5-0cbc6c6dd968', '4b3791c1-6685-4354-91db-9a9333179fcc', '1c844448-3ea5-48c4-a815-f03f9b78f553', '24cbc1d6-ce33-4b09-950e-a3418e91f20b', 'e3dccba0-0605-49bc-a15a-e9c697e258ab');
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a604dec63$884ef19b-385e-4926-870c-b305fb0fad8a$a604dec63$::uuid, $ae0a016b9$focus_fox/pyq_answers/dbms/es24-5b-2bbcd1dc7d$ae0a016b9$, $a8a132461$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679379/focus_fox/pyq_answers/dbms/es24-5b-2bbcd1dc7d.png$a8a132461$, $a5287f8f6$ER diagram: hospital management (double line = total participation of PATIENT in Registers)$a5287f8f6$, 1600, 1000, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8bbeb58d$58768f98-4bd4-4ae4-bb61-db49b1cf6a88$a8bbeb58d$::uuid, $a7f804a38$focus_fox/pyq_answers/dbms/es25-2b-d2e4ee87ad$a7f804a38$, $a5a2bc8b9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679393/focus_fox/pyq_answers/dbms/es25-2b-d2e4ee87ad.png$a5a2bc8b9$, $aaa4c9e24$Types of integrity constraints$aaa4c9e24$, 1400, 300, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3850b861$c058ae26-8356-4da0-87ad-df9228ddfecc$a3850b861$::uuid, $a0dd181d5$focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93$a0dd181d5$, $a0f1530cb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png$a0f1530cb$, $afd705b2c$Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)$afd705b2c$, 1600, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a58647078$b3acb58d-3bc7-4042-948b-d8d2a5088454$a58647078$::uuid, $a63d42b6f$focus_fox/pyq_answers/dbms/mid24-4-7b0bc7ac73$a63d42b6f$, $a560c647b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730742/focus_fox/pyq_answers/dbms/mid24-4-7b0bc7ac73.png$a560c647b$, $a95be61e1$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$a95be61e1$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a10f766af$698511d4-0d3b-4fba-98ee-0bb6863e5832$a10f766af$::uuid, $a6e8e14dd$focus_fox/pyq_answers/dbms/698511d4-1$a6e8e14dd$, $a91418253$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679301/focus_fox/pyq_answers/dbms/698511d4-1.png$a91418253$, $a78f845ae$Entity set EMPLOYEE with the multivalued attribute phone_no$a78f845ae$, 1000, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a804f1be2$a45b9495-a1f1-4ff9-96b5-5d56449c087a$a804f1be2$::uuid, $a046af15b$focus_fox/pyq_answers/dbms/a45b9495-1$a046af15b$, $a979fcab2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679309/focus_fox/pyq_answers/dbms/a45b9495-1.png$a979fcab2$, $a2cf8a650$Chen notation: composite attribute name, multivalued attribute phone, composite key {course_id, sec_no}$a2cf8a650$, 1300, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad3f25560$60f1c7f4-032b-476d-9643-04fbc1497ebb$ad3f25560$::uuid, $af4f7e858$focus_fox/pyq_answers/dbms/rdb23-2a-cafec35f4a$af4f7e858$, $a020096cd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679464/focus_fox/pyq_answers/dbms/rdb23-2a-cafec35f4a.png$a020096cd$, $afe8de5f4$ER diagram: organizations, annual fests, persons (Employee / Student / Staff), events and rewards. Notation: rectangle = entity (attributes listed, underlined = key, {a} = multivalued, a() = derived), double rectangle = weak entity, diamond = relationship (double diamond = identifying), double line = total participation, 1/N/M = mapping cardinality.$afe8de5f4$, 2000, 1663, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acf274304$5385e4f5-de2e-4854-8c7d-1526f6a9d135$acf274304$::uuid, $a7bc99889$focus_fox/pyq_answers/dbms/5385e4f5-1$a7bc99889$, $ab4467574$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679296/focus_fox/pyq_answers/dbms/5385e4f5-1.png$ab4467574$, $a26552c97$After inserting 72: root (35 72), leaves (7 15 22 27) (45 56) (76 87)$a26552c97$, 1100, 313, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae995d2b1$5385e4f5-de2e-4854-8c7d-1526f6a9d135$ae995d2b1$::uuid, $a93fb1d02$focus_fox/pyq_answers/dbms/5385e4f5-2$a93fb1d02$, $a08ab8f98$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679297/focus_fox/pyq_answers/dbms/5385e4f5-2.png$a08ab8f98$, $a82b978a5$Final B-tree of order 5 after all insertions$a82b978a5$, 1100, 313, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acc7f08ac$5385e4f5-de2e-4854-8c7d-1526f6a9d135$acc7f08ac$::uuid, $ad6d22fac$focus_fox/pyq_answers/dbms/5385e4f5-3$ad6d22fac$, $a34d18cee$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679299/focus_fox/pyq_answers/dbms/5385e4f5-3.png$a34d18cee$, $ab16d11ba$B-tree after deleting 76: the leaf merges with its sibling and 72 comes down$ab16d11ba$, 1100, 313, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5d5ae303$e1703584-11f5-4257-8726-fb4c0e45eca1$a5d5ae303$::uuid, $a3ae6efc2$focus_fox/pyq_answers/dbms/e1703584-1$a3ae6efc2$, $aa3574d4a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730700/focus_fox/pyq_answers/dbms/e1703584-1.png$aa3574d4a$, $ab04ec0c6$Precedence graph: edges in both directions form a cycle$ab04ec0c6$, 1050, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a350b19de$d445a668-23cf-452b-abd6-50caadc2005a$a350b19de$::uuid, $aa38f19a0$focus_fox/pyq_answers/dbms/mid25-1c-f60aca1072$aa38f19a0$, $a6ac34fe4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679442/focus_fox/pyq_answers/dbms/mid25-1c-f60aca1072.png$a6ac34fe4$, $a4966b27f$Recursive (unary) relationship: Employee plays two roles in Supervises$a4966b27f$, 1300, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9c6be154$9473b846-f4f5-44a7-b001-2340b2f35774$a9c6be154$::uuid, $abf68b13c$focus_fox/pyq_answers/dbms/pred-22-d01d3584b9$abf68b13c$, $a0ae502c1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730748/focus_fox/pyq_answers/dbms/pred-22-d01d3584b9.png$a0ae502c1$, $a07a03cc9$A record may have only one parent in the hierarchical model but several owners in the network model.$a07a03cc9$, 1500, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($adb6875ba$ce85c7ec-3dc3-489e-857c-8736f7cd62b4$adb6875ba$::uuid, $aa0469f4b$focus_fox/pyq_answers/dbms/es23-1c-cd4ce15490$aa0469f4b$, $aab10fa43$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679366/focus_fox/pyq_answers/dbms/es23-1c-cd4ce15490.png$aab10fa43$, $ab85dbfe4$The aggregate (EMPLOYEE–WORKS_FOR–PROJECT, dashed box) participates in REQUIRE with MACHINERY$ab85dbfe4$, 1300, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a310293a9$7ae02118-bb38-4cef-b19e-990d18e76b5a$a310293a9$::uuid, $afdc70a32$focus_fox/pyq_answers/dbms/mid19-2-7b0bc7ac73$afdc70a32$, $aeebf4c72$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730738/focus_fox/pyq_answers/dbms/mid19-2-7b0bc7ac73.png$aeebf4c72$, $a7f3ef02a$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$a7f3ef02a$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4983cb3b$c17c4c53-b4d7-45d9-86a6-1fbf5d42bc64$a4983cb3b$::uuid, $af6e24f82$focus_fox/pyq_answers/dbms/mid19-4-3092c1f751$af6e24f82$, $addc9c831$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679416/focus_fox/pyq_answers/dbms/mid19-4-3092c1f751.png$addc9c831$, $ac0e96c49$ER diagram: hospital (double line = total participation; underlined = key)$ac0e96c49$, 1900, 1100, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a25037f7c$e14a578f-cf67-4ecf-a0a1-4fd2cf927a87$a25037f7c$::uuid, $a6ed2cba4$focus_fox/pyq_answers/dbms/mid23a-1e-18406dedcb$a6ed2cba4$, $a1914f7b8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679426/focus_fox/pyq_answers/dbms/mid23a-1e-18406dedcb.png$a1914f7b8$, $af43bfeba$Left: disjoint specialization (an employee is salaried OR hourly). Right: overlapping (a person can be both student and employee)$af43bfeba$, 1550, 550, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af780a2a4$def2198f-ea78-4ec1-8ee6-08269c0a730f$af780a2a4$::uuid, $a05a182a7$focus_fox/pyq_answers/dbms/mid20-5a-7a0134f4cc$a05a182a7$, $a44201812$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679418/focus_fox/pyq_answers/dbms/mid20-5a-7a0134f4cc.png$a44201812$, $ae63d16c1$ER diagram: university (students, courses, lecturers, cabins, subjects, salary history)$ae63d16c1$, 2000, 1575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a80d29cf6$48f841fa-e8f0-484a-9270-1507d5b0d761$a80d29cf6$::uuid, $ab839ae0b$focus_fox/pyq_answers/dbms/es24-3a-6010bb4823$ab839ae0b$, $a23fdbbad$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730724/focus_fox/pyq_answers/dbms/es24-3a-6010bb4823.png$a23fdbbad$, $ad4da955b$Precedence graph of schedule (a): no cycle$ad4da955b$, 750, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afe44448d$48f841fa-e8f0-484a-9270-1507d5b0d761$afe44448d$::uuid, $ae795941a$focus_fox/pyq_answers/dbms/es24-3a-79141c7d27$ae795941a$, $afbd13650$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730726/focus_fox/pyq_answers/dbms/es24-3a-79141c7d27.png$afbd13650$, $a786dc5c8$Precedence graph of schedule (b): no cycle$a786dc5c8$, 900, 350, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0909c056$c4746e3b-9d71-4d36-967f-0f8f4da1d8f5$a0909c056$::uuid, $aa85ab0d6$focus_fox/pyq_answers/dbms/rdb22s2-11a-29b7cf61fe$aa85ab0d6$, $affeb81b0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730750/focus_fox/pyq_answers/dbms/rdb22s2-11a-29b7cf61fe.png$affeb81b0$, $a04ee1f01$Cycle T1 → T2 → T1: S is not conflict serializable$a04ee1f01$, 800, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7ae11ba1$84f1cf48-6e5d-45a3-a40a-88dc95013d90$a7ae11ba1$::uuid, $a868aecc1$focus_fox/pyq_answers/dbms/rdb22s2-11b-fe6ccfc0ce$a868aecc1$, $af3ed1899$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730752/focus_fox/pyq_answers/dbms/rdb22s2-11b-fe6ccfc0ce.png$af3ed1899$, $aa08051ed$Labelled precedence graph (all edges label 0, i.e. compulsory): cycle T1 ⇄ T3, so S is not view serializable$aa08051ed$, 1300, 525, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a40256e51$84f1cf48-6e5d-45a3-a40a-88dc95013d90$a40256e51$::uuid, $a2fc10be3$focus_fox/pyq_answers/dbms/rdb22s2-11c-a761955847$a2fc10be3$, $ab7da2e7b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730753/focus_fox/pyq_answers/dbms/rdb22s2-11c-a761955847.png$ab7da2e7b$, $ac2d7b8b6$Wait-for graph: cycle T1 → T2 → T1 means deadlock$ac2d7b8b6$, 800, 300, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a24d5de1a$c118be43-aa16-43aa-8629-ade07dcfad8d$a24d5de1a$::uuid, $ae637eb26$focus_fox/pyq_answers/dbms/rdb22s3-11a-95816cb223$ae637eb26$, $ad2d740a8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730757/focus_fox/pyq_answers/dbms/rdb22s3-11a-95816cb223.png$ad2d740a8$, $a8efad1d6$(a) acyclic (T2→T4 is on Y, all other edges on X): conflict serializable, serial order T2 → T3 → T1 → T4$a8efad1d6$, 1225, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6fe36aec$c118be43-aa16-43aa-8629-ade07dcfad8d$a6fe36aec$::uuid, $af27abf4d$focus_fox/pyq_answers/dbms/rdb22s3-11a-44db21bcfe$af27abf4d$, $a5499749d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730755/focus_fox/pyq_answers/dbms/rdb22s3-11a-44db21bcfe.png$a5499749d$, $a105db449$(b) acyclic: conflict serializable (hence view serializable), order T1 → T2 → T3$a105db449$, 800, 475, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6b19c626$97b371d9-3f41-4223-b8e7-807a2c20e526$a6b19c626$::uuid, $afd6faa13$focus_fox/pyq_answers/dbms/97b371d9-1$afd6faa13$, $af9a10278$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730698/focus_fox/pyq_answers/dbms/97b371d9-1.png$af9a10278$, $a9e4af800$Primary (sparse) index on the ordering key roll, and secondary (dense) index on the non-ordering field name$a9e4af800$, 1300, 563, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa5248a7f$b70e4527-ba28-4505-b4a8-f2bce22e1a14$aa5248a7f$::uuid, $af6c37bf1$focus_fox/pyq_answers/dbms/b70e4527-1$af6c37bf1$, $af22ce65f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679313/focus_fox/pyq_answers/dbms/b70e4527-1.png$af22ce65f$, $ad64a21a9$Final B+ tree of order 3 (height 3); dashed arrows = leaf chain$ad64a21a9$, 1100, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9c76b4d1$8f5ed258-a074-465f-a592-1649aa287467$a9c76b4d1$::uuid, $aa2bb0548$focus_fox/pyq_answers/dbms/8f5ed258-1$aa2bb0548$, $a64c43d8b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679306/focus_fox/pyq_answers/dbms/8f5ed258-1.png$a64c43d8b$, $a24f28d47$Final B+ tree of order 4 (height 2); dashed arrows = leaf chain$a24f28d47$, 1225, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3031ecb6$0822b691-3b89-43c7-b133-175f2b81246b$a3031ecb6$::uuid, $a28ebef94$focus_fox/pyq_answers/dbms/0822b691-1$a28ebef94$, $aa13aa460$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679290/focus_fox/pyq_answers/dbms/0822b691-1.png$aa13aa460$, $ab464f113$ER diagram of the company database: Chen notation, double line = total participation, double rectangle / double diamond = weak entity / identifying relationship, dashed underline = partial key, {} = multivalued$ab464f113$, 1500, 1300, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afbff7960$6d2f5df7-53b2-489c-bcd8-69d60241adde$afbff7960$::uuid, $af200c6f8$focus_fox/pyq_answers/dbms/6d2f5df7-1$af200c6f8$, $a8103f6d8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679303/focus_fox/pyq_answers/dbms/6d2f5df7-1.png$a8103f6d8$, $a17d6dab0$ER diagram for institutions, cultural events, sessions, awards and persons (Employee / Student / Staff). Entity boxes list attributes, underlined = key, dashed underline = partial key, double rectangle / double diamond = weak entity / identifying relationship, double line = total participation$a17d6dab0$, 1675, 1500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0bebb55e$ac81f392-a5c3-471b-b0d8-aac0180dbe48$a0bebb55e$::uuid, $ad77053a5$focus_fox/pyq_answers/dbms/ac81f392-1$ad77053a5$, $a4551252d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679311/focus_fox/pyq_answers/dbms/ac81f392-1.png$a4551252d$, $ad9574159$ER diagram of the flight database: Chen notation, entity boxes list attributes, underlined = key, double line = total participation$ad9574159$, 1400, 1125, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9ec8ee34$8c05709c-73f8-407a-b802-8e464c9cd1dc$a9ec8ee34$::uuid, $acceb8c71$focus_fox/pyq_answers/dbms/es24-6a-46f830345c$acceb8c71$, $a8cecf2ea$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730730/focus_fox/pyq_answers/dbms/es24-6a-46f830345c.png$a8cecf2ea$, $ac7835f54$Three-level index, fan-out 64$ac7835f54$, 1300, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a084558e2$2c94a164-35f7-4f0c-9ef1-307166e0b606$a084558e2$::uuid, $a89b1e358$focus_fox/pyq_answers/dbms/ea22-2a-286060b994$a89b1e358$, $a45d9bcff$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730702/focus_fox/pyq_answers/dbms/ea22-2a-286060b994.png$a45d9bcff$, $acd94ddea$Main responsibilities of the DBA$acd94ddea$, 1300, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac9f31519$d6e5049f-0de1-4846-856f-14273c520583$ac9f31519$::uuid, $aba882762$focus_fox/pyq_answers/dbms/ea22-2b-22785529c7$aba882762$, $afd209343$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730703/focus_fox/pyq_answers/dbms/ea22-2b-22785529c7.png$afd209343$, $a541d1821$Recursive 1:N relationship SUPERVISES on EMPLOYEE with role names (arrow towards the supervisor role)$a541d1821$, 1175, 513, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a741e9781$22bcf472-d451-4827-a620-46d78f8d520a$a741e9781$::uuid, $ad26edb20$focus_fox/pyq_answers/dbms/ea22-3b-8a363719f8$ad26edb20$, $a2159a388$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679326/focus_fox/pyq_answers/dbms/ea22-3b-8a363719f8.png$a2159a388$, $a34f2fdb7$Music database: double lines = total participation; PLAYBACK is a weak entity identified by TRACK (partial key played_at, dashed underline)$a34f2fdb7$, 1775, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad3d194ce$0f4f2387-634b-451b-82ab-e0a31a57ce43$ad3d194ce$::uuid, $a86ad5099$focus_fox/pyq_answers/dbms/ea22-5a-b3b3989580$a86ad5099$, $a5fb98898$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730705/focus_fox/pyq_answers/dbms/ea22-5a-b3b3989580.png$a5fb98898$, $a7d2815f2$Number of locks held under 2PL$a7d2815f2$, 1050, 400, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1d8c5369$78cf896b-8ada-4b34-816c-5e56da3051d7$a1d8c5369$::uuid, $a198cfbf0$focus_fox/pyq_answers/dbms/ea24-6b-a094849ad7$a198cfbf0$, $a9bb06f9d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679350/focus_fox/pyq_answers/dbms/ea24-6b-a094849ad7.png$a9bb06f9d$, $a3ab1458b$After inserting 10, 3, 8, 20: one leaf (= root) holding the maximum 4 keys$a3ab1458b$, 500, 325, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8cd80e3f$78cf896b-8ada-4b34-816c-5e56da3051d7$a8cd80e3f$::uuid, $aff021705$focus_fox/pyq_answers/dbms/ea24-6b-82f67fe211$aff021705$, $a601e44ef$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679349/focus_fox/pyq_answers/dbms/ea24-6b-82f67fe211.png$a601e44ef$, $ab88c53af$Insert 30: leaf (3,8,10,20,30) overflows, split 3 | 2 (left-biased), 20 copied up to a new root$ab88c53af$, 535, 325, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4152c058$78cf896b-8ada-4b34-816c-5e56da3051d7$a4152c058$::uuid, $a24aa6170$focus_fox/pyq_answers/dbms/ea24-6b-df3e52c0dd$a24aa6170$, $a30aa4f13$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679352/focus_fox/pyq_answers/dbms/ea24-6b-df3e52c0dd.png$a30aa4f13$, $a05380ece$Insert 5: leaf (3,5,8,10,15) overflows, split (3,5,8) | (10,15), 10 copied up$a05380ece$, 820, 325, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af2ec7dc8$78cf896b-8ada-4b34-816c-5e56da3051d7$af2ec7dc8$::uuid, $a38218242$focus_fox/pyq_answers/dbms/ea24-6b-e934ae379a$a38218242$, $a8df8b97d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679354/focus_fox/pyq_answers/dbms/ea24-6b-e934ae379a.png$a8df8b97d$, $a9ea3df3f$Insert 11: leaf (10,11,12,13,15) overflows, split (10,11,12) | (13,15), 13 copied up. Final B+ tree$a9ea3df3f$, 1180, 325, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9a1d40b2$e2463e69-08db-46ca-bbe6-464e20d5ee90$a9a1d40b2$::uuid, $a95e36833$focus_fox/pyq_answers/dbms/ea22-8a-a1a9600602$a95e36833$, $a799efec2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730707/focus_fox/pyq_answers/dbms/ea22-8a-a1a9600602.png$a799efec2$, $ae56a8e60$Precedence graph of S: every edge goes Ti → Tj with i < j, so there is no cycle$ae56a8e60$, 1000, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a54c0f0e4$fa445058-be50-4505-b5dd-de1151c81be3$a54c0f0e4$::uuid, $a9ceb844c$focus_fox/pyq_answers/dbms/fa445058-1$a9ceb844c$, $a7b5df9eb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679412/focus_fox/pyq_answers/dbms/fa445058-1.png$a7b5df9eb$, $abae59ae6$Real-estate ER diagram: double line = total participation; d = disjoint specialization$abae59ae6$, 1350, 975, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1e2ba44e$e39a4252-bba2-4885-ae2b-5b9e0faa3abb$a1e2ba44e$::uuid, $afc55d2a5$focus_fox/pyq_answers/dbms/e39a4252-1$afc55d2a5$, $a1c6b74f0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679319/focus_fox/pyq_answers/dbms/e39a4252-1.png$a1c6b74f0$, $a8a673498$University ER diagram: relationships, cardinalities and participation (double line = total)$a8a673498$, 1300, 1113, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a15cda0c8$e39a4252-bba2-4885-ae2b-5b9e0faa3abb$a15cda0c8$::uuid, $ac0b1e868$focus_fox/pyq_answers/dbms/e39a4252-2$ac0b1e868$, $ad0897e88$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679321/focus_fox/pyq_answers/dbms/e39a4252-2.png$ad0897e88$, $aed0bdbd5$Attributes of the four entity sets (key attributes underlined)$aed0bdbd5$, 1300, 750, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a252f817d$748fd188-2d80-4efe-90ef-d2e05f46ab92$a252f817d$::uuid, $a0a0714e4$focus_fox/pyq_answers/dbms/mid25-3-7b0bc7ac73$a0a0714e4$, $a86224e3e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730746/focus_fox/pyq_answers/dbms/mid25-3-7b0bc7ac73.png$a86224e3e$, $ae92c5160$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$ae92c5160$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8a5048c1$489e71ef-1aca-44ea-8401-5a9ca1dd3046$a8a5048c1$::uuid, $ae0d5fd31$focus_fox/pyq_answers/dbms/ea23-3a-16028f67e0$ae0d5fd31$, $a9c6dc332$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730709/focus_fox/pyq_answers/dbms/ea23-3a-16028f67e0.png$a9c6dc332$, $a9cc8851e$Transaction states (Korth): active → partially committed → committed, or → failed → aborted$a9cc8851e$, 1400, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab23146aa$18f1af1f-60ee-4fcd-8ebd-816713b6d2c7$ab23146aa$::uuid, $a8a29adcd$focus_fox/pyq_answers/dbms/ea23-3b-79225a7044$a8a29adcd$, $af02b03bd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730711/focus_fox/pyq_answers/dbms/ea23-3b-79225a7044.png$af02b03bd$, $a496f4eeb$Precedence graph of S: no cycle$a496f4eeb$, 1350, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af3bd9e31$250ec14e-28b3-4413-9fb7-328f9ffcc82e$af3bd9e31$::uuid, $ad17c5a5f$focus_fox/pyq_answers/dbms/ea23-5b-2ce79023dc$ad17c5a5f$, $a7c9f5056$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730712/focus_fox/pyq_answers/dbms/ea23-5b-2ce79023dc.png$a7c9f5056$, $a13065094$Student(roll, name, dept_id, dept_name) violates 3NF$a13065094$, 1300, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a883c6668$eaf0d36b-7131-4dc1-9cfa-22a34819f9ba$a883c6668$::uuid, $a1f7ba154$focus_fox/pyq_answers/dbms/es23-6a-931bd4c6c1$a1f7ba154$, $a5ba430cb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730720/focus_fox/pyq_answers/dbms/es23-6a-931bd4c6c1.png$a5ba430cb$, $a4c864052$Wait-for graph has a cycle ⇒ deadlock$a4c864052$, 750, 225, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acf33ca21$27fadb23-ddc7-42e9-93fa-0ac086266ea7$acf33ca21$::uuid, $ace9feca3$focus_fox/pyq_answers/dbms/es23-6b-bc0dc5ad89$ace9feca3$, $ad7f52e2e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730722/focus_fox/pyq_answers/dbms/es23-6b-bc0dc5ad89.png$ad7f52e2e$, $a229d65dc$Precedence graph: T1→T2, T2→T3, T3→T4, T1→T4 (no cycle)$a229d65dc$, 1300, 400, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6b870552$ea8886e9-34e2-4f7a-a844-36e2cf7fa5cf$a6b870552$::uuid, $a325699f6$focus_fox/pyq_answers/dbms/ea23-6b-12d59da61f$a325699f6$, $ae9691fd9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679339/focus_fox/pyq_answers/dbms/ea23-6b-12d59da61f.png$ae9691fd9$, $a3ff2bba9$Car insurance ER diagram (double line = total participation, double rectangle/diamond = weak entity / identifying relationship, dashed underline = discriminator)$a3ff2bba9$, 1750, 1075, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a84518ac8$5ec30ac6-0b49-43bc-856c-1b2b555b33f4$a84518ac8$::uuid, $afc2ddab4$focus_fox/pyq_answers/dbms/es23-7a-4acbfeadb1$afc2ddab4$, $a6723a68b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679371/focus_fox/pyq_answers/dbms/es23-7a-4acbfeadb1.png$a6723a68b$, $aecea0df4$IPL ER diagram (Chen notation). Underlined = key, double oval = multivalued, dashed oval = derived, double line = total participation.$aecea0df4$, 2000, 1200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0d152bbc$d3f37633-ea6c-4172-8345-7ed464a69745$a0d152bbc$::uuid, $ac31eaa77$focus_fox/pyq_answers/dbms/ea23-7a-14d43efd7e$ac31eaa77$, $a053bf231$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679341/focus_fox/pyq_answers/dbms/ea23-7a-14d43efd7e.png$a053bf231$, $a7e5eed59$B+ tree (n = 4 pointers) after inserting 2, 3, 5, 7, 11, 17, 19, 23, 29, 31$a7e5eed59$, 1600, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac2637f3b$d3f37633-ea6c-4172-8345-7ed464a69745$ac2637f3b$::uuid, $a230c2802$focus_fox/pyq_answers/dbms/ea23-7a-cb0cd641fa$a230c2802$, $ad5de380f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679346/focus_fox/pyq_answers/dbms/ea23-7a-cb0cd641fa.png$ad5de380f$, $afe717200$After insert(9): leaf (5|7) has room, becomes (5|7|9); no split$afe717200$, 1600, 450, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a94effe83$d3f37633-ea6c-4172-8345-7ed464a69745$a94effe83$::uuid, $a0fa290c6$focus_fox/pyq_answers/dbms/ea23-7a-641d8bc1b9$a0fa290c6$, $a1784ad34$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679342/focus_fox/pyq_answers/dbms/ea23-7a-641d8bc1b9.png$a1784ad34$, $a762ef896$After insert(20): leaf (19|23) becomes (19|20|23); no split$a762ef896$, 1600, 450, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a285aca39$d3f37633-ea6c-4172-8345-7ed464a69745$a285aca39$::uuid, $ad5d689cf$focus_fox/pyq_answers/dbms/ea23-7a-7c6fdfaec5$ad5d689cf$, $a65c64475$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679344/focus_fox/pyq_answers/dbms/ea23-7a-7c6fdfaec5.png$a65c64475$, $ae56c3cbc$After delete(19): leaf keeps 2 keys (= minimum), no underflow; separator 19 in the root replaced by 20$ae56c3cbc$, 1600, 450, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a28fa4b6e$0597ed16-397c-4163-891d-6877793decb6$a28fa4b6e$::uuid, $a3ed7ae66$focus_fox/pyq_answers/dbms/es23-8a-74b6b4ae6a$a3ed7ae66$, $a947b2f01$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679372/focus_fox/pyq_answers/dbms/es23-8a-74b6b4ae6a.png$a947b2f01$, $a492f0760$Final B+ tree of order 3 (left-biased splits); dashed arrows = leaf chain$a492f0760$, 1500, 513, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a99c7959e$e37e5b35-2376-4a9b-82d1-a3fb654af9b5$a99c7959e$::uuid, $ad25e4656$focus_fox/pyq_answers/dbms/mid23a-1b-a25aefa661$ad25e4656$, $ab84a061a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679425/focus_fox/pyq_answers/dbms/mid23a-1b-a25aefa661.png$ab84a061a$, $a23c9f6be$M:N relationship Order with a multivalued attribute cust_contact (double ellipse)$a23c9f6be$, 1500, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aec71835c$1ca30ceb-e9c4-4aab-ad93-ff2defd5a4f4$aec71835c$::uuid, $a2f330a43$focus_fox/pyq_answers/dbms/mid23a-2a-40d15e2b86$a2f330a43$, $a51e13cea$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679428/focus_fox/pyq_answers/dbms/mid23a-2a-40d15e2b86.png$a51e13cea$, $af748b99e$ER diagram: book clubs$af748b99e$, 2050, 1250, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab46054bc$45bfcf54-54f8-4ed7-8697-c4350cd500f4$ab46054bc$::uuid, $a59934f6f$focus_fox/pyq_answers/dbms/mid23-3a-7b0bc7ac73$a59934f6f$, $a8c9c3bb8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730740/focus_fox/pyq_answers/dbms/mid23-3a-7b0bc7ac73.png$a8c9c3bb8$, $a8ea86577$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$a8ea86577$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1f4ed074$67ac0af1-fd10-4031-a7b8-f42cd08c94b6$a1f4ed074$::uuid, $a8339d6e9$focus_fox/pyq_answers/dbms/mid23a-4a-f927a989e4$a8339d6e9$, $ae32d7b48$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679431/focus_fox/pyq_answers/dbms/mid23a-4a-f927a989e4.png$ae32d7b48$, $a4d82f599$EER diagram: university (attribute-defined, disjoint specialization of Staff on job_type)$a4d82f599$, 2200, 1750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9003210d$71864176-4cd0-4018-b4f9-fd2ea8f1b379$a9003210d$::uuid, $a0b3ae842$focus_fox/pyq_answers/dbms/mid23-5a-5152802631$a0b3ae842$, $aa472bbfa$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679423/focus_fox/pyq_answers/dbms/mid23-5a-5152802631.png$aa472bbfa$, $ae79d4dcf$ER diagram: conference review database (2..4 = each paper has between 2 and 4 reviewers)$ae79d4dcf$, 2050, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a60fe593f$a3cb9bf4-3e4b-434b-920e-1508596dcf4b$a60fe593f$::uuid, $abd9fe3e4$focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93$abd9fe3e4$, $a534337d0$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png$a534337d0$, $aaab679c1$Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)$aaab679c1$, 1600, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa66ec8eb$a8166ec5-37da-48e6-aec7-fa54f8a717fc$aa66ec8eb$::uuid, $ae5256eb7$focus_fox/pyq_answers/dbms/es24-3b-88286b602b$ae5256eb7$, $aab3951e6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730727/focus_fox/pyq_answers/dbms/es24-3b-88286b602b.png$aab3951e6$, $ac46c9cca$Two phases of a 2PL transaction$ac46c9cca$, 900, 325, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($affc99a67$92ee6b1b-75f4-4332-bb42-3c12a323ce9b$affc99a67$::uuid, $a7d3e9dde$focus_fox/pyq_answers/dbms/ea24-5b-4b09e607fb$a7d3e9dde$, $a7ab1a24d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679348/focus_fox/pyq_answers/dbms/ea24-5b-4b09e607fb.png$a7ab1a24d$, $ab6c54f29$Shopping-mall ER diagram (Chen notation): double oval = multi-valued, dashed oval = derived, double line = total participation in the ISA$ab6c54f29$, 2250, 1188, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a79a192ef$e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d$a79a192ef$::uuid, $a3062d18c$focus_fox/pyq_answers/dbms/es24-6b-9bb177e7e5$a3062d18c$, $a7d84461e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679384/focus_fox/pyq_answers/dbms/es24-6b-9bb177e7e5.png$a7d84461e$, $a8faa5c2c$Hash index: key → hash function → bucket$a8faa5c2c$, 1150, 350, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af96f0170$e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d$af96f0170$::uuid, $a19657c9d$focus_fox/pyq_answers/dbms/es24-6b-971206ee23$a19657c9d$, $a8c80977d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730731/focus_fox/pyq_answers/dbms/es24-6b-971206ee23.png$a8c80977d$, $ad608344d$Tree-based (B+ tree) index$ad608344d$, 1150, 350, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9fc00ffd$2bee1f28-54a2-4a6b-b015-75f5179771a7$a9fc00ffd$::uuid, $a65ace75a$focus_fox/pyq_answers/dbms/mid24-1a-96edd7cf5d$a65ace75a$, $aa702b98a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679434/focus_fox/pyq_answers/dbms/mid24-1a-96edd7cf5d.png$aa702b98a$, $ac255056f$Strong entity Building, weak entity Apartment (double rectangle), identifying relationship Contains (double diamond); apt_no is the discriminator (dashed underline)$ac255056f$, 1500, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af5105d80$36cd6f48-bdfe-4d70-8876-a8b6e928ea8e$af5105d80$::uuid, $aa8b5d7d7$focus_fox/pyq_answers/dbms/mid24-1c-7cbab7e621$aa8b5d7d7$, $a6ee0acab$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679436/focus_fox/pyq_answers/dbms/mid24-1c-7cbab7e621.png$a6ee0acab$, $aa8f4b486$Descriptive attributes date and amount belong to the relationship Deposits, not to either entity$aa8f4b486$, 1500, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a670fb40b$fc1b489a-51ac-476c-b688-589c0ac038ec$a670fb40b$::uuid, $a47debea8$focus_fox/pyq_answers/dbms/mid24-3a-c0f5e55eee$a47debea8$, $ad9d98656$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679438/focus_fox/pyq_answers/dbms/mid24-3a-c0f5e55eee.png$ad9d98656$, $a75d7dd5c$ER diagram: soccer league (Substitutes is a ternary relationship with Player in two roles)$a75d7dd5c$, 2200, 1175, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad2be67bd$f92808d6-2616-4911-a840-2150b9bf7ed7$ad2be67bd$::uuid, $a8449fefd$focus_fox/pyq_answers/dbms/f92808d6-1$a8449fefd$, $a82199f1f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679410/focus_fox/pyq_answers/dbms/f92808d6-1.png$a82199f1f$, $ac7b65d69$ER diagram of the bank schema (double line = total participation; underlined = key)$ac7b65d69$, 1300, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a679ec88c$cd6f4664-cae1-4b28-9a65-3b336791d373$a679ec88c$::uuid, $a6b85172e$focus_fox/pyq_answers/dbms/es25-2a-3fb8520670$a6b85172e$, $a75a43e05$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679385/focus_fox/pyq_answers/dbms/es25-2a-3fb8520670.png$a75a43e05$, $a2857c920$After inserting 56: (10 23 25 34 56) overflows, median 25 moves up to a new root$a2857c920$, 900, 313, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3a16e15d$cd6f4664-cae1-4b28-9a65-3b336791d373$a3a16e15d$::uuid, $ae67b77c6$focus_fox/pyq_answers/dbms/es25-2a-f7e1b83bd8$ae67b77c6$, $a0cc0f46e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679390/focus_fox/pyq_answers/dbms/es25-2a-f7e1b83bd8.png$a0cc0f46e$, $acf4d20df$After inserting 84: (34 45 56 76 84) overflows, median 56 moves up$acf4d20df$, 1000, 313, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4d66a965$cd6f4664-cae1-4b28-9a65-3b336791d373$a4d66a965$::uuid, $a39718a1b$focus_fox/pyq_answers/dbms/es25-2a-6a2f79b625$a39718a1b$, $a8eb504c9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679387/focus_fox/pyq_answers/dbms/es25-2a-6a2f79b625.png$a8eb504c9$, $a5d0a9910$Final B-tree of order 5 after all insertions$a5d0a9910$, 1100, 313, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a63bb19ed$cd6f4664-cae1-4b28-9a65-3b336791d373$a63bb19ed$::uuid, $a615a0b94$focus_fox/pyq_answers/dbms/es25-2a-face1f5dbd$a615a0b94$, $a8da916ac$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679392/focus_fox/pyq_answers/dbms/es25-2a-face1f5dbd.png$a8da916ac$, $a5443a8b9$After deleting 17$a5443a8b9$, 1100, 313, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aefd326f7$cd6f4664-cae1-4b28-9a65-3b336791d373$aefd326f7$::uuid, $a8b05ddaa$focus_fox/pyq_answers/dbms/es25-2a-8976b68263$a8b05ddaa$, $ab216755f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679389/focus_fox/pyq_answers/dbms/es25-2a-8976b68263.png$ab216755f$, $ae8918fbe$After deleting 10: borrow from the right sibling, 25 comes down, 34 goes up$ae8918fbe$, 1100, 313, 5) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afee9112b$bdb146d4-b503-4025-b01b-18399dac0a2d$afee9112b$::uuid, $a22616f42$focus_fox/pyq_answers/dbms/bdb146d4-1$a22616f42$, $ac3956f0d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679315/focus_fox/pyq_answers/dbms/bdb146d4-1.png$ac3956f0d$, $a55195ea0$ER diagram: M:N ASSIGNED_TO with relationship attribute BILL-RATE; double line = PROJECT's total participation$a55195ea0$, 1550, 625, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a51a9bd7b$6418fe52-9f3f-4e04-8d02-622b4e86df25$a51a9bd7b$::uuid, $a61017209$focus_fox/pyq_answers/dbms/ea25-4b-9a6b6da3a6$a61017209$, $aa3abf329$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730714/focus_fox/pyq_answers/dbms/ea25-4b-9a6b6da3a6.png$aa3abf329$, $a05371d26$Transaction state diagram$a05371d26$, 1400, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac81464fb$38738357-b057-4cff-8161-a606c8f0f2c9$ac81464fb$::uuid, $a8da9604a$focus_fox/pyq_answers/dbms/es25-5a-34425464e7$a8da9604a$, $a3cc57a62$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730733/focus_fox/pyq_answers/dbms/es25-5a-34425464e7.png$a3cc57a62$, $acddfbbd2$S1: edges T2→T1, T2→T3, T3→T1: no cycle$acddfbbd2$, 900, 438, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8f6bfd72$38738357-b057-4cff-8161-a606c8f0f2c9$a8f6bfd72$::uuid, $a325017f7$focus_fox/pyq_answers/dbms/es25-5a-a75c0b8148$a325017f7$, $a6b1ac9e7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730735/focus_fox/pyq_answers/dbms/es25-5a-a75c0b8148.png$a6b1ac9e7$, $a44cbb0b2$S2: cycle T1 → T2 → T1 (also T1 → T2 → T3 → T1)$a44cbb0b2$, 900, 438, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a950a4dea$54a48b41-f2c8-484d-a306-657436d725ee$a950a4dea$::uuid, $a6002ced6$focus_fox/pyq_answers/dbms/es25-6a-8710b45d44$a6002ced6$, $a0921bc71$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679399/focus_fox/pyq_answers/dbms/es25-6a-8710b45d44.png$a0921bc71$, $adc055d5c$ER diagram of the airport database (Chen notation; double line = total participation; underlined = key)$adc055d5c$, 1800, 1125, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4fbb0504$d8cb96f1-3bf9-409d-a229-9ded4de41317$a4fbb0504$::uuid, $a49e44543$focus_fox/pyq_answers/dbms/ea25-6a-355652532d$a49e44543$, $a3e010271$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730716/focus_fox/pyq_answers/dbms/ea25-6a-355652532d.png$a3e010271$, $aba9345c6$Precedence graph of S: acyclic$aba9345c6$, 750, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abc7c8f26$585349bc-ebbd-4be3-9883-77ea7a2e7e37$abc7c8f26$::uuid, $a7b68d049$focus_fox/pyq_answers/dbms/ea25-6b-6bc179fd50$a7b68d049$, $a6905757c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730717/focus_fox/pyq_answers/dbms/ea25-6b-6bc179fd50.png$a6905757c$, $ad9d5385f$Storage hierarchy$ad9d5385f$, 1400, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a29f20bf0$54f8d77a-30ab-4d82-9503-431ce660bbb0$a29f20bf0$::uuid, $a9380709d$focus_fox/pyq_answers/dbms/mid25-1d-929ece9a17$a9380709d$, $a6c538bc8$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730744/focus_fox/pyq_answers/dbms/mid25-1d-929ece9a17.png$a6c538bc8$, $aacef7838$Left: two-tier (client talks to the database server through ODBC/JDBC). Right: three-tier (client → application server → database server)$aacef7838$, 1550, 650, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aff629c9f$121a9726-2fc3-4edd-8df1-60b703b6daac$aff629c9f$::uuid, $a76a3bf68$focus_fox/pyq_answers/dbms/121a9726-1$a76a3bf68$, $ad6bc308f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679292/focus_fox/pyq_answers/dbms/121a9726-1.png$ad6bc308f$, $ac02104b4$Specialization of EMPLOYEE by job type (ISA triangle)$ac02104b4$, 1150, 625, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a59d7a1ae$44736e88-4d64-4b73-a1c4-3fc04b43f059$a59d7a1ae$::uuid, $ab6b6a0b4$focus_fox/pyq_answers/dbms/mid26-1b-7bc665ee13$ab6b6a0b4$, $a693bf160$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679451/focus_fox/pyq_answers/dbms/mid26-1b-7bc665ee13.png$a693bf160$, $a9db90d0f$Partial (single line, 0..*) and total (double line, 1..1) participation$a9db90d0f$, 1500, 300, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1e0078ed$65eb3d0c-f983-4ab9-a0ec-7eaf17e3daa1$a1e0078ed$::uuid, $afdfcb046$focus_fox/pyq_answers/dbms/mid25-2i-2b80b8574f$afdfcb046$, $af73f7850$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679446/focus_fox/pyq_answers/dbms/mid25-2i-2b80b8574f.png$af73f7850$, $adadd6121$ER diagram: educational institute (Child is a weak entity; child_name is its discriminator)$adadd6121$, 1900, 1063, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3fe7b8d3$64f52564-e6cd-4006-871f-9b3ec102a173$a3fe7b8d3$::uuid, $adb1b87b1$focus_fox/pyq_answers/dbms/rmid20-3a-97109e23f5$adb1b87b1$, $ae9627e71$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679466/focus_fox/pyq_answers/dbms/rmid20-3a-97109e23f5.png$ae9627e71$, $a1a59880f$ER diagram: university registrar (Course_Offering is weak, identified by Course + year, semester, sec_no)$a1a59880f$, 1900, 1200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7e61726d$ef57ba1c-7bbc-4dee-8bf1-aa802b687531$a7e61726d$::uuid, $aebc218e1$focus_fox/pyq_answers/dbms/ef57ba1c-1$aebc218e1$, $a7ad50776$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679361/focus_fox/pyq_answers/dbms/ef57ba1c-1.png$a7ad50776$, $a8efd78ec$Music items: one MUSIC_ITEM, separately priced CASSETTE and COMPACT_DISK versions, both stocked in warehouses$a8efd78ec$, 1300, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a975a7683$ef57ba1c-7bbc-4dee-8bf1-aa802b687531$a975a7683$::uuid, $a99ecd2ec$focus_fox/pyq_answers/dbms/ef57ba1c-2$a99ecd2ec$, $abc116f2d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679364/focus_fox/pyq_answers/dbms/ef57ba1c-2.png$abc116f2d$, $ab4053f33$Generalization: BOOK, CASSETTE and COMPACT_DISK ISA ITEM; baskets and warehouses relate to ITEM$ab4053f33$, 1300, 825, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a575ed0fe$f77b7050-3412-4d0a-8af0-6971d46d88e6$a575ed0fe$::uuid, $a926cac8f$focus_fox/pyq_answers/dbms/mid25-5b-5b7401ee80$a926cac8f$, $a486361b1$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679449/focus_fox/pyq_answers/dbms/mid25-5b-5b7401ee80.png$a486361b1$, $a85284780$Case (iii): X describes both A and B but is a key of neither: generalize into a superclass C that owns X$a85284780$, 1300, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a194362f0$d84eb592-02bc-41db-a4ea-0e01f2e1ef8c$a194362f0$::uuid, $ae97a195f$focus_fox/pyq_answers/dbms/es26-1b-1211b76ee3$ae97a195f$, $af0c59d8c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679401/focus_fox/pyq_answers/dbms/es26-1b-1211b76ee3.png$af0c59d8c$, $ad77c3261$Ternary relationship TAKES (Chen notation); its key = {roll, course_id, inst_id}$ad77c3261$, 1150, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1af70de6$56bfe369-f9ac-44c0-9d0b-81e2843f37c3$a1af70de6$::uuid, $a256c799e$focus_fox/pyq_answers/dbms/es26-2a-f3f7795036$a256c799e$, $a71cd0b8a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679402/focus_fox/pyq_answers/dbms/es26-2a-f3f7795036.png$a71cd0b8a$, $af154c36d$University ERD (Chen). Double lines = total participation; SECTION is weak (double rectangle, identifying relationship SEC_OF as double diamond, discriminator sec_id + semester + year)$af154c36d$, 1650, 775, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2b3dd295$8ef7a079-043f-4105-8057-36e1fa8e23ba$a2b3dd295$::uuid, $ae429eefe$focus_fox/pyq_answers/dbms/es26-5a-7c450434e6$ae429eefe$, $a95e2acfc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796730736/focus_fox/pyq_answers/dbms/es26-5a-7c450434e6.png$a95e2acfc$, $a1043acf1$Basic 2PL: number of locks held over time$a1043acf1$, 1150, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa68673d3$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$aa68673d3$::uuid, $a050ebe58$focus_fox/pyq_answers/dbms/es26-6b-84f7e08872$a050ebe58$, $a6f95d635$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679407/focus_fox/pyq_answers/dbms/es26-6b-84f7e08872.png$a6f95d635$, $aba8f00d7$After inserting 35 (first split)$aba8f00d7$, 750, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afdacc159$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$afdacc159$::uuid, $ab9ddf833$focus_fox/pyq_answers/dbms/es26-6b-98f3bb81b2$ab9ddf833$, $a00d9d563$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679408/focus_fox/pyq_answers/dbms/es26-6b-98f3bb81b2.png$a00d9d563$, $af833d07d$After inserting 55 (second split)$af833d07d$, 1050, 275, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af2bae7f1$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$af2bae7f1$::uuid, $a94f127cf$focus_fox/pyq_answers/dbms/es26-6b-4aa89ab343$a94f127cf$, $a66c36291$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679405/focus_fox/pyq_answers/dbms/es26-6b-4aa89ab343.png$a66c36291$, $a30966876$Final B+ tree of order 4 (height 2, dashed arrows = leaf chain)$a30966876$, 1350, 275, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa23bb763$84b36732-c63e-4024-8ba3-95fd93378fc7$aa23bb763$::uuid, $a404800f3$focus_fox/pyq_answers/dbms/84b36732-1$a404800f3$, $aff35477a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679304/focus_fox/pyq_answers/dbms/84b36732-1.png$aff35477a$, $a664c043e$Two relationship sets between the same pair of entity sets$a664c043e$, 1100, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2a68ade6$4b3791c1-6685-4354-91db-9a9333179fcc$a2a68ade6$::uuid, $abad87704$focus_fox/pyq_answers/dbms/4b3791c1-1$abad87704$, $a80d138e7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679294/focus_fox/pyq_answers/dbms/4b3791c1-1.png$a80d138e7$, $a5884fed0$COMPANY ER diagram (Chen): double lines = total participation, DEPENDENT is weak, Locations multivalued$a5884fed0$, 1400, 1250, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8ddead49$24cbc1d6-ce33-4b09-950e-a3418e91f20b$a8ddead49$::uuid, $ae7b000b5$focus_fox/pyq_answers/dbms/mid26-4-b40644b97d$ae7b000b5$, $a77c21419$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679453/focus_fox/pyq_answers/dbms/mid26-4-b40644b97d.png$a77c21419$, $a870198de$Tree of parent-child records, graph of owner-member sets, and flat tables linked by values$a870198de$, 1550, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad686b41f$e3dccba0-0605-49bc-a15a-e9c697e258ab$ad686b41f$::uuid, $a530d1d68$focus_fox/pyq_answers/dbms/rmid24-1d-87bff173a0$a530d1d68$, $a723a004c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679468/focus_fox/pyq_answers/dbms/rmid24-1d-87bff173a0.png$a723a004c$, $a961deab5$Attribute types: key (underlined), simple, composite (name), multivalued (double ellipse), derived (dashed)$a961deab5$, 1550, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
commit;
