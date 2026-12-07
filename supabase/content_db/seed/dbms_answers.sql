-- Seed: DBMS (CS20006) model answers. Generated; re-running it updates in place.
-- Content project hoihnpzdlivaoywrshmk. Apply after 20261208120000_create_question_answers.sql.
begin;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aadcd2e08$f281b919-03e2-4be3-b5f6-e411be066d2a$aadcd2e08$::uuid, $a1581b031$| Logical data independence | Physical data independence |
|---|---|
| Change the **conceptual** schema without changing external schemas / programs | Change the **internal** schema without changing the conceptual schema |
| Between external and conceptual levels (external/conceptual mapping) | Between conceptual and internal levels (conceptual/internal mapping) |
| e.g. add a column, add or split a table | e.g. add an index, change file organisation or storage device |
| Harder to achieve | Easier to achieve |$a1581b031$, $ad30bd21e$Data independence = schema change at one level without changing the next higher level.$ad30bd21e$, $ace98d447$[{"point": "Definitions with levels / mappings", "marks": 1}, {"point": "Examples and difficulty", "marks": 1}]$ace98d447$::jsonb, 2, $a288921f0$website$a288921f0$, $a73221acb$imp-s9$a73221acb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab38a906c$2c3bb88e-a8fc-4eca-a385-f273b9cf7e07$ab38a906c$::uuid, $aa5b6ac0f$The **query processor** converts a user's high-level query into low-level operations that the storage manager can execute, as efficiently as possible.

**Tasks / components**

1. **DDL interpreter**: interprets DDL statements and records the definitions (metadata) in the **data dictionary**.
2. **DML compiler (parsing and translation)**: checks the syntax of the query, verifies relation/attribute names against the data dictionary and translates it into a relational-algebra expression / evaluation plan.
3. **Query optimisation**: chooses the cheapest of the equivalent evaluation plans (using indexes and statistics).
4. **Embedded DML precompiler**: converts DML statements embedded in a host language (C, Java) into procedure calls.
5. **Query evaluation engine**: executes the chosen plan and returns the result.

```
SQL query → parser & translator → RA expression → optimizer → execution plan → evaluation engine → result
```$aa5b6ac0f$, $aa8a2a8d7$List at least four components with one line each; the parse → optimise → evaluate pipeline is what examiners look for.$aa8a2a8d7$, null, 2, $a0760f8a1$adapted$a0760f8a1$, $abe76af31$pred-14$abe76af31$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa5bbbca2$0f57dc0f-33fc-4c77-978c-eff7f25f1086$aa5bbbca2$::uuid, $ab1b17c8f$The WHERE clause becomes a **selection (σ)** and the SELECT list becomes a **projection (π)**; projection is applied last.

```
π ename, eno, phno, city ( σ eno = 5001 ∧ dno = 32 (EMPLOYEE) )
```

- σ<sub>eno = 5001 ∧ dno = 32</sub>(EMPLOYEE) keeps only the tuples satisfying both conditions (AND → ∧).
- π<sub>ename, eno, phno, city</sub> then keeps only the four required columns.

> **Note:** σ must be applied before π here, because dno is not in the projected list; projecting first would lose dno.$ab1b17c8f$, $a4f9bd558$Write σ inside π and use ∧ for AND; marks are lost if the projection is done first and dno disappears.$a4f9bd558$, null, 2, $a0741794e$written$a0741794e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a330981c0$2633b1de-63a1-4716-8e8a-0c14a5570fbd$a330981c0$::uuid, $a2bee3bad$**3 tables.**

- **E1**(<u>a1</u>, …) and **E2**(<u>b1</u>, …): one table per strong entity set (2 tables).
- **R1 (one-to-many)**: no table of its own; the primary key of the "one" side is added as a foreign key in the table of the "many" side (e.g. E2(<u>b1</u>, …, a1)).
- **R2 (many-to-many)**: always needs its own table R2(<u>a1, b1</u>) whose primary key is the combination of both keys (1 table).

```
E1 + E2 + R2  =  3 tables   (R1 is absorbed into the N-side table)
```$a2bee3bad$, $a3be69165$Only M:N relationships (and multivalued attributes) force an extra table; 1:1 and 1:N are absorbed as foreign keys. (A GATE question; the answer is 3.)$a3be69165$, null, 1, $a83149686$website$a83149686$, $a24f779e7$es25-1b$a24f779e7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a25d4a2e1$1e0d182d-df6f-47e1-8896-119d7d6b4987$a25d4a2e1$::uuid, $aecf95c9a$**True.** A **candidate key** is a **minimal super key** (uniquely identifies every tuple and no proper subset does). A relation can have several candidate keys; the designer **chooses one of them** as the **primary key** (it must also be NOT NULL). So every primary key is a candidate key, but not every candidate key is the primary key (the rest are **alternate keys**).

> **Example:** STUDENT(roll\_no, reg\_no, email, name): candidate keys {roll\_no}, {reg\_no}, {email}. Choose **roll\_no** as primary key → reg\_no and email become alternate keys. {roll\_no, name} is a super key but not a candidate key (not minimal), so it can never be the primary key.$aecf95c9a$, $a18037148$Say both directions: PK ⊆ candidate keys, but candidate key ⇏ primary key. One example table is enough.$a18037148$, null, 1, $ac776fa7c$website$ac776fa7c$, $a8428e817$ea24-1a$a8428e817$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4724d8e4$884ef19b-385e-4926-870c-b305fb0fad8a$a4724d8e4$::uuid, $a62e0416e$**Assumptions**: each doctor and each employee belongs to exactly one department; a patient registers in one department (registration date stored on the relationship); a doctor treats many patients and a patient may be treated by many doctors; a patient may make several payments (one per discharge); a patient may hold zero or more insurance policies and a policy covers one patient. Surrogate ids (doc\_id, emp\_id, pid, pay\_id) are added as keys.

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
```$a62e0416e$, $a9ea4218b$Registration "required for all patients" means total participation (double line) of PATIENT. The M:N Treats needs its own table with a composite key. State assumptions in two or three lines; any sensible ones are accepted.$a9ea4218b$, $a646530fd$[{"point": "Entities with attributes and primary keys", "marks": 2}, {"point": "Relationships with cardinality and participation", "marks": 1.5}, {"point": "Assumptions and primary / foreign keys identified", "marks": 1.5}]$a646530fd$::jsonb, 5, $a2e9d5e40$website$a2e9d5e40$, $a70d173cb$es24-5b$a70d173cb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae613cd7d$58768f98-4bd4-4ae4-bb61-db49b1cf6a88$ae613cd7d$::uuid, $aefc838f5$**Integrity constraints** are rules specified on the database schema that every legal database instance must satisfy. The DBMS checks them on every INSERT, UPDATE and DELETE and rejects (or repairs) changes that violate them, so the data stays accurate and consistent.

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
| UPDATE | all of them (on the changed attribute) |$aefc838f5$, $abf3d57de$Students often merge entity integrity (PK not NULL) and key constraint (uniqueness): write them separately. For referential integrity always say "FK is NULL or matches an existing PK".$abf3d57de$, $a7b2361b5$[{"point": "Definition of integrity constraint", "marks": 1}, {"point": "Domain constraint with example", "marks": 0.75}, {"point": "Key and entity integrity with example", "marks": 1.25}, {"point": "Referential integrity with example and delete options", "marks": 1.5}, {"point": "Check / general constraint with SQL example", "marks": 0.5}]$a7b2361b5$::jsonb, 5, $ae67809dc$website$ae67809dc$, $a232b9d1d$es25-2b$a232b9d1d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abbb6dfa3$042ee80b-27ae-4061-a56c-d7980e7089fe$abbb6dfa3$::uuid, $a4bbd55f4$- **Data redundancy and inconsistency**: the same data duplicated in many files, copies disagree after updates.
- **Difficulty in accessing data**: a new program is needed for every new query.
- **Data isolation**: data scattered in files of different formats.
- **Integrity problems**: constraints (balance >= 0) buried in program code, hard to add or change.
- **Atomicity problems**: a crash midway through a transfer leaves partial updates.
- **Concurrent-access anomalies**: no control over simultaneous updates.
- **Security problems**: hard to give each user access to only part of the data.$a4bbd55f4$, $af98f0dc1$Four or five of these with a word of explanation earn the full mark (Korth ch.1 list).$af98f0dc1$, null, 1, $ae69c31a7$website$ae69c31a7$, $ae6668086$es24-1c$ae6668086$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a771a1b87$27760b42-0dc2-47b8-ab1e-735cfa277b27$a771a1b87$::uuid, $aba8a217a$Schema: CUSTOMER(cust\_num, cust\_name, street, city), DEPOSIT(acc\_num, cust\_num, balance, branch\_name), LOAN(loan\_num, cust\_num, loan\_amt, branch\_name). CUSTOMER and LOAN (or DEPOSIT) share only **cust\_num**, so the natural join ⋈ joins on it.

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
Better (smaller intermediate result): π<sub>cust_name, loan_num, branch_name</sub>(CUSTOMER ⋈ σ<sub>branch_name = 'SBI, BBSR'</sub>(LOAN)).$aba8a217a$, $a23a0aa07$Use ρ for the renaming in (c) and set difference (−) for "but not having a loan" in (d); both operands of − must have the same attributes.$a23a0aa07$, $af5d14c35$[{"point": "(a) selection with both conditions", "marks": 1}, {"point": "(b) projection over selection", "marks": 1}, {"point": "(c) rename with ρ", "marks": 1}, {"point": "(d) set difference on cust_num", "marks": 1}, {"point": "(e) join, selection and projection", "marks": 1}]$af5d14c35$::jsonb, 5, $a06bd978c$written$a06bd978c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1b159f88$7ac68c4c-9e04-4004-9124-296f54fbca2d$a1b159f88$::uuid, $a6f39d440$### (a) Create the tables with key constraints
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

> **Note:** If the book must stay in the library catalogue, mark it as returned instead: UPDATE Book SET borrower\_id\_no = NULL WHERE book\_no = 2054;$a6f39d440$, $a68b4feac$Declare the foreign key from Book to Borrower and insert the parent row (Borrower) before the child row (Book). ALTER TABLE ... ADD is the expected syntax for (c).$a68b4feac$, $a79042fb9$[{"point": "(a) CREATE TABLE with PK, FK and NOT NULL", "marks": 1.5}, {"point": "(b) two INSERTs in the right order", "marks": 1}, {"point": "(c) ALTER TABLE ADD column", "marks": 0.5}, {"point": "(d) UPDATE books_issued", "marks": 1}, {"point": "(e) DELETE the issued record", "marks": 1}]$a79042fb9$::jsonb, 5, $afbbd1b38$written$afbbd1b38$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9b86b76$c058ae26-8356-4da0-87ad-df9228ddfecc$aa9b86b76$::uuid, $ad0549a11$**Specialization** is a **top-down** process: an entity set is divided into sub-groups (subclasses) that have their own extra attributes or relationships. **Generalization** is the **bottom-up** reverse: several entity sets with common features are combined into one higher-level entity set. Both are drawn with an **ISA** triangle, and the lower-level sets **inherit** all attributes and relationships of the higher-level set.

![Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png)

*Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)*

**Constraints**
- **Disjoint** (entity in at most one subclass) vs **overlapping** (in several).
- **Total** (every superclass entity is in some subclass, double line) vs **partial** (single line).
- **Condition-defined** (by an attribute value, e.g. type = 'savings') vs **user-defined** membership.

> **Example:** Car and Truck generalize to Vehicle(vehicle\_id, price); Vehicle specializes back into Car(max\_speed) and Truck(tonnage).$ad0549a11$, $a155e4c3d$State top-down vs bottom-up and inheritance, and draw an ISA triangle; mentioning the disjoint/total constraints earns the remaining marks.$a155e4c3d$, null, 2.5, $a90069ba2$adapted$a90069ba2$, $a5a681915$mid23a-5a$a5a681915$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaf3e7aa8$b3acb58d-3bc7-4042-948b-d8d2a5088454$aaf3e7aa8$::uuid, $a4a7876bf$**Data abstraction** hides storage complexity from users through three levels (ANSI/SPARC architecture). Each level is described by a schema, and the DBMS maps requests between levels.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679440/focus_fox/pyq_answers/dbms/mid24-4-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

| Level | Describes | Used by | Significance |
|---|---|---|---|
| **Physical / internal** | **How** data is stored: blocks, record formats, file organisation, indexes, hashing, compression | DBMS, system programmers, DBA tuning | Lets storage be optimised for speed and space |
| **Logical / conceptual** | **What** data is stored and how it is related: all relations, attributes, types, keys, constraints (one schema for the whole DB) | DBA, designers | Single integrated, consistent model of the enterprise; hides physical details |
| **View / external** | Only the part of the DB a user group needs (many views) | End users, application programs | Simplicity and security (hides other data, e.g. salary) |

> **Library example**: physical: Book records in a B+-tree file on ISBN; logical: Book(isbn, title, author\_id), Member(…), Issue(…); views: a member sees "my issued books", the librarian sees "overdue books with fines".

**Data independence** = the capacity to change the schema at one level without having to change the schema at the next higher level.

- **Physical data independence** (between internal and conceptual): change the internal schema, e.g. add an index, reorganise files, move to another disk, and only the conceptual/internal mapping changes; the conceptual schema and programs are untouched. Easier to achieve.
- **Logical data independence** (between conceptual and external): change the conceptual schema, e.g. add an attribute, add or split a relation, and only the external/conceptual mapping (view definitions) changes; existing views and programs keep working. Harder to achieve, because programs depend on the logical structure.$a4a7876bf$, $a32722a54$Data independence exists *between* levels; say clearly which mapping absorbs each change.$a32722a54$, $aa296a73b$[{"point": "Three-level diagram with mappings", "marks": 1.5}, {"point": "Significance of physical, logical and view levels", "marks": 1.5}, {"point": "Physical data independence explained with example", "marks": 1}, {"point": "Logical data independence explained with example", "marks": 1}]$aa296a73b$::jsonb, 5, $ab979883c$website$ab979883c$, $a78ab5689$mid24-4$a78ab5689$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad07006f6$949a85d3-1b4d-4d86-bb81-3bfa8466f871$ad07006f6$::uuid, $a6c1a5a91$A **data model** is a collection of conceptual tools for describing **data, relationships between data, data semantics and consistency constraints**. It gives the structure in which a database is designed and implemented.

| Category | Model | Structure |
|---|---|---|
| Conceptual (high level) | **Entity-Relationship** | Entities, attributes, relationships (ER diagram) |
| Representational | **Relational** | Tables of tuples linked by key values |
| Representational | **Hierarchical** | Records in a tree (one parent per child) |
| Representational | **Network** | Records in a graph of owner-member sets |
| Representational | **Object-oriented / object-relational** | Objects with attributes, methods, inheritance |
| Semi-structured | **XML / JSON** | Self-describing, schema may vary per item |
| Physical (low level) | Record formats, indexes, access paths | How data is stored on disk |

The relational model is the most widely used today because it is simple, declarative (SQL) and gives data independence.$a6c1a5a91$, $af8afc40a$Give the definition first, then name the models with one-line structures; a small table is enough for full marks.$af8afc40a$, null, 2, $a6c69fa05$adapted$a6c69fa05$, $adc0db234$pred-22$adc0db234$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab946cd5c$0478be89-c78f-4177-83ff-8bfdf876fbde$ab946cd5c$::uuid, $a2277f55c$**Justified (with the right reading).** For **2NF and 3NF** there is **always** a decomposition that is both **lossless-join and dependency-preserving**: the **3NF synthesis algorithm** (Bernstein) builds one relation for each FD of a **minimal cover** (plus one relation containing a candidate key), so every FD is checked inside a single relation. Since every 3NF relation is also in 2NF, the same holds for 2NF. **BCNF cannot guarantee this.**

> **Example:** R(A, B, C) with AB → C and C → B. Keys: AB, AC; B is prime, so R is already in **3NF** and both FDs are preserved. BCNF would force the split R1(C, B), R2(A, C), which loses AB → C (it can be checked only after a join).

> **Note:** An arbitrary, careless 3NF decomposition can still lose an FD; the guarantee is for the synthesis method, i.e. a dependency-preserving 3NF decomposition always exists.$a2277f55c$, $ab7487f43$Say "3NF synthesis always gives lossless + dependency-preserving, BCNF may not" and back it with the AB → C, C → B example.$ab7487f43$, null, 2, $ab24c850a$written$ab24c850a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adc5eaaed$31da556e-6a84-4f10-a87a-d5594dd62a95$adc5eaaed$::uuid, $a7aab4b12$A **NULL** is a special marker meaning that a value is **unknown, not applicable or missing**. It is **not** zero or an empty string.

**Importance**
- Lets a tuple be stored even when some values are not yet known (e.g. phone not given).
- Represents "not applicable" values (e.g. a student's spouse\_name).
- A **foreign key may be NULL** to show "no related tuple" (e.g. an employee not yet assigned a department).
- SQL treats it specially: comparisons with NULL give **UNKNOWN** (three-valued logic), it is tested with **IS NULL / IS NOT NULL**, and aggregates (SUM, AVG, COUNT(col)) ignore NULLs. A **primary key can never be NULL** (entity integrity).

> **Example:** EMP(eid, name, dno, commission): (101, 'Ravi', NULL, NULL) means Ravi's department is not yet assigned and commission does not apply. SELECT name FROM EMP WHERE dno IS NULL; finds him, but WHERE dno = NULL returns nothing.$a7aab4b12$, $a62018889$Give the three meanings of NULL and show IS NULL in an example; mention that the primary key cannot be NULL.$a62018889$, null, 2, $a5eedd962$written$a5eedd962$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac781a105$13a6ceb6-b255-4c82-9694-0841d516f18a$ac781a105$::uuid, $a952eef6d$| Database (system) analyst | Database administrator (DBA) |
|---|---|
| Studies the **requirements** of end users and the organisation | Has **central control** over the data and programs of the running DBMS |
| Identifies the data to be stored, designs the conceptual/logical schema and specifies transactions (canned queries) | Defines the schema and storage structure, grants/revokes **authorization**, monitors performance |
| Works mainly **before / during development** (analysis and design) | Works **after installation** (day-to-day operation and maintenance) |
| Interacts with users and application programmers | Handles **backup and recovery**, security, tuning, routine maintenance |
| e.g. writes the requirement spec and ER design of a library DB | e.g. creates users, indexes, schedules backups of the library DB |$a952eef6d$, $af9e65e8d$Contrast design/requirements (analyst) with control/administration (DBA); four rows in a table are enough.$af9e65e8d$, null, 2, $a50b8e9a5$written$a50b8e9a5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a692a20be$145cfc80-7b9f-4d48-8d65-6a30c88ea516$a692a20be$::uuid, $a7b5be96e$**Redundancy in tuples** (the same fact stored in many tuples, e.g. dept name and location repeated for every employee in EMP\_DEPT):
- **Wasted storage**.
- **Update anomaly**: changing a department's location requires updating every tuple; missing one creates inconsistency.
- **Insertion anomaly**: a new department with no employees cannot be stored (the key eid would be NULL).
- **Deletion anomaly**: deleting the last employee of a department loses the department's details.

**Many NULL values in tuples** (attributes that do not apply to most tuples):
- **Wasted storage** at the physical level.
- **Ambiguous meaning**: NULL may mean "not applicable", "unknown" or "exists but not recorded".
- **Problems in queries**: joins on NULL attributes do not match, and COUNT/SUM/AVG behave unexpectedly because NULLs are ignored.

Remedy: **normalise** (decompose) the relation, and move rarely applicable attributes into a separate relation.$a7b5be96e$, $ab15125f4$Name all three anomalies for redundancy, and storage + ambiguity + join/aggregate problems for NULLs (Navathe's informal design guidelines 2 and 3).$ab15125f4$, null, 2, $ac7fa6052$written$ac7fa6052$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8fad9ea4$7eac848e-565b-4109-960e-b3b373511d44$a8fad9ea4$::uuid, $a0c121357$A **super key** is any set of attributes that uniquely identifies tuples; a **candidate key** is a super key that is **minimal** (no proper subset is a super key). So a candidate key is by definition a super key, but a super key may contain extra attributes.

```
STUDENT(roll, name, phone):  {roll} is a candidate key and a super key.
{roll, name} is a super key (still unique) but NOT a candidate key, because its subset {roll} is already a super key.
```$a0c121357$, $a50106d9f$The key word is "minimal"; show one super key that is not minimal.$a50106d9f$, null, 1, $ac9765a51$website$ac9765a51$, $adccc8f33$es24-1e$adccc8f33$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aecc6f631$db88ea30-7e6c-4231-9b80-428b9bc64433$aecc6f631$::uuid, $a75149486$F = {A → BC, E → CF, B → E, CD → EF}. Start from {A, B} and keep adding right sides of FDs whose left side is already in the set.

```
{A, B}
A → BC     ⇒ {A, B, C}
B → E      ⇒ {A, B, C, E}
E → CF     ⇒ {A, B, C, E, F}
CD → EF    D ∉ set, not applicable
no further change
```

**{A, B}⁺ = {A, B, C, E, F}**

Since D is missing, {A, B} is **not** a super key of R (the candidate key is AD).$a75149486$, $af8523984$Show each step with the FD used; note that D never appears on a right side, so it can never enter the closure.$af8523984$, null, 2, $adbbf8f85$adapted$adbbf8f85$, $a276d8f2b$rdb21-11-v3$a276d8f2b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac360b147$0285884c-e7cf-47cc-82e7-a3c2c1e9886e$ac360b147$::uuid, $ae0ac2706$```
Minimum = 0        no tuple of A matches any tuple of B on the common attributes
Maximum = M × N    every tuple of A matches every tuple of B (all have the same common value),
                    or A and B have no common attribute (natural join = Cartesian product)
```

Special case: if the common attribute is a key of B and a NOT NULL foreign key in A, the result has exactly M tuples.$ae0ac2706$, null, null, 1, $a72a702a0$website$a72a702a0$, $a2baee118$ea22-1j$a2baee118$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa0486048$861f2ce3-f7ae-4bf1-9a8e-f24b50a59bc1$aa0486048$::uuid, $a0a5d77e0$**False.** A transaction enters the **partially committed** state after its **last statement** has executed, but its updates may still be only in main-memory buffers. It moves to **committed** only after the commit work succeeds (log records, including ⟨T commit⟩, are forced to stable storage and any final checks pass).

If a **failure** occurs in between (system crash, disk/log write failure, deferred integrity check or concurrency-control validation fails), the transaction goes to the **failed** state, is rolled back and becomes **aborted**.

```
active → partially committed → committed → terminated
               ↓
             failed → aborted
```

So from partially committed there are **two** possible exits, committed or failed.$a0a5d77e0$, $a1c3afbc7$Draw the state diagram and show the partially committed → failed edge; give one reason (crash before the commit log record is written).$a1c3afbc7$, null, 2, $a98a2b4be$adapted$a98a2b4be$, $af2cacd39$ea24-1j$af2cacd39$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae3d5844f$698511d4-0d3b-4fba-98ee-0bb6863e5832$ae3d5844f$::uuid, $afd665c86$A **multivalued attribute** can hold **more than one value** for the same entity (e.g. an employee may have several phone numbers). In an ER diagram it is drawn as a **double ellipse** and written {phone\_no}.

![Entity set EMPLOYEE with the multivalued attribute phone_no](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679301/focus_fox/pyq_answers/dbms/698511d4-1.png)

*Entity set EMPLOYEE with the multivalued attribute phone\_no*

**Translation to relations**: a multivalued attribute becomes a **separate relation** containing the key of the entity plus the attribute; the key of the new relation is both together.

```
EMPLOYEE(emp_id, name)                    PK: emp_id
EMP_PHONE(emp_id, phone_no)               PK: (emp_id, phone_no)
                                          FK: emp_id → EMPLOYEE
```$afd665c86$, $a8119b32d$Use the double ellipse and put the multivalued attribute in its own table with a composite key; leaving it in EMPLOYEE violates 1NF.$a8119b32d$, null, 2, $ab61363c2$written$ab61363c2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abe8b007b$e7996481-1977-4e4e-b0ce-9faa66294f5f$abe8b007b$::uuid, $a42e37885$| Serial schedule | Concurrent (non-serial) schedule |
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

In the concurrent schedule T<sub>2</sub> runs while T<sub>1</sub> is still active; it is equivalent to the serial order T<sub>1</sub> → T<sub>2</sub>, so it is serializable.$a42e37885$, $a84e8e29c$Give one serial and one interleaved schedule of the same two transactions and say that a concurrent schedule is correct only if serializable.$a84e8e29c$, null, 2, $a62c70f9d$written$a62c70f9d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9242219$bd87e946-d430-4d7e-a5fe-318f4dfb744d$aa9242219$::uuid, $abaaeb5ec$Let F = Faculty, De = Dean, Dp = Department, C = Chairperson, P = Professor, Rk = Rank, S = Student.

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

Every FD of Fc lies inside one relation ⇒ **dependency preserving**; R5 holds the key ⇒ **lossless join**; each relation has only FDs whose left side is a key ⇒ every relation is in **3NF** (in fact BCNF).$abaaeb5ec$, $aa07ae3ba$Find the minimal cover before grouping, and do not forget the extra relation holding the candidate key {Professor, Student}; without it the decomposition is not lossless.$aa07ae3ba$, $ab823de99$[{"point": "Minimal cover with extraneous / redundant FDs removed", "marks": 1.5}, {"point": "Candidate key {Professor, Student}", "marks": 1}, {"point": "Relations formed from the cover", "marks": 1.5}, {"point": "Key relation added; lossless and dependency preserving stated", "marks": 1}]$ab823de99$::jsonb, 5, $aaba408f7$written$aaba408f7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d39a96a$a45b9495-a1f1-4ff9-96b5-5d56449c087a$a6d39a96a$::uuid, $a0a40cfde$**Composite key**: a **key** made of **two or more attributes** that together identify an entity/tuple uniquely, while no single one of them does. It is a concept of **identification**.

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
```$a0a40cfde$, $a5c01e5ce$Draw all three in one ER diagram: underline every attribute of the composite key, branch the composite attribute into sub-ellipses, and use a double ellipse for the multivalued one.$a5c01e5ce$, $aa21b8f6a$[{"point": "Composite key vs composite attribute: definitions and differences", "marks": 2}, {"point": "ER notation for composite key, composite attribute and multivalued attribute", "marks": 1.5}, {"point": "Illustrative ER diagram / example with mapping", "marks": 1.5}]$aa21b8f6a$::jsonb, 5, $a18786a67$adapted$a18786a67$, $a12914e66$pred-01$a12914e66$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9e62bab5$60f1c7f4-032b-476d-9643-04fbc1497ebb$a9e62bab5$::uuid, $a21823bac$### (i) ER diagram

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
```$a21823bac$, $a6e7c3237$Reward is the weak entity (key = event\_id + reward\_name) and contact needs its own table. Map the ISA with one table per subclass holding the superclass key, and absorb every 1:N relationship as a foreign key.$a6e7c3237$, $a7ed81c85$[{"point": "Entities with keys, multivalued contact and specialization of Person", "marks": 2.5}, {"point": "Weak entity Reward and relationships with cardinality/participation, assumptions", "marks": 2.5}, {"point": "Entity, subclass and multivalued-attribute tables", "marks": 2}, {"point": "Relationship tables / FKs and weak entity table with correct keys", "marks": 3}]$a7ed81c85$::jsonb, 10, $a8cfba531$adapted$a8cfba531$, $a79e55c41$rdb23-2a$a79e55c41$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af4267610$15f43f50-322d-4a77-997c-aee3d971653f$af4267610$::uuid, $a4098cb24$F = {A → BC, AB → D, A → D, B → CE, C → E, B → C, A → DE}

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

Check: under Fc, {A}⁺ = ABCDE and {B}⁺ = BCE, so every original FD (A→BC, AB→D, A→D, B→CE, C→E, B→C, A→DE) is implied; Fc ≡ F.$a4098cb24$, $a4c92596f$Split the right sides first, remove extraneous left-side attributes (AB → D becomes A → D), then drop redundant FDs one at a time and finally merge A → B and A → D.$a4c92596f$, $ae101fde4$[{"point": "Right sides split into single attributes", "marks": 1}, {"point": "Extraneous B in AB → D found", "marks": 1}, {"point": "Redundant FDs A→C, A→E, B→E removed with closures", "marks": 2}, {"point": "Final canonical cover {A→BD, B→C, C→E}", "marks": 1}]$ae101fde4$::jsonb, 5, $a01587c3e$written$a01587c3e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab6ac2329$96075df1-ae59-4711-9fca-627af09db1e1$ab6ac2329$::uuid, $a63d068e2$A binary decomposition {R1, R2} is **lossless** iff (1) R1 ∪ R2 = R, (2) R1 ∩ R2 ≠ ∅, and (3) R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺ (the common attributes form a super key of one part).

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

> **Example:** Intuition: in R1 each (P,Q) pair has exactly one Z, so joining R2 back with R1 on (P,Q) attaches exactly one Z to each R2 tuple and creates no spurious tuples.$a63d068e2$, null, $ad3f2008a$[{"point": "Lossless-join condition stated", "marks": 1}, {"point": "Common attributes PQ and closure {P,Q}⁺ computed", "marks": 1}, {"point": "Conclusion: PQ → R1, lossless", "marks": 1}]$ad3f2008a$::jsonb, 3, $a5a132a0f$website$a5a132a0f$, $a98f13eeb$ea22-6a$a98f13eeb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ddcc70e$6235c99f-ab3a-44ad-a58e-746a685179be$a4ddcc70e$::uuid, $a12f66615$Employee(empno, name, office, age), Books(isbn, title, authors, publisher), Loan(empno, isbn, date). Books and Loan share only **isbn**.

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

> **Note:** If a book can have several authors stored in one column, use B.authors LIKE '%Korth%'. "date" is a reserved word in SQL, hence the quotes.$a12f66615$, $a56aed0b0$Write all four forms; in DRC the join is shown by reusing the same domain variable for isbn. Do not forget DISTINCT in SQL, since RA projection removes duplicates.$a56aed0b0$, $aac86efe1$[{"point": "Relational algebra", "marks": 1.25}, {"point": "Tuple relational calculus", "marks": 1.25}, {"point": "Domain relational calculus", "marks": 1.25}, {"point": "SQL", "marks": 1.25}]$aac86efe1$::jsonb, 5, $a7d017b64$written$a7d017b64$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0537651d$6e46dcbd-dfbb-4737-b740-93ecd63a6278$a0537651d$::uuid, $a9143eae3$Employee(empno, name, office, age), Books(isbn, title, authors, publisher), Loan(empno, isbn, date). Employee ⋈ Loan joins on **empno**, Loan ⋈ Books on **isbn**.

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

> **Note:** If "a Database book" means any book on databases, replace the title condition by title LIKE '%Database%'.$a9143eae3$, $a9709bffb$Join all three relations (Employee–Loan on empno, Loan–Books on isbn) and apply σ on Books before joining; in DRC reuse the variables e and i to express the joins.$a9709bffb$, $a03085729$[{"point": "Relational algebra", "marks": 1.25}, {"point": "Tuple relational calculus", "marks": 1.25}, {"point": "Domain relational calculus", "marks": 1.25}, {"point": "SQL", "marks": 1.25}]$a03085729$::jsonb, 5, $a79382118$written$a79382118$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7778dd8$5385e4f5-de2e-4854-8c7d-1526f6a9d135$ad7778dd8$::uuid, $a02f8f6b1$**Order m = 5** (maximum children per node):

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
```$a02f8f6b1$, $ae3c0e85c$In a B-tree the median moves up (it is not copied into a leaf). On underflow try borrowing first; here the sibling has only the minimum, so merge with the separator 72.$ae3c0e85c$, $a17e17011$[{"point": "Order 5 → max 4, min 2 keys, split rule", "marks": 0.5}, {"point": "Splits at 45, 72 and 20 shown", "marks": 1.5}, {"point": "Correct final tree [20 35 72] / [7 15] [22 27] [45 56] [76 87]", "marks": 1}, {"point": "Delete 76: underflow, merge with 72 → [20 35] / [7 15] [22 27] [45 56 72 87]", "marks": 2}]$a17e17011$::jsonb, 5, $acc067893$adapted$acc067893$, $a8a5fd8bd$es25-2a$a8a5fd8bd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a960da894$795d63b6-3bb1-45ec-bf32-c982a1afb8cc$a960da894$::uuid, $a5c58053a$An **index** is an auxiliary file of (search-key, pointer) entries that speeds up access to records. With Elmasri & Navathe terminology:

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

> **Note:** Silberschatz calls both primary and clustering indexes "primary (clustering) indexes" and the third kind a "secondary (non-clustering) index".$a5c58053a$, $a9bf56539$The key distinction is whether the data file is physically ordered on the indexed field and whether that field is unique; state sparse vs dense and that a file can have only one primary or clustering index.$a9bf56539$, $a507d930b$[{"point": "Primary index with example", "marks": 1.5}, {"point": "Clustering index with example", "marks": 1.5}, {"point": "Secondary index (dense) with example", "marks": 1.5}, {"point": "Comparison / at most one ordering index", "marks": 0.5}]$a507d930b$::jsonb, 5, $a23d4087f$adapted$a23d4087f$, $a9e3ee5dd$imp-s4$a9e3ee5dd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a85c8ecec$e1703584-11f5-4257-8726-fb4c0e45eca1$a85c8ecec$::uuid, $a9f1066a3$**Rules of conflict serializability**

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

![Precedence graph: edges in both directions form a cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679317/focus_fox/pyq_answers/dbms/e1703584-1.png)

*Precedence graph: edges in both directions form a cycle*

The graph has the cycle **T<sub>1</sub> → T<sub>2</sub> → T<sub>1</sub>**, so the schedule is **not conflict serializable** (it is equivalent to neither T<sub>1</sub>T<sub>2</sub> nor T<sub>2</sub>T<sub>1</sub>). It is a lost-update situation: T<sub>2</sub>'s write of A overwrites T<sub>1</sub>'s, and T<sub>1</sub>'s write of B overwrites T<sub>2</sub>'s.$a9f1066a3$, $afc4055eb$List every conflicting pair with its edge, then look for a cycle; one edge each way is enough to prove non-serializability.$afc4055eb$, $afad2caca$[{"point": "Conflict rules and precedence-graph test stated", "marks": 1.5}, {"point": "Conflicting pairs identified", "marks": 1.5}, {"point": "Precedence graph drawn", "marks": 1}, {"point": "Conclusion: cycle, not conflict serializable", "marks": 1}]$afad2caca$::jsonb, 5, $ada3a491e$written$ada3a491e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7e178f83$f7856d91-564e-4771-8e09-b59b1c9bfd5c$a7e178f83$::uuid, $a2d645563$Both are **log-based recovery** schemes; they differ in **when** the updates of a transaction reach the database on disk.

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
| Concurrency | Uncommitted data never on disk | Needs care (cascading rollback possible) |$a2d645563$, $a39cd8c06$Write the two log formats side by side and say redo-only vs undo/redo; examiners award most marks for the recovery actions after a crash.$a39cd8c06$, $a80b4972d$[{"point": "Deferred modification: idea, log record, redo-only recovery", "marks": 1.5}, {"point": "Immediate modification: idea, log record, undo/redo recovery", "marks": 1.5}, {"point": "Example log with crash recovery", "marks": 1.5}, {"point": "Comparison", "marks": 0.5}]$a80b4972d$::jsonb, 5, $a8d48996a$written$a8d48996a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4e5ec7d$c23dfcd9-a216-477f-ab7b-76d84839f0c4$ab4e5ec7d$::uuid, $a9c897ab7$Each transaction T<sub>i</sub> gets a unique **timestamp** TS(T<sub>i</sub>) when it starts (system clock or counter); older = smaller. The protocol ensures that conflicting operations execute in **timestamp order**, so the schedule is conflict-equivalent to the serial order of timestamps. For every data item Q the system keeps:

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

**Properties**: conflict serializable; **deadlock-free** (no transaction ever waits); but **starvation** is possible (long transactions restarted repeatedly) and schedules may be non-recoverable / cascading unless writes are deferred until commit (strict timestamp ordering). With Thomas' rule schedules are view serializable.$a9c897ab7$, $aee36d4c9$Make a small table of (operation, check, R-TS, W-TS) for each step: examiners award marks per step. The notes cover timestamps only briefly; this answer follows Silberschatz §18.5.$aee36d4c9$, $ad4f8aa2a$[{"point": "Timestamps, R-TS and W-TS defined", "marks": 1}, {"point": "Read and write rules", "marks": 1.5}, {"point": "Worked example", "marks": 1.25}, {"point": "Thomas' write rule and properties", "marks": 1.25}]$ad4f8aa2a$::jsonb, 5, $ac37edaac$website$ac37edaac$, $a91b00b17$imp-l3$a91b00b17$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af40f73d3$61f65f51-1d9f-48d8-bfd8-fe3d96237974$af40f73d3$::uuid, $a19f7cd3b$A **join** combines tuples of two relations that satisfy a join condition.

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
| e.g. employees with a department | e.g. all employees, even those without a department |$a19f7cd3b$, $a98355fb9$A tiny example table and the four results is the most efficient way to score full marks.$a98355fb9$, $af21014b7$[{"point": "Inner join definition", "marks": 1}, {"point": "Left, right, full outer join definitions", "marks": 1.5}, {"point": "Worked example on two small tables", "marks": 1.5}, {"point": "SQL syntax and comparison", "marks": 1}]$af21014b7$::jsonb, 5, $a49873cf4$website$a49873cf4$, $a2eff0063$mid23a-5c$a2eff0063$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa976bd9e$d4730852-ea72-433d-bddb-51f7172c6302$aa976bd9e$::uuid, $a0cb706bb$**True.** Set operations (∪, ∩, −) compare **whole tuples**, so both relations must have tuples of the same form. Two relations r and s are **union compatible** if:
1. they have the **same arity** (number of attributes), and
2. the domains of the i-th attributes of r and s are **the same** (compatible), for every i.

Otherwise the result would not be a valid relation (e.g. a tuple of 2 values mixed with a tuple of 3 values), and comparing a name with an age is meaningless.

> **Example:** π<sub>cust_name</sub>(Depositor) ∪ π<sub>cust_name</sub>(Borrower) is valid (both have one attribute of the same domain). Student(roll, name) ∪ Course(cid, title, credits) is **invalid**: arities 2 and 3 differ.

(Cartesian product and join do **not** need union compatibility.)$a0cb706bb$, $a553f4d78$State both conditions (same number of attributes and same domains) and give one valid and one invalid example.$a553f4d78$, null, 2, $ae20801e0$written$ae20801e0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a91992e11$d445a668-23cf-452b-abd6-50caadc2005a$a91992e11$::uuid, $acdca5822$A **recursive relationship** is one in which the **same entity set participates more than once in different roles** (degree 1, unary).

**Example where it is required**: Course has prerequisite Course. "DBMS requires Data Structures" relates two Course entities, one in the role *course* and one in the role *prerequisite* (M:N). Another: Employee *supervises* Employee (1:N), shown below.

![Recursive (unary) relationship: Employee plays two roles in Supervises](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679442/focus_fox/pyq_answers/dbms/mid25-1c-f60aca1072.png)

*Recursive (unary) relationship: Employee plays two roles in Supervises*

Table: Employee(<u>emp\_id</u>, name, *supervisor\_id*) where supervisor\_id is a foreign key to the same table.$acdca5822$, $a746f5bdb$Mention role names; for M:N recursion (prerequisites) a separate table Prereq(<u>course\_id, prereq\_id</u>) is needed.$a746f5bdb$, null, 1, $a29754da4$website$a29754da4$, $a35b0cdda$mid25-1c$a35b0cdda$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4fd61e69$bf4e18e6-0950-4eb4-bc0b-be1ba963bfd8$a4fd61e69$::uuid, $a684e9d76$| Naive user | Database administrator (DBA) |
|---|---|
| Unsophisticated end user who interacts **only through ready-made application programs / forms** | Person with **central control** over the whole database system |
| Needs no knowledge of the DBMS, schema or SQL | Expert in DBMS, schema, storage and security |
| Performs **canned transactions** (withdraw cash at an ATM, book a ticket) | Defines schema and storage structures, grants/revokes **authorization**, handles **backup and recovery**, monitors and tunes performance |
| Uses only a small part (a view) of the data | Has access to and responsibility for the entire database |$a684e9d76$, $abee2520e$Key contrast: naive users run canned transactions through an interface; the DBA controls schema, access, backup and performance.$abee2520e$, null, 2, $a180e0aab$written$a180e0aab$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a17a52a13$cdd66e39-eb47-434c-8bfd-bed5723c64dd$a17a52a13$::uuid, $a1d7d3766$**No, not always.** Referential integrity only says that every **non-NULL** B value in R must appear as a B value in S:

```
π B (R)  ⊆  π B (S)      (always, if R.B is NOT NULL)
```

The reverse need not hold: S may contain B values that **no tuple of R references**. Equality holds only in the special case where every S tuple is referenced by some R tuple (total participation).

> **Example:** S(B, C) = {(10, Sales), (20, HR)}; R(A, B) = {(1, 10), (2, 10)}. π<sub>B</sub>(R) = {10} but π<sub>B</sub>(S) = {10, 20}, so π<sub>B</sub>(R) ≠ π<sub>B</sub>(S) although the foreign key is satisfied. (If R.B can be NULL, π<sub>B</sub>(R) may even contain NULL, which is not in S.)$a1d7d3766$, $afbcd6c01$Say ⊆ holds but = does not, and give a referenced-table value (20) that no R tuple uses.$afbcd6c01$, null, 2, $af26fd032$written$af26fd032$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adf58dbd0$3cf7483c-096d-4575-808b-2087152c2652$adf58dbd0$::uuid, $a631f39db$The basic (primitive) relational-algebra operators are σ, π, ∪, −, ×, ρ. **Intersection is not basic**; it can be written with set difference:

```
R ∩ S  =  R − (R − S)
```

- R − S = tuples in R but not in S.
- Removing those from R leaves exactly the tuples in **both** R and S.

Equivalent forms: R ∩ S = S − (S − R) = (R ∪ S) − ((R − S) ∪ (S − R)).

> **Example:** R = {1, 2, 3}, S = {2, 3, 4}: R − S = {1}; R − {1} = {2, 3} = R ∩ S. (R and S must be union compatible.)$a631f39db$, $a9c4395a3$R − (R − S) is the expected answer; verify it on a tiny example.$a9c4395a3$, null, 2, $abd01d5ca$written$abd01d5ca$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a69cbe00a$9473b846-f4f5-44a7-b001-2340b2f35774$a69cbe00a$::uuid, $ad41d12f3$![A record may have only one parent in the hierarchical model but several owners in the network model.](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679454/focus_fox/pyq_answers/dbms/pred-22-d01d3584b9.png)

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
| Data independence | Low | Low | High |$ad41d12f3$, $a074a177f$Draw the tree vs graph picture and a small table, and give at least two pros and two cons for each model; "links by values, not pointers" is the key point for the relational model.$a074a177f$, $a57f414e9$[{"point": "Hierarchical model: structure, pros and cons", "marks": 1.5}, {"point": "Network model: structure, pros and cons", "marks": 1.5}, {"point": "Relational model: structure, pros and cons", "marks": 1.5}, {"point": "Diagrams / comparison", "marks": 0.5}]$a57f414e9$::jsonb, 5, $a5f0bc908$adapted$a5f0bc908$, $ae2cb5940$rmid20-2b$ae2cb5940$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0853131e$cb99ef5f-92f6-4919-9188-e034c8b73d4a$a0853131e$::uuid, $a979dae5e$**Tables with keys** (Borrow references both other tables; an employee may borrow the same book again on another day, so the date is part of its key):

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

> **Common mistake:** σ<sub>publisher = 'TMH' ∧ publisher = 'PHI'</sub> is always empty, because one book has only one publisher. Using ∨ instead gives employees who borrowed *either* kind of book.$a979dae5e$, $af64d9786$Show PRIMARY KEY and FOREIGN KEY (REFERENCES) clauses clearly; for (ii) the examiner looks for the intersection (or two joins), not a single selection with AND.$af64d9786$, $ac7aad0d1$[{"point": "CREATE TABLE statements with primary keys", "marks": 1}, {"point": "Foreign keys in Borrow", "marks": 1}, {"point": "(i) relational algebra and SQL", "marks": 1}, {"point": "(ii) relational algebra with ∩ and SQL with INTERSECT", "marks": 2}]$ac7aad0d1$::jsonb, 5, $a967da7cf$written$a967da7cf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8ca45257$88783c05-e8da-4852-a90a-ea65a4b0f266$a8ca45257$::uuid, $a37339ae7$**Data independence** is the ability to change the schema at one level of the database without having to change the schema at the next higher level (or the application programs). It comes from the two mappings of the three-schema architecture.

- **Physical data independence**: change the internal schema (add an index, change file organisation, move to a new disk) without changing the conceptual schema. Only the conceptual/internal mapping changes.
- **Logical data independence**: change the conceptual schema (add a column or a table, split a table) without changing external views or programs. Only the external/conceptual mapping changes.

**Why it is important**: in a file system every program contains the file layout, so any change in storage or structure forces rewriting the programs. With data independence:

1. Programs keep working while the database evolves, so **maintenance cost is low**.
2. The DBA can **tune performance** (indexes, reorganisation) freely.
3. New requirements (new attributes, tables) can be added without affecting existing users.

> **Example:** Adding an index on Student(cgpa) speeds up queries, but every program that reads Student runs unchanged.$a37339ae7$, $a6b73d507$Define both kinds, say which mapping absorbs each change, and contrast with file systems to 'justify'.$a6b73d507$, null, 2.5, $a914672a2$written$a914672a2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a601edac2$ce85c7ec-3dc3-489e-857c-8736f7cd62b4$a601edac2$::uuid, $aa308e574$**Aggregation** is an abstraction that treats a **relationship set together with its participating entity sets** as a single higher-level entity, so that it can itself take part in another relationship. (Plain ER cannot relate a relationship to an entity.) It is drawn as a **rectangle enclosing** the relationship and its entities.

![The aggregate (EMPLOYEE–WORKS_FOR–PROJECT, dashed box) participates in REQUIRE with MACHINERY](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679366/focus_fox/pyq_answers/dbms/es23-1c-cd4ce15490.png)

*The aggregate (EMPLOYEE–WORKS\_FOR–PROJECT, dashed box) participates in REQUIRE with MACHINERY*

> **Example:** An employee working on a project needs some machinery: REQUIRE relates the *work assignment* (not the employee alone, not the project alone) to MACHINERY, so WORKS\_FOR is aggregated.$aa308e574$, $a671af0c8$Draw the enclosing box: that box is "how it is represented", and examiners look for it.$a671af0c8$, null, 1, $abc4b2730$website$abc4b2730$, $a392cba40$es23-1c$a392cba40$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4a2d4a6d$6f518db9-03b0-4499-afbe-c88723de64cd$a4a2d4a6d$::uuid, $ad27e050b$- **Super key**: any set of one or more attributes whose values uniquely identify a tuple (may contain extra attributes). E.g. {roll}, {roll, name}.
- **Candidate key**: a **minimal** super key: no proper subset is a super key. E.g. {roll}, {email}.
- **Primary key**: the candidate key **chosen** by the designer to identify tuples; cannot be NULL; one per table. E.g. roll. The other candidate keys are alternate keys.

```
Primary key ⊆ candidate keys ⊆ super keys
```$ad27e050b$, $a04873099$One example relation (Student with roll and email) makes all three definitions concrete.$a04873099$, null, 1, $a87c60731$website$a87c60731$, $a85185e60$mid19-1a$a85185e60$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af606883d$6f5e3592-7887-4c7f-ad0c-eb35ecbe710b$af606883d$::uuid, $afe9fc50b$**Logical design** decides *what* data is stored and how it is related (ER model → relations, keys, constraints, normalisation), independent of any storage detail; **physical design** decides *how* it is stored (file organisation, indexes, partitioning).

- Physical choices depend on the logical structure and on the queries, so they cannot be made first.
- A correct logical design removes **redundancy and anomalies** early, when fixes are cheap.
- Keeping the two separate gives **physical data independence**: storage can later be tuned without changing the logical schema or programs.$afe9fc50b$, $adc8cfdde$Link the answer to the three-schema architecture: conceptual before internal.$adc8cfdde$, null, 1, $a583ff703$website$a583ff703$, $a0ef436b4$mid19-1b$a0ef436b4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a21516689$0981e4af-c3ff-402b-988e-9620081addc2$a21516689$::uuid, $a0277c855$- **Theta join** r ⋈<sub>θ</sub> s = σ<sub>θ</sub>(r × s), where θ may use any comparison (=, ≠, <, ≤, >, ≥). E.g. Emp ⋈<sub>Emp.sal > Mgr.sal</sub> Mgr.
- **Equi join**: a theta join in which θ uses **only =** (conjunctions of equalities). E.g. Emp ⋈<sub>Emp.dno = Dept.dno</sub> Dept; both dno columns are kept.$a0277c855$, $a7aacbab4$Every equi join is a theta join, not vice versa.$a7aacbab4$, null, 1, $a75237da8$website$a75237da8$, $ab216f897$mid19-1d$ab216f897$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad081ba95$3ffa430a-d9a3-41e5-8d32-2636fb752b09$ad081ba95$::uuid, $a5d79ac0b$| Cartesian product (×) | Join (⋈) |
|---|---|
| Pairs **every** tuple of R with **every** tuple of S, no condition | Pairs only the tuples that satisfy a **join condition**: R ⋈<sub>θ</sub> S = σ<sub>θ</sub>(R × S) |
| \|R × S\| = \|R\| · \|S\|, degree = deg(R) + deg(S) | 0 ≤ \|R ⋈ S\| ≤ \|R\| · \|S\|; natural join keeps the common attribute only once |
| Mostly meaningless pairs (spurious combinations) | Combines **related** tuples (e.g. through a foreign key) |

> **Example:** **Example.** STUDENT(SNO, NAME) = {(1, Albert), (2, Nora)}, MARKS(SNO, SCORE) = {(1, 80), (2, 75)}.  
>  STUDENT × MARKS has 2 × 2 = **4** tuples, including (1, Albert, 2, 75) which pairs Albert with Nora's score.  
>  STUDENT ⋈ MARKS (natural join on SNO) has only the **2** matching tuples: (1, Albert, 80), (2, Nora, 75).$a5d79ac0b$, $acc340d8e$The one-line key: "join = Cartesian product followed by a selection". The official answer says join is "denoted by Select Operation", which is garbled: join is denoted ⋈ and is equivalent to σ applied to ×.$acc340d8e$, null, 1, $a8dca6530$website$a8dca6530$, $a4cedf310$es23-1a$a4cedf310$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad93ebd2a$7ae02118-bb38-4cef-b19e-990d18e76b5a$ad93ebd2a$::uuid, $a228e89bf$The **three-schema architecture** (ANSI/SPARC) describes a database at three levels so that user applications are separated from the physical database.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679414/focus_fox/pyq_answers/dbms/mid19-2-7b0bc7ac73.png)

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
| More difficult to achieve | Easier to achieve |$a228e89bf$, $a374e0ac3$Identical to Mid-Sem 2020 Q2 (official scheme 2 + 1 + 2).$a374e0ac3$, $a64cb48ee$[{"point": "Three levels described, with diagram", "marks": 2}, {"point": "Need for mappings", "marks": 1}, {"point": "Logical vs physical data independence", "marks": 2}]$a64cb48ee$::jsonb, 5, $af2df8de6$website$af2df8de6$, $afd9ab4fd$mid19-2$afd9ab4fd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1179c1b0$6e83805e-207b-433e-b6df-7e76fe0c9466$a1179c1b0$::uuid, $ac1aa7707$**Relational algebra** is a procedural query language: each operation takes one or two relations and returns a relation, so operations can be composed. Examples use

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
| Fundamental: σ, π, ρ | Fundamental: ∪, −, ×; derived: ∩ = r − (r − s), ⋈, ÷ |$ac1aa7707$, $a518394db$Use one small sample table for all examples; it saves time and shows outputs clearly.$a518394db$, $ac7147147$[{"point": "Unary operations σ, π, ρ with examples", "marks": 2}, {"point": "Set operations with union compatibility", "marks": 1.5}, {"point": "Product, joins, division with examples", "marks": 1.5}]$ac7147147$::jsonb, 5, $a5e2af86c$website$a5e2af86c$, $a73ffad50$mid19-3$a73ffad50$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a605452df$c17c4c53-b4d7-45d9-86a6-1fbf5d42bc64$a605452df$::uuid, $acacbb265$**Assumptions**: a patient registers with one department; each patient is managed by one employee; every patient must be registered (total).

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

Composite address is flattened into street, city, pin; the N:1 relationships are absorbed as foreign keys on the N side; the M:N Treats becomes its own table. (age could be replaced by dob, with age derived.)$acacbb265$, $a022fd076$"One doctor in one department only" → N:1; "multiple doctors / multiple patients" → M:N, which alone needs a separate table.$a022fd076$, $ad55b7775$[{"point": "Entities with keys and attributes (composite address)", "marks": 1.5}, {"point": "Relationships with correct cardinalities and participation", "marks": 1.5}, {"point": "Relational schema with PKs and FKs", "marks": 2}]$ad55b7775$::jsonb, 5, $a53dc5116$website$a53dc5116$, $a8784f8c1$mid19-4$a8784f8c1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3b86128e$67a85a02-e432-4561-8eb4-6472a653fdf9$a3b86128e$::uuid, $a7fc54161$Schema: Employee(<u>empno</u>, ename, dept, doj, mob), Customer(<u>cno</u>, cname, city, mobno, interest), Deal(<u>empno, cno</u>, date, category). Employees deal with customers, so parts (c)-(e), which literally say "customers dealing with customers", are read as **employees** dealing with customers.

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

> **Note:** The three relations share only empno (Employee, Deal) and cno (Customer, Deal), so the natural joins above join on exactly those keys.$a7fc54161$, $a75f5053f$State your reading of the garbled parts (c)-(e) in one line; the word 'all' in (c) signals division (or HAVING COUNT = total in SQL).$a75f5053f$, $ac364c1d3$[{"point": "(a)", "marks": 1}, {"point": "(b)", "marks": 1}, {"point": "(c) division / HAVING COUNT", "marks": 1}, {"point": "(d)", "marks": 1}, {"point": "(e) with date range", "marks": 1}]$ac364c1d3$::jsonb, 5, $abcfb7d2d$adapted$abcfb7d2d$, $a20cb3bd2$mid19-5a$a20cb3bd2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4dc00ebf$e14a578f-cf67-4ecf-a0a1-4fd2cf927a87$a4dc00ebf$::uuid, $a560c9e54$| Disjoint | Overlapping |
|---|---|
| An entity of the superclass can belong to **at most one** subclass | An entity can belong to **more than one** subclass at the same time |
| Shown by "d" in the circle / the word disjoint next to ISA | Shown by "o" / overlapping (default in Silberschatz) |
| Employee → Salaried\_Emp or Hourly\_Emp | Person → Student and/or Employee (a teaching assistant is both) |

![Left: disjoint specialization (an employee is salaried OR hourly). Right: overlapping (a person can be both student and employee)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679426/focus_fox/pyq_answers/dbms/mid23a-1e-18406dedcb.png)

*Left: disjoint specialization (an employee is salaried OR hourly). Right: overlapping (a person can be both student and employee)*

Both are independent of the completeness constraint (total / partial).$a560c9e54$, $a93360b6b$Mention that disjointness is separate from total/partial participation.$a93360b6b$, $ac4e180ae$[{"point": "Definitions of disjoint and overlapping", "marks": 1}, {"point": "Examples (with notation)", "marks": 1}]$ac4e180ae$::jsonb, 2, $ac796d961$website$ac796d961$, $a47f5c169$mid23a-1e$a47f5c169$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a91d8dcf4$b6174ef6-4678-4426-8df5-3bc628051d5a$a91d8dcf4$::uuid, $a129144c1$| PRIMARY KEY | UNIQUE key |
|---|---|
| At most **one** per table | Any number per table |
| **NULL not allowed** (entity integrity) | NULL allowed (NULLs are not considered equal) |
| Chosen identifier, referenced by foreign keys | Enforces uniqueness of an alternate (candidate) key |
| Usually creates a clustered index | Usually a non-clustered index |

So both enforce uniqueness, but only the primary key also forbids NULLs and is the table's identity.$a129144c1$, $aa6888c86$The official solution says a UNIQUE column may hold only one NULL: that is SQL Server behaviour. In standard SQL (Oracle, MySQL, PostgreSQL) a UNIQUE column may contain several NULLs.$aa6888c86$, null, 1, $ab089efad$website$ab089efad$, $af4b68955$mid20-1c$af4b68955$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af7e82c2a$c8d36302-70d8-4eb3-9140-618176223e72$af7e82c2a$::uuid, $a69686201$```
SELECT FullName
FROM   EmployeeDetails NATURAL JOIN EmployeeSalary
WHERE  Salary >= 5000 AND Salary <= 10000;
```

or, with an explicit condition: SELECT FullName FROM EmployeeDetails E, EmployeeSalary S WHERE E.EmpId = S.EmpId AND S.Salary BETWEEN 5000 AND 10000;

Result: **John Snow**.$a69686201$, $aaac93a81$Matches the official solution. BETWEEN is inclusive.$aaac93a81$, null, 1, $af3638977$website$af3638977$, $ad9490107$mid20-1d$ad9490107$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02208354$cc4ac40c-03bc-48e0-bba6-939febddfca0$a02208354$::uuid, $aec5960c5$**(C) The sum of all students' marks.**

Basic RA operators only select, project, combine and compare tuples; none of them computes a new value from many tuples. SUM needs the **aggregation** operator <sub>G</sub>sum(Marks) (extended RA). The others are expressible:

```
(A) π_{Name, Address}(σ_{Students.SchoolNo = Schools.SchoolNo}(Students × Schools))
(B) π_{Name}(σ_{Students.SchoolNo = Schools.SchoolNo ∧ Name = SchoolName}(Students × Schools))
(D) π_{Name}(σ_{SchoolNo = 'S1'}(Students))
```$aec5960c5$, $afda48368$Justify by naming the missing operator (aggregation, 𝒢) and show one of the other three is expressible.$afda48368$, null, 1, $aa4ec7b6f$website$aa4ec7b6f$, $ad7f388ac$es23-1d$ad7f388ac$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aee39bb04$dcdcb368-5c2a-4191-8dd9-aa74aebbc53b$aee39bb04$::uuid, $a24af392f$**Data analyst** (database / systems analyst): studies the requirements of end users, decides **what data** must be stored and how it is related, prepares the conceptual design (ER model) and specifications for transactions, and later analyses the stored data to produce reports and insights for decision making. Works closely with users and the DBA.

**Application programmer**: a computer professional who **writes application programs** (in Java, Python, C with embedded SQL / JDBC) that access the database, implementing the specifications given by analysts. Builds forms, reports and user interfaces (often with RAD tools) used by naive users, and tests and maintains these programs.$a24af392f$, $abf176b64$Two or three duties for each is enough.$abf176b64$, $a56506dff$[{"point": "Data analyst role", "marks": 1}, {"point": "Application programmer role", "marks": 1}]$a56506dff$::jsonb, 2, $a282f142f$website$a282f142f$, $a08220a3f$mid20-3b$a08220a3f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7c5c125e$6b29f04f-90f1-4138-a325-800a639ec935$a7c5c125e$::uuid, $a763b53f3$Schema: Sailor(<u>sid</u>, sname, age, rating), Boats(<u>bid</u>, bname, bcolor), Reserves(<u>sid, bid, day</u>).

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
```$a763b53f3$, $adec46462$Push selections onto the smallest relation before joining, and rename both copies of Reserves in (c) so R1.sid and R2.sid can be told apart.$adec46462$, $a6011f59b$[{"point": "(a)", "marks": 1}, {"point": "(b)", "marks": 1}, {"point": "(c) self-join with rename", "marks": 1}, {"point": "(d)", "marks": 1}, {"point": "(e)", "marks": 1}]$a6011f59b$::jsonb, 5, $abce1f69f$adapted$abce1f69f$, $a2a457c64$mid20-4a$a2a457c64$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1a653b23$def2198f-ea78-4ec1-8ee6-08269c0a730f$a1a653b23$::uuid, $a972945d1$### A. ER diagram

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

Mapping rules used: N:1 relationships (Assigned, Teaches, Manages) become foreign keys on the N side; M:N relationships become tables; the weak entity's key = owner key + discriminator; the composite address is flattened; derived age is not stored; multivalued hobby gets its own table.$a972945d1$, $a6281e8c2$The 'two lecturers per cabin' rule is a cardinality limit, not a subclass; the salary history must be a weak entity whose key includes lect_id.$a6281e8c2$, $a45c05cd6$[{"point": "ER: Student with composite address, derived age, multivalued hobby", "marks": 0.75}, {"point": "ER: relationships with correct cardinalities (M:N, N:1, 1:N)", "marks": 1}, {"point": "ER: Lecturer-Cabin sharing limit", "marks": 0.5}, {"point": "ER: Salary history as weak entity with identifying relationship", "marks": 0.75}, {"point": "Schema: entity tables incl. weak entity key", "marks": 1}, {"point": "Schema: relationships as FKs / separate tables", "marks": 1}]$a45c05cd6$::jsonb, 5, $abd3179b6$adapted$abd3179b6$, $a8f3d3fc5$mid20-5a$a8f3d3fc5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ade19ff00$239c66c6-0a29-4e20-bfbc-1d875a017d85$ade19ff00$::uuid, $a29654088$**(a) ≡ (b); (c) can differ.**

**Why (a) = (b)**: in R ⋈ σ<sub>B=1</sub>S every S-tuple has B = 1, so only R-tuples with B = 1 can join, and each of them joins with every S-tuple with B = 1. Hence R ⋈ σ<sub>B=1</sub>S = σ<sub>B=1</sub>R ⋈ σ<sub>B=1</sub>S, which is just a Cartesian product on (A, C) once B (always 1) is projected away: π<sub>A</sub>(σ<sub>B=1</sub>R) × π<sub>C</sub>(σ<sub>B=1</sub>S).

**Why (c) differs**: π<sub>A</sub>R drops B before the product, so **every** A-value of R is paired with the S-tuples having B = 1, even if that R-tuple's B is not 1.

**Simplest instance**: R = {(0, 2)}, S = {(1, 5)} (one tuple each).

```
a.  R ⋈ σ_{B=1}S : (0,2) does not join (B = 2 ≠ 1)          → ∅
b.  π_A(σ_{B=1}R) = ∅  so  ∅ × {5}                    → ∅
c.  π_AR = {0};  {0} × {(1, 5)} = {(0, 1, 5)};  π_{A,C}      → {(0, 5)}   ≠ ∅
```

> **Example:** The official solution uses R = {(A1, 1), (A2, 2)}, S = {(1, C1)}: a = b = {(A1, C1)} but c = {(A1, C1), (A2, C1)}. Same idea; the one-tuple instance above is simpler.$a29654088$, $ab37dda11$Always evaluate all three expressions on your instance; showing a ≠ c alone is not enough to prove which two are equivalent.$ab37dda11$, $a13a18ba9$[{"point": "Identifies (c) as the odd one", "marks": 1.5}, {"point": "Reason why (a) and (b) are always equal", "marks": 1.5}, {"point": "Counter-example instance with all three results evaluated", "marks": 2}]$a13a18ba9$::jsonb, 5, $adf4e6dd0$website$adf4e6dd0$, $a7715e9a1$mid20-6$a7715e9a1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a93bb3a0d$57b65cd8-6e52-4124-90c8-3285dcf1655a$a93bb3a0d$::uuid, $a6683b87e$Without concurrency control, interleaved operations of transactions can leave the database inconsistent. Two classic problems:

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

**Prevention**: lock-based protocols (2PL: X-lock on X makes T2 wait; strict 2PL holds X-locks until commit, preventing dirty reads), timestamp ordering, or isolation levels (READ COMMITTED prevents dirty reads).$a6683b87e$, $a31746f8d$Show actual numbers in the schedule so the lost or wrong value is visible. Dirty read needs the writing transaction to ABORT; if it commits there is no anomaly.$a31746f8d$, $a814beb57$[{"point": "Lost update explained", "marks": 1}, {"point": "Lost update schedule with values", "marks": 1.5}, {"point": "Dirty read explained", "marks": 1}, {"point": "Dirty read schedule with rollback", "marks": 1.5}]$a814beb57$::jsonb, 5, $af41a182a$website$af41a182a$, $add968563$es24-4b$add968563$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af872e3ee$48f841fa-e8f0-484a-9270-1507d5b0d761$af872e3ee$::uuid, $a66550801$**Method**: one node per transaction; for each pair of operations of **different** transactions on the **same item** with at least one write (R-W, W-R, W-W), draw Ti → Tj when Ti's operation comes first. Acyclic graph ⇔ conflict serializable.

**(a)** R4(X), R2(X), R3(X), W1(Y), W2(X), R3(Y), W2(Y)

| Conflicting pair | Type | Edge |
|---|---|---|
| R4(X) … W2(X) | R-W on X | T4 → T2 |
| R3(X) … W2(X) | R-W on X | T3 → T2 |
| W1(Y) … R3(Y) | W-R on Y | T1 → T3 |
| W1(Y) … W2(Y) | W-W on Y | T1 → T2 |
| R3(Y) … W2(Y) | R-W on Y | T3 → T2 |

(R4(X), R2(X), R3(X) are all reads: no conflict.)

![Precedence graph of schedule (a): no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679374/focus_fox/pyq_answers/dbms/es24-3a-6010bb4823.png)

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

![Precedence graph of schedule (b): no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679376/focus_fox/pyq_answers/dbms/es24-3a-79141c7d27.png)

*Precedence graph of schedule (b): no cycle*

No cycle, so (b) is **conflict serializable**, with the single equivalent serial order **T3 → T1 → T2**.$a66550801$, $a89d12a54$Read-read pairs never conflict. Draw each edge once even if several pairs give it. T1 in (a) has only W1(Y) but it still creates edges T1 → T3 and T1 → T2.$a89d12a54$, $aea28a6b2$[{"point": "(a) conflicting pairs and precedence graph", "marks": 1.5}, {"point": "(a) acyclic → conflict serializable, serial order(s)", "marks": 1}, {"point": "(b) conflicting pairs and precedence graph", "marks": 1.5}, {"point": "(b) acyclic → conflict serializable, order T3 T1 T2", "marks": 1}]$aea28a6b2$::jsonb, 5, $a3732f9ad$website$a3732f9ad$, $a9e517218$es24-3a$a9e517218$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a36baa4ae$c4746e3b-9d71-4d36-967f-0f8f4da1d8f5$a36baa4ae$::uuid, $a6922c1f7$**Why serializability preserves consistency**: each transaction, run alone on a consistent database, leaves it consistent (C of ACID). Hence any **serial** schedule is correct. A concurrent schedule that is **equivalent to some serial schedule** (same reads-from and final writes, or same order of conflicting operations) therefore also leaves the database consistent, while allowing interleaving for throughput. Non-serializable interleavings cause lost updates, dirty reads and inconsistent analysis. The concurrency-control manager only allows serializable schedules (via 2PL or timestamps).

**Conflicting pairs in S**

```
On A: R2(A) … W1(A)   T2 → T1        (R1(A) and W1(A) are the same txn)
On B: R1(B) … W2(B)   T1 → T2
      R3(B) … W2(B)   T3 → T2
```

![Cycle T1 → T2 → T1: S is not conflict serializable](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679456/focus_fox/pyq_answers/dbms/rdb22s2-11a-29b7cf61fe.png)

*Cycle T1 → T2 → T1: S is not conflict serializable*

The graph has the cycle **T1 → T2 → T1** ⇒ S is **not conflict serializable** (no serial order can put T1 both before and after T2).$a6922c1f7$, $a4279f7b5$T3's edge does not matter for the verdict; the 2-cycle between T1 and T2 is enough.$a4279f7b5$, $aa9d8e16a$[{"point": "Explanation of serializability and consistency", "marks": 2}, {"point": "Conflicting pairs identified", "marks": 1.5}, {"point": "Precedence graph drawn", "marks": 1.5}, {"point": "Verdict with cycle shown", "marks": 1}]$aa9d8e16a$::jsonb, 6, $af133efd6$website$af133efd6$, $aeba9782e$rdb22s2-11a$aeba9782e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a57a20bca$84f1cf48-6e5d-45a3-a40a-88dc95013d90$a57a20bca$::uuid, $ae7108c26$### (a) View serializability of S = R1(A), R2(A), W3(A), W1(A)

**Labelled precedence graph test** (Korth): add a dummy **T<sub>b</sub>** that writes every item first and **T<sub>f</sub>** that reads every item last.

```
S' = Wb(A), R1(A), R2(A), W3(A), W1(A), Rf(A)
reads-from:  R1(A) from Tb,  R2(A) from Tb,  Rf(A) from T1 (final write)
```

1. For each reads-from pair add an edge (label 0): Tb → T1, Tb → T2, T1 → Tf.
2. Tb → T1 (T1 reads the initial A): every other writer of A (T3) must come **after** T1: **T1 → T3** (0).
3. Tb → T2: the other writers T3 and T1 must come after T2: **T2 → T3**, **T2 → T1** (0).
4. T1 → Tf (T1 is the final writer): every other writer (T3) must come **before** T1: **T3 → T1** (0).

![Labelled precedence graph (all edges label 0, i.e. compulsory): cycle T1 ⇄ T3, so S is not view serializable](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679457/focus_fox/pyq_answers/dbms/rdb22s2-11b-fe6ccfc0ce.png)

*Labelled precedence graph (all edges label 0, i.e. compulsory): cycle T1 ⇄ T3, so S is not view serializable*

All edges are compulsory and T1 → T3 → T1 is a **cycle**, so **S is not view serializable**.

Check: T1 must read the initial A (T3 cannot precede T1) but T1 must also write A last (T3 cannot follow T1): impossible in any serial order.

### (b) State of the locking schedule

**The schedule is in a DEADLOCK.**

- T1 holds Lock-X(A); T2 holds Lock-X(B).
- T2 requests Lock-X(A): A is held by T1, so **T2 waits for T1**.
- T1 requests Lock-X(B): B is held by T2, so **T1 waits for T2**.

![Wait-for graph: cycle T1 → T2 → T1 means deadlock](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679459/focus_fox/pyq_answers/dbms/rdb22s2-11c-a761955847.png)

*Wait-for graph: cycle T1 → T2 → T1 means deadlock*

The wait-for graph has the cycle T1 → T2 → T1 (hold-and-wait plus circular wait), so neither can proceed. Both are still in the growing phase, which shows that **2PL does not prevent deadlock**. Resolution: pick a victim (e.g. T2), roll it back and release B; T1 then gets B and completes. Prevention: wait-die / wound-wait, conservative 2PL or a fixed lock order.$ae7108c26$, $a99164879$In (a) state the three view conditions (initial read, reads-from, final write) through Tb and Tf; in (b) the word 'deadlock' alone is not enough: show who holds and who waits.$a99164879$, $aa4c1dce7$[{"point": "(a) Tb / Tf and reads-from pairs", "marks": 1}, {"point": "(a) labelled edges and graph", "marks": 1}, {"point": "(a) cycle and verdict", "marks": 1}, {"point": "(b) identifies deadlock", "marks": 1}, {"point": "(b) justification with wait-for graph", "marks": 1.5}, {"point": "(b) resolution / remark on 2PL", "marks": 0.5}]$aa4c1dce7$::jsonb, 6, $aa288dd03$adapted$aa288dd03$, $a76e64d0b$rdb22s2-11b$a76e64d0b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afd272226$c118be43-aa16-43aa-8629-ade07dcfad8d$afd272226$::uuid, $a12e26f03$**(a)** R2(X), W3(X), W1(X), W2(Y), R4(X), R4(Y)

```
On X: R2(X) … W3(X)  T2 → T3      R2(X) … W1(X)  T2 → T1
      W3(X) … W1(X)  T3 → T1      W3(X) … R4(X)  T3 → T4      W1(X) … R4(X)  T1 → T4
On Y: W2(Y) … R4(Y)  T2 → T4
```

![(a) acyclic (T2→T4 is on Y, all other edges on X): conflict serializable, serial order T2 → T3 → T1 → T4](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679462/focus_fox/pyq_answers/dbms/rdb22s3-11a-95816cb223.png)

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

![(b) acyclic: conflict serializable (hence view serializable), order T1 → T2 → T3](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679460/focus_fox/pyq_answers/dbms/rdb22s3-11a-44db21bcfe.png)

*(b) acyclic: conflict serializable (hence view serializable), order T1 → T2 → T3*

Check against serial T1, T2, T3: T1 reads initial X, writes X; T2 reads X from T1; T3 reads X from T1 (T2 does not write); final writer T3. All three view conditions match. (S is in fact conflict serializable too, with the same precedence graph, and every conflict-serializable schedule is view serializable.)$a12e26f03$, $a97ebfe30$For (b) you may shortcut: build the ordinary precedence graph, find it acyclic, and state "conflict serializable ⇒ view serializable", then verify the view conditions with the serial order.$a97ebfe30$, $a10144518$[{"point": "(a) conflicting pairs", "marks": 1}, {"point": "(a) graph, verdict and serial order", "marks": 2}, {"point": "(b) reads-from / initial read / final write", "marks": 1}, {"point": "(b) labelled graph, verdict and equivalent serial schedule", "marks": 2}]$a10144518$::jsonb, 6, $a26a9ec83$website$a26a9ec83$, $aa9de7c84$rdb22s3-11a$aa9de7c84$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac07eebf4$e6f3a752-7215-4cf5-b42d-a88519f04da1$ac07eebf4$::uuid, $afb3c360e$Log of the two transactions (B = bank account, M = mortgage payment):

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

> **Note:** Redo is idempotent, so redoing T1 is safe even if its updates had already reached the disk before the crash.$afb3c360e$, $a82ef5c3a$Say clearly which transactions are redone and which are undone/ignored for each crash point, and give the final B and M; never undo in the deferred scheme, because uncommitted writes never reached the database.$a82ef5c3a$, $aefe074dc$[{"point": "Deferred vs immediate recovery rules (redo-only vs undo/redo)", "marks": 1.5}, {"point": "Crash before record 6: actions for both schemes", "marks": 2}, {"point": "Crash before record 7: actions for both schemes (undo T2 with old value in immediate)", "marks": 2}, {"point": "Final values of B and M", "marks": 0.5}]$aefe074dc$::jsonb, 6, $a4c8b3f21$written$a4c8b3f21$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abee131ca$81776ce2-6744-457e-bcaa-6a7d27c425d7$abee131ca$::uuid, $a5685c9df$Schema: EMPLOYEE(person\_name, street, city), WORKS(person\_name, company\_name, salary), COMPANY(company\_name, city), MANAGERS(person\_name, manager\_name).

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

(SQL: UPDATE WORKS SET salary = salary * 1.1;)$a5685c9df$, $ad1077695$'More than every' without aggregates = all − (those ≤ some); self-joins need ρ; an update in RA is written as R ← generalised projection of R.$ad1077695$, $a8f43c5af$[{"point": "(a) selection + projection", "marks": 1}, {"point": "(b) set-difference approach without aggregates", "marks": 2}, {"point": "(c) rename for the manager and correct join conditions", "marks": 2}, {"point": "(d) update with generalised projection", "marks": 1}]$a8f43c5af$::jsonb, 6, $aaf9a17e1$adapted$aaf9a17e1$, $a7a2d363d$ea24-5a$a7a2d363d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a448f60fb$97b371d9-3f41-4223-b8e7-807a2c20e526$a448f60fb$::uuid, $a1b1f7fd1$An **index** is an auxiliary file of entries ⟨search-key value, pointer⟩, kept sorted on the key, that lets the DBMS find records without scanning the whole data file.

**Example file**: STUDENT(<u>roll</u>, name, …) stored **sorted on roll**, 2 records per block in blocks B1-B3.

![Primary (sparse) index on the ordering key roll, and secondary (dense) index on the non-ordering field name](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679308/focus_fox/pyq_answers/dbms/97b371d9-1.png)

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
| Fewer entries, faster range scans (records contiguous) | More entries; range scans may read a block per record |$a1b1f7fd1$, $a3a8e3c85$Draw the diagram showing sparse block pointers for the primary index and dense record pointers for the secondary index; 'sparse vs dense' and 'one vs many per file' are the scoring points.$a3a8e3c85$, $a1faa29f2$[{"point": "Definition of index", "marks": 0.5}, {"point": "Primary index explained with example", "marks": 1.5}, {"point": "Secondary index explained with example", "marks": 1.5}, {"point": "Schematic diagram", "marks": 1.5}, {"point": "Differences", "marks": 1}]$a1faa29f2$::jsonb, 6, $aa66025f9$written$aa66025f9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af4d8b01f$90fd604c-51bd-4440-8e24-94572a2027c3$af4d8b01f$::uuid, $a83cb13a1$Given: r = 24,000, B = 512 bytes, R = 120 bytes, index entry R<sub>i</sub> = 7 + 5 = 12 bytes (unspanned records).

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

To actually fetch the record, add 1 access for the data block the index points to: **8 + 1 = 9** block accesses, against 13 without the index.$a83cb13a1$, $a587cf01e$Floor for blocking factors, ceiling for block counts and log2. A primary index is sparse: it has one entry per DATA BLOCK (6000), not per record (24000).$a587cf01e$, $a08bfd914$[{"point": "Blocking factors 4 and 42", "marks": 1.5}, {"point": "Data blocks 6000; index entries = data blocks", "marks": 1}, {"point": "Index blocks 143", "marks": 1}, {"point": "Binary search on data file: 13", "marks": 1.5}, {"point": "Binary search on index: 8 (+1 = 9 for the record)", "marks": 1}]$a08bfd914$::jsonb, 6, $a029b50d7$adapted$a029b50d7$, $a6226d654$ea24-6a$a6226d654$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a083937bc$b70e4527-ba28-4505-b4a8-f2bce22e1a14$a083937bc$::uuid, $a2107e6b4$**Order 3** (order = maximum child pointers per node): each node holds at most **2 keys** (3 pointers); a non-root internal node has at least 2 children, a leaf at least 1 key.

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

> **Note:** With right-biased splits (left leaf keeps 1 key) a different but equally valid tree results; state the convention and apply it consistently.$a2107e6b4$, $a11ad55e8$State the order-3 limits and the split convention first; in a B+ tree a leaf split copies the key up, an internal split moves it up. Show the tree after every split, especially the root split on 32.$a11ad55e8$, $ac75258bb$[{"point": "Order-3 limits and split rules stated", "marks": 1}, {"point": "Leaf splits on 7 and 16 correct", "marks": 1.5}, {"point": "Insert 32: leaf split plus root split, new root 16", "marks": 2}, {"point": "Final tree with leaf links", "marks": 1.5}]$ac75258bb$::jsonb, 6, $a17c1b832$written$a17c1b832$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad5c6fa3b$c076e94c-a86b-4ae0-bbe1-1e8a99c97be0$ad5c6fa3b$::uuid, $a59f87d66$Schema: Flight(flno, from, to), Aircraft(<u>aid</u>, aname, cruise\_range), Certified(<u>eid, aid</u>), Employee(<u>eid</u>, ename, salary). A pilot is an employee who appears in Certified.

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

CanFly lists (flight, pilot) pairs where the pilot is certified on some aircraft with enough range for that flight; dividing by the set of high-salary pilots keeps the flights paired with **all** of them. Rich is joined with Certified so that only pilots (not other employees) are counted.$a59f87d66$, $a45ad6c0a$Use division for 'every'; make sure the divisor contains only pilots (join with Certified) and that the dividend has exactly the attributes (flno, eid).$a45ad6c0a$, $a0b3e9557$[{"point": "I. join Certified with Boeing aircraft", "marks": 1}, {"point": "II. certified pilots' names", "marks": 1}, {"point": "III. range condition with Bhubaneswar-Delhi flights", "marks": 1.5}, {"point": "IV. division with correct dividend and divisor", "marks": 2.5}]$a0b3e9557$::jsonb, 6, $a4cd2cab4$written$a4cd2cab4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab93309b5$8f5ed258-a074-465f-a592-1649aa287467$ab93309b5$::uuid, $a51affad4$**Order 4** (order = maximum child pointers per node): each node holds at most **3 keys**. A leaf that gets a 4th key splits into two leaves of 2 keys and the **first key of the right leaf is copied** up; an internal node that gets a 4th key keeps 2 keys, **moves** the 3rd up and keeps the 4th on the right. Letters are compared alphabetically.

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

Splits happen only on inserting **H, L and D**. All 10 letters are in the leaves in alphabetical order (A D E H L M N O R T), linked left to right; E, L, O are copied into the root as separators. Search for N: L ≤ N < O → third leaf.$a51affad4$, $ab081f80f$Sort letters alphabetically inside nodes and copy (not move) the separator up on a leaf split. The root with 3 keys is full but legal for order 4; it would split only at a 4th key.$ab081f80f$, $a6089a8e9$[{"point": "Order-4 limits and split rule stated", "marks": 1}, {"point": "Split on H (new root O)", "marks": 1.5}, {"point": "Split on L and split on D with correct separators", "marks": 2}, {"point": "Final tree with leaf links", "marks": 1.5}]$a6089a8e9$::jsonb, 6, $a5a1d19f4$written$a5a1d19f4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8a1d4b5e$f5f255f2-4455-49b2-bebc-edf9d18cc787$a8a1d4b5e$::uuid, $abc673033$**Answer: (b) R has no duplicates and S is non-empty.**

SELECT DISTINCT m, n FROM R, S computes π<sub>m, n</sub>(R × S) with duplicates removed.

- If S is **empty**, R × S is empty, so the result is empty, not R.
- If S is non-empty, every tuple of R appears in R × S (|S| times); projecting on (m, n) and applying DISTINCT gives each R-tuple **once**.
- So the result equals R only if R itself has **no duplicate** tuples.

Duplicates in S do not matter, which rules out (a) and (c); (d) is not required.$abc673033$, $a071a3606$Check both conditions: an empty S kills the Cartesian product, and DISTINCT removes R's own duplicates.$a071a3606$, null, 2, $acfb75009$written$acfb75009$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac34b2f69$4d37ded5-a848-44ed-82ff-70c51661ecb9$ac34b2f69$::uuid, $a099e85c7$**Answer: (d) projection operation in relational algebra, except that SELECT in SQL retains duplicates.**

- The SQL **SELECT clause** lists the columns to output, which is **projection π**; the **WHERE clause** corresponds to selection σ.
- Relational algebra works on **sets**, so π removes duplicate tuples. SQL works on **multisets (bags)** and keeps duplicates unless SELECT **DISTINCT** is written.

> **Example:** SELECT dept FROM Student may return CSE twice; π<sub>dept</sub>(Student) returns it once.$a099e85c7$, $a970cca9c$Do not confuse the SELECT clause (π) with the selection operator σ (WHERE clause).$a970cca9c$, null, 2, $acf1dabd9$written$acf1dabd9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a62a71177$b4f2eec4-49af-4cdf-a00f-8499a138d52d$a62a71177$::uuid, $a7e2b8946$**Answer: (d) 5**

The inner query is a self-join of R on A and B; it outputs one row for every **pair** (r1, r2) with the same (A, B).

| (A, B) group | Tuples in group | Pairs |
|---|---|---|
| (10, 20) | (10,20,30), (10,20,50) | 2 × 2 = 4 |
| (70, 20) | (70,20,80) | 1 × 1 = 1 |

COUNT(*) = 4 + 1 = **5** (duplicate rows are kept because there is no DISTINCT).$a7e2b8946$, $a3e4205cd$For a self-join on an attribute group, add up (group size)² over all groups.$a3e4205cd$, null, 2, $ac8bcfc18$written$ac8bcfc18$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a61a4515f$ac1f6875-9dff-4ffc-9300-414e33807be8$a61a4515f$::uuid, $a5af90659$**Answer: (d) I and II**

- **I is true**: DELETE is **DML** (removes selected rows, fires triggers, can use WHERE); TRUNCATE (removes all rows, keeps the table) and DROP (removes the table and its definition) are **DDL**.
- **II is true**: DELETE is logged row by row and can be **rolled back** before COMMIT; TRUNCATE and DROP are DDL, which auto-commit (e.g. in Oracle), so they cannot be rolled back.
- III is the opposite of II, so false; IV is false because DELETE is not DDL.

> **Note:** Some systems (PostgreSQL, SQL Server) allow TRUNCATE inside a transaction to be rolled back; the standard textbook answer is still (d).$a5af90659$, $a7bc383d3$Classify each command (DML vs DDL) first; the rollback behaviour follows from that.$a7bc383d3$, null, 2, $a40b0696a$written$a40b0696a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abc245279$ce6ec308-ef18-4a46-b576-37773eee1608$abc245279$::uuid, $a14b5b95d$**Answer: (b) Every entity in R1 is related to exactly one entity in R2.**

- **Many-to-one from R1 to R2**: each R1 entity is related to **at most one** R2 entity.
- **Total participation of R1**: each R1 entity is related to **at least one** R2 entity. Together: **exactly one**.
- Total participation of R2 with |R1| > |R2|: every R2 entity has at least one R1 partner, and by counting some R2 entity must have **more than one**. So (c) and (d) are false.

(a) is also true but weaker; (b) is the complete, exact statement.$a14b5b95d$, $a4af572ae$Combine cardinality (at most one) with participation (at least one) to get 'exactly one'.$a4af572ae$, null, 2, $af894a638$written$af894a638$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a34e16460$07b9d3e8-a506-47d0-ba4f-cc6e7ea50d44$a34e16460$::uuid, $a195fd817$**Answer: (a) 6**

| Item | Mapping | Tables |
|---|---|---|
| Entities P, Q, S | one table each | 3 |
| Multi-valued attribute of S | separate table (S-key, value) | 1 |
| R1 (1:N, P-Q) | FK of P added to Q (many side) | 0 |
| R2 (M:N, P-Q) | own table | 1 |
| R3 (N:1, Q-S) | FK of S added to Q (many side) | 0 |
| R4 (M:N, Q-S) | own table | 1 |

**Minimum number of tables = 3 + 1 + 1 + 1 = 6.**$a195fd817$, $aaac960bd$1:N and N:1 relationships are absorbed into the many side; every M:N relationship and every multi-valued attribute needs its own table.$aaac960bd$, null, 2, $a8c97634d$adapted$a8c97634d$, $a2b5d9ae8$ea24-1f$a2b5d9ae8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2702f91f$56daaa2a-10c2-4aef-a27e-a5c5a37b5623$a2702f91f$::uuid, $a2eb49d2f$**Answer: (c) Bank\_Account\_No is a candidate key** is NOT correct.

- (a) Correct: each student has a **unique** Mail\_id, so it identifies a student and is minimal: a candidate key.
- (b) Correct: Roll\_No is unique for each student, so it can be chosen as the primary key.
- (c) **Not correct**: accounts can be **joint**, so two students may store the **same** primary account number; Bank\_Account\_No does not uniquely identify a tuple, so it is not even a super key.
- (d) Correct: any **superset of a super key is a super key**, so S ∪ {Hostel\_Room\_No} is still a super key.$a2eb49d2f$, $a4303c53f$A candidate key must be unique in every possible instance; the phrase 'joint accounts' is the clue that Bank_Account_No can repeat.$a4303c53f$, null, 2, $a66f57f51$written$a66f57f51$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac138ec18$18a79700-3d08-4786-90d3-397adc869210$ac138ec18$::uuid, $ae9c31347$**Answer: b) Operations (b) and (c) will cause violation.**

P(u, v, w) is the **referencing** relation (u is a foreign key) and Q(a, b, c) is the **referenced** relation.

| Operation | Effect on referential integrity |
|---|---|
| (a) Insert into Q | Safe: a new key value nobody refers to |
| (b) Insert into P | **May violate**: the new u may not exist in Q's primary key |
| (c) Delete from Q | **May violate**: tuples of P may still refer to the deleted key (unless ON DELETE CASCADE / SET NULL) |
| (d) Delete from P | Safe: removing a referencing tuple breaks nothing |$ae9c31347$, $a30a7abc7$Violations come from inserting into the referencing table or deleting (or updating the key) in the referenced table.$a30a7abc7$, null, 2, $a59b8b5d9$written$a59b8b5d9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad54775c2$d9ae0856-2434-4223-8f44-e525bec6a8bd$ad54775c2$::uuid, $af91f5848$**Answer: (b) Only recovery management component.**

- **Durability** means the effects of a committed transaction survive any later failure.
- The **recovery-management component** guarantees it: it writes log records to stable storage before commit (write-ahead logging), forces the commit record, and after a crash **redoes** committed transactions (and undoes uncommitted ones).
- The **concurrency-control component** handles **isolation**, and the transaction manager / programmer handle consistency; atomicity is also ensured by the recovery manager.$af91f5848$, $a9eb3c564$Map each ACID property to its component: A and D → recovery manager, I → concurrency control, C → programmer/integrity checks.$a9eb3c564$, null, 2, $a7e3596e4$written$a7e3596e4$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a88cc7f7f$c46d464d-6241-4d2e-864d-ede515e1cb0a$a88cc7f7f$::uuid, $af8b3656b$**Answer: (c) Only I and III**

- **I true**: upgrade = S-lock → X-lock; downgrade = X-lock → S-lock.
- **II false**: upgrading is allowed only in the **growing** phase (it acquires a stronger lock), and downgrading only in the **shrinking** phase (it releases power), not in both phases.
- **III true**: 2PL with lock conversion (upgrades in the growing phase, downgrades in the shrinking phase) still has a lock point, so it generates only **conflict-serializable** schedules (Korth).$af8b3656b$, $a975a69a0$Upgrade = acquiring (growing phase), downgrade = releasing (shrinking phase); the second half of statement II is the trap.$a975a69a0$, null, 2, $a68bbcbac$written$a68bbcbac$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac09b148e$f04515e9-f0ad-42bd-be2f-1f05bd7efcd2$ac09b148e$::uuid, $a411f8a68$**Answer: c) Only III** is incorrect.

TS(T1) = 004 < TS(T2) = 006, so T1 is the older transaction.

- **I correct**: T1's Read(X) is rejected (T1 rolled back) if TS(T1) < W-timestamp(X), because a younger transaction has already overwritten X.
- **II correct**: in basic timestamp ordering a conflicting operation is never made to wait; the transaction is rolled back and restarted, so there is no waiting and **no deadlock**.
- **III incorrect**: if TS(T1) < R-timestamp(X), a younger transaction has already read X, so T1's Write(X) must be **rejected**, not executed.$a411f8a68$, $a39bdcf45$Write rule: reject if TS(Ti) < R-TS(X) or TS(Ti) < W-TS(X); read rule: reject if TS(Ti) < W-TS(X).$a39bdcf45$, null, 2, $af18ea66d$written$af18ea66d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab64ddb14$47779282-16f3-4326-9769-9f953a90d81a$ab64ddb14$::uuid, $add8f5822$**Answer: (a) Deferred database modification.**

In the **deferred modification** scheme all writes of a transaction are recorded only in the log as ⟨T<sub>i</sub>, X, V<sub>new</sub>⟩; the database itself is updated **only after the transaction commits** (after ⟨T<sub>i</sub> commit⟩ reaches stable storage).

- On a crash, a transaction with a commit record is **redone**; an uncommitted one is simply ignored, because it never touched the database. So **no undo** (and no old values) is needed.
- Immediate modification lets uncommitted writes reach the database, so it needs both undo and redo.$add8f5822$, $a760a0176$Link the phrase "does not update the database until it has committed" directly to the definition of deferred modification and mention redo-only recovery.$a760a0176$, null, 2, $adc975be2$written$adc975be2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6188f5c6$dd45ac00-43d2-4b40-8de9-228cd7d7d1a8$a6188f5c6$::uuid, $af09f1e9a$**Answer: (c) SV, WV, TV, XV.**

V never appears on any right-hand side, so V is in every key. Closures (F = {UZ→Y, S→TU, T→UXZ, W→S, X→WY}):

```
SV⁺ : S→TU ⇒ STUV, T→UXZ ⇒ STUVXZ, X→WY ⇒ STUVWXYZ   ✔
TV⁺ : T→UXZ ⇒ TUVXZ, X→WY ⇒ TUVWXYZ, W→S ⇒ all       ✔
WV⁺ : W→S ⇒ SVW, then as SV⁺ ⇒ all                    ✔
XV⁺ : X→WY ⇒ VWXY, W→S ⇒ ... ⇒ all                    ✔
UV⁺ = UV,  YV⁺ = YV,  ZV⁺ = ZV                         ✘
```

All four are minimal (V alone is not a key), so the candidate keys are **SV, TV, WV, XV**. Options (b) and (d) contain UV/YV, which are not keys; (a) contains WY, which lacks V.$af09f1e9a$, $ac5a9425d$Start from the attribute that never appears on a right side (V); it must be part of every key, which eliminates options quickly.$ac5a9425d$, null, 2, $a53dd651c$written$a53dd651c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($add0053c5$11a9c315-adcc-403c-987b-11017c025c5e$add0053c5$::uuid, $ad8fe5dcb$**Answer: (c) Every relation in BCNF is also in 3NF.**

- BCNF requires the LHS of every non-trivial FD X → Y to be a super key; 3NF allows this **or** Y prime. Any BCNF relation therefore satisfies 3NF. ✔
- (a) is false: R(S, C, T) with SC → T, T → C is in 3NF but not BCNF.
- (b) is the definition of **2NF** (full functional dependency on every key), not 3NF.
- (d) is false: 4NF deals with **multivalued** dependencies; join dependencies are the subject of 5NF.$ad8fe5dcb$, $aaa6bba87$Remember the chain BCNF ⊂ 3NF ⊂ 2NF ⊂ 1NF; 4NF = MVDs, 5NF = join dependencies.$aaa6bba87$, null, 2, $a27cea3da$written$a27cea3da$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aacf8a19e$496a791a-c39c-489b-b87b-9f81d874490a$aacf8a19e$::uuid, $abf4fa352$**Answer: (b) R1 is in 2NF and R2 is in 3NF.**

```
R1(ABCDEF): AB→C, C→ABDE, DE→F.   Candidate keys: AB, C   (prime A, B, C)
R2(ABC)   : AB→C, C→AB.           Candidate keys: AB, C
```

- **R1**: no non-prime attribute depends on A alone or B alone, so no partial dependency → 2NF. But DE → F: DE is not a super key and F is non-prime (transitive, C → DE → F) → **not 3NF**. Highest = 2NF.
- **R2**: every determinant (AB, C) is a key → R2 is in BCNF, hence also in **3NF**.

Only (b) is consistent ((a), (c), (d) all fail for R1 or R2).$abf4fa352$, $a75751e4f$Find all candidate keys first: C is a key of R1 too (C → ABDE → F), which is why DE → F is the only problem.$a75751e4f$, null, 2, $aec0c64d7$written$aec0c64d7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a577091f6$5a26a264-4410-4cf7-b251-119903a3e01a$a577091f6$::uuid, $a4d1840b7$**Answer: (c) 8.**

A super key is any attribute set that contains a key. With P as the only key, every super key must contain P, and each of the remaining 3 attributes (Q, R, S) may be present or absent:

```
Super keys = 2^(n − 1) = 2^(4 − 1) = 2^3 = 8
{P}, PQ, PR, PS, PQR, PQS, PRS, PQRS
```$a4d1840b7$, $a8705509b$Formula for a single-attribute key: 2^(n−1). List them to show the count if time permits.$a8705509b$, null, 2, $a29cf7b84$written$a29cf7b84$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a135f97e7$f3948198-ad40-4cf7-8167-2ff5583e23b2$a135f97e7$::uuid, $a1fd16db3$**Answer: (b) Only II (Internal level).**

The three-schema architecture has:
- **Internal (physical) level**: describes the physical storage structures: files, records, blocks, indexes, access paths. This is where **low-level data structures** are defined.
- **Conceptual level**: describes the whole database (entities, attributes, relationships, constraints) for the community of users, hiding storage details.
- **External level**: individual user views.

So only the internal level deals with low-level data structures.$a1fd16db3$, $a80ab1fca$Name the three levels and attach "physical storage / data structures" to the internal level.$a80ab1fca$, null, 2, $a92156732$written$a92156732$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5c3593dc$4066ac23-d640-461b-a541-65eaef91e7c6$a5c3593dc$::uuid, $a41d52c4b$**Answer: (c) KLOM.**

A super key must contain the whole primary key {K, N}.

| Option | Contains K and N? | Super key? |
|---|---|---|
| KLNO | Yes | Yes |
| KMNOL | Yes | Yes |
| KLOM | **N missing** | **No** |
| KLN | Yes | Yes |$a41d52c4b$, $a97471448$Simply check which option misses an attribute of the primary key.$a97471448$, null, 2, $abfff5baf$written$abfff5baf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8830ec72$1c37b225-7d75-4b33-bc99-4a950024cca8$a8830ec72$::uuid, $aed5ee355$**Answer: (d) All statements are true.**

1. **True** (for a leaf split, which is how every insertion split starts): the middle key is **copied up** to the parent and also kept as the first key of the new right leaf, because every key must remain in the leaf level. (When an *internal* node splits, the middle key is moved up, not retained.)
2. **True**: random access by searching from the root; sequential access by following the linked list of leaf nodes.
3. **True**: internal nodes hold keys as separators (with child pointers); leaves hold the keys with record pointers.$aed5ee355$, $a0e300645$The key point is "copy up" in a leaf split vs "push up" in an internal split; mention it to show you know the difference.$a0e300645$, null, 2, $ae43473ff$written$ae43473ff$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a72aef172$97f7cbde-e89a-4b43-bda1-36aa5901ffdd$a72aef172$::uuid, $a82dfb44c$**Answer: (b) 4.**

```
Maximum pointers in a node: n = 9   →  max keys per node = n − 1 = 8
Minimum keys in a leaf (non-root) = ⌈(n − 1) / 2⌉ = ⌈8 / 2⌉ = 4
```

(For comparison, an internal non-root node must have at least ⌈n/2⌉ = 5 pointers, i.e. 4 keys.)$a82dfb44c$, $a260fc63a$In Korth's B+ tree, a leaf holds between ⌈(n−1)/2⌉ and n−1 keys; do not confuse pointers with keys.$a260fc63a$, null, 2, $a66f3a9fa$written$a66f3a9fa$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abe8bcff8$89080872-d8fa-4120-87ee-4650f9c037e9$abe8bcff8$::uuid, $a62d87adb$**Answer: (a) I and II are true.**

- **I. True**: a secondary index is built on a non-ordering field and gives an *additional* access path to a file that already has a primary organisation (ordering field / primary index).
- **II. True**: it can be on a **candidate key** (unique values, one dense entry per record) or on a **non-key** field with duplicates (using a block of record pointers or repeated entries).
- **III. False**: it is not limited to non-key fields, as II shows.$a62d87adb$, $a1ad36098$Remember that a secondary index is always dense and may be on a key or non-key field.$a1ad36098$, null, 2, $a9bcca1af$written$a9bcca1af$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a00cba1dd$407e895b-d1cd-4ee5-b10f-677ea3333ee8$a00cba1dd$::uuid, $a3dce5c9c$**Answer: (c) Both (a) and (b).**

```
(a) Pseudo-transitivity: X → Y and WY → Z  ⇒  WX → Z      ✔
(b) Composition:         X → Y and Z → W   ⇒  XZ → YW     ✔
```

Check by closure: {W, X}⁺ = {W, X, Y, Z} contains Z; {X, Z}⁺ = {X, Y, Z, W} contains Y and W.$a3dce5c9c$, $a59d26502$State the rule used for each FD: pseudo-transitivity (X→Y, WY→Z ⊢ WX→Z) and composition (X→Y, Z→W ⊢ XZ→YW).$a59d26502$, null, 2, $a2b783fa1$written$a2b783fa1$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5257064b$942f30b9-66b4-400e-b757-f5b7ae528e74$a5257064b$::uuid, $a53adabc4$**Answer: (c) Augmentation and transitivity.**

```
1. X → Y        given
2. XZ → YZ      augmentation of (1) by Z
3. Z → W        given
4. YZ → YW      augmentation of (3) by Y
5. XZ → YW      transitivity of (2) and (4)
```

Only Armstrong's axioms of augmentation and transitivity are needed (this is exactly how the composition rule is proved).$a53adabc4$, $a790de581$Write the 5-line derivation; naming the rules without derivation may lose marks.$a790de581$, null, 2, $aac183c7f$written$aac183c7f$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab8005606$88d74cde-03ba-4bb2-aec4-c0f295c3717e$ab8005606$::uuid, $a9b5635ab$**Answer: (d) None of the above** (all three statements are true).

- **(a) True**: a binary decomposition of R into R1, R2 is lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2, i.e. the common attribute(s) form a (super) key of at least one of the relations.
- **(b) True**: the 3NF synthesis algorithm always gives a lossless and dependency-preserving decomposition.
- **(c) True**: BCNF decomposition is always lossless but may lose dependencies, e.g. R(J, K, L) with JK → L, L → K.

No statement is false, so the answer is (d).$a9b5635ab$, $aec846e5f$Know the standard facts: 3NF = lossless + dependency preserving always; BCNF = lossless always, preservation not guaranteed.$aec846e5f$, null, 2, $aa2abb824$written$aa2abb824$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a33fd92ee$9a4d4228-9a20-4cc9-8ea9-ab66e273b750$a33fd92ee$::uuid, $a81d80273$**Answer: (b) 2NF.**

```
AB⁺ = {A, B, C, D, E, F}  → candidate key AB (A, B never on a RHS)
A⁺ = {A},  B⁺ = {B}       → no partial dependency
```

- **2NF**: every non-prime attribute (C, D, E, F) depends on the whole key AB. ✔
- **3NF**: C → D and E → F have a non-key LHS and a non-prime RHS (transitive: AB → C → D, AB → E → F). ✘

Highest normal form = **2NF**.$a81d80273$, $a3faec84c$Show AB is the only key and that A, B alone determine nothing; then point out the transitive dependencies.$a3faec84c$, null, 2, $a16d5388a$written$a16d5388a$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7cd90d42$9668ea7a-0b89-4a8b-8f5f-f0249db684fd$a7cd90d42$::uuid, $af953acce$**Answer: (a) C → B.**

| A | B | C |
|---|---|---|
| 1 | 2 | 3 |
| 4 | 2 | 3 |
| 5 | 3 | 3 |
| 2 | 4 | 4 |

C = 3 appears with B = 2 and with B = 3, so **C → B is violated**. A → B and AB → C hold (A is unique), and B → C holds (B = 2 always gives C = 3). An instance can only prove that an FD does *not* hold, so C → B is the inferable answer.$af953acce$, $a7e202ccb$An instance can disprove an FD (two tuples equal on LHS, different on RHS) but never prove one.$a7e202ccb$, null, 2, $a7544abd8$written$a7544abd8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a41c1db93$d76b3c10-4d5d-4cce-a76c-bdeccd7d09d1$a41c1db93$::uuid, $a54ec7be0$**Answer: (d) {⟨x<sub>1</sub>, x<sub>2</sub>, …, x<sub>n</sub>⟩ | P(x<sub>1</sub>, x<sub>2</sub>, …, x<sub>n</sub>)}.**

In **domain relational calculus** the variables range over attribute *domains* (values), not tuples. x<sub>1</sub> … x<sub>n</sub> are domain variables and P is a formula built from atoms such as ⟨x<sub>1</sub>, …, x<sub>n</sub>⟩ ∈ r and x<sub>i</sub> θ c, joined by ∧, ∨, ¬, ∃, ∀.

> **Example:** {⟨n⟩ | ∃ i, d, s (⟨i, n, d, s⟩ ∈ instructor ∧ s > 80000)} gives names of instructors earning more than 80000.$a54ec7be0$, $ad4da86ca$Contrast with tuple relational calculus, {t | P(t)}, where t is a tuple variable.$ad4da86ca$, null, 2, $aaad926bf$written$aaad926bf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1be5ed92$3d1e88b9-510a-442f-b4ba-ef07f7d8b275$a1be5ed92$::uuid, $a65ef05a7$**Answer: (c) I only.**

- **Timestamp ordering**: conflicting operations are executed in timestamp order, so the precedence graph only has edges from older to younger transactions → **conflict serializable**. A transaction never waits; it is rolled back and restarted instead → **no deadlock**.
- **Two-phase locking**: guarantees conflict serializability but **not** freedom from deadlock (T1 holds X(A) and waits for B while T2 holds X(B) and waits for A).$a65ef05a7$, $ac0eb4580$Give the one-line reason for each: TO never waits, 2PL can wait in a cycle.$ac0eb4580$, null, 2, $ab6932017$written$ab6932017$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9adb80d3$0822b691-3b89-43c7-b133-175f2b81246b$a9adb80d3$::uuid, $a2840cc17$### (a) ER diagram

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

Total: **6 relations**.$a2840cc17$, $a7e523720$Examiners look for the weak entity DEPENDENT with a partial key, hours on the M:N WORKS_ON relationship, start_date on MANAGES and a separate table for the multivalued location; write the assumptions first.$a7e523720$, $a1f1a9bd3$[{"point": "Assumptions stated", "marks": 1}, {"point": "Entities with keys, multivalued location, weak entity DEPENDENT with partial key", "marks": 3}, {"point": "Relationships with cardinality, participation and attributes (start_date, hours); disjoint total ISA", "marks": 3}, {"point": "Relational schema with correct PK / FK for all relations", "marks": 5}]$a1f1a9bd3$::jsonb, 12, $a1c259706$written$a1c259706$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae4a7ee62$6d2f5df7-53b2-489c-bcd8-69d60241adde$ae4a7ee62$::uuid, $a7508ea78$### (a) ER diagram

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

**Mapping rules used**: one table per strong entity; superclass/subclass mapped as a PERSON table plus one table per subclass sharing personID (works for a disjoint, partial ISA); 1 : N relationships (CONDUCTS, HAS\_SESSION, COORDINATES, EMP\_MANAGES, STAFF\_MANAGES) as FKs on the N side; M : N relationships (ATTENDS, PARTICIPATES) as separate tables; the weak entity AWARD takes the owner's key + partial key as PK. Total: **10 relations**.$a7508ea78$, $abbcdf746$AWARD is the weak entity ("identified by awardName within its own session"); use an ISA for Employee/Student/Staff and two separate relationships between STUDENT and SESSION (participates, coordinates).$abbcdf746$, $aef0586ec$[{"point": "Assumptions stated", "marks": 1}, {"point": "Entities with keys and disjoint specialisation of PERSON", "marks": 2.5}, {"point": "Weak entity AWARD with identifying relationship and partial key", "marks": 1.5}, {"point": "Relationships with correct cardinality and participation", "marks": 2}, {"point": "Relational schema with PK / FK for all relations", "marks": 5}]$aef0586ec$::jsonb, 12, $ad1dfea60$adapted$ad1dfea60$, $aecd79312$rdb23-2a$aecd79312$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aef9da05e$ac81f392-a5c3-471b-b0d8-aac0180dbe48$aef9da05e$::uuid, $acca436b9$### (a) ER diagram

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

**Mapping rules used**: one table per entity; subclass PILOT gets the superclass key emp\_id as PK and FK; N : 1 relationships (CARRIED\_BY, ALLOTTED) become FKs on the N side with NOT NULL for total participation; M : N relationships (BOOKS, CAN\_FLY) become separate tables whose PK is the pair of keys; *seat\_no* goes with the BOOKS relationship, and UNIQUE(flight\_no, seat\_no) stops a seat from being sold twice. Total: **7 relations**.$acca436b9$, $ae72723ca$Put seat_no on the BOOKS relationship, not on PASSENGER or FLIGHT; "carried out by a single airplane" and "allotted to only one flight" fix the N:1 cardinalities.$ae72723ca$, $a0a195a90$[{"point": "Assumptions stated", "marks": 1}, {"point": "Entities with attributes and keys (pilot as employee)", "marks": 3}, {"point": "Relationships with correct cardinality and participation, seat_no on BOOKS", "marks": 3}, {"point": "Relational schema with PK / FK for all relations", "marks": 5}]$a0a195a90$::jsonb, 12, $a832658d6$written$a832658d6$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afe5b0374$5e51d078-54aa-4abb-9d96-9a77d0c6f0c4$afe5b0374$::uuid, $ab42cdbf8$**Extraneous attribute**: an attribute A in an FD α → β of F is **extraneous** if it can be removed without changing F⁺.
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

Check: under F<sub>c</sub>, Z⁺ = {Z, W, Y, X}, so Z → WXY still holds; F ≡ F<sub>c</sub>.$ab42cdbf8$, $a5e3a6c2e$Define extraneous for both sides, then follow the order: split RHS, remove extraneous LHS attributes, remove redundant FDs, union. Z → X is the only redundant FD (via Z → W → X).$a5e3a6c2e$, $a81541ca5$[{"point": "Definition of extraneous attribute", "marks": 1}, {"point": "RHS split and extraneous-attribute check on WY → Z", "marks": 1}, {"point": "Redundant FD Z → X found with closures", "marks": 1}, {"point": "Final canonical cover {W→X, Y→X, Z→WY, WY→Z}", "marks": 1}]$a81541ca5$::jsonb, 4, $ae01288f8$written$ae01288f8$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4eb1ae69$d1dbbe7c-dc8a-47ec-a7ee-51108374878a$a4eb1ae69$::uuid, $a7154be9c$BCNF requires that for every non-trivial X → Y, **X is a super key**. 3NF also allows X → Y when **Y is a prime attribute**. So every BCNF relation is in 3NF, but not the reverse.

```
R(Student, Course, Teacher)   F = { Student Course → Teacher,  Teacher → Course }
Candidate keys: {Student, Course}, {Student, Teacher}   → all three attributes are prime
Teacher → Course : Teacher is not a super key, but Course is prime  → allowed in 3NF, violates BCNF
```

R is in 3NF but **not in BCNF** (redundancy: a teacher's course is repeated for every student), which shows BCNF is the stricter form.$a7154be9c$, $aece30dad$The example must have a non-key determinant whose RHS is prime; otherwise it is not even in 3NF.$aece30dad$, null, 1, $a157c2386$website$a157c2386$, $a34f1d04c$es24-1b$a34f1d04c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aec6b8046$e485ab11-7c0d-40a6-9d3f-cee6ca372645$aec6b8046$::uuid, $a19f4e77e$**Step 1: candidate key.** A and B never appear on a right side, so both are in every key.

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

> **Note:** a 3NF decomposition would be R1(A, B, C), R2(B, C, D), R3(C, E).$a19f4e77e$, $ab4eccd6f$BC → D is not a partial dependency because BC is not a proper subset of the key AB; it is transitive. Show A⁺ and B⁺ to prove 2NF.$ab4eccd6f$, $a6d56f2f3$[{"point": "Closure and candidate key AB", "marks": 1.5}, {"point": "FD-by-FD check (no partial, transitive dependencies)", "marks": 1.5}, {"point": "Conclusion: 2NF", "marks": 1}]$a6d56f2f3$::jsonb, 4, $af13dfd6b$written$af13dfd6b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac2d4f786$4256141b-7037-4a7c-b0e8-724b9699346c$ac2d4f786$::uuid, $a739b6e57$**a. Candidate keys**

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

**Lossless**: each split was on X → Y with X a key of one part (C in R1, D in R2). **Dependency preserving**: C → A in R1, D → B in R2, CE → D in R3, so all FDs are kept.$a739b6e57$, $a5388f4b9$Do not stop at "not in BCNF": the question asks for the best NF, which is 1NF because of the partial dependency C → A. Decompose on one violating FD at a time and re-check each part.$a5388f4b9$, $a1f748efe$[{"point": "Closure of CE and conclusion that CE is the only candidate key", "marks": 1.5}, {"point": "Partial dependency C → A identified, highest NF = 1NF", "marks": 1.5}, {"point": "BCNF decomposition into (C,A), (D,B), (C,D,E) with justification", "marks": 2}]$a1f748efe$::jsonb, 5, $af35a443c$website$af35a443c$, $af7e8ee6d$es24-2a$af7e8ee6d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2ffe5fab$ba8d52dd-d490-468b-856f-bfedd2e210a8$a2ffe5fab$::uuid, $aa09408c5$F = {UV→WX, U→V, VY→XU, Y→X, W→X}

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

**Verification**: under F<sub>c</sub>, {U, V}⁺ = {U, V, W, X} (gives UV → WX), {V, Y}⁺ = {V, Y, U, X, W} (gives VY → XU), and every FD of F<sub>c</sub> is implied by F, so F ≡ F<sub>c</sub>. (Candidate keys of R: UY and VY.)$aa09408c5$, $add36070e$Do the extraneous-attribute step before the redundant-FD step; U → X becomes redundant only after UV → W has been reduced to U → W.$add36070e$, $a2b5da947$[{"point": "Splitting RHS into single attributes", "marks": 1}, {"point": "Extraneous V found in UV→W, UV→X, VY→X with closures", "marks": 2}, {"point": "Redundant FD U → X removed (closure test for every FD)", "marks": 1.5}, {"point": "Final canonical cover {U→VW, VY→U, Y→X, W→X} with check", "marks": 1.5}]$a2b5da947$::jsonb, 6, $a30a71b47$written$a30a71b47$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d8e0604$89127754-ce59-4e28-9e24-d43c63a5cc31$a6d8e0604$::uuid, $a3a54bf87$### (a) Candidate keys, prime and non-prime attributes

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

This is lossless, but AB → C is no longer preserved, so the 3NF design {R1, R2} is usually preferred.$a3a54bf87$, $ad14f471d$Find both keys (AB and AC) before classifying: C → D is partial because C is part of the key AC. Mention that BCNF here loses AB → C.$ad14f471d$, $a809af823$[{"point": "Closures and candidate keys AB, AC", "marks": 1.5}, {"point": "Prime / non-prime attributes", "marks": 0.5}, {"point": "Partial dependency C → D: not 2NF, so not 3NF or BCNF", "marks": 1.5}, {"point": "Lossless 3NF decomposition R1(A,B,C), R2(C,B,D)", "marks": 1.5}, {"point": "BCNF decomposition and dependency-preservation remark", "marks": 1}]$a809af823$::jsonb, 6, $ad310b17d$written$ad310b17d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab1283c36$b90981ca-82bc-4fa3-a606-2b403243e52a$ab1283c36$::uuid, $a9996f4c7$### (a) Canonical cover of F = {A→BC, B→C, A→B, AB→C}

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

F ⊆ F<sub>c</sub>⁺ and F<sub>c</sub> ⊆ F⁺, therefore **F ≡ F<sub>c</sub>**.$a9996f4c7$, $aaaee5bfb$This is Korth's standard example: show both the LHS extraneous test (A in AB → C) and the RHS extraneous test (C in A → BC), then prove equivalence in both directions.$aaaee5bfb$, $afb5d072b$[{"point": "Union of A→BC and A→B", "marks": 1}, {"point": "A extraneous in AB → C", "marks": 1.5}, {"point": "C extraneous in A → BC; Fc = {A→B, B→C}", "marks": 1.5}, {"point": "Equivalence shown in both directions with closures", "marks": 2}]$afb5d072b$::jsonb, 6, $a39aad0e9$written$a39aad0e9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1c600ce5$6c34170e-93ef-4f4e-bb2d-d689441ace09$a1c600ce5$::uuid, $a497806cf$### (a) The decomposition is lossy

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

Rule used: choose X = the common attribute and Y so that X⁺ covers all of R1 or all of R2.$a497806cf$, $a57b727fc$Use the test R1 ∩ R2 → R1 or R1 ∩ R2 → R2 and show a small counter-example instance for the lossy case.$a57b727fc$, $a9735200e$[{"point": "Lossless-join test stated", "marks": 1}, {"point": "Lossy shown (empty / non-key intersection, spurious tuple example)", "marks": 2}, {"point": "Single FD X → Y making it lossless, with closure justification", "marks": 2}]$a9735200e$::jsonb, 5, $a44fa5624$written$a44fa5624$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6e6e82bf$f8328998-22d1-4a4c-83de-78e092c91a8e$a6e6e82bf$::uuid, $acacd3301$### (a) Candidate keys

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

BCNF requires every determinant to be a super key. The determinants A, B and E are all candidate keys, so **S is in BCNF** (and therefore also in 3NF).$acacd3301$, $ac504f4ac$Compute all three closures; once A, B, E are all keys, every FD has a key on the left and both answers are yes.$ac504f4ac$, $a0293c974$[{"point": "Closures and candidate keys A, B, E", "marks": 2}, {"point": "3NF: yes, with FD-by-FD justification", "marks": 1.5}, {"point": "BCNF: yes, every determinant is a key", "marks": 1.5}]$a0293c974$::jsonb, 5, $a8828b3e3$written$a8828b3e3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0e3f65da$7f6320d9-37d2-4288-9c30-f39e0db49869$a0e3f65da$::uuid, $aec8c0763$**Given**: r = 50000, B = 1024 bytes, R = 256 bytes, index entry R<sub>i</sub> = 8 + 8 = 16 bytes; records are unspanned.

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

> **Also know:** Using the primary index instead: binary search on the index file ⌈log<sub>2</sub> 196⌉ = 8 accesses, plus 1 access to the data block = **9** block accesses, a saving of 5 accesses. A two-level (multilevel) index would need only ⌈196 / 64⌉ = 4 second-level blocks, then 1 top block: 3 index levels + 1 = 4 accesses.$aec8c0763$, $a97e9b72b$Use floor for blocking factors and ceiling for block counts and log₂. A primary index has one entry per data **block**, not per record (that would be a dense index of 782 blocks).$a97e9b72b$, $a01f8c94c$[{"point": "Blocking factors 4 and 64", "marks": 1}, {"point": "Data blocks 12500 and index blocks 196 (one entry per block)", "marks": 1.5}, {"point": "Binary search 14 block accesses with log working", "marks": 1.5}]$a01f8c94c$::jsonb, 4, $a8ff06ca3$website$a8ff06ca3$, $aa38d1b22$ea22-7b$aa38d1b22$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a38068794$9891c57c-d5c9-4487-983e-7a2bcbdebc0b$a38068794$::uuid, $a5cd14141$**Given**: r = 50000, B = 1024 bytes, R = 256 bytes, index entry R<sub>i</sub> = 8 + 8 = 16 bytes, unspanned records. A **secondary index** is on a **non-ordering** field, so it is **dense**: one index entry per record.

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

> **Note:** Compared with a primary index (196 index blocks, sparse), the secondary index is larger (782 blocks) because it must have an entry for every record.$a5cd14141$, $a324ae139$The key difference from a primary index: a secondary index is dense, so index entries = 50000 (782 blocks), not 12500. Use floor for blocking factors and ceiling for block counts and log₂.$a324ae139$, $a020ab76a$[{"point": "Blocking factors 4 and 64", "marks": 1}, {"point": "Data blocks 12500 and dense index blocks 782", "marks": 1.5}, {"point": "Binary search 14 accesses (log working), with linear-search / index remark", "marks": 1.5}]$a020ab76a$::jsonb, 4, $a86909107$adapted$a86909107$, $ae26a8cc2$ea22-7b$ae26a8cc2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adb1c8f8a$8c05709c-73f8-407a-b802-8e464c9cd1dc$adb1c8f8a$::uuid, $a6d36fc15$**Assumption**: the file is ordered on the key, so the first index level is a **sparse primary index** (one entry per data block). The dense case is shown after.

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

![Three-level index, fan-out 64](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679381/focus_fox/pyq_answers/dbms/es24-6a-46f830345c.png)

*Three-level index, fan-out 64*

> **Also know:** **If the index is dense** (unordered file / secondary key): level 1 has one entry per record: ⌈50000 / 64⌉ = ⌈781.25⌉ = 782 blocks, level 2 ⌈782 / 64⌉ = 13, level 3 = 1 → 796 index blocks, still 3 levels and 4 block accesses.$a6d36fc15$, $adb20a1cf$Use floor for blocking factor (a record cannot span blocks) and ceiling for number of blocks. State the sparse/dense assumption; both are accepted if consistent.$adb20a1cf$, $a138f6d73$[{"point": "Blocking factors 4 and 64", "marks": 2}, {"point": "Data blocks 12500", "marks": 1}, {"point": "Index levels 196, 4, 1 and total 201 index blocks", "marks": 2}]$a138f6d73$::jsonb, 5, $a00bcca88$website$a00bcca88$, $a5acf82f0$es24-6a$a5acf82f0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a401af1d1$5288619a-a419-429e-a9fc-7843f37be19d$a401af1d1$::uuid, $aec83df12$| Composite key | Composite attribute |
|---|---|
| A **key made of two or more attributes** that together identify a tuple uniquely (no single one of them does). | An **attribute that can be divided into sub-attributes**, each with its own meaning. |
| Concept of **uniqueness / identification** (relational and ER level). | Concept of the **structure of one attribute** (ER level); flattened into its simple parts when mapped to tables. |
| e.g. ENROLL(<u>roll\_no, course\_id</u>, grade): neither roll\_no nor course\_id alone is unique, the pair is. | e.g. Name → (first\_name, middle\_name, last\_name); Address → (street, city, pin). |

So a composite key is a set of attributes; a composite attribute is one attribute with internal structure. A composite attribute can be part of a key, but the two ideas are independent.$aec83df12$, $a68db8947$Give one example of each; the examiner wants the "key = identification, attribute = structure" contrast.$a68db8947$, null, 1, $a6e36ad11$website$a6e36ad11$, $a38192d0e$ea22-1a$a38192d0e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aebba34fc$d7f4e7d5-8d07-4440-a2d8-6fc32adcf637$aebba34fc$::uuid, $a0e0f3964$The **hierarchical data model** stores data as records arranged in a **tree** (each child has exactly one parent, parent–child links). Its disadvantages:

- **No M : N relationships**: a child can have only one parent, so many-to-many data must be duplicated → **redundancy** and possible inconsistency.
- **Rigid structure**: adding or changing relationships requires reorganising the whole tree.
- **Navigational access**: queries must follow the path from the root; access to a child only through its parent, so ad-hoc queries are hard.
- **Insertion / deletion anomalies**: a child cannot be inserted without a parent; deleting a parent deletes all its children.
- **Lack of data independence**: application programs depend on the physical tree structure.$a0e0f3964$, $a3b8933e4$Mention the one-parent tree restriction first; most other disadvantages (redundancy, anomalies) follow from it.$a3b8933e4$, null, 2, $ae2b3fd3e$written$ae2b3fd3e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5ca4dc12$a95b60fe-05c3-43df-859f-bbe0c14a771a$a5ca4dc12$::uuid, $a567c1ae1$A super key is any superset of a candidate key. Use inclusion-exclusion:

```
|SK containing A₁A₂|          = 2^{n−2}   (other n−2 attributes free)
|SK containing A₂A₃|          = 2^{n−2}
|SK containing both (A₁A₂A₃)| = 2^{n−3}

Super keys = 2^{n−2} + 2^{n−2} − 2^{n−3} = 2^{n−1} − 2^{n−3} = 3 · 2^{n−3}
```

Check, n = 3: {A₁A₂, A₂A₃, A₁A₂A₃} = 3 = 3·2⁰ ✓. For n = 5 the answer is 12.$a567c1ae1$, $a40eb9168$Do not simply add 2<sup>n−2</sup> + 2<sup>n−2</sup>: the super keys containing A₁A₂A₃ are counted twice and must be subtracted once.$a40eb9168$, null, 1, $adfcc2955$website$adfcc2955$, $a68b73e26$ea22-1b$a68b73e26$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a12fa82b7$49a4d367-b907-4616-baf0-697d7b4f51d0$a12fa82b7$::uuid, $a154b9304$The **network data model** (CODASYL) stores records connected by **links / owner–member sets**, forming a graph, so a record can have several parents. Its disadvantages:

- **Complexity**: the many pointers (sets) make the schema and its maintenance complex.
- **Navigational, record-at-a-time access**: programmers must traverse links explicitly; no simple declarative query language.
- **Lack of structural (data) independence**: changing a set or link structure forces application programs to change.
- **M : N relationships** still need an extra link (intersection) record type.
- Difficult to design and use for end users compared with tables in the relational model.$a154b9304$, $ab55254a2$Contrast with the relational model: the network model is navigational and structurally dependent.$ab55254a2$, null, 2, $a45dd4cce$written$a45dd4cce$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1a55dd7c$f9c96f63-ad28-4308-b8dd-b946434b2554$a1a55dd7c$::uuid, $a6c946dab$**Reading the diagram** (Korth convention: an arrow points to the "one" side, a double line is total participation):

- **R1**: arrows to both E1 and E2 → **one-to-one**; E1 has **total** participation (double line), E2 partial.
- **R2**: arrow to E3 → **many-to-one** from E2 to E3; E2 has **total** participation.
- Keys assumed: A for E1, C for E2, E for E3.

**Minimisation**: a 1:1 or N:1 relationship is merged into the table of the entity on the "many" / total side, so R1 and R2 need no table of their own:

```
E1_R1 (A, B, C)     C → FK to E2, UNIQUE, NOT NULL (E1 total in R1)
E2_R2 (C, D, E)     E → FK to E3, NOT NULL (E2 total in R2)
E3    (E, F, G)
```

**Minimum number of relations = 3.**$a6c946dab$, $a88f27b1d$E1 and E2 cannot be merged into one table here: only E1 is total in R1, so E2 entities without a partner would leave E1's key A NULL. Merging two entity sets is allowed only when the 1:1 relationship is total on both sides.$a88f27b1d$, null, 1, $a06ce5752$website$a06ce5752$, $a37377a5d$ea22-1c$a37377a5d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ab1e817$0b718dfa-b299-417a-ad48-2c809e6a78df$a4ab1e817$::uuid, $a87b9148d$The **relational data model** represents data as a collection of **tables (relations)** of rows and columns, related through common key values. Advantages:

- **Simplicity**: data is seen as tables, easy to understand and design.
- **Data independence**: logical and physical structures are separated; tables can be changed without rewriting programs.
- **Powerful declarative query languages** (relational algebra, SQL): the user says *what* to retrieve, not *how*.
- **Flexibility**: any relationship (1:1, 1:N, M:N) is expressed through keys and joins; no fixed access paths.
- **Integrity and normalisation**: keys, foreign keys and constraints, plus normal forms, reduce redundancy and anomalies.
- Strong mathematical foundation (set theory), multi-user support and security through views and GRANT.$a87b9148d$, $aea58c91f$Five or six crisp points are enough; mention data independence and SQL explicitly.$aea58c91f$, null, 2, $a5a52e545$written$a5a52e545$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a07cebb82$c5f998e1-b858-4fa1-9c98-08649a718778$a07cebb82$::uuid, $ad122642f$A **partial dependency** exists when a **non-prime attribute** is functionally dependent on a **proper subset of a candidate key** (not on the whole key). It can occur only when a candidate key is composite, and a relation with a partial dependency is **not in 2NF**.

> **Example:** RESULT(<u>roll\_no, course\_id</u>, student\_name, grade), key = {roll\_no, course\_id}  
>  roll\_no → student\_name is a partial dependency (student\_name depends on only part of the key); grade depends on the whole key (full dependency). Fix: split into STUDENT(<u>roll\_no</u>, student\_name) and RESULT(<u>roll\_no, course\_id</u>, grade).$ad122642f$, null, null, 1, $a339ea85f$website$a339ea85f$, $acf1f5fbb$ea22-1d$acf1f5fbb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8e02dd5c$8a9d2684-1397-4e02-a0b2-aed86ec83ef0$a8e02dd5c$::uuid, $a7180e8dd$The **Entity-Relationship (ER) model** is a high-level conceptual data model that describes data as **entities**, **attributes** and **relationships**, drawn as an ER diagram. Advantages:

- **Simple and easy to understand**: diagrams can be read by non-technical users, so it is a good communication tool between designers and users.
- **Visual representation** of the whole database structure (entities, keys, cardinality, participation).
- **Conceptual / DBMS-independent**: design is done before choosing a specific DBMS.
- **Easy conversion to tables**: well-defined rules map an ER diagram to a relational schema.
- **Expressive**: supports weak entities, specialisation / generalisation and aggregation; helps catch design errors early.$a7180e8dd$, $a625cbc0f$Stress that it is a conceptual design tool that is easy to convert into relations.$a625cbc0f$, null, 2, $ab9511278$written$ab9511278$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aefcc26e5$b2253299-98bf-4842-b70c-a2f476330a40$aefcc26e5$::uuid, $a15e5e90c$**True.** Take R(A, B) with atomic values (so it is in 1NF). Only four cases are possible for its non-trivial FDs:

| FDs that hold | Candidate key(s) | BCNF? |
|---|---|---|
| none | AB | Yes (no non-trivial FD to violate) |
| A → B | A | Yes, LHS A is a super key |
| B → A | B | Yes, LHS B is a super key |
| A → B and B → A | A, B | Yes, both LHS are super keys |

In every case the left side of each non-trivial FD is a super key, so **every binary relation is in BCNF**.$a15e5e90c$, null, null, 1, $a59277284$website$a59277284$, $ae93b960c$ea22-1e$ae93b960c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a702c6ccd$8fb81859-c525-42ff-9eca-613e58ce482a$a702c6ccd$::uuid, $a5b02468c$**Dirty read** (temporary update, W-R conflict): a transaction reads a value written by another transaction that has **not yet committed**. If the writer later aborts, the reader has used a value that never officially existed.

```
T1: R(A), W(A)                  ......  abort
T2:                R(A) (dirty), W(A), commit
```

**Blind write**: a transaction **writes a data item without reading it first** (e.g. T2: W(A) with no earlier R(A) in T2). Blind writes are what make some schedules **view serializable but not conflict serializable**.$a5b02468c$, null, null, 1, $a4e8be807$website$a4e8be807$, $abe085843$ea22-1f$abe085843$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac7e4f128$34fcdbad-cb2a-4ff5-94b4-b6b895835af9$ac7e4f128$::uuid, $a4ab05847$A schedule is **conflict serializable** if it is **conflict equivalent** to some serial schedule, i.e. it can be turned into a serial schedule by swapping adjacent **non-conflicting** operations. Two operations conflict if they belong to different transactions, access the same item and at least one is a write (R-W, W-R, W-W).

**Test**: draw the precedence graph (edge Ti → Tj for each conflicting pair where Ti's operation comes first). The schedule is conflict serializable **iff the graph has no cycle**; a topological order gives the equivalent serial schedule.$a4ab05847$, $a1e50b001$Strictly it is a schedule (not a transaction) that is conflict serializable: say so in one phrase.$a1e50b001$, null, 1, $a2c2f974a$website$a2c2f974a$, $a23f03379$es24-1h$a23f03379$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a336a8c34$43b98407-4a15-45b8-876b-11d0ffd245ce$a336a8c34$::uuid, $a05953aa6$| B tree | B+ tree |
|---|---|
| Keys and data (record pointers) stored in **all nodes**, internal and leaf | Record pointers only in **leaf nodes**; internal nodes hold only routing keys |
| Each key appears **once** in the tree | Keys of internal nodes are **repeated** in the leaves |
| Leaves are **not linked**; range query needs a tree traversal | Leaves form a **linked list**: fast sequential / range scans |
| Search may end at an internal node (faster for one key) | Every search goes to a leaf (uniform cost) |
| Deletion is complex (key may be in an internal node) | Deletion always from a leaf: simpler |
| Lower fan-out (internal nodes carry data pointers) | Higher fan-out, so a shorter tree |$a05953aa6$, null, null, 1, $ad058e9d2$website$ad058e9d2$, $a82108972$ea22-1h$a82108972$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7961bc42$c8e42002-d918-4727-ba24-9a8ee77d0a74$a7961bc42$::uuid, $aec724f6c$| Primary index | Clustering index |
|---|---|
| Data file is ordered on a **key** field (unique values) | Data file is ordered on a **non-key** field (duplicates allowed) |
| One index entry **per data block** (block anchor = first record of the block): sparse | One index entry **per distinct value** of the field, pointing to the first block holding that value: sparse |
| e.g. EMPLOYEE file sorted on emp\_id, index on emp\_id | e.g. EMPLOYEE file sorted on dept\_no, index on dept\_no |

A file can have at most one of the two, since it can be physically ordered on only one field. (Silberschatz uses "primary index" for any index whose search key defines the file's order, i.e. a clustering index; the distinction above is Elmasri & Navathe's.)$aec724f6c$, null, null, 1, $a3110a1d3$website$a3110a1d3$, $a9e9f66c3$ea22-1i$a9e9f66c3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aef0e9721$2c94a164-35f7-4f0c-9ef1-307166e0b606$aef0e9721$::uuid, $a6e23140d$A **Database Administrator (DBA)** is the person (or team) who has **central control over both the data and the programs** that access it. The DBA designs, implements, secures and maintains the database so that it is available, consistent and efficient for all users.

![Main responsibilities of the DBA](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679323/focus_fox/pyq_answers/dbms/ea22-2a-286060b994.png)

*Main responsibilities of the DBA*

**Roles / functions of the DBA** (Silberschatz):

1. **Schema definition**: creates the conceptual (logical) schema by executing DDL statements.
2. **Storage structure and access-method definition**: decides file organisation, indexes, physical placement of data.
3. **Schema and physical-organisation modification**: changes the schema or physical layout when requirements change or to improve performance.
4. **Granting authorization for data access**: decides who can see or change which data (GRANT / REVOKE, roles) and enforces security.
5. **Specifying integrity constraints**: keys, domain and referential constraints that the DBMS checks on every update.
6. **Routine maintenance**: periodic **backups** and **recovery** after failures, monitoring free disk space, performance monitoring and tuning, installing upgrades.
7. **Liaison with users**: understands user requirements, helps application developers, documents standards.$a6e23140d$, $a156da986$List at least five roles with one line each; "central control over data and programs" is the textbook definition.$a156da986$, $a68d60f1a$[{"point": "Definition of DBA (central control of data and programs)", "marks": 1}, {"point": "Schema, storage structure and modification roles", "marks": 1}, {"point": "Authorization / security and integrity constraints", "marks": 1}, {"point": "Backup, recovery, monitoring and tuning", "marks": 1}]$a68d60f1a$::jsonb, 4, $a10d2598f$website$a10d2598f$, $a64cf11af$ea22-2a$a64cf11af$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a16ffe35d$bb0e3e54-2577-4368-ae77-c8f234d8d135$a16ffe35d$::uuid, $adef4c986$**Answer: C. Exam(Exam_id, Exam_name, Stud_id)**

Mapping rules:
- Each strong entity gets its own table: **Student**(<u>stud_id</u>, S_name) (A) and **Exam**(<u>Exam_id</u>, Exam_name) (D).
- An **M:N** relationship always becomes a separate table holding the keys of both sides plus its own attributes: **Qualification**(<u>stud_id, Exam_id</u>, Qualified_date) (B).

Putting Stud_id inside Exam (C) is wrong: one exam is qualified by many students, so Exam would need one row per student, repeating Exam_name and breaking Exam_id as the key. Only a 1:N relationship is absorbed as a foreign key.$adef4c986$, $af2a2ef44$For M:N relationships the foreign keys go into a separate relationship table, never into either entity table.$af2a2ef44$, null, 1, $af5a492ee$written$af5a492ee$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0e33a001$d6e5049f-0de1-4846-856f-14273c520583$a0e33a001$::uuid, $a53e7491a$A **self-referential (recursive / unary) relationship** is a relationship in which the **same entity set participates more than once in different roles**. Role names on the lines say which role each participation plays. Example: an EMPLOYEE *supervises* other EMPLOYEEs (roles: supervisor and subordinate).

![Recursive 1:N relationship SUPERVISES on EMPLOYEE with role names (arrow towards the supervisor role)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679324/focus_fox/pyq_answers/dbms/ea22-2b-22785529c7.png)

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

> **Note:** For a **M:N** self-referential relationship (e.g. COURSE has prerequisite COURSE) 2 tables are needed: COURSE(<u>course\_id</u>, ...) and PREREQ(<u>course\_id, prereq\_id</u>), both columns foreign keys to COURSE.$a53e7491a$, $a965324c8$Always write the role names on the two lines of a recursive relationship; without them the diagram is ambiguous and loses marks.$a965324c8$, $af4c4f5e3$[{"point": "Definition with roles", "marks": 1}, {"point": "ER diagram with role names and cardinality", "marks": 1}, {"point": "Minimum 1 table with self-referencing FK schema", "marks": 1.5}, {"point": "All keys (PK, FK) named", "marks": 0.5}]$af4c4f5e3$::jsonb, 4, $aa5d552c5$website$aa5d552c5$, $af85d1dba$ea22-2b$af85d1dba$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a78eb65a8$1522ac08-43ed-47d1-ab79-629a1c53fc63$a78eb65a8$::uuid, $a704b1e57$**Answer: B. 4 tables**

| Table | Why |
|---|---|
| E1(<u>a1</u>, …) | strong entity |
| E1_mobile(<u>a1, mobile_no</u>) | a **multivalued attribute** always needs its own table |
| E2(<u>b1</u>, …, a1) | strong entity; **T1 (1:N)** is absorbed by adding the key of the "one" side as a foreign key on the "many" side |
| T2(<u>a1, b1</u>) | **T2 (M:N)** always needs its own table |

```
2 entities + 1 multivalued attribute + 1 M:N relationship = 4
```$a704b1e57$, $adb9e1cdd$Count +1 for every multivalued attribute and every M:N relationship; 1:1 and 1:N relationships need no extra table.$adb9e1cdd$, null, 1, $a9e936691$adapted$a9e936691$, $a5542c727$es25-1b$a5542c727$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aee6e379f$bd8677bb-80b8-444f-bdb1-46ad715b3d78$aee6e379f$::uuid, $a16c85db6$**Answer: C. R(a1, b2, r1)**

A many-to-many relationship is mapped to its own table containing the **primary keys of both participating entity sets** plus the relationship's **own attributes**:

```
R( a1, b2, r1 )     PK = (a1, b2)
     a1 → FK to E1,  b2 → FK to E2
```

A copies all attributes (only keys are needed), B uses b1, which is not the key of E2, and D contains r2, which does not exist.$a16c85db6$, $a75a8366b$Pick the KEY of each entity (here b2, not b1) plus the relationship's own attributes; non-key attributes stay in the entity tables.$a75a8366b$, null, 1, $af2280a9e$written$af2280a9e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaa2db4e9$e34c8f76-f974-4df0-bf97-4da911940d58$aaa2db4e9$::uuid, $aa9632c8b$**Answer: B.** Student(<u>username</u>), Assignment(<u>shortname</u>, due_date, url), Submission(<u>username, shortname, version</u>, submit_date, data)

- Strong entities map directly: Student and Assignment keep only their own attributes.
- **Submission** is a **weak entity** with two identifying owners, so its table gets the **primary keys of both owners** (username, shortname) plus its **partial key** (version); together they form its primary key. username and shortname are also foreign keys.
- Identifying relationships submit and complete need **no table** of their own (they are captured by those foreign keys).

A lacks the owners' keys (version alone cannot identify a submission); C and D wrongly add attributes to Assignment / Student.$aa9632c8b$, $a6ca2c587$Weak entity table = owners' keys + partial key (all together form the PK); identifying relationships produce no separate table.$a6ca2c587$, null, 1, $a21ae56c9$written$a21ae56c9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9889e60$e2604d7f-66c3-4c6e-8d45-5736561f1f63$aa9889e60$::uuid, $ace46a28f$**Armstrong's axioms** are inference rules for deriving all FDs implied by a set F (computing F⁺). They are **sound** (derive only FDs that really hold) and **complete** (derive every FD in F⁺).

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
>  AD → BE: AD → B (augment A → B, then decomposition) and AD → E, union.$ace46a28f$, $ad6a88344$State "sound and complete". Proving at least one derived rule (union or pseudo-transitivity) from the axioms gives the extra marks.$ad6a88344$, $af9ceb184$[{"point": "Three axioms stated correctly", "marks": 1.5}, {"point": "Examples for the axioms", "marks": 1}, {"point": "Union, decomposition, pseudo-transitivity stated", "marks": 1.5}, {"point": "Derivation / proof example", "marks": 1}]$af9ceb184$::jsonb, 5, $a45a52dc8$website$a45a52dc8$, $a8771c1d0$ea24-4b$a8771c1d0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac973603f$8078292c-014a-45aa-bc18-8d4f62809548$ac973603f$::uuid, $aeaee8c7d$**Answer: B**

```
{ T | ∃S ∈ Student ∃F ∈ Faculty ∃T1 ∈ Teach ∃D ∈ Domain
      ( S.roll = T1.roll ∧ T1.fid = F.fid ∧ F.specialization = D.specialization
        ∧ S.city = 'BBSR' ∧ D.subject = 'DBMS' ∧ T.fname = F.fname ) }
```

We need **some** student from BBSR taught by the faculty, and **some** domain row saying that faculty's specialization covers DBMS: every variable is **existentially** quantified, and T.fname = F.fname returns the name.

- A uses ∀S: it would demand that *every* student is from BBSR and taught by F.
- C uses ∀S and ∀F: impossible condition.
- D uses ∀F and never assigns T.fname, so the result is not defined.$aeaee8c7d$, $a04920071$'Find X who does Y with some Z' needs ∃; ∀ is used only for 'all' (division) queries.$a04920071$, null, 1, $a8757fc94$written$a8757fc94$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae30c1e96$22bcf472-d451-4827-a620-46d78f8d520a$ae30c1e96$::uuid, $a8b8f36ce$**Assumptions**: names are not unique, so surrogate ids are used (artist\_id, album\_id, track\_id). Every playback is a separate event (needed to count plays), so PLAYBACK is a **weak entity** of TRACK, identified by the start time played\_at (partial key). Counts per artist / album / track are derived by following TRACK → ALBUM → ARTIST, so they are not stored.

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

Relational view (for reference): ARTIST(<u>artist\_id</u>, name), ALBUM(<u>album\_id</u>, name, artist\_id FK), TRACK(<u>track\_id</u>, name, length\_sec, album\_id FK), PLAYBACK(<u>track\_id, played\_at</u>), track\_id FK. "Last played" = MAX(played\_at) per track; play counts = COUNT(\*) grouped by track / album / artist.$a8b8f36ce$, $afc81f5de$Storing only a "last\_played" attribute on TRACK loses marks: the requirement also asks for the number of plays, so each playback must be recorded (weak entity or a multivalued attribute).$afc81f5de$, $adaf4365f$[{"point": "Entities and attributes (artist, album, track, playback)", "marks": 1}, {"point": "Relationships including weak entity / identifying relationship for playback", "marks": 1}, {"point": "Keys of every entity (partial key for weak entity)", "marks": 1}, {"point": "Cardinality and participation for each relationship", "marks": 1}]$adaf4365f$::jsonb, 4, $a4884d314$website$a4884d314$, $a8f42c340$ea22-3b$a8f42c340$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02805c5e$c7248258-8a89-4dd4-adb7-832f9d3860e1$a02805c5e$::uuid, $a1e4d9cd3$**Answer: A** (D gives the same result)

```
π_sname( σ_cost>2000 ( SUPPLIER ⋈ PART ⋈ CATALOG ) )
```

SUPPLIER ⋈ PART has no common attribute (a Cartesian product), and joining with CATALOG on (sid, pid) keeps exactly the matching supplier–part–catalog rows; selecting cost > 2000 and projecting sname gives the required supplier names.

- B projects all attributes, not the names.
- C has no sname / address after PART ⋈ CATALOG, so it is invalid.
- D, π_sname(σ_cost>2000(SUPPLIER ⋈ CATALOG)), is also correct and cheaper, because PART is not needed.

> **Note:** As printed, both A and D return the same relation. A is the expected key (it uses all three relations); state that D is equivalent if asked to justify.$a1e4d9cd3$, $a9eac2172$Check every option for missing attributes after a projection or join; an unnecessary join (PART in A) does not change the result.$a9eac2172$, null, 1, $afec6807d$written$afec6807d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afaad0f85$5217d6a4-61c1-4bc0-8917-5d7c322cb58d$afaad0f85$::uuid, $a4a901584$**Answer: C.** The agency names of agencies located in the same city as the passenger with passenger id 234.

Reading inside out:
1. σ<sub>pid=234</sub>(passenger): the single passenger 234 (with pcity).
2. agency ⋈<sub>acity=pcity</sub> …: theta join, keeps agencies whose city equals that passenger's city.
3. π<sub>aname</sub>: only the agency names.

A says "details" (but only aname is projected); B and D ignore the join condition or the selection.$a4a901584$, $addf88e9f$Read relational algebra from the innermost σ outwards, and match the final π to the wording ('names', not 'details').$addf88e9f$, null, 1, $a6eaab0ae$adapted$a6eaab0ae$, $ad6c83112$mid25-4a$ad6c83112$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a97115c35$aa578f4e-3624-428b-a347-a4b6198c1beb$a97115c35$::uuid, $a08f29278$Column names are written as Book\_id, Book\_name, Cost, Author.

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

> **Example:** Author ABC has books costing 500, 400, 400, 300. For the 400 books: a 500 book exists above and no chain "x > y > 400" exists, so both 400 books are returned. For 300: 500 > 400 > 300 exists, so it is rejected. For 500: nothing costs more, rejected.$a08f29278$, $a95c13e33$"Second costly" is usually taken as the second highest distinct cost; mention how ties are treated. Using MAX() in part 2 gets zero marks because the question forbids aggregates.$a95c13e33$, $a87553cf7$[{"point": "Query 1: filter on author, ORDER BY Cost DESC, limit 5", "marks": 2}, {"point": "Query 2: correct correlated EXISTS / NOT EXISTS logic without aggregates", "marks": 2}]$a87553cf7$::jsonb, 4, $abfd75ca8$website$abfd75ca8$, $aebc99f9a$ea22-4a$aebc99f9a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afe49d13d$1352ada0-c93c-4756-9910-6999653183d8$afe49d13d$::uuid, $a9e505f34$**Answer: C. 15**

A, B, C and D are each a candidate key, so **any non-empty set** of attributes contains at least one key and is a super key:

```
Super keys = 2^4 − 1 = 15   (all non-empty subsets of {A, B, C, D})
```

Only the empty set is excluded.$a9e505f34$, $afddee0ab$When every attribute alone is a key, the count is simply 2^n − 1; otherwise use inclusion–exclusion over the candidate keys.$afddee0ab$, null, 1, $aa84b466c$written$aa84b466c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7a9fd2ce$188c4213-b4be-4c04-9b4a-d85ded6e9cda$a7a9fd2ce$::uuid, $adccfb934$**1) Names of students enrolled in exactly two courses**: there exist two enrolments of the student with different courses, and there is **no third** enrolment with a course different from both.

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

> **Also know:** Equivalent relational algebra for (2): Student ⋈ ((Enroll ÷ π<sub>Cid</sub>(σ<sub>Faculty='Korth'</sub>(Course))) ∩ π<sub>Sid</sub>(Enroll ⋈ σ<sub>Faculty='Navathe'</sub>(Course)))$adccfb934$, $ab49fab3f$'Exactly two' needs both halves: at least two (two ∃ with different Cid) AND not three (¬∃ a third). 'All' is written with ∀ and an implication (¬P ∨ Q).$ab49fab3f$, $a830eacb5$[{"point": "Query 1: two distinct enrolments and no third (¬∃)", "marks": 2}, {"point": "Query 2: ∀ over Korth's courses and ∃ for a Navathe course", "marks": 2}]$a830eacb5$::jsonb, 4, $a14ffdb1c$adapted$a14ffdb1c$, $ad32a1b7d$ea22-4b$ad32a1b7d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a25b56609$59a2a57f-f87d-4229-8121-c7b297e69f08$a25b56609$::uuid, $aa8a2a3d0$**Answer: D. 8**

Every super key must contain the candidate key AB; each of the remaining n − 2 = 3 attributes (C, D, E) may be included or not:

```
Super keys = 2^(5 − 2) = 2^3 = 8
AB, ABC, ABD, ABE, ABCD, ABCE, ABDE, ABCDE
```$aa8a2a3d0$, $af8a25d56$With a single candidate key of k attributes in an n-attribute relation, the number of super keys is 2^(n−k).$af8a25d56$, null, 1, $af35a6edf$written$af35a6edf$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a184a7ad6$39182e98-9379-4968-9dd4-bef238116a08$a184a7ad6$::uuid, $abe3de5b5$**Answer: B. A→C and B→E**

An FD is redundant if it can be derived from the remaining FDs:

```
A→C : without it, A⁺ = {A, B, D, C, E}  (A→B, B→C)   ⇒ contains C → redundant
B→E : without it, B⁺ = {B, C, E}         (B→C, C→E)   ⇒ contains E → redundant
A→B : without it, A⁺ = {A, C, D, E}      no B           → needed
B→C : without it, B⁺ = {B, E}            no C           → needed
C→E : without it, C⁺ = {C}               no E           → needed
```

Removing both A→C and B→E together still leaves them derivable (by transitivity), so F<sub>min</sub> = {A→B, A→D, B→C, C→E}.$abe3de5b5$, $afd92cb52$Test each FD by computing the LHS closure with that FD removed; if the RHS is still reached, the FD is redundant.$afd92cb52$, null, 1, $a2a78a912$written$a2a78a912$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab32e8e27$7bd93955-1ae7-4b25-84a1-696a78df35d5$ab32e8e27$::uuid, $ade7e0a9f$**Answer: B. Both I and II are true**

- **I.** All values are atomic, so R is in **1NF**. (Key of R: {AB}⁺ = ABCDE, so AB is the candidate key.)
- **Lossless:** R1 ∩ R3 = B and B → D, so B is a key of R1(B, D): R1 ⋈ R3 = (A, B, C, D) is lossless. Then (ABCD) ∩ R2 = C and C → E, a key of R2(C, E): lossless.
- **Dependency preserving:** projections give B→D (R1), C→E (R2), AB→C (R3). From these, AB→C, C→E and B→D give AB→CDE, so F is preserved. Hence **II is true, III is false**.
- **IV** is also true (R1, R2 are 2-attribute relations; R3 has only AB→C with AB its key), but no option lists I, II and IV together, so the best answer is **B**.$ade7e0a9f$, $aa48ca6b0$Check lossless join pairwise (common attribute must be a key of one side) and dependency preservation by taking the union of the projected FDs.$aa48ca6b0$, null, 1, $af88c9f40$written$af88c9f40$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4289980b$0f4f2387-634b-451b-82ab-e0a31a57ce43$a4289980b$::uuid, $abd22a4e8$**Two-Phase Locking (2PL)** is a lock-based concurrency control protocol that guarantees **conflict serializability**. Each transaction obtains shared (S) locks to read and exclusive (X) locks to write, and issues its lock and unlock requests in **two phases**:

1. **Growing phase**: the transaction may obtain locks (and upgrade S → X) but may **not release** any lock.
2. **Shrinking phase**: once it releases its first lock, it may release locks (and downgrade X → S) but may **not obtain** any new lock.

The moment it acquires its last lock is the **lock point**. Conflicting transactions are serialized in the order of their lock points.

![Number of locks held under 2PL](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679328/focus_fox/pyq_answers/dbms/ea22-5a-b3b3989580.png)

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
- **Conservative 2PL**: all locks obtained before the transaction starts → deadlock-free.$abd22a4e8$, $a42e4511c$In the example, show that no lock is requested after the first unlock; mark the lock point explicitly.$a42e4511c$, $a47656126$[{"point": "Growing / shrinking phases and lock point", "marks": 1.5}, {"point": "Worked example schedule with lock/unlock", "marks": 1.5}, {"point": "Properties (serializability, deadlock, cascading rollback) and variants", "marks": 1}]$a47656126$::jsonb, 4, $ae1429e58$website$ae1429e58$, $a864d4ce1$ea22-5a$a864d4ce1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7ede7425$7538ee50-b85f-4e99-8e69-85ed8dc0d640$a7ede7425$::uuid, $aa43e1145$**Answer: C. ABCE**

A super key must contain a key. The primary key is **AD**, so every super key must include **both A and D**.

| Option | Contains A and D? | Super key? |
|---|---|---|
| ACDE | yes | yes |
| ABCD | yes | yes |
| ABCE | no D | **no** |
| ABCDE | yes | yes |$aa43e1145$, $a3b29d1c3$A super key is any superset of a candidate key; just check which option misses an attribute of the key.$a3b29d1c3$, null, 1, $aedbf4c2d$written$aedbf4c2d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a626561e6$be126fdf-cf43-4772-8fe1-89439bd7ad0a$a626561e6$::uuid, $a35fb7ea3$A **timestamp TS(Ti)** is a unique, increasing number the DBMS gives each transaction when it starts (system clock or a logical counter). If Ti started before Tj then TS(Ti) < TS(Tj). The **timestamp-ordering protocol** makes the schedule equivalent to the serial schedule in timestamp order (older first), without locks.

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

**Properties:** guarantees conflict serializability (all edges go from older to younger, so the precedence graph has no cycle); **deadlock-free** (no waiting). Disadvantages: possible **starvation** of long transactions that keep restarting, cascading rollback unless commits are delayed (strict TO), overhead of storing two timestamps per item.$a35fb7ea3$, $ad0b4e554$Write the two rules as inequalities (TS(Ti) < W-TS(Q) etc.); trace a small example in a table. Mentioning Thomas' write rule earns credit.$ad0b4e554$, $a3945446e$[{"point": "Definition of timestamp and of R-TS / W-TS", "marks": 1}, {"point": "Read rule", "marks": 1}, {"point": "Write rules (both cases) and restart", "marks": 1}, {"point": "Worked example with a rollback", "marks": 1.5}, {"point": "Properties: serializable, deadlock-free, starvation", "marks": 0.5}]$a3945446e$::jsonb, 5, $a00402226$website$a00402226$, $a4c5280c0$ea24-3b$a4c5280c0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a259fa34d$975df5e4-d938-43f8-a31d-b02228a405ff$a259fa34d$::uuid, $ac93f780d$**Answer: D. EC**

E and C never appear on a right-hand side, so they must be in every key. Their closure:

```
{EC}⁺ = EC → F (C→F) → A (E→A) → D (EC→D) → B (A→B)
      = {A, B, C, D, E, F} = R
```

So **EC is the (only) candidate key**. The others fail: {AC}⁺ = ABCF, {AE}⁺ = ABE, {CD}⁺ = CDF (none contains both E and C).$ac93f780d$, $a4b4f8283$Start from the attributes that appear on no RHS; if their closure is R, that is the unique candidate key.$a4b4f8283$, null, 1, $af7da3870$written$af7da3870$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9016fa57$7c578b79-36e2-47e7-9d25-96a0345866cd$a9016fa57$::uuid, $a80269e21$E, F and H never appear on the right-hand side of any FD, so they must be in every key. Their closure:

```
{EFH}⁺ = EFH
      → G   (EF→G)
      → IJ  (F→IJ)
      → KL  (EH→KL)
      → M   (K→M)
      → N   (L→N)
{EFH}⁺ = {E,F,G,H,I,J,K,L,M,N} = R
```

No proper subset works (each of E, F, H is essential), so the **only candidate key is EFH**.$a80269e21$, $abc262f18$Start with the attributes that never appear on any RHS: they are in every key. If their closure is already R, that is the unique candidate key.$abc262f18$, null, 1, $aef6ea818$website$aef6ea818$, $a7e4a5261$es25-1e$a7e4a5261$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8e8f1e46$3e8c5b08-76de-4a00-be12-c98d66d7841d$a8e8f1e46$::uuid, $ace85c300$**Answer: B** (and, as printed, A is also false)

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

> **Note:** In the original GATE question option A reads {AB}⁺ = {ABCDG} (true) and the key is the {AF}⁺ option, i.e. **B** here. As printed, A is also false, so mention both.$ace85c300$, $a43cdd1e6$Compute every closure fully; AF cannot reach C or G because nothing on the right of an FD with LHS inside ADEF produces them.$a43cdd1e6$, null, 1, $ab6ec4109$written$ab6ec4109$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a80a93da5$66714f54-4f12-4dee-80c4-b466e24e829c$a80a93da5$::uuid, $ab742a40f$**Answer: A. Both deadlock-free and starvation-free**

This is the **wound–wait** scheme: if the requester T2 is **older** (TS(T2) < TS(T1)) it *wounds* (kills) the younger holder T1; if T2 is **younger** it waits.

- **Deadlock-free:** a transaction only ever waits for an **older** one, so the wait-for graph edges all go young → old and no cycle can form.
- **Starvation-free:** a killed transaction restarts with its **same (old) timestamp**, so it keeps getting older relative to new arrivals; eventually it is the oldest and is never killed again.$ab742a40f$, $ae22a18ef$Identify the scheme first (older kills younger = wound-wait, older waits = wait-die); both are deadlock-free and, with timestamps kept on restart, starvation-free.$ae22a18ef$, null, 1, $a74a0d3fc$written$a74a0d3fc$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a69eefe48$3e16a37c-f2fa-405e-aee9-cbce5ffe5ccf$a69eefe48$::uuid, $adac56cb8$1. **Attributes on no right-hand side**: RHS attributes are {G, B, C, F, H, A, E}. **D** never appears on a RHS, so D must be in **every** candidate key. D⁺ = {D}, so D alone is not a key.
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

**Candidate keys: AD, BD, DE, DF.** Prime attributes {A, B, D, E, F}; non-prime {C, G, H}.$adac56cb8$, $abd1e9e3d$Start with the attributes that never appear on a right side: they belong to every key. Then show why no key can avoid A, B, E and F (only C, G, H remain).$abd1e9e3d$, $af9a3acc8$[{"point": "D identified as essential (not on any RHS)", "marks": 1}, {"point": "Closures of A, B, E, F (and failing sets) shown", "marks": 1.5}, {"point": "All four candidate keys listed", "marks": 0.5}]$af9a3acc8$::jsonb, 3, $a61756ddb$website$a61756ddb$, $a8fe02112$ea22-6b$a8fe02112$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6107f80e$27b98f04-cdec-4dc1-9307-e9ccef73baa5$a6107f80e$::uuid, $a883de750$**Answer: D. A transaction reads a data item after it is written by an uncommitted transaction**

This is a **dirty read**. If the reader T<sub>j</sub> commits and the writer T<sub>i</sub> later aborts, T<sub>j</sub> has committed a value that never existed and cannot be rolled back: the schedule is **non-recoverable**.

> **Example:** W1(A) R2(A) C2 A1: T2 has already committed using T1's value.

In A and B no transaction consumes uncommitted (dirty) data, and C reads committed data, which is always safe.$a883de750$, $a5e8818a5$Recoverable schedule: if Tj reads from Ti, Ti must commit before Tj commits; a dirty read followed by an early commit breaks it.$a5e8818a5$, null, 1, $a6fc89b6c$written$a6fc89b6c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa453edf3$dfa78294-0ba1-41ce-ae1c-5f3f38e13c30$aa453edf3$::uuid, $a10340470$1. **Singleton right sides**: A → C, AB → C, C → D, C → I, CD → I, EC → A, EC → B, EI → C.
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

**Minimal cover**: { A → C, C → D, C → I, EC → A, EC → B, EI → C }, written compactly as { A → C, C → DI, EC → AB, EI → C }.$a10340470$, $a87a267e2$Remove extraneous LHS attributes before testing redundant FDs; both AB → C and CD → I disappear because they collapse to FDs already present.$a87a267e2$, null, 2, $ab64dd42b$website$ab64dd42b$, $aff75b6ba$ea22-6c$aff75b6ba$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a12cd17a1$65f14658-a945-4d96-9f33-6d445f007dce$a12cd17a1$::uuid, $a066ca6b4$**Answer: B. Atomicity problem**

**Atomicity** means a transaction is *all or nothing*. If a failure (power cut, crash) happens in the middle, e.g. after debiting account A but before crediting account B, only part of the updates are on disk and the database becomes inconsistent. File-processing systems suffer from this; a DBMS solves it with the **recovery manager** (log + undo of incomplete transactions).$a066ca6b4$, $a956142f5$Partial updates after a failure = atomicity; wrong values violating rules = integrity; duplicated data = redundancy.$a956142f5$, null, 1, $ad5d467ed$written$ad5d467ed$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae8abe41d$78cf896b-8ada-4b34-816c-5e56da3051d7$ae8abe41d$::uuid, $abea529d2$**Order 5** = at most 5 pointers per node → **at most 4 keys** per node (min 2 keys in a non-root node). When a node overflows with 5 keys it splits; **left biasing** means the left node keeps the extra key: leaf split 3 | 2 with the **first key of the right leaf copied up** to the parent (it stays in the leaf); an internal split would push the middle key up. Leaves are linked left to right.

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

**Final B+ tree**: root [10 | 13 | 20]; leaves [3 5 8 9] → [10 11 12] → [13 15] → [20 25 30]. Height 2; every key appears in a leaf, the root only routes (key k goes to the child whose range contains it, ≥ separator goes right).$abea529d2$, $a84a83cde$In a B+ tree a leaf split COPIES the separator up (it stays in the right leaf); only an internal-node split MOVES the key up. Draw the leaf links. State your order convention (order = max pointers) because some texts use order = min keys.$a84a83cde$, $a08dc8fbf$[{"point": "Order interpretation: max 4 keys, left-biased split rule", "marks": 1}, {"point": "Split on inserting 30 (root 20)", "marks": 1}, {"point": "Split on inserting 5 (root 10, 20)", "marks": 1}, {"point": "Split on inserting 11 (root 10, 13, 20)", "marks": 1}, {"point": "Correct final tree with linked leaves and all intermediate steps", "marks": 1}]$a08dc8fbf$::jsonb, 5, $ad3408889$website$ad3408889$, $a34abe69b$ea24-6b$a34abe69b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a36b08567$fc8e9e13-0b01-4ac3-b4ba-9289ad075030$a36b08567$::uuid, $a427da39f$**Answer: C.** The data records of the file are organized in the same order as the data entries of the index.

In a **clustered index** the physical order of records on disk follows the index search key, so records with nearby key values sit in the same or adjacent blocks; range queries read few blocks. A file can have **at most one** clustered index. An index on a candidate key or primary key (A, B) is not necessarily clustered, and D defines an **unclustered** (secondary) index.$a427da39f$, $a1c6d9ea7$Clustered = file sorted on the index key; it is about physical order, not about whether the key is unique.$a1c6d9ea7$, null, 1, $a291138a0$written$a291138a0$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3c553db4$6789d6e1-0ab0-4028-ad7e-d46a37d7fec0$a3c553db4$::uuid, $a60c3495f$**Answer: C. Non-key and ordering**

A **clustering index** is built on the **ordering field** of a file (the file is physically sorted on it) when that field is a **non-key** (values repeat). It has one entry per **distinct value**, pointing to the first block containing that value.

| Index | Field type |
|---|---|
| Primary index | key + ordering |
| Clustering index | **non-key + ordering** |
| Secondary index | non-ordering (key or non-key) |$a60c3495f$, $a7b1d462f$Remember the Navathe 2×2: ordering-key → primary, ordering-nonkey → clustering, non-ordering → secondary.$a7b1d462f$, null, 1, $ad4e7c61b$written$ad4e7c61b$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39426e28$3064bd57-d2fa-40bc-a9ee-60a01b129b42$a39426e28$::uuid, $ab324836f$**Answer: A. Hashed file**

In a **hashed (direct) file organisation** a **hash function** h(key) is applied to the key field and the result gives the **bucket / block address** where the record is stored. Searching for a key needs just one computation and usually **one block access**, so equality searches are very fast; range queries are poor because records are not kept in key order.

> **Example:** h(K) = K mod 7 sends the record with key 23 to bucket 2.$ab324836f$, $a91b93384$'Formula transforms key into location' is the textbook definition of hashing.$a91b93384$, null, 1, $add2a609e$written$add2a609e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aec235d68$0bbf590c-205f-45d3-89d2-491fdd7c88ed$aec235d68$::uuid, $a70d8ee1a$**Answer: C. Size of blocks and size of address**

With indexed allocation the index block stores the addresses of the file's data blocks, so

```
pointers in an index block = block size / address size
max file size              = (block size / address size) × block size
```

Both the **block size** and the **size of a block address** decide the maximum file size (if several index blocks are used, their number also counts).

> **Note:** The original GATE version lists "size of blocks, number of index blocks and size of address" as the full answer; among these options C is the closest.$a70d8ee1a$, $a0e752cc5$Write the formula (block size / pointer size) × block size; it shows which quantities matter.$a0e752cc5$, null, 1, $ae117b723$written$ae117b723$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad6d1d7c8$e2463e69-08db-46ca-bbe6-464e20d5ee90$ad6d1d7c8$::uuid, $a065f5020$**Step 1: conflicting pairs** (different transactions, same item, at least one write; earlier → later):

| Item | Conflicting pairs | Edges |
|---|---|---|
| B | W1(B)–R2(B), W1(B)–W3(B), W1(B)–R4(B), W1(B)–W5(B), R2(B)–W3(B), R2(B)–W5(B), W3(B)–R4(B), W3(B)–W5(B), R4(B)–W5(B) | T1→T2, T1→T3, T1→T4, T1→T5, T2→T3, T2→T5, T3→T4, T3→T5, T4→T5 |
| C | W2(C)–R5(C) | T2→T5 |
| E | W4(E)–R5(E) | T4→T5 |
| A, D | only read once, no conflict | none |

**Step 2: precedence graph**

![Precedence graph of S: every edge goes Ti → Tj with i < j, so there is no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679330/focus_fox/pyq_answers/dbms/ea22-8a-a1a9600602.png)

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

**Answer**: S is view serializable; equivalent serial orders **T1 T2 T3 T4 T5** and **T3 T4 T1 T2 T5**.$a065f5020$, $a5928846a$Most answers stop at the topological order T1→T2→T3→T4→T5. Because T1 and T3 write B blindly, a second view-equivalent order T3→T4→T1→T2→T5 exists; checking reads-from and final writes finds it.$a5928846a$, $ab6bccc80$[{"point": "Conflict pairs and precedence graph", "marks": 1.5}, {"point": "Acyclic → conflict serializable → view serializable, with reads-from / final-write conditions", "marks": 1}, {"point": "All equivalent serial orders (T1T2T3T4T5 and T3T4T1T2T5) justified", "marks": 1.5}]$ab6bccc80$::jsonb, 4, $a8e53a9d2$website$a8e53a9d2$, $a7e91b9a2$ea22-8a$a7e91b9a2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aff4385d4$2f249148-78b6-42be-a58f-0fd851990be6$aff4385d4$::uuid, $a14aba3a1$**Reading the diagram**: A is the key of E1, D the key of E2; C and F are multivalued. The arrow points to E1, so each E2 entity is related to at most one E1: R is **one (E1) to many (E2)**, and R has no attributes. So R is absorbed into E2 by adding A as a foreign key: FDs A → B and D → E, A.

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
| Minimum tables | **2** | **4** | **4** |$a14aba3a1$, $a97d11ef5$The standard ER-to-relational mapping (separate table per multivalued attribute) directly gives 4 tables; the 1NF minimum is smaller because flattening a multivalued attribute into the entity's own table is allowed in 1NF, it only breaks 2NF.$a97d11ef5$, $aec9f86b6$[{"point": "Correct reading of cardinality (R 1:N, absorbed into E2)", "marks": 0.5}, {"point": "1NF: 2 tables with keys", "marks": 1.5}, {"point": "2NF: 4 tables with PK/FK", "marks": 1}, {"point": "3NF: 4 tables with justification", "marks": 1}]$aec9f86b6$::jsonb, 4, $a79bbb346$website$a79bbb346$, $a9d513a1e$ea22-8b$a9d513a1e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4f7dca76$fa445058-be50-4505-b5dd-de1151c81be3$a4f7dca76$::uuid, $a770edacb$**Assumptions**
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

> **Note:** Without generalisation, PLOT(<u>plid</u>, size, location, price, bid) and APARTMENT(<u>apid</u>, no_of_flats, location, price, bid) with two avail tables is also accepted, if the assumptions are stated.$a770edacb$, $a0ebc28be$State assumptions first, show the disjoint specialization (d) and total participation clearly, and map multivalued and composite attributes correctly; examiners check every PK/FK.$a0ebc28be$, $a45ebe39c$[{"point": "Entities with attributes (multivalued contact, composite address)", "marks": 1}, {"point": "Relationships with cardinality and participation", "marks": 1}, {"point": "Disjoint specialization Plot / Apartment", "marks": 1}, {"point": "Relational schema with all PKs and FKs", "marks": 1.5}, {"point": "Assumptions stated", "marks": 0.5}]$a45ebe39c$::jsonb, 5, $a559c62dd$written$a559c62dd$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adeda0189$e39a4252-bba2-4885-ae2b-5b9e0faa3abb$adeda0189$::uuid, $a8935b9e8$**Assumptions**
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
- Because each (graduate, project) has exactly one supervisor, SUPERVISES is absorbed into WORK_ON as supervisor_ssn.$a8935b9e8$, $a5dd018ae$The tricky part is the supervisor: it depends on the (student, project) pair, so use aggregation or a ternary relationship; also show pc_time on work_dept and role names on the recursive advisor relationship.$a5dd018ae$, $ad64738c5$[{"point": "Entities with attributes and keys", "marks": 1}, {"point": "Relationships with cardinality and participation (incl. recursive advisor)", "marks": 1.5}, {"point": "Supervision modelled via aggregation / ternary", "marks": 0.5}, {"point": "Relational schema with PKs and FKs", "marks": 1.5}, {"point": "Assumptions stated", "marks": 0.5}]$ad64738c5$::jsonb, 5, $af157743c$written$af157743c$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a73db2a62$34b7189c-5b74-4ea7-93d5-82f2c9aaed3f$a73db2a62$::uuid, $a7c62654f$Natural join ⋈ joins on the common attribute (starname, moviename or studioname).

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

Using step-wise assignment for (c): T1 ← σ<sub>city='Bhubaneswar'</sub>(Studio); T2 ← π<sub>moviename</sub>(Produce ⋈ T1); Result ← π<sub>starname</sub>(Act ⋈ T2).$a7c62654f$, $a1b342898$Push selections inside the joins (σ before ⋈). In (a) "details" means all Star attributes, so do not project only starname. In (d) no join is needed.$a1b342898$, $a598aecca$[{"point": "(a) correct expression", "marks": 1.25}, {"point": "(b) correct expression with year condition", "marks": 1.25}, {"point": "(c) three-way join with selection", "marks": 1.5}, {"point": "(d) correct expression", "marks": 1}]$a598aecca$::jsonb, 5, $a2136888b$website$a2136888b$, $abec82cef$es24-5a$abec82cef$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a73c0f815$3d27d3b1-921e-4a09-8b13-116d1d1bd589$a73c0f815$::uuid, $a0082b658$Joins are on the common columns (starname, moviename, studioname). makedate is a DATE, so its year is taken with EXTRACT (Oracle/MySQL: EXTRACT(YEAR FROM makedate); MySQL also YEAR(makedate)).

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
```$a0082b658$, $aa2b16819$Part (e) is the division query: use double NOT EXISTS or GROUP BY with a COUNT comparison. Use DISTINCT where a star can match several movies.$aa2b16819$, $aa1c03067$[{"point": "(a) join Star–Act with filter", "marks": 0.75}, {"point": "(b) year condition on makedate", "marks": 0.75}, {"point": "(c) three-table join with city filter", "marks": 1}, {"point": "(d) simple selection on Produce", "marks": 0.5}, {"point": "(e) division with NOT EXISTS / COUNT", "marks": 1.25}, {"point": "(f) age and movie condition", "marks": 0.75}]$aa1c03067$::jsonb, 5, $ab791b393$adapted$ab791b393$, $ad384813f$es24-5a$ad384813f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6ad26acd$2fd84a9d-f45c-4538-83c6-eb81671472ae$a6ad26acd$::uuid, $a33201d5a$**Tuple relational calculus (TRC)** writes a query as { t | P(t) }: the result is every tuple t for which the formula P is true. ∃ ("there exists") expresses a join, ∀ ("for all") expresses division. *makedate* is a date, so "made in 2000" is written year(m.makedate) = 2000.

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

> **Common mistake:** In (e), writing ∀m ∈ Movie ( year(m.makedate) = 2000 ∧ … ) demands that *every* movie was made in 2000, which is almost always false. Use ¬P ∨ Q (implication) inside ∀.$a33201d5a$, $a82b9dd62$Use ∃ for every join and keep the result variable free; for "all movies" (e) use ∀ with an implication (¬P ∨ Q). "Details" in (a) and (f) means return the whole Star tuple, not just starname.$a82b9dd62$, $abca34835$[{"point": "(a) TRC with ∃ over Act", "marks": 0.75}, {"point": "(b) join of Act and Movie with year condition", "marks": 0.75}, {"point": "(c) three relations linked with ∃ and city condition", "marks": 1}, {"point": "(d) studio names from Produce", "marks": 0.5}, {"point": "(e) universal quantifier / implication (division)", "marks": 1.25}, {"point": "(f) age ≥ 30 added to (a)", "marks": 0.75}]$abca34835$::jsonb, 5, $a9e44d2c1$adapted$a9e44d2c1$, $ad744921a$es24-5a$ad744921a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7aab430a$53a9bc33-16ac-4155-b3dc-2f6af8a01a7d$a7aab430a$::uuid, $a7b7cd6e5$A database is **inconsistent** when its data violates the integrity rules / business constraints it is supposed to satisfy (e.g. a total that no longer adds up), typically because a transaction ran only partially or concurrent transactions interfered.

> **Example:** **Example** (transfer ₹100 from X to Y; before: X = 500, Y = 200, sum = 700):
>
> ```
> T: read(X); X := X − 100; write(X);   ← crash here
>    read(Y); Y := Y + 100; write(Y)
> ```
>
> If the system fails after write(X) but before write(Y), X = 400 and Y = 200: the sum is 600, ₹100 has vanished and the database is inconsistent. Atomicity (undo using the log) restores X = 500.$a7b7cd6e5$, $a2d389071$Half mark for the definition, half for an example that clearly shows a violated constraint (X + Y not preserved).$a2d389071$, null, 1, $a1dcc373b$website$a1dcc373b$, $a728c69cb$es23-1b$a728c69cb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9d54aa88$9dbdc457-f830-4178-a3bd-765988c108a2$a9d54aa88$::uuid, $a369d5247$The **physical (internal) level**, the lowest level of abstraction. It describes *how* the data are actually stored: a record is described as a block of consecutive bytes/words, along with record placement, file organisation, indexes and access paths. (The logical level says *what* is stored, the view level shows only part of the database to a user.)$a369d5247$, $a5979f2ed$Answer in one phrase ("physical / internal level") then justify with "how data is stored: blocks of bytes, indexes".$a5979f2ed$, null, 1, $a505989f6$website$a505989f6$, $afe69e149$ea23-1b$afe69e149$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3ad88788$3db22942-a00f-448d-92a6-d953540ccad5$a3ad88788$::uuid, $a51385728$n = 4 attributes. A superkey is any superset of a candidate key. Use inclusion-exclusion:

```
Supersets of {FlightNo}                    = 2^(4-1) = 8
Supersets of {Source, Destination, Duration} = 2^(4-3) = 2
Supersets of both (all 4 attributes)       = 2^(4-4) = 1
Superkeys = 8 + 2 - 1 = 9
```$a51385728$, $a1e7dc9da$Do not forget to subtract the common superset (the full attribute set is counted in both terms).$a1e7dc9da$, null, 1, $aa67932e8$website$aa67932e8$, $a28dd8513$ea23-1c$a28dd8513$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aed15395a$0b79ef7b-369e-4927-8933-d785449db79c$aed15395a$::uuid, $a60fa5e3c$A schedule is **recoverable** if, for every pair of transactions T<sub>i</sub> and T<sub>j</sub> such that T<sub>j</sub> reads a data item previously written by T<sub>i</sub>, the **commit of T<sub>i</sub> appears before the commit of T<sub>j</sub>**. Then if T<sub>i</sub> aborts, T<sub>j</sub> has not yet committed and can still be rolled back.

```
W1(A)  R2(A)  C1  C2   → recoverable
W1(A)  R2(A)  C2  C1   → NOT recoverable (T2 committed on a value T1 may undo)
```$a60fa5e3c$, $af7895ce5$Always phrase it as "reader commits after the writer it read from" and give the two-line example.$af7895ce5$, null, 1, $a98fcd18e$website$a98fcd18e$, $aba48b06c$ea23-1d$aba48b06c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8f2f5e07$9c5bd339-2c62-4703-86de-642987e18f49$a8f2f5e07$::uuid, $a026167d2$Both conditions must be true. Male students: rollNum 1 (62) and 4 (82). 62 > 65 is false, 82 > 65 is true.

| rollNum | name | gender | marks |
|---|---|---|---|
| 4 | James | M | 82 |

**Number of rows returned = 1.**$a026167d2$, $a81fe4eeb$Watch the strict ">": a student with exactly 65 (Swati) would not qualify anyway, and she is female.$a81fe4eeb$, null, 1, $a410de7aa$website$a410de7aa$, $ab71c73da$es23-1e$ab71c73da$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae823f5e6$d0dbe158-eb05-4787-aff3-d817e49493f6$ae823f5e6$::uuid, $aab6a9e0c$An FD X → Y is **trivial** if Y ⊆ X; it is satisfied by every relation instance (follows from Armstrong's reflexivity rule).

```
{roll, name} → name      ,   A → A   ,   AB → B     (trivial)
roll → name                                     (non-trivial: name ⊄ {roll})
```$aab6a9e0c$, $a00cbd3d7$Mention the condition "Y ⊆ X" explicitly; that is what earns the mark.$a00cbd3d7$, null, 1, $a5e923dd3$website$a5e923dd3$, $af6183ad2$ea23-1e$af6183ad2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af841eeed$6f1921db-add9-4663-9fb1-6c9b52fe6a5e$af841eeed$::uuid, $acd29d32c$- **A**tomicity: all operations of a transaction happen or none do (recovery manager, undo log).
- **C**onsistency: a transaction run alone takes the database from one consistent state to another (programmer + integrity constraints).
- **I**solation: concurrent transactions do not see each other's uncommitted intermediate results; the result equals some serial order (concurrency-control manager).
- **D**urability: once committed, changes survive failures (recovery manager, log on stable storage).

> **Example:** **Isolation example.** X = 500, Y = 500. T: read(X); X := X·100; write(X); read(Y); Y := Y − 50; write(Y). T′: read(X); read(Y); Z := X + Y; write(Z).  
>  If T′ runs between T's write(X) and write(Y), it reads X = 50 000 (new) and Y = 500 (old) and computes Z = 50 500, but after T finishes X + Y = 50 450. T′ saw a half-done T: isolation is violated. Under isolation T′ would see either both old values (1000) or both new values (50 450).$acd29d32c$, $a084863d1$List all four with one line each (0.5) and give a concrete interleaving where a reader sees a partial update (0.5).$a084863d1$, null, 1, $aa0a3615e$website$aa0a3615e$, $a1213bec6$es23-1f$a1213bec6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1aec21a2$92821e16-3604-4e0e-ab72-a210089da99c$a1aec21a2$::uuid, $ae052f651$The Cartesian product concatenates every tuple of A with every tuple of B, so degrees add and cardinalities multiply:

```
Attributes (degree)      = 5 + 12    = 17
Tuples (cardinality)     = 200 × 500 = 1,00,000
```$ae052f651$, $a8da41c4e$Degrees add, cardinalities multiply: do not mix them up.$a8da41c4e$, null, 1, $a7817b41a$website$a7817b41a$, $ad41520c0$ea23-1f$ad41520c0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a155ccd8a$31974543-4b5e-4915-8ed7-5e52045f00c3$a155ccd8a$::uuid, $a7439c025$**Only (iv) is true.**

- (i) False: "every non-prime attribute fully functionally dependent on every key" is the definition of **2NF**; 3NF additionally forbids transitive dependencies.
- (ii) False: e.g. R(A, B, C) with AB → C, C → B is in 3NF (B is prime) but not BCNF (C is not a superkey).
- (iii) False: every BCNF relation is also in 3NF, so many relations are in both.
- (iv) True: BCNF requires every non-trivial X → Y to have X a superkey; that already satisfies the 3NF condition (superkey LHS), so BCNF ⊂ 3NF.$a7439c025$, $a0019fe3a$The paper prints "statement(s)": check each option and say why the others are false.$a0019fe3a$, null, 1, $ad067a71b$website$ad067a71b$, $a622443e3$es23-1g$a622443e3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1146b18b$f7c25c80-da10-4045-a9d7-38a611944a5b$a1146b18b$::uuid, $af7d46310$**True.** If S is conflict equivalent to a serial schedule S', every pair of conflicting operations is in the same order in both, so each read reads-from the same write and the final write of every item is the same: S is also view equivalent to S'. The converse is false: a view serializable schedule with **blind writes** may not be conflict serializable, e.g.

```
R1(A)  W2(A)  W1(A)  W3(A)   → view equivalent to T1 T2 T3, but graph has T1 ⇄ T2 cycle
```$af7d46310$, $a3cc6f8a4$Give the one-line reason (same reads-from and final writes) and the blind-write counterexample for the converse.$a3cc6f8a4$, null, 1, $ae085a54a$website$ae085a54a$, $a03088f40$ea23-1g$a03088f40$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ade33a918$2db08242-8ba6-4523-ad8b-95404b65721b$ade33a918$::uuid, $a0994225b$**(b) YZ → X and Y → Z.**

Y values 4, 5, 6, 2 are all **distinct**, so any FD with Y (or YZ) on the left holds trivially in this instance: Y → Z, Y → X and YZ → X hold.

- Z → Y fails: Z = 2 gives Y = 4 and Y = 2 → (a) out.
- X → Z fails: X = 1 gives Z = 2 and Z = 3 → (c) out.
- XZ → Y fails: (1, 3) gives Y = 5 and Y = 6 → (d) out.$a0994225b$, $a073b468b$To refute an FD find two tuples that agree on the LHS and differ on the RHS. An instance can only disprove an FD, never prove it holds on the schema.$a073b468b$, null, 1, $ac46d32da$website$ac46d32da$, $ae3f6cf97$es23-1h$ae3f6cf97$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abd189f7e$d547abe1-5285-4211-9537-47daeb8e9851$abd189f7e$::uuid, $a065d7ff9$Storing the same fact many times leads to (any two):

- **Wasted storage** and larger files.
- **Update anomaly / inconsistency**: changing a department's building in one tuple but not the others leaves contradictory copies.
- **Insertion anomaly**: cannot store a new department until it has an employee.
- **Deletion anomaly**: deleting the last employee of a department loses the department's details.$a065d7ff9$, $ae57f0d15$"Inconsistency (update anomaly)" plus "storage wastage" is the safest pair.$ae57f0d15$, null, 1, $a42c5e97e$website$a42c5e97e$, $af39e9d98$ea23-1h$af39e9d98$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7d95e3a8$d6f37444-3518-4c27-b378-79a6edbac416$a7d95e3a8$::uuid, $ad080d624$**(iv) AEH, BEH, DEH.**

E and H never appear on a right side, so every key contains EH. EH⁺ = {E, H, C}: not a key. Add one more attribute:

```
AEH⁺ = A E H → B (A→B), C (E→C), D (BC→D)  = ABCDEH ✓
BEH⁺ = B E H → C, D (BC→D), A (D→A)          = ABCDEH ✓
DEH⁺ = D E H → A, C, B                      = ABCDEH ✓
CEH⁺ = C E H                                ✗
```

None of AEH, BEH, DEH contains another key, so they are all candidate keys (options i and ii miss H; BCH lacks E).$ad080d624$, $a227134e9$Shortcut: attributes that never appear on any RHS (here E, H) must be in every candidate key, which eliminates options i, ii and iii immediately.$a227134e9$, null, 1, $a7871274c$website$a7871274c$, $aefeb19ea$es23-1i$aefeb19ea$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a554807da$8dc2d11a-e42a-4e3a-b963-ef9d1f271101$a554807da$::uuid, $a18f55534$Concurrency-control protocols in which a transaction must **acquire a lock** on a data item before accessing it: **lock-S** (shared) to read, **lock-X** (exclusive) to write. The lock manager grants a lock only if it is **compatible** with locks held by other transactions (S with S only); otherwise the transaction waits. Rules on when locks are requested and released (e.g. **two-phase locking**: growing then shrinking phase) guarantee serializability.

|  | S | X |
|---|---|---|
| S | yes | no |
| X | no | no |$a18f55534$, $a886bb6df$Name the two lock modes and the compatibility rule; mentioning 2PL as the standard lock-based protocol is a bonus.$a886bb6df$, null, 1, $a7e5ddee9$website$a7e5ddee9$, $a903bbed9$ea23-1i$a903bbed9$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a53e99eaa$9e081dfa-fc83-4575-9e77-88a0e4235735$a53e99eaa$::uuid, $a223a6754$To use the fewest internal nodes, every internal node is filled with the maximum P = 8 child pointers:

```
level above leaves : ⌈1000 / 8⌉ = 125 nodes
next level         : ⌈125 / 8⌉  = 16 nodes
next level         : ⌈16 / 8⌉   = 2 nodes
root               : ⌈2 / 8⌉    = 1 node
Minimum internal nodes = 125 + 16 + 2 + 1 = 144
```$a223a6754$, $a5bfc2b57$The official answer lists the levels (125, 16, 2, 1) but never adds them up and writes 1000/8 and 16/8 without ceilings; the asked number is the total, **144**. Always apply the ceiling at every level.$a5bfc2b57$, null, 1, $ae24c776a$website$ae24c776a$, $aa59ebba4$es23-1j$aa59ebba4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab957dd23$aab5da48-b57d-4f3a-90b5-35ea1f6ca0bf$ab957dd23$::uuid, $af30c441b$A **clustering index** is an index on a file whose records are **physically ordered on a non-key field** (the clustering field, which may repeat). It has **one index entry for each distinct value** of the clustering field, pointing to the first block containing that value, so it is a **sparse** index. (Elmasri; Korth uses "clustering index" as a synonym of primary index: search key defines the sequential order of the file.)

```
Dept_no (file sorted on it): 1 1 1 | 2 2 | 3 3 3 3
Index: (1 → block 1), (2 → block 2), (3 → block 2)
```$af30c441b$, $a94d60f31$Key words: ordered file, non-key ordering field, one entry per distinct value, sparse.$a94d60f31$, null, 1, $a2d294e7c$website$a2d294e7c$, $ab343f5c2$ea23-1j$ab343f5c2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a22ce4c9c$748fd188-2d80-4efe-90ef-d2e05f46ab92$a22ce4c9c$::uuid, $abb39878d$The standard database system architecture is the **ANSI/SPARC three-schema (three-level) architecture**. Its goal is to **separate the users' view of the data from the way it is physically stored**. The description of the database at each level is a **schema**.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679448/focus_fox/pyq_answers/dbms/mid25-3-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

1. **Internal (physical) level**: one internal schema describing **how** data is stored: record layouts, file organisation, indexes, access paths, compression. Significance: storage can be tuned for performance without disturbing anyone above.
2. **Conceptual (logical) level**: one conceptual schema describing **what** data is stored for the whole organisation: entities, data types, relationships, constraints, security, hiding storage details. Used by the DBA and designers. Significance: a single, integrated, consistent description of the database.
3. **External (view) level**: many external schemas (user views / subschemas); each describes only the part of the database a user group needs and hides the rest. Significance: simplicity and **security** (e.g. a student sees grades, not salaries).

**Mappings**: requests and results are transformed between levels. The **external/conceptual mapping** relates each view to the conceptual schema; the **conceptual/internal mapping** relates the conceptual schema to stored records.

| Logical data independence | Physical data independence |
|---|---|
| Change the **conceptual** schema (add a column or table, split a table) without changing external schemas or programs; only the external/conceptual mapping changes | Change the **internal** schema (new index, different file organisation, move to SSD) without changing the conceptual schema; only the conceptual/internal mapping changes |
| Harder to achieve (programs depend on structure) | Easier to achieve |

> **Note:** Overall system structure (query processor + storage manager + disk storage) is the module view of the same DBMS; see Mid-Sem 2026 Q6 for that diagram.$abb39878d$, $a2a4098d4$"Significance of each level" = say what each level hides and who uses it. Draw the diagram first.$a2a4098d4$, $a05ac9a58$[{"point": "Three-level diagram with mappings", "marks": 1.5}, {"point": "Each level explained with its significance", "marks": 2}, {"point": "Mappings and logical / physical data independence", "marks": 1.5}]$a05ac9a58$::jsonb, 5, $a13474bd0$website$a13474bd0$, $a2ce9a85f$mid25-3$a2ce9a85f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3c3648e1$71d0e49b-1723-4bcb-ad0a-6f5cd203c818$a3c3648e1$::uuid, $aa3199785$**Why needed.** Concurrent execution improves throughput and response time (CPU and disk overlap, short transactions do not wait behind long ones). But if the operations of transactions interleave without control, they can interfere and leave the database inconsistent. **Concurrency control** (locking, timestamp ordering, validation protocols) restricts the interleaving so that every schedule is **serializable** (isolation) and **recoverable**.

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

T2 counts X after the debit but Y before the credit, so its total is short by N.$aa3199785$, $aa29c864b$The official answer gives no example for the lost update problem even though the question asks for it; the example above fills that gap. For every problem show the interleaving as a two-column table and state the wrong final value.$aa29c864b$, $a64a4384a$[{"point": "Need for concurrency control (interference, serializability, protocols)", "marks": 1}, {"point": "Lost update with interleaved example", "marks": 1}, {"point": "Dirty read with interleaved example", "marks": 1}, {"point": "Incorrect summary with interleaved example", "marks": 1}]$a64a4384a$::jsonb, 4, $a20a5852d$website$a20a5852d$, $a508abcb2$es23-2a$a508abcb2$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5a39f821$93b7238b-6cd9-465f-885f-922d128c9d02$a5a39f821$::uuid, $a946df0ed$**2PL**: every transaction obtains all its locks (growing phase) before it releases any lock (shrinking phase). The **lock point** LP(T) is the instant T acquires its final lock (end of growing phase).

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

> **Common mistake:** 2PL guarantees conflict serializability but **not** freedom from deadlock or cascading rollback (strict / rigorous 2PL fix the latter).$a946df0ed$, $aa2183c3d$This is the Korth exercise proof: the whole argument rests on "Tj can lock Q only after Ti unlocks Q, and Ti unlocks only after its lock point". Write the inequality chain explicitly.$aa2183c3d$, $a64b268ba$[{"point": "2PL phases and lock point defined", "marks": 1}, {"point": "Edge Ti→Tj implies LP(Ti) &lt; LP(Tj) argued", "marks": 1.5}, {"point": "Cycle contradiction ⇒ conflict serializable; lock-point order is the serial order", "marks": 1}, {"point": "Example schedule", "marks": 0.5}]$a64b268ba$::jsonb, 4, $a64a7cf45$website$a64a7cf45$, $aaab149ca$ea23-2b$aaab149ca$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acdbc19aa$0c8f657f-9094-4e9e-a90f-99fae5396434$acdbc19aa$::uuid, $a5fab1037$Rules used: reflexivity, augmentation, transitivity (axioms); union, decomposition, pseudo-transitivity (derived: if X → Y and WY → Z then WX → Z).

1. **P → T**: P → Q (given) and Q → T (given) ⇒ **P → T** by **transitivity**.
2. **PR → S**: P → Q (given) and QR → S (given) ⇒ **PR → S** by **pseudo-transitivity** (with W = R). (Via axioms: augment P → Q with R: PR → QR; then transitivity with QR → S.)
3. **QR → SU**: QR → S and QR → U (both given) ⇒ **QR → SU** by the **union** rule.
4. **PR → SU**: PR → S (step 2) and PR → U (given) ⇒ **PR → SU** by the **union** rule.$a5fab1037$, $a34b11b13$Correction: for part 4 the official solution names **pseudo-transitivity**, but the step it performs (PR → S and PR → U give PR → SU) is the **union** rule. Always name the rule that matches the step you write.$a34b11b13$, $a4ee35e85$[{"point": "P → T by transitivity", "marks": 1}, {"point": "PR → S by pseudo-transitivity (or augmentation + transitivity)", "marks": 1}, {"point": "QR → SU by union", "marks": 1}, {"point": "PR → SU by union of PR → S and PR → U", "marks": 1}]$a4ee35e85$::jsonb, 4, $a4c98b92b$website$a4c98b92b$, $ae6a87d16$es23-3a$ae6a87d16$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1044f5fa$489e71ef-1aca-44ea-8401-5a9ca1dd3046$a1044f5fa$::uuid, $a62c3d3bc$A **transaction** is a unit of program execution that accesses and possibly updates data items. To keep the database correct the DBMS guarantees the **ACID** properties (example: transfer ₹50 from A to B: R(A); A := A − 50; W(A); R(B); B := B + 50; W(B)).

| Property | Meaning | In the example | Ensured by |
|---|---|---|---|
| **Atomicity** | All operations are reflected in the database or none are | If the system crashes after W(A) but before W(B), the debit of A must be undone | Recovery system (log, undo) |
| **Consistency** | A transaction run alone on a consistent database leaves it consistent | A + B is the same before and after | Programmer + integrity constraints |
| **Isolation** | Concurrent transactions do not see each other's intermediate results; the result equals some serial execution | Another transaction must not read A after the debit but before the credit (it would see A + B short by 50) | Concurrency-control manager (locking, timestamps) |
| **Durability** | Once committed, updates survive system failures | After "transfer complete" the new balances persist even if the system crashes | Recovery system (log, redo, stable storage) |

**Transaction state diagram**

![Transaction states (Korth): active → partially committed → committed, or → failed → aborted](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679332/focus_fox/pyq_answers/dbms/ea23-3a-16028f67e0.png)

*Transaction states (Korth): active → partially committed → committed, or → failed → aborted*

- **Active**: initial state while executing.
- **Partially committed**: after the final statement; output may still be in the buffer.
- **Failed**: normal execution can no longer proceed.
- **Aborted**: rolled back, database restored to the state before the transaction; it can be *restarted* or *killed*.
- **Committed**: after successful completion; committed and aborted are the **terminated** states.$a62c3d3bc$, $aaef1a155$Use one running example (fund transfer) for all four properties and say which component enforces each one; that is how full marks are given. Do not skip the partially committed state.$aaef1a155$, $a12f8c6d6$[{"point": "Four ACID properties explained with example", "marks": 2}, {"point": "State diagram with all five states and transitions", "marks": 1.5}, {"point": "Meaning of each state", "marks": 0.5}]$a12f8c6d6$::jsonb, 4, $ab6cf166f$website$ab6cf166f$, $a9c2090dd$ea23-3a$a9c2090dd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a02631eda$3900b140-52f6-4ada-ae0d-d5171c4ce504$a02631eda$::uuid, $a4ea69273$**(i) Salary > 100000**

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
```$a4ea69273$, $af64f8fc5$Correction: the official DRC answers are malformed: they write "{x | (∃x) …}" (quantifying the free result variable), use domain variables y, z, n that are never quantified, and write employee(xyz) instead of ⟨x, y, z⟩ ∈ employee. In DRC the result variables stay free, every other variable is bound by ∃, and joins are expressed by **reusing the same variable** (p, cn) in two relations.$af64f8fc5$, $aa1c0c8e7$[{"point": "(i) RA expression", "marks": 1}, {"point": "(i) DRC expression", "marks": 1}, {"point": "(ii) RA with correct join conditions (city clash handled)", "marks": 1}, {"point": "(ii) DRC with shared domain variables linking the relations", "marks": 1}]$aa1c0c8e7$::jsonb, 4, $ada338346$website$ada338346$, $adb1d391a$es23-3b$adb1d391a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5dbc85c4$18f1af1f-60ee-4fcd-8ebd-816713b6d2c7$a5dbc85c4$::uuid, $ad3e40033$Linear form: **S: R2(X), W3(X), R3(Y), W1(Y), R1(X), R4(X), W4(X), R5(Y)**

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

![Precedence graph of S: no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679333/focus_fox/pyq_answers/dbms/ea23-3b-79225a7044.png)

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

**Answer: S is both conflict serializable and view serializable**, equivalent to T2 T3 T1 T4 T5 (or T2 T3 T1 T5 T4).$ad3e40033$, $ab4cae37d$Two reads never conflict: R3(Y) and R5(Y) give no edge. Many students miss T1 → T4 (R1(X) before W4(X)); it does not change the verdict but costs the "correct graph" mark.$ab4cae37d$, $a2a6561db$[{"point": "All conflicting pairs identified", "marks": 1}, {"point": "Correct precedence graph", "marks": 1}, {"point": "Acyclic ⇒ conflict serializable, serial order(s)", "marks": 1}, {"point": "View serializable with justification", "marks": 1}]$a2a6561db$::jsonb, 4, $a3c8e54bc$website$a3c8e54bc$, $abe1e3fd4$ea23-3b$abe1e3fd4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a616670cb$b4dba911-6f00-4098-95d0-61cbe35e0c6d$a616670cb$::uuid, $aa9aaa381$> **Common mistake:** "R2(M, MP, C)" is a misprint: R2 must cover the remaining attributes X and C, so R2 = (M, X, C).

**Lossless-join test (binary decomposition).** D = {R1, R2} is lossless iff (R1 ∩ R2) → (R1 − R2) or (R1 ∩ R2) → (R2 − R1) is in F⁺, i.e. the common attributes form a superkey of R1 or of R2.

1. R1 ∪ R2 = {M, Y, P, X, C} = R ✓ (no attribute lost).
2. R1 ∩ R2 = {M}; R2 − R1 = {X, C}; R1 − R2 = {Y, P}.
3. Compute M⁺ under F: M → X (given), X → C (given) ⇒ M⁺ = {M, X, C}.
4. M⁺ ⊇ R2, i.e. M → XC ∈ F⁺ (transitivity gives M → C, union gives M → XC). So M is a key of R2.
5. Hence **(R1 ∩ R2) → (R2 − R1)** holds and the decomposition is **lossless**.

> **Example:** Cross-check (chase): rows R1 = (a<sub>M</sub>, a<sub>Y</sub>, a<sub>P</sub>, b<sub>1X</sub>, b<sub>1C</sub>), R2 = (a<sub>M</sub>, b<sub>2Y</sub>, b<sub>2P</sub>, a<sub>X</sub>, a<sub>C</sub>). M → X makes b<sub>1X</sub> = a<sub>X</sub>, X → C makes b<sub>1C</sub> = a<sub>C</sub>: row R1 becomes all a's ⇒ lossless. (The candidate key of R is MY, which lies inside R1, also consistent with losslessness.)$aa9aaa381$, $ad299519a$The official handwritten answer itself notes that R2(M, MP, C) is a typo for R2(M, X, C); say so explicitly in the exam before answering.$ad299519a$, $a4e8f0588$[{"point": "States the lossless condition (common attributes → R1 or R2)", "marks": 1}, {"point": "Finds R1 ∩ R2 = M and R2 − R1 = XC (typo corrected)", "marks": 1}, {"point": "Computes M⁺ = MXC / derives M → XC", "marks": 1}, {"point": "Concludes lossless", "marks": 1}]$a4e8f0588$::jsonb, 4, $a8d4809ca$website$a8d4809ca$, $afb66f830$es23-4a$afb66f830$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad8984e07$8665ced6-4c9e-4719-8cf0-d8e5e4855aa4$ad8984e07$::uuid, $abe8d1ca5$Short names: H = Champion, C = Category, P = Participants, J = Judges, D = Day. F = { CD → H, CH → PJ, D → JC }.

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

Check: F<sub>c</sub> ⊨ F (D⁺ under F<sub>c</sub> gives J and C; CD⁺ gives H) and F ⊨ F<sub>c</sub> (D⁺ under F gives C, H), so F<sub>c</sub> ≡ F.$abe8d1ca5$, $a276360ab$The trap is Day → Judges: it is implied by Day → Category, Champion and {Category, Champion} → Judges, so it must go. Always remove extraneous LHS attributes before testing redundancy.$a276360ab$, $aae652fc3$[{"point": "RHS split into single attributes", "marks": 0.5}, {"point": "Extraneous attribute C removed from {Category, Day} → Champion", "marks": 1}, {"point": "Redundant Day → Judges removed, final canonical cover", "marks": 1.5}, {"point": "Candidate key {Day} with closure", "marks": 1}]$aae652fc3$::jsonb, 4, $a1c5526bc$website$a1c5526bc$, $a0250bd4f$ea23-4a$a0250bd4f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aae7fa5b1$bb9bcf3c-94b2-4b01-886e-71bb8af70493$aae7fa5b1$::uuid, $a6a8d600a$**Multivalued dependency.** X →→ Y holds in R if, whenever two tuples agree on X, the tuples obtained by swapping their Y values (keeping the rest, R − X − Y) are also in R; i.e. the set of Y values for an X is independent of the other attributes.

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
- 4NF decomposition: EMP\_PROJ(ENAME, PNAME), EMP\_DEP(ENAME, DNAME); lossless because ENAME →→ PNAME holds (R1 ∩ R2 →→ R1 − R2).$a6a8d600a$, $a5d5de059$The official definition is cut off in the source; the full 4NF condition is: for every non-trivial MVD X →→ Y, X is a superkey. Showing the 4NF decomposition earns the last mark safely.$a5d5de059$, $aca0960d0$[{"point": "Definition of MVD and 4NF (superkey condition)", "marks": 1}, {"point": "Example relation with instance and the MVDs", "marks": 1}, {"point": "Shows it is in BCNF (no non-trivial FD)", "marks": 1}, {"point": "Shows 4NF violation (and decomposition)", "marks": 1}]$aca0960d0$::jsonb, 4, $a43df68fe$website$a43df68fe$, $a65df0470$es23-4b$a65df0470$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0b63fbdc$fbc1ff85-451c-4275-9882-4fd919a0e2d3$a0b63fbdc$::uuid, $a20665e31$**Armstrong's axioms** are inference rules for FDs; they are **sound** (generate only FDs that really hold) and **complete** (generate all of F⁺). For attribute sets α, β, γ:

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

> **Example:** Example: roll → dept and {dept, semester} → advisor give {roll, semester} → advisor.$a20665e31$, $a6f702a03$Name the rule used at every line of the proof; an unjustified line loses the mark even if correct.$a6f702a03$, $a31da4958$[{"point": "Three axioms stated correctly", "marks": 1.5}, {"point": "Pseudo-transitivity stated", "marks": 0.5}, {"point": "Proof: augmentation then transitivity, each step justified", "marks": 2}]$a31da4958$::jsonb, 4, $a070b43a7$website$a070b43a7$, $a19174efd$ea23-4b$a19174efd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a01a78c5e$0f45fc6d-4ad3-40c4-a9b1-6a0710aae792$a01a78c5e$::uuid, $aa9019063$1. **Singleton right sides:** V → W, VW → X, Y → V, Y → W, Y → X.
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

Check equivalence: under F<sub>c</sub>, V⁺ = VWX and Y⁺ = YVWX, the same closures as under F, so F<sub>c</sub> ≡ F.$aa9019063$, $a6b3ead56$The official answer reaches the right cover but its working column is garbled (it lists "V→WV", "W→X" and Y→V twice). Show each closure check clearly as above. Z appears in no FD, it does not affect the cover.$a6b3ead56$, $a3369c613$[{"point": "Decompose RHS into single attributes", "marks": 1}, {"point": "Remove extraneous W from VW → X", "marks": 1}, {"point": "Remove redundant Y → W and Y → X (closure checks shown)", "marks": 1}, {"point": "Final cover V → WX, Y → V", "marks": 1}]$a3369c613$::jsonb, 4, $a08c1835b$website$a08c1835b$, $a7dfa13ef$es23-5a$a7dfa13ef$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a000d9911$c14a3de7-0dee-4264-8922-6b2911dd020e$a000d9911$::uuid, $af7fef9c3$Short names: G = GallerySection, A = ArtistID, T = ArtID, S = Sold, M = Theme. F = { GA → T, T → S, TA → M }.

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

**Answer**: the join of Gallery1 and Gallery2 is **lossless** (common attributes {GallerySection, ArtistID} are a key), but the decomposition is **not dependency preserving**: ArtID → Sold (and {ArtID, ArtistID} → Theme) cannot be checked without a join. Even if Theme were added to Gallery1, ArtID → Sold would still be lost.$af7fef9c3$, $aac5e6ee6$For lossless always write the intersection and its closure. For dependency preservation do not just say "lost": show that T⁺ computed using only F1 ∪ F2 does not contain Sold. Mentioning that Theme is missing shows care.$aac5e6ee6$, $a3c9e6e12$[{"point": "Candidate key / closure of common attributes", "marks": 1}, {"point": "Lossless verdict with the (R1 ∩ R2) → R1 or R2 test", "marks": 1.5}, {"point": "Dependency preservation tested FD by FD, ArtID → Sold lost", "marks": 1.5}]$a3c9e6e12$::jsonb, 4, $a45920506$website$a45920506$, $a6f86df73$ea23-5a$a6f86df73$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3eda4934$317b46e4-2d98-4e50-9d33-8056d74eb577$a3eda4934$::uuid, $af706e981$**Third Normal Form (3NF)** is considered adequate.

- It removes partial and transitive dependencies of non-prime attributes, so most redundancy and insertion/deletion/update anomalies disappear.
- A 3NF decomposition that is **both lossless-join and dependency preserving** can **always** be found (3NF synthesis algorithm). BCNF is stricter but a BCNF decomposition may lose dependencies (e.g. R(A,B,C) with AB→C, C→B).

So the usual design goal is BCNF when it is dependency preserving, otherwise 3NF.$af706e981$, $a2dc4a829$The justification mark is for "3NF always gives lossless + dependency-preserving decomposition", not just "it removes anomalies".$a2dc4a829$, null, 1, $a9ee5c689$website$a9ee5c689$, $a45fe5ddd$es25-1d$a45fe5ddd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abb26e0d4$125dade9-bd0d-41c8-8caf-d742af9eb14f$abb26e0d4$::uuid, $a6cab699f$**Step 1: candidate keys** (closures):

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

> **Note:** To normalise, move B → E and E → F out (e.g. R1(B, E), R2(E, F)) and keep the rest with the keys C, AB, AD.$a6cab699f$, $a3b8e59b8$Find all candidate keys first (here C, AB, AD), then test 2NF/3NF/BCNF FD by FD. The decisive FD is B → E: a non-prime attribute depending on part of key AB, so the answer is 1NF.$a3b8e59b8$, $a2cc495d9$[{"point": "Candidate keys C, AB, AD with closures", "marks": 1}, {"point": "Prime / non-prime and FD-by-FD check", "marks": 1}, {"point": "Partial dependency B → E ⇒ 1NF", "marks": 1}]$a2cc495d9$::jsonb, 3, $a1de42690$adapted$a1de42690$, $ab6cb244c$es23-5b$ab6cb244c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2b4b551b$250ec14e-28b3-4413-9fb7-328f9ffcc82e$a2b4b551b$::uuid, $a2423b307$**Definition (Korth).** A relation schema R is in **3NF** with respect to F if for every non-trivial FD α → β in F⁺ at least one holds:

- α is a **superkey** of R, or
- each attribute of β − α is **prime** (contained in some candidate key).

Equivalent textbook form (Elmasri): R is in 2NF and **no non-prime attribute is transitively dependent** on a candidate key (no key → X → A with X not a key and A non-prime).

![Student(roll, name, dept_id, dept_name) violates 3NF](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679335/focus_fox/pyq_answers/dbms/ea23-5b-2ce79023dc.png)

*Student(roll, name, dept\_id, dept\_name) violates 3NF*

**Example.** Student(roll, name, dept\_id, dept\_name) with roll → name, roll → dept\_id, dept\_id → dept\_name. Key = {roll}. It is in 2NF (single-attribute key, no partial dependency), but dept\_id → dept\_name has a non-superkey LHS and a non-prime RHS: dept\_name is **transitively dependent** on roll. Consequences: dept\_name repeated for every student (redundancy), update anomaly when a department is renamed, a department with no students cannot be stored.

**3NF decomposition** (lossless and dependency preserving):

```
Student(roll, name, dept_id)      dept_id → Department
Department(dept_id, dept_name)
```

Now every FD has a key on its left side. Note: 3NF allows α → β with β prime, e.g. R(student, course, teacher), {student, course} → teacher, teacher → course is in 3NF (course is prime) but not BCNF.

> **Exam tip:** 3NF is the practical target: a lossless, dependency-preserving 3NF decomposition always exists (synthesis algorithm), whereas BCNF may lose dependencies.$a2423b307$, $a68c02ba5$Give the formal definition, not just "no transitive dependency": the prime-attribute clause is what separates 3NF from BCNF.$a68c02ba5$, $a2b4f2c06$[{"point": "Correct definition (superkey or prime RHS / no transitive dependency)", "marks": 1.5}, {"point": "Example relation showing the transitive dependency and anomalies", "marks": 1.5}, {"point": "Decomposition into 3NF", "marks": 1}]$a2b4f2c06$::jsonb, 4, $ad639f5ae$website$ad639f5ae$, $a82c38c37$ea23-5b$a82c38c37$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($addc8646d$eaf0d36b-7131-4dc1-9cfa-22a34819f9ba$addc8646d$::uuid, $acc2de964$**2PL rule:** a transaction acquires all its locks (growing phase) before it releases any (shrinking phase). T1 only reads A and writes B, so it needs S(A) and X(B); T2 needs S(B) and X(A).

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

![Wait-for graph has a cycle ⇒ deadlock](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679367/focus_fox/pyq_answers/dbms/es23-6a-931bd4c6c1.png)

*Wait-for graph has a cycle ⇒ deadlock*

Neither can proceed, so the system must detect the cycle and roll one back (or prevent it with wait-die / wound-wait, or conservative 2PL that locks A and B together at the start).$acc2de964$, $a2d4dd178$Two corrections to the official answer: (1) it gives T1 lock-X(A) although T1 writes **B**: T1 must take lock-X(B) (and T2 lock-X(A)); (2) it says "no deadlock" by looking only at the serial run T1 then T2. The question asks whether execution **can** deadlock, and the interleaving above shows it can: 2PL never prevents deadlock by itself.$a2d4dd178$, $a3475f59e$[{"point": "Correct lock-S / lock-X placement for both transactions", "marks": 1}, {"point": "Shows both obey 2PL (all locks before first unlock)", "marks": 1}, {"point": "States deadlock is possible", "marks": 1}, {"point": "Interleaving / wait-for cycle that causes it", "marks": 1}]$a3475f59e$::jsonb, 4, $a8b718f14$website$a8b718f14$, $a3d4ee027$es23-6a$a3d4ee027$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a1d441370$27fadb23-ddc7-42e9-93fa-0ac086266ea7$a1d441370$::uuid, $a8264e99b$**Step 1: conflicting pairs** (same item, different transactions, at least one write, in schedule order):

| Item | Pair | Edge |
|---|---|---|
| X | R₂(X) … W₃(X) | T2 → T3 |
| X | W₃(X) … R₄(X) | T3 → T4 |
| Y | W₁(Y) … R₂(Y) | T1 → T2 |
| Y | W₁(Y) … R₄(Y) | T1 → T4 |
| Z | only W₂(Z) | none |

(R₂(X) and R₄(X), R₂(Y) and R₄(Y) are read-read pairs: no conflict.)

![Precedence graph: T1→T2, T2→T3, T3→T4, T1→T4 (no cycle)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679369/focus_fox/pyq_answers/dbms/es23-6b-bc0dc5ad89.png)

*Precedence graph: T1→T2, T2→T3, T3→T4, T1→T4 (no cycle)*

**A)** The graph has **no cycle**, so S is **conflict serializable**.

**B)** Equivalent serial schedules = topological orders. T1 has in-degree 0 and must be first; then T2 (needs T1), then T3 (needs T2), then T4 (needs T3 and T1). The chain T1 → T2 → T3 → T4 fixes every position, so there is exactly **one** equivalent serial schedule:

```
T1 → T2 → T3 → T4
```$a8264e99b$, $a39250fbd$The official answer is correct (re-checked by enumerating all 24 orders): only T1-T2-T3-T4 respects every edge. When asked for "all possible" serial schedules, say explicitly why no other order exists (the path T1→T2→T3→T4 covers all four nodes).$a39250fbd$, $ac7ce80c6$[{"point": "All conflicting pairs identified", "marks": 1}, {"point": "Correct precedence graph", "marks": 1}, {"point": "Acyclic ⇒ conflict serializable", "marks": 1}, {"point": "All topological orders (only T1 T2 T3 T4) with reasoning", "marks": 1}]$ac7ce80c6$::jsonb, 4, $a5c65148b$website$a5c65148b$, $aef0f7567$es23-6b$aef0f7567$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a086adee8$ea8886e9-34e2-4f7a-a844-36e2cf7fa5cf$a086adee8$::uuid, $a6f9e485f$**Assumptions**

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

**Keys**: Customer: cust\_id; Car: license\_no; Accident: report\_no; Policy: policy\_id; Payment (weak): {policy\_id, payment\_no}; participated: {license\_no, report\_no}.$a6f9e485f$, $a8be3f6af$"Zero to any number of accidents" means partial participation of Car; "one or more cars / payments" means total participation of Customer and Policy. Payment depending on Policy is the classic weak-entity case (Korth exercise 6.1).$a8be3f6af$, $a41e7d3f9$[{"point": "Entities with attributes and primary keys", "marks": 1.5}, {"point": "Relationships with correct cardinalities and participation", "marks": 1.5}, {"point": "Payment modelled as weak entity with identifying relationship", "marks": 0.5}, {"point": "Assumptions stated", "marks": 0.5}]$a41e7d3f9$::jsonb, 4, $aa56d898e$website$aa56d898e$, $a0ef5acff$ea23-6b$a0ef5acff$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a57f02035$5ec30ac6-0b49-43bc-856c-1b2b555b33f4$a57f02035$::uuid, $a2a44234d$**Assumptions.** (1) A match gets a surrogate key match\_id (two teams may meet several times). (2) The venue is not stored: it is the host team's stadium\_name. (3) Runs and wicket belong to a player *in a match*, so they are attributes of the M:N relationship Plays\_In. (4) An umpire can take different roles in different matches, so the role is an attribute of Officiates (not a fixed subclass). (5) A substitution involves a match, the player going out and the player coming in, with the time.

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

**Primary keys:** TEAM.team\_id, PLAYER.number, MATCH.match\_id, UMPIRE.umpire\_id.$a2a44234d$, $a96bd63e7$The official diagram models the three umpire roles as a disjoint IS-A specialization; that only works if an umpire always plays the same role. Putting **role** on Officiates is cleaner and is how most textbooks model it; either is accepted if the assumption is written. Do not store the match venue: it is derivable from the host team.$a96bd63e7$, $a7cd4c51d$[{"point": "Entities TEAM, PLAYER, MATCH, UMPIRE with keys and attribute types (multivalued, derived)", "marks": 1}, {"point": "Host and guest relationships (two 1:N roles) and Belongs N:1", "marks": 1}, {"point": "Plays_In M:N with runs / wicket, substitution with time", "marks": 1}, {"point": "Umpire relationship with exactly three umpires / roles, cardinalities and assumptions stated", "marks": 1}]$a7cd4c51d$::jsonb, 4, $a0c90f43e$website$a0c90f43e$, $a26eb930e$es23-7a$a26eb930e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4d2f12cf$d3f37633-ea6c-4172-8345-7ed464a69745$a4d2f12cf$::uuid, $acdf12d4b$**Parameters**: n = 4 pointers per node, so a node holds at most **3 keys**. Leaf: at least ⌈(n−1)/2⌉ = **2 keys**; internal non-root: at least ⌈n/2⌉ = 2 pointers (1 key). Splits follow Korth: an overflowing leaf with 4 keys keeps the first ⌈n/2⌉ = 2 and **copies** the first key of the new right leaf up; an overflowing internal node with 4 keys (5 pointers) keeps 2 keys, **moves** the 3rd key up, and the right node gets 1 key.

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

*After delete(19): leaf keeps 2 keys (= minimum), no underflow; separator 19 in the root replaced by 20*$acdf12d4b$, $a4966b0a0$"Four pointers" means 3 keys per node, not 4. Leaf splits COPY the key up (it stays in the leaf); internal splits MOVE it up. Draw the leaf chain arrows. This is Korth exercise 14.3 (n = 4).$a4966b0a0$, $a4c212240$[{"point": "Correct node capacity (max 3 keys, min keys) for n = 4", "marks": 0.5}, {"point": "Insertion steps with leaf and internal splits, final tree of 10 keys", "marks": 2}, {"point": "insert(9) and insert(20) placed correctly", "marks": 0.5}, {"point": "delete(19) handled (no underflow, separator updated)", "marks": 1}]$a4c212240$::jsonb, 4, $a9e6c62c1$website$a9e6c62c1$, $a7ebf1eb1$ea23-7a$a7ebf1eb1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0b9b2605$610c022c-6069-4844-be48-8fe2b5164614$a0b9b2605$::uuid, $a5c81d26c$Rules: each strong entity → table; N:1 relationships → FK on the N side; M:N and ternary relationships → own table with the participating keys; multivalued attribute → separate table; derived attribute (age) not stored.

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
- UNIQUE (match\_id, role) with the three-value CHECK means at most three umpires per match, one per role ("exactly three" is enforced by the application or a trigger).$a5c81d26c$, $ae1b18d2f$Corrections to the official mapping: it repeats the Team table, stores "player participated" as a column of Match (that is a multivalued fact: it needs the PLAYS\_IN table), stores the derived attribute age, and has no foreign keys at all although the question asks for referential integrity constraints.$ae1b18d2f$, $a4ab8f520$[{"point": "Entity tables with primary keys (TEAM, PLAYER, MATCH, UMPIRE)", "marks": 1}, {"point": "FKs for Belongs and the two host / guest roles in MATCH", "marks": 1}, {"point": "Relationship tables PLAYS_IN, OFFICIATES, SUBSTITUTION with composite keys", "marks": 1}, {"point": "Multivalued contact_no table, derived age not stored, referential constraints stated", "marks": 1}]$a4ab8f520$::jsonb, 4, $a8bdaff02$website$a8bdaff02$, $a77c4b246$es23-7b$a77c4b246$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa4ada750$03f2cad7-a446-40af-a3e5-093f3c526017$aa4ada750$::uuid, $a10584197$An index is a separate ordered structure (B+ tree or hash) on a search key. It makes lookups on that key fast, but every index has costs, so building indices on all attributes and all combinations is wasteful:

1. **Update overhead**: every INSERT and DELETE must also insert/delete an entry in **every** index of the relation, and every UPDATE of an indexed attribute must change that index (possibly splitting / merging B+ tree nodes). With many indices, writes become several times slower and lock more pages, reducing concurrency.
2. **Storage overhead**: each index occupies disk space (often comparable to the data for dense indices). For n attributes there are 2<sup>n</sup> − 1 attribute combinations (and n! orderings for composite keys): 10 attributes already give 1023 combinations.
3. **Buffer / memory pressure**: index pages compete with data pages for the buffer pool, so useful pages get evicted.
4. **Most indices are rarely or never used**: the query optimizer picks only one or two access paths per query; low-selectivity attributes (gender, status) do not benefit, since a full scan is cheaper than following many pointers.
5. **Optimizer cost**: more candidate access paths means a larger search space during query optimization, and more statistics to maintain.
6. **Maintenance**: bulk loads, reorganisation and backup/recovery all take longer.

> **Exam tip:** Good practice: index the primary key (automatic), foreign keys used in joins, and attributes that appear frequently in selective WHERE / ORDER BY clauses; choose based on the workload (ratio of queries to updates).$a10584197$, $aa0c6f1ce$The key word is "update cost": every modification must maintain every index. Quantify the combinations (2^n − 1) to show depth.$aa0c6f1ce$, $a5df44218$[{"point": "Update/insert/delete overhead on every index", "marks": 1.5}, {"point": "Storage overhead and combinatorial explosion", "marks": 1}, {"point": "Other points: unused indices, buffer, optimizer, maintenance", "marks": 1}, {"point": "What should be indexed instead", "marks": 0.5}]$a5df44218$::jsonb, 4, $af6579c79$website$af6579c79$, $a2aea4aef$ea23-7b$a2aea4aef$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8b5d2a98$0597ed16-397c-4163-891d-6877793decb6$a8b5d2a98$::uuid, $a1431f097$**Order 3** (max pointers per node): max 3 children / 2 keys per node; non-root internal node ≥ 2 children; leaf ≥ 1 key. Leaf split (3 keys): left leaf keeps ⌈3/2⌉ = 2 keys (left biasing), right gets 1, and the **first key of the right leaf is copied** up. Internal split (3 keys): the middle key **moves** up.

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

All 7 keys are in the leaves, linked left to right; the tree has height 3 and every node satisfies the order-3 limits.$a1431f097$, $ae20b0a5f$The official solution splits with **right biasing** (left leaf gets 1 key, e.g. [2] [5 | 13]) and ends with root [13], internal nodes [5] and [23 | 63], leaves [2] [5 | 11] [13] [23] [63 | 74]. That tree is also valid. Either convention earns full marks if stated and applied consistently; this site uses left biasing (Korth). Never move a key out of a leaf: in a B+ tree leaf splits copy the separator up.$ae20b0a5f$, $a820e146d$[{"point": "Order-3 limits stated (max 2 keys, split rule, copy-up vs move-up)", "marks": 1}, {"point": "Leaf splits on 5 and 23 correct", "marks": 1}, {"point": "Insert 11: leaf split plus root split, new root 13", "marks": 1}, {"point": "Final tree with leaf links", "marks": 1}]$a820e146d$::jsonb, 4, $a22bb97d2$website$a22bb97d2$, $a704bff6a$es23-8a$a704bff6a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a63020501$d64de51f-63a2-4df6-9dc3-8ad1790ec90c$a63020501$::uuid, $a8d2d4e9b$**(i)** Take all employees and subtract those who work for BigBank ("NOT" pattern = set difference):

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

> **Example:** Alternative with the aggregate operator (if allowed): m ← ρ<sub>m(max\_sal)</sub>(𝒢<sub>max(salary)</sub>(works)); result ← π<sub>ID, person\_name</sub>(employee ⋈ π<sub>ID</sub>(σ<sub>salary = max\_sal</sub>(works × m))). The self-join / difference form above is what the question expects, since basic RA has no aggregation.$a8d2d4e9b$, $a39b8b5c2$For (i) σ<sub>company\_name ≠ 'BigBank'</sub> alone is only correct if every employee has exactly one job; state the assumption or use set difference. For (ii) remember ρ: a self-join without renaming is ambiguous.$a39b8b5c2$, $ad612cf5c$[{"point": "(i) set difference of all employees minus BigBank employees", "marks": 2}, {"point": "(ii) self-join with rename to find those earning less than someone", "marks": 1.5}, {"point": "(ii) difference and join with employee for names", "marks": 0.5}]$ad612cf5c$::jsonb, 4, $a67231bfb$website$a67231bfb$, $a34fa8543$ea23-8a$a34fa8543$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a78b2799e$b9fdc42b-df6c-4295-85e5-d0bdf50cdc35$a78b2799e$::uuid, $a9349c209$**1. Candidate keys.** No single attribute is a key (A⁺ = A, B⁺ = BD, C⁺ = C, D⁺ = D, E⁺ = EG). Pairs:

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

B → D and E → G cannot be derived from F<sub>1</sub> ∪ F<sub>2</sub> ∪ F<sub>3</sub>, so the decomposition is **not dependency preserving**.$a9349c209$, $ab96b3f9b$The printed paper gives 4 marks (the solution set weighted this 6 and Q8(a) 2). The official answers (keys AB, AC, BC; lossless; B→D and E→G lost) are correct and were re-checked by script, but the official answer only eyeballs the lost FDs: justify with the closure test, because an FD whose attributes are split across tables can still be preserved through other FDs.$ab96b3f9b$, $acc02d4cf$[{"point": "Candidate keys AB, AC, BC with closures", "marks": 1}, {"point": "Initial tableau and chase steps", "marks": 1}, {"point": "Conclusion lossless (row of all a)", "marks": 1}, {"point": "Dependency preservation test; B → D and E → G lost", "marks": 1}]$acc02d4cf$::jsonb, 4, $ae31e1831$website$ae31e1831$, $a7fbfa4a1$es23-8b$a7fbfa4a1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aed5bf142$aab7c06f-dd6e-44e1-8802-937a56e9b28f$aed5bf142$::uuid, $a895eb16b$**Step 1: write the FDs**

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

> **Note:** Follow-up: FurnitureNo → FurnitureType, Price is a partial dependency on the key, so the relation is only in 1NF.$a895eb16b$, $a543e07a0$Translate each sentence into an FD carefully: "Width and Height are dependent on FurnitureNo and Weight together" means {FurnitureNo, Weight} → {Width, Height}, not the reverse.$a543e07a0$, $ae3059471$[{"point": "FDs written correctly from the English description", "marks": 1}, {"point": "Closure showing {FurnitureNo, Weight} is the candidate key (and minimal)", "marks": 2}, {"point": "Non-prime attributes listed", "marks": 1}]$ae3059471$::jsonb, 4, $a9739167e$website$a9739167e$, $a9f399f96$ea23-8b$a9f399f96$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af584a87c$8744120e-9a37-45d0-9a68-5f00ad63f6a5$af584a87c$::uuid, $ae7e2a57f$A **data model** is a collection of conceptual tools for describing **data, data relationships, data semantics and consistency constraints**. Its importance in design:

- It gives a precise, shared **blueprint** of the database that users, designers and programmers can all understand (e.g. an ER diagram).
- It captures **business rules** (keys, cardinalities, constraints) before any table is built, so errors are cheap to fix.
- It leads to a simplified, **non-redundant** logical design that reduces storage and gives efficient retrieval; it is then mapped to the implementation (relational) model.$ae7e2a57f$, $adf1e54d0$Official scheme: minimum two points for 1 mark. Start with the textbook definition.$adf1e54d0$, null, 1, $af58fe2e8$website$af58fe2e8$, $a3bd45f9b$mid23-1a$a3bd45f9b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a78557070$fe708a03-bbeb-430c-a4e9-0392d88af153$a78557070$::uuid, $accb591f0$**Entity integrity**: no attribute of the primary key may be NULL. Important because the primary key is the only way to **identify and reference a tuple**; a NULL key would make the row unidentifiable and could create duplicates.

**Referential integrity**: every foreign-key value must match an existing primary-key value in the referenced relation (or be NULL). Important because it keeps **links between tables valid**: no orphan rows, and joins return correct results.

> **Example:** Department(<u>dno</u>, dname) = {(10, Sales)}; Employee(<u>eid</u>, name, dno).   
> INSERT (NULL, 'Asha', 10) → rejected (entity integrity).   
> INSERT (5, 'Ravi', 40) → rejected, department 40 does not exist (referential integrity).   
> DELETE department 10 while employees refer to it → rejected, or cascaded / set NULL if declared.$accb591f0$, $ab7e4f49c$Give one violating INSERT for each constraint.$ab7e4f49c$, $a09229e70$[{"point": "Entity integrity: definition, importance, example", "marks": 1}, {"point": "Referential integrity: definition, importance, example", "marks": 1}]$a09229e70$::jsonb, 2, $a29fecd24$website$a29fecd24$, $a0f832c2d$mid23a-1a$a0f832c2d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a54be33b5$4d734e81-d3b6-44b5-8b49-0b5cadfb6585$a54be33b5$::uuid, $a0cdf71b6$```
ALTER TABLE Emp ADD CONSTRAINT chk_salary CHECK (salary > 10000);
```

Naming the constraint (chk\_salary) lets it be dropped later with ALTER TABLE Emp DROP CONSTRAINT chk\_salary. The command fails if existing rows already violate the condition.$a0cdf71b6$, $a57169154$ALTER TABLE … ADD CONSTRAINT … CHECK (…) is the exact form expected.$a57169154$, null, 1, $a6aa3b86e$website$a6aa3b86e$, $aae84cd1e$mid23-1b$aae84cd1e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa3e4c869$e37e5b35-2376-4a9b-82d1-a3fb654af9b5$aa3e4c869$::uuid, $a8df35274$![M:N relationship Order with a multivalued attribute cust_contact (double ellipse)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679425/focus_fox/pyq_answers/dbms/mid23a-1b-a25aefa661.png)

*M:N relationship Order with a multivalued attribute cust\_contact (double ellipse)*

**Minimum number of tables = 4**:

```
Customer         (cus_id, cus_name)
Customer_contact (cus_id, contact_no)          (multivalued attribute needs its own table)
Product          (prod_id, prod_name)
Order            (cus_id, prod_id)                (M:N relationship needs its own table)
```

**Multivalued vs composite**: a **multivalued** attribute can hold **several values** of the same kind for one entity (a customer's many phone numbers; double ellipse; mapped to a separate table). A **composite** attribute holds **one value made of parts** (address = street, city, pin; mapped to one column per component in the same table).$a8df35274$, $a5555cb12$M:N → 1 extra table; each multivalued attribute → 1 extra table. Composite attributes never add a table.$a5555cb12$, $a719392d7$[{"point": "Correct count (4) with the tables", "marks": 1}, {"point": "Multivalued vs composite difference", "marks": 1}]$a719392d7$::jsonb, 2, $abb514829$website$abb514829$, $ace45b6a6$mid23a-1b$ace45b6a6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac583f168$856b0b49-54f3-4528-b287-3e32a1e7bba1$ac583f168$::uuid, $ae2fd0010$| CHAR(n) | VARCHAR(n) |
|---|---|
| Fixed-length string of exactly n characters | Variable-length string of up to n characters |
| Shorter values are **padded with blanks** to n | Stored as entered, no padding |
| Always uses n bytes (1 byte per character) | Uses actual length + 1-2 bytes to store the length |
| Slightly faster; good for fixed-size codes (PIN, gender, state code) | Saves space for values of varying length (names, addresses) |$ae2fd0010$, $a84aa7dfd$Two rows of the table (fixed vs variable, padding vs no padding) are enough for 1 mark.$a84aa7dfd$, null, 1, $a147642a3$website$a147642a3$, $a25e837e8$mid23-1c$a25e837e8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad570aed9$4b1b7684-997a-44e8-b913-4639ed96b7ed$ad570aed9$::uuid, $a750c7966$**(iii) is incorrect.** The relational model requires **atomic** values (first normal form): each attribute of a tuple holds exactly one value from its domain or NULL, so (iv) is correct. In the ER model, multivalued (i) and composite (ii) attributes are allowed; they are flattened into separate columns / tables when mapped to relations.$a750c7966$, $a60ae8cba$ER allows multivalued and composite attributes; tables do not.$a60ae8cba$, null, 1, $a4f0acad8$website$a4f0acad8$, $a722c5f56$mid23-1d$a722c5f56$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af89e4349$b55f221a-25f4-403a-9b67-3ca04e3b893a$af89e4349$::uuid, $a49803073$```
ALTER TABLE student
ADD CONSTRAINT pk_student PRIMARY KEY (Stud_id, Stud_name);
```

Both columns must be NOT NULL and the pair must be unique in the existing rows; the table must not already have a primary key (drop it first with ALTER TABLE student DROP PRIMARY KEY / DROP CONSTRAINT …).$a49803073$, $a22a89d25$The keyword sequence ADD CONSTRAINT name PRIMARY KEY (col1, col2) is what is marked.$a22a89d25$, null, 2, $a8ebe23c2$website$a8ebe23c2$, $a3dd4d789$mid23a-1d$a3dd4d789$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5f35bae6$1929c76e-f01d-434e-9a0a-73055f00d420$a5f35bae6$::uuid, $adba790f0$**(iii) 1:M, partial, total.** One employee manages many customers and each customer has one employee → **1:M** (employee : customer). Not every employee manages a customer → Employee participation **partial**; every customer must be assigned → Customer participation **total**.$adba790f0$, $ae2228813$Read the order of the options: (cardinality, employee side, customer side).$ae2228813$, null, 1, $a6fe88613$website$a6fe88613$, $ab10ac1a5$mid23-1e$ab10ac1a5$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adc4d30e3$1ca30ceb-e9c4-4aab-ad93-ff2defd5a4f4$adc4d30e3$::uuid, $afd122a5a$### (a) ER diagram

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

**Rules applied**: strong entity → table; 1:N (Member\_of, Publishes, Places, Fulfills) → foreign key on the N side (NOT NULL where participation is total); M:N (Writes, Sells, Contains) → new table keyed by both foreign keys. The table is named Orders because ORDER is an SQL keyword. Total: 9 tables.$afd122a5a$, $a84633dfb$Each sentence of the scenario gives one cardinality or participation; tick them off one by one ("can choose not to place an order" = partial participation of Member). In the mapping, say which table every foreign key points to.$a84633dfb$, $a742abfbf$[{"point": "Six entities with keys and attributes", "marks": 1.5}, {"point": "Places (partial member / total order) and Contains M:N", "marks": 2}, {"point": "Writes M:N, Publishes 1:N, Member_of, Sells, Fulfills with cardinalities", "marks": 2.5}, {"point": "Entity tables with primary keys", "marks": 1.5}, {"point": "1:N relationships as foreign keys on the many side", "marks": 1}, {"point": "M:N relationships as separate tables with composite keys", "marks": 1.5}]$a742abfbf$::jsonb, 10, $adc3e9f04$adapted$adc3e9f04$, $a6c23a7e6$mid23a-2a$a6c23a7e6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a50fefc71$dd699dbe-399b-4959-99e5-058884a4b80e$a50fefc71$::uuid, $a5d9e07c4$**(i) Suppliers of some red part**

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

> **Example:** Catalog = {(S1, P1), (S2, P1), (S1, P2)} → the self-join finds (P1 from S1, P1 from S2) with different sids → result {P1}; P2 has only S1.$a5d9e07c4$, $a1cded057$**Correction to the official solution** for (ii): its SQL puts WHERE after HAVING (a syntax error) and joins Supplier and Parts for no reason; the correct form is FROM Catalog GROUP BY pid HAVING COUNT(DISTINCT sid) >= 2. The self-join version in pure RA is what most examiners expect.$a1cded057$, $a1e4e23e9$[{"point": "(i) relational algebra", "marks": 1}, {"point": "(i) SQL", "marks": 1}, {"point": "(ii) relational algebra (self-join with ≠ or aggregation)", "marks": 1}, {"point": "(ii) SQL with GROUP BY / HAVING", "marks": 1}]$a1e4e23e9$::jsonb, 4, $af4e02df8$website$af4e02df8$, $abfbd0a3e$mid23-2a$abfbd0a3e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac04b659e$10a52f82-5e13-428e-b25e-115a8f0e7059$ac04b659e$::uuid, $a3fb7616f$- **Equi join**: theta join whose condition uses only **=**; the joined columns may have **different names**, and **both** columns appear in the result.
- **Natural join (⋈)**: equi join on **all attributes with the same name**, with the duplicate column **kept only once**; no condition is written.

```
Emp(eid, name, dno) = {(1, Asha, 10)}        Dept(dno, dname) = {(10, Sales)}
Emp ⋈_{Emp.dno = Dept.dno} Dept  →  (1, Asha, 10, 10, Sales)      (equi join: dno twice)
Emp ⋈ Dept                         →  (1, Asha, 10, Sales)          (natural join: dno once)
```$a3fb7616f$, $a342609a7$The example with the repeated column is what earns the mark.$a342609a7$, null, 1, $a22896f88$website$a22896f88$, $a5985fc1d$mid23-2b$a5985fc1d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a01c41bda$fd5b254e-04cc-4273-9a9d-e23a0cf67aa5$a01c41bda$::uuid, $a3a535245$**Create tables** (parents first, then Deal):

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

The three tables share only empno and cno, so the natural joins are safe.$a3a535245$, $a3cb19f97$Create the referenced tables before Deal, and write your interpretation of the oddly worded parts (b)-(d) in one line before answering. Part (b) is the classic division ("for all") query.$a3cb19f97$, $a5da4e65c$[{"point": "CREATE TABLE Employee and Customer with PKs and NOT NULL names", "marks": 1}, {"point": "CREATE TABLE Deal with composite PK and two FKs", "marks": 1}, {"point": "(a) relational algebra and SQL", "marks": 2}, {"point": "(b) division in RA and double NOT EXISTS / HAVING COUNT in SQL", "marks": 2}, {"point": "(c) relational algebra and SQL", "marks": 2}, {"point": "(d) relational algebra and SQL with the year condition", "marks": 2}]$a5da4e65c$::jsonb, 10, $a2d0290b8$adapted$a2d0290b8$, $a4c33d4eb$mid23a-3$a4c33d4eb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7bac8fa0$45bfcf54-54f8-4ed7-8697-c4350cd500f4$a7bac8fa0$::uuid, $a317bf7d6$**Data abstraction** hides irrelevant storage details from users; the DBMS provides three levels.

![ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679420/focus_fox/pyq_answers/dbms/mid23-3a-7b0bc7ac73.png)

*ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence*

1. **Physical (internal) level**: *how* library data is stored, e.g. Book records stored in blocks of a file ordered on ISBN with a B+-tree index on title, Issue records hashed on member\_id.
2. **Logical (conceptual) level**: *what* is stored and how it is related: Book(<u>isbn</u>, title, author, publisher), Member(<u>member\_id</u>, name, type), Issue(<u>isbn, member\_id, issue\_date</u>, return\_date), with keys and constraints. Used by the librarian-DBA and designers.
3. **View (external) level**: different users see different parts: a student sees "books available / my issued books and due dates"; the librarian sees "overdue books and fines"; an accountant sees only fine totals.

**Data independence**: changing the schema at one level without changing the schema at the next higher level.

- **Physical data independence**: adding a new index on author or moving the files to a new disk changes only the internal schema and the conceptual/internal mapping; the Book/Member/Issue tables remain the same.
- **Logical data independence**: adding a column email to Member or splitting Book into Book and Publisher changes the conceptual schema; the student's "available books" view is redefined on the new tables, so the student application is unaffected.$a317bf7d6$, $a8115c0b4$The question says "with respect to Library": give a library example at every level, which the official answer omits.$a8115c0b4$, $ad39222a9$[{"point": "Three levels named and explained (with diagram)", "marks": 1.5}, {"point": "Library examples at each level", "marks": 0.5}, {"point": "Physical and logical data independence with library examples", "marks": 1}]$ad39222a9$::jsonb, 3, $abebcf325$website$abebcf325$, $ae7b8d888$mid23-3a$ae7b8d888$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a34dacda0$47ff87d2-1ba1-49bc-8c4a-9978b9985323$a34dacda0$::uuid, $a1471b0a5$**Storage manager**: the interface between the low-level data stored on disk and the application programs / queries. It translates DML statements into file-system commands and is responsible for storing, retrieving and updating data efficiently and safely. Components:

- **Authorization and integrity manager**: checks access rights and integrity constraints.
- **Transaction manager**: keeps the database consistent despite system failures and runs concurrent transactions without conflicts.
- **File manager**: allocates disk space and manages on-disk data structures.
- **Buffer manager**: fetches data from disk into main memory and decides what to cache.

It implements the data files, data dictionary and indices.

**Query processor**: turns user requests into an efficient sequence of low-level operations and executes them. Components:

- **DDL interpreter**: interprets DDL and records definitions in the data dictionary.
- **DML compiler**: translates DML queries into an evaluation plan and performs **query optimisation** (chooses the cheapest plan).
- **Embedded DML pre-compiler**: converts DML embedded in host programs into procedure calls.
- **Query evaluation engine**: executes the low-level instructions produced by the DML compiler.$a1471b0a5$, $a54bfcd93$**Correction to the official solution**: it says the "query optimizer executes the instruction generated by the DML compiler". The optimiser only *chooses* the plan (part of the DML compiler); the **query evaluation engine** executes it.$a54bfcd93$, $aaa56f706$[{"point": "Storage manager: purpose and components", "marks": 1}, {"point": "Query processor: purpose and components", "marks": 1}]$aaa56f706$::jsonb, 2, $a2a08a068$website$a2a08a068$, $a97426a18$mid23-3b$a97426a18$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a302171ae$67ac0af1-fd10-4031-a7b8-f42cd08c94b6$a302171ae$::uuid, $a38cf8dba$### (a) EER diagram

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

> **Note:** Since the specialisation is total and disjoint, an alternative is to drop Staff and keep only Faculty, Admin\_Staff and Worker, each with SSN, job\_type, birth\_date (no table for the superclass).$a38cf8dba$, $a889b2484$"Attribute-defined specialisation" means the subclass is decided by job_type: write job_type next to the ISA triangle. In the schema, say explicitly that the derived age is not stored and that the multivalued phone gets its own table.$a889b2484$, $abc9ef0ae$[{"point": "Staff specialisation (attribute-defined, disjoint, total) with inherited key", "marks": 1.5}, {"point": "Faculty with multivalued phone; Department with Belongs_to and Directs", "marks": 1.5}, {"point": "Student with composite address and derived age", "marks": 1}, {"point": "Teaches, Consists_of, Registers, Manages with cardinalities", "marks": 2}, {"point": "Specialisation mapped to superclass + subclass tables", "marks": 1}, {"point": "Multivalued, composite and derived attributes handled", "marks": 1}, {"point": "M:N relationships as tables; 1:1 and 1:N as foreign keys", "marks": 2}]$abc9ef0ae$::jsonb, 10, $af9193bbd$adapted$af9193bbd$, $ae4f4bfb4$mid23a-4a$ae4f4bfb4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aad2c38fc$8c1f0826-bb6b-43a7-95e1-bf5959345ef3$aad2c38fc$::uuid, $a3004bac6$**(i) Exactly two projects**: at least two different projects, and every Supply tuple of that part is for one of those two.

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

> **Note:** Domain calculus version of (ii): { <p> | ∃n ( <p, n> ∈ Parts ) ∧ ∀s ( ∃sn (<s, sn> ∈ Supplier) ⇒ ∃j ( <s, p, j> ∈ Supply ) ) }.$a3004bac6$, $a3033ba57$**Corrections to the official solution**: (i) its condition ¬∃s3 (s1[pno] = s3[pno]) can never hold (s1 itself is such an s3) and it never limits the count to two; (ii) t must be bound to a Parts tuple (else the expression is unsafe); (iii) it ignores the word "only". The versions above fix all three.$a3033ba57$, $a7f7a8afa$[{"point": "(i) two distinct projects plus \"no third project\" condition", "marks": 1}, {"point": "(ii) ∀ supplier ∃ supply tuple, bound to a Parts tuple", "marks": 1}, {"point": "(iii) supplied by S12 and by no other supplier", "marks": 1}]$a7f7a8afa$::jsonb, 3, $ade4d6a29$website$ade4d6a29$, $a34a8fc57$mid23-4a$a34a8fc57$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0ed84e86$f1f8441c-517a-459c-8aa1-b3ea515d0578$a0ed84e86$::uuid, $a80551141$A **foreign key** is an attribute (or set of attributes) of a relation r<sub>1</sub> whose values must match the **primary key** values of a relation r<sub>2</sub> (or be NULL). The **foreign key constraint** declares this:

```
CREATE TABLE Employee ( eid INT PRIMARY KEY, name VARCHAR(30),
   dno INT REFERENCES Department(dno) ON DELETE SET NULL );
```

**Importance**: it prevents actions that would destroy links between tables: inserting an employee with a non-existent department, or deleting a department that employees still refer to. The values of the foreign key are thus restricted to the domain of the referenced key, so joins never lose or invent data.

**Referential integrity**: the rule that if a value of one relation **refers to** a value in another relation, the referenced value **must exist**. Violations can be handled by rejecting the operation, cascading the delete/update, or setting the foreign key to NULL / default.$a80551141$, $a37aca9f5$Include a one-line CREATE TABLE … REFERENCES … example.$a37aca9f5$, $a07b73515$[{"point": "Foreign key definition (with example)", "marks": 0.75}, {"point": "Why important", "marks": 0.5}, {"point": "Referential integrity definition and handling", "marks": 0.75}]$a07b73515$::jsonb, 2, $ad7e598a0$website$ad7e598a0$, $ac84b506b$mid23-4b$ac84b506b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac20d9d53$71864176-4cd0-4018-b4f9-fd2ea8f1b379$ac20d9d53$::uuid, $ac5ac7a69$**Assumptions**: a reviewer reviews a paper at most once; an author may write many papers; topics of interest are simple values (multivalued attribute).

- **Author**(<u>a\_email</u>, first\_name, last\_name), **Paper**(<u>paper\_id</u>, title, abstract, file\_name), **Reviewer**(<u>r\_email</u>, first\_name, last\_name, phone, affiliation, {topics}).
- **Writes**: Author M : N Paper; every paper has at least one author (total).
- **Contact\_author**: Author 1 : N Paper; each paper has exactly one contact author (total on Paper).
- **Reviews**: Reviewer M : N Paper with participation **2..4** on Paper. The scores, recommendation and two comments describe one (reviewer, paper) pair, so they are **attributes of Reviews**; the four ratings are grouped as a composite attribute scores.

![ER diagram: conference review database (2..4 = each paper has between 2 and 4 reviewers)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679423/focus_fox/pyq_answers/dbms/mid23-5a-5152802631.png)

*ER diagram: conference review database (2..4 = each paper has between 2 and 4 reviewers)*$ac5ac7a69$, $a050baaa7$The official solution models REVIEW as a weak entity of PAPER linked to REVIEWER and TOPIC as an entity; that is also accepted, but a weak REVIEW then needs the reviewer as part of its identification. Modelling the review as the M:N relationship Reviews with descriptive attributes is simpler and gives the same tables.$a050baaa7$, $ab268bdb5$[{"point": "Author, Paper, Reviewer with keys and attributes (topics multivalued)", "marks": 1}, {"point": "Writes M:N and contact-author relationship", "marks": 0.75}, {"point": "Reviews with 2..4 constraint", "marks": 0.5}, {"point": "Ratings, recommendation and both comments placed on the review", "marks": 0.75}]$ab268bdb5$::jsonb, 3, $acd590a01$website$acd590a01$, $a3514e9b3$mid23-5a$a3514e9b3$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af91e7364$a3cb9bf4-3e4b-434b-920e-1508596dcf4b$af91e7364$::uuid, $a1a9b89fe$**Specialisation** (top-down) divides an entity set into sub-groups; **generalisation** (bottom-up) combines entity sets with common features into a higher-level set. Both are drawn with an **ISA** triangle; lower-level sets **inherit** the attributes and relationships of the higher-level set. Designers can place these constraints on them:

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

Disjointness and completeness are independent, giving four combinations: disjoint-total, disjoint-partial, overlapping-total, overlapping-partial. They affect insertion and deletion: with a total constraint, inserting a Person forces an insertion into a subclass; deleting a superclass entity deletes it from all subclasses.$a1a9b89fe$, $aed9f7271$Mid-sem notes p.27-28 list exactly these constraints; total = double line.$aed9f7271$, $a8e440ee2$[{"point": "Specialisation / generalisation and inheritance introduced", "marks": 1}, {"point": "Condition-defined vs user-defined", "marks": 1}, {"point": "Disjoint vs overlapping with example", "marks": 1}, {"point": "Total vs partial with notation", "marks": 1}, {"point": "Diagram and the four combinations", "marks": 1}]$a8e440ee2$::jsonb, 5, $ac8cea2f4$website$ac8cea2f4$, $a4522645b$mid23a-5a$a4522645b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab4e13d9f$f4ef315a-b4cb-4019-8d30-62f708af60ff$ab4e13d9f$::uuid, $a81204b82$```
Author         (a_email, first_name, last_name)
Paper          (paper_id, title, abstract, file_name, contact_email)     contact_email → Author(a_email), NOT NULL
Writes         (a_email, paper_id)                                 → Author, → Paper
Reviewer       (r_email, first_name, last_name, phone, affiliation)
Reviewer_topic (r_email, topic)                                     → Reviewer   (multivalued attribute)
Review         (r_email, paper_id, tech_merit, readability, originality, relevance,
                recommendation, comment_committee, comment_author)            → Reviewer, → Paper
```

Contact\_author (1:N, total on Paper) is absorbed into Paper as a NOT NULL foreign key. The four ratings get CHECK (tech\_merit BETWEEN 1 AND 10) etc. The "2 to 4 reviewers per paper" rule cannot be expressed by keys; it needs an assertion or trigger.$a81204b82$, $a42ef9081$The official handwritten schema leaves REVIEW without any key or foreign keys (and has the typo "titlename"); a review must be keyed by (reviewer, paper).$a42ef9081$, null, 2, $a715d9c32$website$a715d9c32$, $a8d7d2ea6$mid23-5b$a8d7d2ea6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a543f21e7$643ffc15-6d32-43f5-8880-768a63491072$a543f21e7$::uuid, $a427dcf7f$For STUDENT(roll, email, name, dept\_id):

- **Super key**: any attribute set that uniquely identifies a tuple, e.g. {roll}, {roll, name}, {email}.
- **Candidate key**: a minimal super key, e.g. {roll}, {email}.
- **Primary key**: the candidate key chosen by the designer, e.g. roll (not NULL, unique).
- **Alternate key**: candidate keys not chosen as primary, e.g. email.
- **Foreign key**: attribute referring to the primary key of another (or the same) relation, e.g. dept\_id → DEPT(dept\_id).
- **Composite key**: a key made of 2+ attributes, e.g. ENROLL(roll, course\_id).
- **Surrogate key**: system-generated key with no business meaning (auto-increment id).$a427dcf7f$, $a99e7f7fb$List at least super, candidate, primary, alternate and foreign key, each with a one-line example on the same table.$a99e7f7fb$, null, 1, $aae112360$website$aae112360$, $a3aa8d44f$es24-1a$a3aa8d44f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($afbe93fd6$ab20f667-79ff-4b30-8eca-ab93d219235c$afbe93fd6$::uuid, $a10a9e3b2$Test: a binary decomposition R1, R2 is lossless if (R1 ∩ R2) → R1 or (R1 ∩ R2) → R2 is in F⁺. B⁺ = {B, C, D} (B→C, C→D).

1. Join (B, C) and (B, D): common attribute B, and B → C, B → D, so B is a key of both → lossless, giving (B, C, D).
2. Join (A, B) with (B, C, D): common attribute B, and B⁺ = BCD ⊇ (B, C, D), so B is a key of (B, C, D) → lossless, giving (A, B, C, D) = R.

**The decomposition is lossless.**$a10a9e3b2$, $a6e230287$With three fragments, merge two at a time (or use the chase table); each merge must be lossless.$a6e230287$, null, 1, $a55f9dcad$website$a55f9dcad$, $aa9d69875$ea24-1b$aa9d69875$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaf305b63$73cea862-826f-4738-80a6-0f436eb2ce50$aaf305b63$::uuid, $a50d51629$A **self-referential integrity constraint** is a referential (foreign key) constraint in which the foreign key refers to the primary key of the **same relation**. Every non-NULL value of the FK must exist as a PK value in that same table.

```
CREATE TABLE Employee (
  emp_id  INT PRIMARY KEY,
  name    VARCHAR(30),
  mgr_id  INT REFERENCES Employee(emp_id)   -- self-referencing FK
);
```

Inserting (5, 'Ravi', 9) is rejected unless employee 9 exists; mgr\_id may be NULL for the top manager.$a50d51629$, $ac9c9cc90$Mention that the FK may be NULL (the CEO has no manager) and that it models a recursive (unary) relationship.$ac9c9cc90$, null, 1, $aec6f35b2$website$aec6f35b2$, $a7f8d0878$es24-1d$a7f8d0878$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5425546a$40946435-628f-47aa-af0d-6caa978f1cdb$a5425546a$::uuid, $a60fc0f7a$| Data | Database | DBMS |
|---|---|---|
| Raw, unprocessed facts that can be recorded (e.g. "21", "Riya") | An organised, logically related collection of data about an enterprise (e.g. a university's student records) | Software to define, create, store, query, update and protect a database (e.g. MySQL, Oracle) |

Database + DBMS software together form the **database system**.$a60fc0f7a$, $a7c999d7c$One line each plus an example.$a7c999d7c$, null, 1, $a656f7972$website$a656f7972$, $a7825860d$ea24-1e$a7825860d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aec67787e$4da1275b-24c9-4621-91cf-3729b7e7536b$aec67787e$::uuid, $ae3d84dfb$**DML commands**: INSERT, UPDATE, DELETE (and SELECT), e.g. **INSERT INTO EMP VALUES (1, 'Asha', 10);** **UPDATE EMP SET dno = 20 WHERE eno = 1;**

**No, the query fails** (error "not a GROUP BY expression"). With GROUP BY dno, each output row stands for a whole group of employees, so the SELECT list may contain only grouping attributes or aggregate functions. **empname** is neither: one department has many names, so no single value can be shown.

```
Correct forms:  SELECT dno, COUNT(empname) FROM EMP GROUP BY dno;
           or  SELECT empname, dno FROM EMP GROUP BY dno, empname;
```$ae3d84dfb$, $a4897370a$MySQL with ONLY\_FULL\_GROUP\_BY switched off returns an arbitrary name, but in standard SQL (Oracle, PostgreSQL) it is an error: write the standard answer.$a4897370a$, null, 1, $a01118017$website$a01118017$, $a6c963fd7$es24-1f$a6c963fd7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8f638833$ee3e1353-1d74-45b5-b58e-3a1dafb9e300$a8f638833$::uuid, $a1fd02290$**Partial functional dependency**: a non-prime attribute depends on a **proper subset** of a candidate key. In ENROLL(roll, course\_id, sname, grade) with key {roll, course\_id}, **roll → sname** is partial (violates 2NF).

**Multivalued dependency** X →→ Y: for one X value there is a **set** of Y values that is independent of the remaining attributes Z, so for tuples t1, t2 agreeing on X, tuples t3, t4 with swapped Y values must also exist. In EMP(ename, project, hobby): **ename →→ project** and ename →→ hobby (violates 4NF).$a1fd02290$, $a6c37348c$Give one small example for each; say which normal form each violates (2NF and 4NF).$a6c37348c$, null, 1, $a5010a2a6$website$a5010a2a6$, $a4cff8cbe$es24-1g$a4cff8cbe$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6d3b088c$7b457a2e-7a8c-444e-8ca1-1639f7aa472d$a6d3b088c$::uuid, $ad8ac2dc4$- **Atomicity**: all operations of a transaction happen or none (recovery manager, undo).
- **Consistency**: a transaction takes the database from one consistent state to another (programmer + integrity constraints).
- **Isolation**: concurrent execution gives the same result as some serial execution (concurrency-control manager).
- **Durability**: once committed, changes survive failures (recovery manager, log on stable storage).

> **Atomicity example**: transfer ₹100 from A (500) to B (200): R(A), A = A − 100, W(A), R(B), B = B + 100, W(B). If the system crashes after W(A) but before W(B), A = 400 and B = 200 and ₹100 vanishes. Atomicity makes the recovery manager **undo** W(A) using the log, restoring A = 500.$ad8ac2dc4$, $abe10a3ed$Name who ensures each property for a fuller answer.$abe10a3ed$, null, 1, $abcb14a51$website$abcb14a51$, $a6656d1a4$ea24-1h$a6656d1a4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a285ee388$92a1f9e7-29ac-4368-b1df-f7cfcae2712f$a285ee388$::uuid, $a65134e78$1. X → Y (given)
2. Y → Z (given)
3. X → Z from 1 and 2 by **transitivity**
4. X → YZ from 1 and 3 by the **union** rule (itself derived: augment X → Y with X to get X → XY, augment X → Z with Y to get XY → YZ, then transitivity gives X → YZ).$a65134e78$, $ad3923cf5$Name the rule at every step. If asked to use only the three axioms, expand the union step as shown in brackets.$ad3923cf5$, null, 1, $a4b99872c$website$a4b99872c$, $a1504c443$es24-1i$a1504c443$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3e98fe7f$a0223062-07d3-4d80-8aad-7d26536ade71$a3e98fe7f$::uuid, $a0a7ae4cc$A **view** is a virtual relation defined by a stored query (CREATE VIEW v AS SELECT …); it holds no data of its own and is computed when used.

- **Security**: users see only permitted rows/columns (e.g. hide salary).
- **Simplicity**: a complex join/aggregate is written once and queried like a table.
- **Logical data independence**: if base tables are restructured, redefine the view and old programs still work.
- **Customised external schemas** for different user groups (three-schema architecture).

```
CREATE VIEW emp_public AS SELECT eno, ename, dno FROM EMP;
```$a0a7ae4cc$, $a6046c21d$Security and logical data independence are the two points expected.$a6046c21d$, null, 1, $a53af78c4$website$a53af78c4$, $a02074c0c$ea24-1i$a02074c0c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad96a42ee$efb269b2-b94f-44cf-9483-583d1fd09a31$ad96a42ee$::uuid, $ad2570161$| Data integrity | Data security |
|---|---|
| Data is **correct, valid and consistent** | Data is **protected from unauthorised access** or misuse |
| Enforced by constraints: domain, key, NOT NULL, CHECK, referential integrity | Enforced by authentication, GRANT/REVOKE privileges, views, encryption |
| e.g. age cannot be -5; dept\_id must exist in DEPT | e.g. a clerk cannot read the salary column |$ad2570161$, $ab50d860a$Integrity guards against wrong data (even from authorised users); security guards against wrong users.$ab50d860a$, null, 1, $a9090763b$website$a9090763b$, $a3aa6530f$es24-1j$a3aa6530f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab3ebae31$79911df7-37ef-42ea-bb4f-1e3fb42d40f5$ab3ebae31$::uuid, $a8771e45e$A transaction enters the **partially committed** state after executing its **last statement**; its updates may still be only in main-memory buffers. In this state the DBMS still has a chance to **verify** (integrity checks, concurrency-control validation) and to **force the log records to stable storage**. If that succeeds it moves to **committed**; if a failure or check fails it moves to **failed → aborted** and is rolled back. So the state separates "finished executing" from "permanently durable", protecting atomicity and durability.

```
active → partially committed → committed → terminated
               ↘ failed → aborted ↙
```$a8771e45e$, $af8fde121$Key words: last statement executed, output still in buffer, log flushed before commit.$af8fde121$, null, 1, $a9b703b48$website$a9b703b48$, $a4321d8a0$ea24-1j$a4321d8a0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a63bf63cd$7c9dfcf3-9ca3-49a3-9266-a408632cb4e1$a63bf63cd$::uuid, $a1cafa7c3$**(a) Candidate keys.** G appears only on a right side, so it is never in a key. Every attribute A-E appears on some right side, so test closures:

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

**(c)** R is already in 3NF, so **no decomposition is needed**. (If BCNF were required: split on E → C giving R1(E, C) and R2(A, B, D, E, G), then AB → D in R2 gives (A, B, D) and (A, B, E, G); this is lossless but loses ABC → DE and DE → ABCG, which is why 3NF is preferred here.)$a1cafa7c3$, $a6b271ef3$Many students stop at DE and call AB → D a partial dependency: D is prime, so it is not a 2NF violation. Always find ALL candidate keys before judging the normal form.$a6b271ef3$, $a35e33a57$[{"point": "Closures shown and all three candidate keys DE, ABC, ABE found", "marks": 2}, {"point": "Prime / non-prime attributes and FD-by-FD check", "marks": 1}, {"point": "Highest normal form = 3NF with reason (AB→D, E→C violate BCNF only)", "marks": 1}, {"point": "Part (c): already 3NF, no decomposition (with note on BCNF)", "marks": 1}]$a35e33a57$::jsonb, 5, $ad11e6d69$website$ad11e6d69$, $aad67959b$ea24-2a$aad67959b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4b0254a0$708004ed-2d18-4ef7-8bc4-3924719b742f$a4b0254a0$::uuid, $ad5f6e8a3$A **canonical (minimal) cover** Fc of F is a set of FDs equivalent to F (Fc⁺ = F⁺) in which no FD contains an **extraneous attribute** (on the left or right) and no FD is **redundant**; in the minimal-cover form every RHS is a single attribute (canonical form then merges FDs with the same LHS).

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

Check: under Fc, X⁺ = {X, W, Z, Y}, so X → XWY, XW → Z and XY → Z all follow; Z → Y is kept. Fc ≡ F.$ad5f6e8a3$, $a081b7d34$Remove extraneous LHS attributes before testing redundancy; doing it in the other order can leave a non-minimal answer. X → Y looks essential but is implied by X → Z and Z → Y.$a081b7d34$, $af453d06f$[{"point": "Definition of canonical / minimal cover", "marks": 1}, {"point": "Decompose RHS to single attributes, drop trivial X → X", "marks": 1}, {"point": "Extraneous W in XW → Z and Y in XY → Z removed", "marks": 1.5}, {"point": "Redundant X → Y removed via closure", "marks": 1}, {"point": "Final Fc = {X → WZ, Z → Y}", "marks": 0.5}]$af453d06f$::jsonb, 5, $a31186784$website$a31186784$, $a09c57454$es24-2b$a09c57454$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9816b4ac$9b196266-f6b4-44e3-b174-0b0142ea1399$a9816b4ac$::uuid, $a44bcf0ba$**Step 1: singleton right-hand sides.**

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

**Canonical cover F<sub>c</sub> = { K→L, L→M, M→N, N→O, O→P }** (a chain). Check: it implies every original FD (e.g. K⁺ = KLMNOP gives K→LM, K→N, KN→P) and no FD in it is redundant. Candidate key of R: **K**.$a44bcf0ba$, $a44e6418b$Do the LHS-reduction before the redundancy test, and always show the closure you used. A wrong answer keeps N→P or K→N; check them against the chain.$a44e6418b$, $a5be0c722$[{"point": "Right-hand sides split into single attributes", "marks": 1}, {"point": "Extraneous LHS attributes removed (KM→N, KN→P) with closures", "marks": 1.5}, {"point": "Redundant FDs removed with closure justification", "marks": 1.5}, {"point": "Correct final cover K→L, L→M, M→N, N→O, O→P", "marks": 1}]$a5be0c722$::jsonb, 5, $aec471963$website$aec471963$, $a2c8c8ef1$ea24-2b$a2c8c8ef1$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aecd2d6f8$a8166ec5-37da-48e6-aec7-fa54f8a717fc$aecd2d6f8$::uuid, $aba046436$**1. Two-Phase Locking (2PL)**

Each transaction takes shared (S, for read) or exclusive (X, for write) locks, with the compatibility S-S only. 2PL requires every transaction to lock and unlock in two phases:

- **Growing phase**: may obtain locks, may not release any.
- **Shrinking phase**: may release locks, may not obtain any new one.

The moment of the last lock acquisition is the **lock point**; transactions are serializable in lock-point order, so 2PL guarantees **conflict serializability**.

![Two phases of a 2PL transaction](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679377/focus_fox/pyq_answers/dbms/es24-3b-88286b602b.png)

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

Timestamp ordering is **deadlock free** (no waiting) and conflict serializable in timestamp order, but may cause **starvation** and cascading rollback; Thomas' write rule ignores obsolete writes for more concurrency.$aba046436$, $a7f4353d0$Write both timestamp rules exactly with the inequality direction; the classic slip is rejecting a read when TS(Ti) < R-TS(Q) (reads never conflict with reads).$a7f4353d0$, $abbdb7df8$[{"point": "2PL: growing/shrinking phases, lock point, guarantees serializability", "marks": 2}, {"point": "2PL example or variants", "marks": 0.5}, {"point": "Timestamp protocol: TS, R-TS / W-TS and the read and write rules", "marks": 2}, {"point": "Timestamp example / properties", "marks": 0.5}]$abbdb7df8$::jsonb, 5, $a2a65b9a5$website$a2a65b9a5$, $abac3d993$es24-3b$abac3d993$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad7b4155c$b7b9affb-7123-4d32-8859-8d1930fccabd$ad7b4155c$::uuid, $aa6c48552$**ACID properties** (example: transfer ₹100 from A to B):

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

Conflicts: T1 → T2 on A and on B; LP(T1) < LP(T2). The schedule is equivalent to the serial schedule **T1, T2**. A non-2PL T1 that released B before locking A again could allow T2 in between and create a cycle.$aa6c48552$, $a99218951$2PL guarantees serializability but NOT freedom from deadlock or cascading rollback; say so if asked to compare.$a99218951$, $a5b6bb136$[{"point": "Four ACID properties explained", "marks": 2}, {"point": "Lock-point argument why 2PL gives conflict serializability", "marks": 2}, {"point": "Example schedule following 2PL", "marks": 1}]$a5b6bb136$::jsonb, 5, $ac427ca22$website$ac427ca22$, $ac788d81e$es24-4a$ac788d81e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ade64eab2$92ee6b1b-75f4-4332-bb42-3c12a323ce9b$ade64eab2$::uuid, $a6f1ee143$**Assumptions:** (1) an employee works in at most one department, a department has many employees (WORKS\_IN N:1); (2) a customer may visit many departments and a department has many customers (VISITS M:N); (3) one employee manages many customers, each customer is managed by one employee (MANAGES 1:N); (4) every customer is exactly one of Preferred / General: **disjoint, total** specialization; (5) year\_of\_experience is derived from doj.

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

year\_of\_experience is derived (computed from doj), so it is not stored.$a6f1ee143$, $a9d1d76f1$Use the proper symbols: double oval for contactno, dashed oval for year\_of\_experience, sub-ovals for the composite address, and a triangle (ISA) for Preferred/General. Always write the assumptions you make about cardinalities.$a9d1d76f1$, $ae2f9adcb$[{"point": "Entities with correct attribute types (key, multi-valued, derived, composite)", "marks": 1.5}, {"point": "Relationships WORKS_IN, VISITS, MANAGES with cardinalities", "marks": 1.5}, {"point": "Specialization of CUSTOMER (ISA, disjoint/total)", "marks": 1}, {"point": "Assumptions + primary and foreign keys identified", "marks": 1}]$ae2f9adcb$::jsonb, 5, $a56807af9$website$a56807af9$, $a996b6992$ea24-5b$a996b6992$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac227f1c4$e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d$ac227f1c4$::uuid, $a5201526c$An **index** is an auxiliary structure on a search key that speeds up retrieval. The two main families:

**1. Hash-based indexing**

A **hash function** h(K) maps the search-key value to a **bucket** (one or more disk blocks) that holds the entries (K, record pointer). To find K: compute h(K), read that bucket.

![Hash index: key → hash function → bucket](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679384/focus_fox/pyq_answers/dbms/es24-6b-9bb177e7e5.png)

*Hash index: key → hash function → bucket*

- **Static hashing**: fixed number of buckets; overflow chains grow as data grows.
- **Dynamic hashing** (extendible, linear): buckets split/merge as the file grows.
- Pros: **equality search** in about 1-2 block accesses. Cons: useless for **range queries** (a < K < b) and ordered scans; collisions and skew cause overflow.

**2. Tree-based indexing**

Index entries are kept **sorted** in a balanced multilevel tree, typically a **B+ tree**: internal nodes hold separator keys and child pointers; all data pointers are in the leaves, which are linked left-to-right.

![Tree-based (B+ tree) index](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679382/focus_fox/pyq_answers/dbms/es24-6b-971206ee23.png)

*Tree-based (B+ tree) index*

- Search cost = height = ⌈log<sub>fan-out</sub> n⌉ + 1, small because fan-out is large (tens to hundreds).
- Pros: supports **equality and range** queries and sorted output; self-balancing on insert/delete. Cons: a few more I/Os than hashing for equality, node splits/merges on update.

| Aspect | Hash index | Tree (B+) index |
|---|---|---|
| Best for | Equality (K = v) | Range and equality, ORDER BY |
| Search cost | ≈ 1-2 I/Os | height of tree (3-4 I/Os) |
| Order kept? | No | Yes (sorted leaves) |
| Growth | Overflow / rehash | Split and merge, always balanced |$a5201526c$, $a711877d8$The one-line exam point: hashing is best for equality, B+ tree for range queries. A small diagram of each fetches the presentation marks.$a711877d8$, $a7720ec65$[{"point": "Hash-based indexing: hash function, buckets, static/dynamic, pros/cons", "marks": 2}, {"point": "Tree-based indexing: B+ tree structure, search cost, pros/cons", "marks": 2}, {"point": "Comparison / diagrams", "marks": 1}]$a7720ec65$::jsonb, 5, $a7a2fddc7$website$a7a2fddc7$, $a50fa88e0$es24-6b$a50fa88e0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5688630c$2bee1f28-54a2-4a6b-b015-75f5179771a7$a5688630c$::uuid, $a296bf083$Adding the identifying (owner's) primary key as an attribute would make the weak entity strong, but it is undesirable:

- It **duplicates information**: the owner key is already implied by the identifying relationship, so storing it in the entity too is redundant.
- It loses the **existence dependency**: a weak entity (Payment of a Loan, Dependent of an Employee, Section of a Course) cannot exist without its owner; the weak-entity notation (double rectangle, total participation) records that it must be deleted with the owner.
- The **discriminator** (payment\_no) is unique only within one owner; the weak entity models that naturally.

![Strong entity Building, weak entity Apartment (double rectangle), identifying relationship Contains (double diamond); apt_no is the discriminator (dashed underline)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679434/focus_fox/pyq_answers/dbms/mid24-1a-96edd7cf5d.png)

*Strong entity Building, weak entity Apartment (double rectangle), identifying relationship Contains (double diamond); apt\_no is the discriminator (dashed underline)*$a296bf083$, $ab7fd805f$"Redundancy + existence dependency" in one or two lines gets the mark.$ab7fd805f$, null, 1, $a2ffc9dbc$website$a2ffc9dbc$, $a571d6a74$mid24-1a$a571d6a74$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a13165c03$e602da5f-6f6d-4e74-919e-90ae0c7a4c64$a13165c03$::uuid, $a904b3b47$- **Schema**: the **logical design** (structure) of the database: relation names, attributes, domains and constraints. Defined with DDL, stored in the data dictionary, and changes **rarely**. Like a variable's *type* in a program.
- **Instance**: the **actual data** stored in the database **at a particular moment** (a snapshot). Changes **frequently** with every insert, update or delete. Like the *value* of a variable.

| Schema | Instance |
|---|---|
| Structure / design (intension) | Data at a given time (extension) |
| Static, changed by ALTER / CREATE | Dynamic, changed by INSERT / UPDATE / DELETE |
| e.g. Student(<u>roll</u>, name, cgpa) | e.g. {(101, Asha, 8.7), (102, Ravi, 7.9)} |$a904b3b47$, $a4e370dde$Use the words "logical design, changes rarely" for schema and "snapshot of data at a moment, changes often" for instance, with one example on the same table.$a4e370dde$, null, 1, $aacbfb783$written$aacbfb783$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($acdfcb0e9$80b30200-ade0-45d4-9ac0-8e94acadf39a$acdfcb0e9$::uuid, $a727f6597$The user needs the **REFERENCES privilege** on r2 (on the referenced attributes):

```
GRANT REFERENCES (dept_name) ON department TO user1;
```

**Why it must be controlled**: a foreign key from r1 **restricts what the owner of r2 can do**. Rows of r2 that are referenced can no longer be deleted, and their key values cannot be updated (or the action cascades into r1). Without the privilege any user could, by creating a referencing table, **block deletions/updates on someone else's relation** (a denial of service), and could also probe which values exist in r2.$a727f6597$, $a0e04b056$Answer = "REFERENCES privilege"; reason = a foreign key constrains future deletes/updates on the referenced relation.$a0e04b056$, null, 1, $a48b3b0ac$website$a48b3b0ac$, $a79700357$mid24-1b$a79700357$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aa9571bba$36cd6f48-bdfe-4d70-8876-a8b6e928ea8e$aa9571bba$::uuid, $adfeaa040$They are called **descriptive attributes**. They describe the **association** itself, not either participating entity.

**Example**: Customer —Deposits— Account (M:N): the date and amount of a deposit depend on *which* customer deposited into *which* account, so they belong to Deposits. Similarly grade belongs to Takes (Student, Course).

![Descriptive attributes date and amount belong to the relationship Deposits, not to either entity](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679436/focus_fox/pyq_answers/dbms/mid24-1c-7cbab7e621.png)

*Descriptive attributes date and amount belong to the relationship Deposits, not to either entity*$adfeaa040$, $aa4da18a2$Explain why the attribute cannot sit in either entity: it depends on the pair.$aa4da18a2$, null, 1, $a9169e988$website$a9169e988$, $ab71ab4ca$mid24-1c$ab71ab4ca$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a781aa981$707406e2-e71f-44db-9c60-66fcfae89a8b$a781aa981$::uuid, $a9739ebec$**Minimum 4 tables.**

```
Employee        (EmpId, EmpName, DeptID)        DeptID → Department   [Works, N:1]
Employee_Phone  (EmpId, Phone)                  EmpId → Employee      [multivalued]
Department      (DeptID, DeptName, MgrEmpId)    MgrEmpId → Employee   [Manages, 1:1]
Dept_Location   (DeptID, Location)              DeptID → Department   [multivalued]
```

- **Works (N:1)** is absorbed into the N side (Employee) as a foreign key.
- **Manages (1:1)** is absorbed into Department, the side with **total participation**, so MgrEmpId is never NULL.
- Each **multivalued attribute** (Phone, Location) always needs its own table.
- Employee and Department cannot be merged: Employee's participation in Manages is partial.$a9739ebec$, $acae4ca90$Rules: 1:N and 1:1 relationships add no table; every multivalued attribute adds one; put a 1:1 relationship on the total-participation side.$acae4ca90$, null, 1, $a8f064bc9$written$a8f064bc9$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6f957dca$fee8b238-2da9-4841-9033-c9d632518ca8$a6f957dca$::uuid, $ab2b0436a$Both are keys made of **two or more attributes**.

- **Composite key**: any key that needs more than one attribute to identify a tuple; the parts may be ordinary attributes. E.g. Section(<u>course\_id, sec\_id, semester, year</u>).
- **Compound key**: a composite key in which **every component is itself a key (foreign key) of another relation**, typically in an M:N relationship table. E.g. Enrolls(<u>student\_id, course\_id</u>), where student\_id → Student and course\_id → Course.

So every compound key is composite, but not every composite key is compound.$ab2b0436a$, $a45570368$Many books use the two terms loosely; give the "each part is a foreign key" distinction with one example each.$a45570368$, null, 1, $a8bd9961b$website$a8bd9961b$, $af8b52d1a$mid24-1d$af8b52d1a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6979eb88$5452ec7c-05b6-4d9c-8942-e89d1433aba4$a6979eb88$::uuid, $aa4ca9563$The count depends on which attributes form the key. With a single-attribute candidate key (say a₁, the usual assumption), a₁ must be present and each of the remaining n − 1 attributes can be in or out:

```
Super keys = 2^{n − 1}      (e.g. n = 5 → 16)
```

Bounds: if **every** single attribute is a candidate key, every non-empty subset is a super key: **2<sup>n</sup> − 1** (the maximum); if only the whole set is a key, there is exactly **1** super key (the minimum). With a key of k attributes: 2<sup>n − k</sup>.$aa4ca9563$, $ac60a28ad$State the assumption (key = a₁) and give 2<sup>n−1</sup>; mention the 2<sup>n</sup> − 1 upper bound for completeness.$ac60a28ad$, null, 1, $ab5ff7cb3$website$ab5ff7cb3$, $af82ed569$mid24-1e$af82ed569$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a09c4f6d7$426278c0-0b43-4eca-819b-20979f0b6e0e$a09c4f6d7$::uuid, $a8f0d3392$### (A) Using division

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

**Cost**: one scan of s and one of r, O(|r| + |s|) expected time with hashing, instead of the O(|r|·|s|) cross product of the definition. Sort-based variant: sort r on (R − S, S) and s, then merge each group of r with s and keep the group if it contains every s value.$a8f0d3392$, $ae681e098$In (A) project takes down to (ID, course_id) first, or sec_id, semester, year and grade stay in R − S and the division is wrong. In (C) keep a set per group (not a plain counter) so duplicate pairs are not counted twice.$ae681e098$, $a646fa34b$[{"point": "(A) division with correct dividend Π(ID, course_id)(takes) and divisor", "marks": 1}, {"point": "(B) cross product, difference for missing pairs, final difference", "marks": 2}, {"point": "(C) hash/sort grouping on R − S, compare with |s|, cost remark", "marks": 2}]$a646fa34b$::jsonb, 5, $a5d039fbe$adapted$a5d039fbe$, $a734d25f8$mid24-2a$a734d25f8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a37ee231c$fc1b489a-51ac-476c-b688-589c0ac038ec$a37ee231c$::uuid, $aa565124d$### A. ER diagram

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

1:N relationships (Plays\_for, Hosts, Guest) are absorbed as foreign keys on the N side; M:N and the ternary relationship become their own tables. A player is substituted out at most once per match, so (match\_id, player\_out) is the key of Substitution. CHECK (host\_team\_id <> guest\_team\_id) can be added; "exactly 3 referees" and "exactly one main referee" need a trigger or an assertion.$aa565124d$, $a6f90c578$Two traps: host and guest are two different relationships between Team and Match (two foreign keys to Team with different names), and "exactly three referees" is a cardinality (3..3) while main/assistant is a relationship attribute.$a6f90c578$, $acc80e5c7$[{"point": "Entities with primary keys", "marks": 0.75}, {"point": "Host and guest as two Team–Match relationships", "marks": 0.5}, {"point": "Match_players M:N with goals / cards attributes", "marks": 0.75}, {"point": "Substitution with time, referees (exactly 3, role), cardinalities", "marks": 1}, {"point": "Relational schemas with PKs and FKs (1:N absorbed, M:N/ternary as tables)", "marks": 2}]$acc80e5c7$::jsonb, 5, $ada55ae83$adapted$ada55ae83$, $ad65dc3eb$mid24-3a$ad65dc3eb$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae96ef313$f92808d6-2616-4911-a840-2150b9bf7ed7$ae96ef313$::uuid, $af82d31d3$**Entity sets** (from the tables that have their own key):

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

> **Note:** Customer attributes such as street and city, and branch\_city / assets, are not in the given schema; they can be added to CUSTOMER and BRANCH if needed.$af82d31d3$, $aa6f9946e$Work backwards: a table whose key is two foreign keys (borrower, depositor) is an M:N relationship, and a foreign key inside an entity table (branch_name) is an N:1 relationship. Show cardinalities and underline keys.$aa6f9946e$, $aa990ba63$[{"point": "Entities CUSTOMER, LOAN, ACCOUNT, BRANCH with keys and attributes", "marks": 1}, {"point": "BORROWER and DEPOSITOR as M:N relationships", "marks": 1}, {"point": "Loan/account to branch as N:1 with participation, diagram", "marks": 1}]$aa990ba63$::jsonb, 3, $a055029a2$written$a055029a2$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a66cb0969$b3de744f-bf08-42a0-b59c-c26ff0bfedb3$a66cb0969$::uuid, $a50c5694d$Each query in relational algebra, then SQL.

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
```$a50c5694d$, $a96cdfee6$"Or both" is union; "at least one" is a join; "not ... any" is set difference (NOT IN / NOT EXISTS). In III project course to course_id before the natural join, because student and course share dept_name.$a96cdfee6$, $aade7822f$[{"point": "I selection + projection", "marks": 1}, {"point": "II union of two selections", "marks": 1}, {"point": "III join with projected Comp. Sci. courses", "marks": 1}, {"point": "IV join instructor–teaches with selection", "marks": 1}, {"point": "V set difference / NOT IN", "marks": 1}]$aade7822f$::jsonb, 5, $a4ac18548$adapted$a4ac18548$, $aa6359b78$mid24-5i$aa6359b78$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad2baf69a$98248295-923d-4dd3-ab3f-cfb848767f37$ad2baf69a$::uuid, $a65ad6462$Each query in relational algebra, then SQL.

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

Do the difference on pid, not on pname: two passengers can share a name.$a65ad6462$, $a766cf52c$Push selections inside joins, state your date format in (c), and in (e) subtract on the key pid before projecting names.$a766cf52c$, $a46380be7$[{"point": "(a) theta join on acity = pcity", "marks": 1}, {"point": "(b) conjunctive selection", "marks": 1}, {"point": "(c) selections + join on fid/fdate + projection", "marks": 1}, {"point": "(d) join + projection", "marks": 1}, {"point": "(e) set difference on pid", "marks": 1}]$a46380be7$::jsonb, 5, $a06b54adc$adapted$a06b54adc$, $ac9ecbf82$mid25-4a$ac9ecbf82$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8d644686$b315e9f1-c9b5-40a0-86c6-9a966551b3d8$a8d644686$::uuid, $a753e009e$A **join** combines related tuples of two relations. Every join is a Cartesian product followed by a selection: R ⋈<sub>θ</sub> S = σ<sub>θ</sub>(R × S).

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
```$a753e009e$, $a0bc8ae0b$Show the result tuples on small sample tables; definitions alone score less. Point out that a natural join drops the duplicate column while an equi join keeps both.$a0bc8ae0b$, $afd94ac72$[{"point": "Cartesian product and theta join defined", "marks": 1}, {"point": "Equi join and natural join defined and contrasted", "marks": 1.5}, {"point": "Left, right and full outer joins", "marks": 1.5}, {"point": "Correct results on the sample relations", "marks": 1}]$afd94ac72$::jsonb, 5, $a27bf7e9f$adapted$a27bf7e9f$, $a75dad069$pred-25$a75dad069$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aaf7beee2$3b1432d0-4e69-4341-ab5f-c13b9c12c6d9$aaf7beee2$::uuid, $a7d9041c1$**Partial** (optional) participation.

In (min, max) notation an entity's minimum cardinality in a relationship is the least number of relationship instances it must take part in. **min = 0** means an entity may exist without being related (e.g. an EMPLOYEE need not MANAGE a department: (0,1)). **min ≥ 1** means **total** participation (every entity must take part, e.g. every DEPARTMENT has a manager: (1,1)), drawn as a double line in Chen notation.$a7d9041c1$, $a9e55d47b$Do not confuse minimum cardinality with the mapping cardinality (1:1, 1:N, M:N), which is fixed by the maximum values.$a9e55d47b$, null, 1, $a71e4186c$website$a71e4186c$, $ac7a443f4$es25-1a$ac7a443f4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af9fae203$e74e2a22-1a9d-456d-9fb0-b62b036398ab$af9fae203$::uuid, $a761a8f3e$**Maximum = 8, minimum = 8.**

- The natural join matches on the only common attribute **roll**. roll is the primary key of Stud, so each Enroll tuple can match **at most one** Stud tuple → at most 8 result tuples.
- Enroll.roll is a **foreign key** referencing Stud.roll (an enrolment must belong to an existing student), so every Enroll tuple matches **exactly one** Stud tuple → at least 8 result tuples.

```
|Stud ⋈ Enroll| = |Enroll| = 8   (both max and min)
```$a761a8f3e$, $a430936de$If you do not assume referential integrity the minimum would be 0; state the foreign-key assumption explicitly (the standard GATE answer is 8, 8). Do not answer 120 × 8 = 960: that is the Cartesian product.$a430936de$, null, 1, $a1081e3d5$website$a1081e3d5$, $a0de3b2d8$es25-1c$a0de3b2d8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aae0bd086$1b6f1191-81c1-4f24-a8f3-891d717d5f7e$aae0bd086$::uuid, $a9f0e70b7$A **view** is a **virtual relation** defined by a stored query; it holds no data of its own and is computed from the base tables when used:

```
CREATE VIEW cse_students AS
  SELECT roll, name FROM Student WHERE dept = 'CSE';
```

**Logical data independence**: if the conceptual schema changes (a table is split, a column added or renamed), the view definition is rewritten so that it still returns the **same columns**. Application programs and users that query the view (external level) need no change. Views are the external schemas of the three-level architecture.$a9f0e70b7$, $a940c359e$Mention both parts: "virtual table from a query" and "external schema shields applications from conceptual changes".$a940c359e$, null, 1, $a45c8bb6c$website$a45c8bb6c$, $adfc07915$es25-1f$adfc07915$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a94abdfdd$123fcf1a-c9ca-49e1-bab8-bc61dbc20dd8$a94abdfdd$::uuid, $acc718fc3$```
Π_{a1, a2, …, am} ( σ_P ( R1 × R2 × … × Rn ) )
```

- FROM R1, …, Rn → Cartesian product ×
- WHERE P → selection σ<sub>P</sub>
- SELECT DISTINCT a1 … am → projection Π (RA is set-based, so duplicates are removed, matching DISTINCT)$acc718fc3$, $ad83cda3c$Without DISTINCT the SQL query keeps duplicates (multiset semantics), so the RA expression is exact only because DISTINCT is used.$ad83cda3c$, null, 1, $ae1934365$website$ae1934365$, $a1c720410$es25-1g$a1c720410$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a567c6b67$3dd1f64e-b91d-462e-8e3b-979439617ad3$a567c6b67$::uuid, $a8582399b$The log is a sequential record of updates written before the data (**write-ahead logging**): <T<sub>i</sub> start>, <T<sub>i</sub>, X, old, new>, <T<sub>i</sub> commit> / <T<sub>i</sub> abort>.

- **Rollback of one transaction**: scan the log **backwards** and for each <T<sub>i</sub>, X, old, new> restore X := old (**undo**), then write <T<sub>i</sub> abort>.
- **Crash recovery**: from the last checkpoint, **redo** every transaction that has <T<sub>i</sub> commit> in the log (set X := new) and **undo** every transaction that has <T<sub>i</sub> start> but no commit/abort (set X := old).$a8582399b$, $a0930a01c$Use the words undo (old value, backward scan) and redo (new value, forward scan), and name checkpoints as the point where recovery scanning starts.$a0930a01c$, null, 1, $a53fef44c$website$a53fef44c$, $a2b8c8aa4$es25-1h$a2b8c8aa4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ad0df039d$aa562fd7-4b28-4fd3-9632-a585ebb49010$ad0df039d$::uuid, $ae05d382a$**RAID** (Redundant Array of Independent Disks) uses several physical disks together as one logical disk.

- **Performance**: **striping** (RAID 0, 5) spreads blocks across disks, so one large request is served by many disks in parallel and many small requests are served simultaneously (higher transfer rate and I/O rate).
- **Reliability**: **redundancy**: **mirroring** (RAID 1: every block on two disks) or **parity** (RAID 5/6: parity block XOR of the data blocks) lets the data of a failed disk be rebuilt, so one (RAID 6: two) disk failure loses no data.$ae05d382a$, $ad36ca388$Performance ↔ striping/parallelism, reliability ↔ redundancy (mirroring or parity). Naming one RAID level for each earns the mark.$ad36ca388$, null, 1, $a90ae99fe$website$a90ae99fe$, $a11e97733$es25-1i$a11e97733$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a6907ef39$422db765-2d65-4633-9a57-7ae5c0a24f82$a6907ef39$::uuid, $a78498fbe$```
max keys = 5  →  order p = max pointers = 6
min pointers in a non-root node = ⌈p/2⌉ = ⌈6/2⌉ = 3
min keys = 3 − 1 = 2     (equivalently ⌊5/2⌋ = 2)
```

So every non-root node must be at least half full: **2 keys**.$a78498fbe$, $a061f11e7$This is a GATE question and the accepted answer is 2. Strictly, in Korth's B+ tree a non-root **leaf** must hold ⌈(p−1)/2⌉ = 3 keys while an internal node needs ⌈p/2⌉ − 1 = 2; if the question says "any non-root node", give 2 and mention the leaf rule as a note.$a061f11e7$, null, 1, $ab92a72bd$website$ab92a72bd$, $ac8ccb394$es25-1j$ac8ccb394$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0bd5b9e7$cd6f4664-cae1-4b28-9a65-3b336791d373$a0bd5b9e7$::uuid, $a002ac708$**Order m = 5** (maximum children per node):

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
```$a002ac708$, $a5489c194$A B-tree (not B+) moves the median **up** and does not copy it into a leaf. On underflow, try borrowing from an adjacent sibling with more than the minimum **before** merging; merging [23] with [34 41 45] and 25 would give 5 keys, which overflows, so borrowing is the only correct move here.$a5489c194$, $ab2d3b031$[{"point": "Order 5 → max 4 keys, min 2 keys, split rule stated", "marks": 0.5}, {"point": "Split at 56 (25 to root) and at 84 (56 to root) shown", "marks": 1.5}, {"point": "Correct final tree [25 56] / [10 17 23] [34 41 45] [74 76 84]", "marks": 1}, {"point": "Delete 17 without restructuring", "marks": 0.5}, {"point": "Delete 10: underflow, borrow via parent → [34 56] / [23 25] [41 45] [74 76 84]", "marks": 1.5}]$ab2d3b031$::jsonb, 5, $aab5b0797$website$aab5b0797$, $a0ed74cd7$es25-2a$a0ed74cd7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a84369ded$bdb146d4-b503-4025-b01b-18399dac0a2d$a84369ded$::uuid, $a95b6e2a1$**Assumptions**: an employee may work on zero, one or many projects (0..N, partial participation). A project has 1..N employees (total participation). EMP-ID and PROJ-ID are unique. Since BILL-RATE depends on the (employee, project) pair, it is an attribute of the **relationship** ASSIGNED\_TO, which is **M:N**.

![ER diagram: M:N ASSIGNED_TO with relationship attribute BILL-RATE; double line = PROJECT's total participation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679315/focus_fox/pyq_answers/dbms/bdb146d4-1.png)

*ER diagram: M:N ASSIGNED\_TO with relationship attribute BILL-RATE; double line = PROJECT's total participation*

**Reading the diagram**

- **EMPLOYEE**(<u>EMP-ID</u>, EMP-NAME, EMP-ADD, EMP-BDATE) and **PROJECT**(<u>PROJ-ID</u>, PROJ-NAME, START-DATE) are strong entity sets.
- **ASSIGNED\_TO** is M:N: EMPLOYEE participates partially (single line, 0..N), PROJECT totally (double line, 1..N).
- **BILL-RATE** is a descriptive attribute of ASSIGNED\_TO.

Mapping to tables gives EMPLOYEE(<u>EMP-ID</u>, EMP-NAME, EMP-ADD, EMP-BDATE), PROJECT(<u>PROJ-ID</u>, PROJ-NAME, START-DATE) and ASSIGNED\_TO(<u>EMP-ID, PROJ-ID</u>, BILL-RATE) with both foreign keys.$a95b6e2a1$, $af8c0b25f$BILL-RATE must not go on EMPLOYEE or PROJECT: it varies per (employee, project) pair. "A project must have at least one employee" = total participation, drawn as a double line or (1,N).$af8c0b25f$, $a10357157$[{"point": "Entities EMPLOYEE and PROJECT with attributes and keys", "marks": 1.5}, {"point": "M:N relationship ASSIGNED_TO", "marks": 1}, {"point": "BILL-RATE placed on the relationship", "marks": 1}, {"point": "Participation (partial employee, total project) and assumptions", "marks": 1.5}]$a10357157$::jsonb, 5, $ab8755744$adapted$ab8755744$, $aa664f852$ea25-2a$aa664f852$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a443c48f5$fff0e6a3-f13a-4678-ac66-d1d15fb5622c$a443c48f5$::uuid, $a6a46fdac$**(a) A table must have a key.** A relation is a **set** of tuples, so no two tuples are identical. Hence the set of **all attributes** is always a super key, and some minimal subset of it is a candidate key: every relation has at least one key. Practically, the primary key lets us identify, update and reference one row unambiguously; without it duplicates and update anomalies appear and no foreign key can point to the table (entity integrity).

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

Referential integrity only guarantees that FK values exist in the referenced table (so joins do not "lose" rows); it is about data validity, not about the ability to join.$a6a46fdac$, $af3267cb5$For (a) the formal argument (relation = set, so all attributes together form a super key) earns more than "keys are useful". For (c) give a join on a non-FK attribute.$af3267cb5$, $aafa6dda8$[{"point": "(a) set semantics: all attributes form a super key; role of key", "marks": 1.5}, {"point": "(b) weak entity: partial key + owner key, identifying relationship, example", "marks": 2}, {"point": "(c) join is a value comparison; example of join without FK", "marks": 1.5}]$aafa6dda8$::jsonb, 5, $a7361c9d7$website$a7361c9d7$, $abc8e3377$ea25-2b$abc8e3377$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ab915b23d$be25ee54-b639-4818-b7dc-ddc81f6540f5$ab915b23d$::uuid, $a95a8129f$⋈ is the natural join (on the common attribute names snum, cname, fid); γ is the grouping/aggregation operator of extended relational algebra.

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
```$a95a8129f$, $ad8adeeb3$(c) without c1 ≠ c2 returns every enrolled student (a class matches itself). (e) Do **not** write Π<sub>sname</sub>(Student) − Π<sub>sname</sub>(Student ⋈ Enrolled): two students with the same name would be lost; subtract on the key snum first. (b) and (d) need extended RA (γ); say so.$ad8adeeb3$, $a633fa5e4$[{"point": "(a) selection on level and fname with join chain", "marks": 1}, {"point": "(b) union of room selection and grouped count ≥ 5", "marks": 1}, {"point": "(c) self-join with t1 = t2 and c1 ≠ c2", "marks": 1}, {"point": "(d) grouping/aggregation on level", "marks": 1}, {"point": "(e) set difference on snum, then names", "marks": 1}]$a633fa5e4$::jsonb, 5, $a97cdc4c4$website$a97cdc4c4$, $a0e6f3524$es25-3a$a0e6f3524$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a2b61f1ab$82bb8fcd-a716-440b-8066-a6450196e9d5$a2b61f1ab$::uuid, $a30023a0f$Hyphens are not legal in SQL identifiers, so underscores are used (account\_number, branch\_name, ...).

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
```$a30023a0f$, $a2b104280$(d) needs a join because Depositor has no branch\_name; forgetting DISTINCT double-counts customers with several accounts. In (e) filter with WHERE (before aggregation), not HAVING.$a2b104280$, $a0273cd94$[{"point": "(a) simple selection", "marks": 0.75}, {"point": "(b) INTERSECT or IN subquery", "marks": 1}, {"point": "(c) AVG with GROUP BY", "marks": 1}, {"point": "(d) join + COUNT(DISTINCT) + GROUP BY", "marks": 1.5}, {"point": "(e) MAX with WHERE", "marks": 0.75}]$a0273cd94$::jsonb, 5, $a7ec78901$website$a7ec78901$, $a7dba732d$ea25-3a$a7dba732d$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae69dd773$fc64f080-471a-42fc-ade5-71a1a204bac6$ae69dd773$::uuid, $adceca251$**Selection σ<sub>P</sub>(R)** is a unary operator that returns the tuples of R satisfying predicate P (a horizontal subset). Degree unchanged, 0 ≤ |result| ≤ |R|. P uses =, ≠, <, ≤, >, ≥ combined with ∧, ∨, ¬. It is commutative: σ<sub>P1</sub>(σ<sub>P2</sub>(R)) = σ<sub>P2</sub>(σ<sub>P1</sub>(R)) = σ<sub>P1 ∧ P2</sub>(R).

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

A condition on two attributes of the same relation, σ<sub>A = B</sub>(R), can be simulated by joining R with a renamed copy of itself on the key and A = B, then projecting R's attributes.$adceca251$, $ab96ea0b7$The key idea examiners look for is the constant (one-tuple) relation. Do not write "join = selection": join needs two relations, so you must create the second one.$ab96ea0b7$, $a35fc39a1$[{"point": "Selection operator definition with notation/example", "marks": 1.5}, {"point": "Join operator: theta/equi/natural with example", "marks": 1.5}, {"point": "Simulation of selection with join on a constant relation, with justification", "marks": 2}]$a35fc39a1$::jsonb, 5, $a0da290ed$website$a0da290ed$, $a4197c35b$es25-3b$a4197c35b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac37a916c$806250ae-ffa1-4218-8a90-bd8cee3350d8$ac37a916c$::uuid, $a2c574bd0$**F⁺** is the set of all FDs logically implied by F (derivable by Armstrong's axioms). Method: for every subset α of the attributes {W, X, Y}, compute α⁺; then α → β ∈ F⁺ for every β ⊆ α⁺.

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

**Derivations with Armstrong's rules** (examples): W → Y by transitivity of W → X and X → Y; W → XY by union (also given); WY → X by augmenting W → X with Y (WY → XY) and decomposition. Note W → X is itself implied by W → XY (decomposition), so it is redundant in F.$a2c574bd0$, $a0f5d6f82$F⁺ is a set of FDs, not of attributes: do not answer with just W⁺. Listing trivial FDs separately (or stating that they are included) avoids losing marks for an "incomplete" F⁺.$a0f5d6f82$, $af1bc39f0$[{"point": "Definition of F⁺ and method (closure of every attribute subset)", "marks": 1}, {"point": "Correct attribute closures of all subsets", "marks": 2}, {"point": "Listing of implied non-trivial FDs / count", "marks": 1.5}, {"point": "Derivation using Armstrong rules", "marks": 0.5}]$af1bc39f0$::jsonb, 5, $aacc7f724$website$aacc7f724$, $a7327f1a6$ea25-3b$a7327f1a6$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a8bf552ce$4697f1f7-dec4-4764-b1d3-f68d2b597179$a8bf552ce$::uuid, $a295614df$**Step 1: candidate keys.** Course never appears on a right-hand side, so it is in every key. Course⁺ = {Course} only.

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

(A BCNF decomposition would be R1(Roll, Name) and R2(Roll, Course, Grade); it is lossless since Roll is a key of R1.)$a295614df$, $ab931f776$Name → Roll looks like a partial dependency on key {Name, Course}, but 2NF only forbids partial dependencies of **non-prime** attributes; Roll is prime, so 2NF and 3NF still hold.$ab931f776$, $a25f9e99f$[{"point": "Both candidate keys found by closure", "marks": 1.5}, {"point": "Prime / non-prime attributes identified", "marks": 0.5}, {"point": "2NF and 3NF verified", "marks": 1.5}, {"point": "BCNF violation shown, conclusion 3NF", "marks": 1.5}]$a25f9e99f$::jsonb, 5, $a7eee5eab$website$a7eee5eab$, $ac44e365b$es25-4a$ac44e365b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a04487572$4680cef8-c81e-41a6-afbd-af13e953d2b0$a04487572$::uuid, $a8aabe68d$**Step 1: classify attributes**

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

Prime attributes: A, C. Non-prime: B, D, E.$a8aabe68d$, $a12091e36$Number of super keys with one candidate key of k attributes in an n-attribute relation = 2^(n-k). Do not forget AC itself and ABCDE in the list.$a12091e36$, $ab05f1e46$[{"point": "Identify A, C as essential attributes", "marks": 1}, {"point": "Closure AC⁺ = R and minimality", "marks": 2}, {"point": "Candidate key AC stated", "marks": 0.5}, {"point": "All 8 super keys listed", "marks": 1.5}]$ab05f1e46$::jsonb, 5, $a0855bf03$website$a0855bf03$, $aa48a5bd7$ea25-4a$aa48a5bd7$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3545d8ce$d2e06616-27b9-4f01-a435-d9d94948ac9a$a3545d8ce$::uuid, $a6f88722c$**1. Lossless-join test** (binary decomposition): lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺.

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

**Conclusion**: lossless-join, but not dependency preserving (checking AB → C would need a join of R1 and R2).$a6f88722c$, $a0185211f$For dependency preservation use the projected closure, not just "is the FD written inside one table": here it gives the same answer, but an FD can be preserved indirectly. Candidate keys of R are AB, BC and BE (not needed here, but often asked as a follow-up).$a0185211f$, $a0ff4347e$[{"point": "Lossless condition stated", "marks": 0.5}, {"point": "C⁺ = ACE computed, C → R2 so lossless", "marks": 2}, {"point": "Projected FDs on R1 and R2", "marks": 1}, {"point": "AB → C shown not preserved (closure under G), conclusion", "marks": 1.5}]$a0ff4347e$::jsonb, 5, $a1d3424aa$website$a1d3424aa$, $a21ffe297$es25-4b$a21ffe297$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adbbc4846$6418fe52-9f3f-4e04-8d02-622b4e86df25$adbbc4846$::uuid, $a793576a8$A **transaction** is a logical unit of work (a sequence of reads and writes) that must be executed as a whole. Example: transfer ₹50 from A to B:

```
T: read(A); A := A - 50; write(A); read(B); B := B + 50; write(B); commit
```

**A: Atomicity**: all operations of T are reflected in the database or none are. If the system fails after write(A) but before write(B), ₹50 vanishes; the **recovery manager** undoes the partial update using the log.

**C: Consistency**: a transaction run alone on a consistent database leaves it consistent (here A + B is unchanged). Ensured by the **application programmer** and integrity constraints.

**I: Isolation**: although transactions run concurrently, each must appear to run alone; the result equals some serial execution. If T2 reads A and B between write(A) and write(B) of T, it sees a total ₹50 short. Ensured by the **concurrency-control manager** (locking, timestamps).

**D: Durability**: after T commits, its changes persist even if the system crashes; ensured by the **recovery manager** (write-ahead log, redo, stable storage).

![Transaction state diagram](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679355/focus_fox/pyq_answers/dbms/ea25-4b-9a6b6da3a6.png)

*Transaction state diagram*

| Property | Responsible component |
|---|---|
| Atomicity | Recovery manager (undo) |
| Consistency | Programmer / integrity constraints |
| Isolation | Concurrency-control manager |
| Durability | Recovery manager (redo) |$a793576a8$, $a79e230f8$Use one running example (fund transfer) for all four properties and name the DBMS component responsible for each.$a79e230f8$, $af9372514$[{"point": "Atomicity with example", "marks": 1.25}, {"point": "Consistency with example", "marks": 1.25}, {"point": "Isolation with example", "marks": 1.25}, {"point": "Durability with example", "marks": 1.25}]$af9372514$::jsonb, 5, $af45a619b$website$af45a619b$, $a551f1430$ea25-4b$a551f1430$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aea57e20f$38738357-b057-4cff-8161-a606c8f0f2c9$aea57e20f$::uuid, $a0deadc0f$**Method**: two operations conflict if they belong to different transactions, access the same item and at least one is a write (r-w, w-r, w-w). For every conflicting pair where T<sub>i</sub>'s operation comes first, draw an edge T<sub>i</sub> → T<sub>j</sub>. The schedule is conflict serializable iff the precedence graph has **no cycle**.

**Schedule S1**

| Item | Operations in order | Conflicting pairs | Edges |
|---|---|---|---|
| x | r1(x) r3(x) w1(x) | r3(x) … w1(x) | T3 → T1 |
| y | r3(y) r2(y) w3(y) | r2(y) … w3(y) | T2 → T3 |
| z | r2(z) w2(z) r1(z) w1(z) | r2(z)…w1(z), w2(z)…r1(z), w2(z)…w1(z) | T2 → T1 |

![S1: edges T2→T1, T2→T3, T3→T1: no cycle](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679395/focus_fox/pyq_answers/dbms/es25-5a-34425464e7.png)

*S1: edges T2→T1, T2→T3, T3→T1: no cycle*

S1's graph is **acyclic** ⇒ **S1 is conflict serializable**. Topological order: T2 (no incoming edge) → T3 → T1, so S1 is conflict equivalent to the serial schedule **T2 → T3 → T1** (the only one).

**Schedule S2**

| Item | Operations in order | Conflicting pairs | Edges |
|---|---|---|---|
| x | r1(x) r3(x) w1(x) | r3(x) … w1(x) | T3 → T1 |
| y | r3(y) r2(y) w3(y) | r2(y) … w3(y) | T2 → T3 |
| z | r1(z) r2(z) w2(z) w1(z) | r1(z)…w2(z); r2(z)…w1(z), w2(z)…w1(z) | T1 → T2, T2 → T1 |

![S2: cycle T1 → T2 → T1 (also T1 → T2 → T3 → T1)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679397/focus_fox/pyq_answers/dbms/es25-5a-a75c0b8148.png)

*S2: cycle T1 → T2 → T1 (also T1 → T2 → T3 → T1)*

S2's graph has a **cycle** T1 → T2 → T1 ⇒ **S2 is NOT conflict serializable**.

```
Answer: S1 is conflict serializable (≡ T2 → T3 → T1); S2 is not.
```$a0deadc0f$, $a34ed89fa$Read-read pairs (r1(x), r3(x)) never conflict. In S2 the cycle comes only from item z: r1(z) precedes w2(z) but w2(z) precedes w1(z). Always draw the edge from the transaction whose operation comes **first**.$a34ed89fa$, $a6445b1d1$[{"point": "Conflict rule and precedence-graph method stated", "marks": 1}, {"point": "S1 conflicting pairs and edges correct", "marks": 1}, {"point": "S1 graph acyclic, serial order T2 → T3 → T1", "marks": 1}, {"point": "S2 conflicting pairs and edges correct", "marks": 1}, {"point": "S2 cycle identified, not conflict serializable", "marks": 1}]$a6445b1d1$::jsonb, 5, $a2aa10d12$website$a2aa10d12$, $a5abe189a$es25-5a$a5abe189a$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0042b860$d1154287-4d88-48c0-86c2-2371bb79d1f1$a0042b860$::uuid, $a4f0906b5$**1. Lossless-join test**: a binary decomposition is lossless iff R1 ∩ R2 → R1 or R1 ∩ R2 → R2 is in F⁺.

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

**Answer**: lossless-join, but not dependency preserving.$a4f0906b5$, $a195e9704$This is a Korth exercise. Check each FD with the restricted-closure algorithm; do not just look at whether the FD's attributes lie in one table (BC → A is implied in R1 even though it is not written in F).$a195e9704$, $aa6892c4e$[{"point": "Lossless test: R1 ∩ R2 = A, A⁺ computed", "marks": 2}, {"point": "Conclusion lossless", "marks": 0.5}, {"point": "Projection of FDs / closure test for each FD", "marks": 1.5}, {"point": "B → D and CD → E lost: not dependency preserving", "marks": 1}]$aa6892c4e$::jsonb, 5, $a90d6b7df$website$a90d6b7df$, $a20a034b4$ea25-5a$a20a034b4$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a637f0bfb$877bc67b-a9fa-4e1a-a07d-3cbdcd6fe5a1$a637f0bfb$::uuid, $a81f8b6b9$Every transaction T<sub>i</sub> gets a unique, increasing **timestamp TS(T<sub>i</sub>)** when it starts (system clock or logical counter). The protocol makes the concurrent schedule equivalent to the **serial schedule in timestamp order**: an older transaction must appear to execute before a younger one. Each data item Q keeps:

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
- It accepts some schedules that are **view serializable but not conflict serializable** (blind writes), e.g. R1(A), W2(A), W1(A) above is view-equivalent to T1 → T2.$a81f8b6b9$, $a73fee2db$Thomas' rule only relaxes the W-TS check of a **write**. If TS(T<sub>i</sub>) < R-TS(Q) the write is still rejected, and the read rule is unchanged. Basic TO is deadlock-free but can cause starvation and cascading rollbacks (unless made strict).$a73fee2db$, $ad0cd3d0d$[{"point": "Timestamp assignment and W-TS / R-TS defined", "marks": 1}, {"point": "Read and write rules of basic TO", "marks": 1.5}, {"point": "Worked example with checks", "marks": 1}, {"point": "Thomas write rule and why it improves concurrency", "marks": 1.5}]$ad0cd3d0d$::jsonb, 5, $a37624f39$website$a37624f39$, $aaed60b18$es25-5b$aaed60b18$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3d0204f2$fd6a508d-642b-4c34-841f-c70b81d81e78$a3d0204f2$::uuid, $aa69d9f60$**Step 1: candidate keys**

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

**Lossless**: R1 ∩ R2 = {B} and B → D = R1 − R2, so B is a key of R1: lossless join. (CD → E is not preserved, which is acceptable for BCNF; a 3NF synthesis would keep it.)$aa69d9f60$, $a532bd63e$Check the projected FDs of (A, B, C, E): BC → A holds there through B → D, CD → E, E → A in the original R, so BC is a key and R2 is in BCNF. Mention that BCNF does not guarantee dependency preservation.$a532bd63e$, $a5a679953$[{"point": "Candidate keys A, E, BC, CD", "marks": 1.5}, {"point": "Identify B → D as the BCNF violation", "marks": 1}, {"point": "Decomposition into (B,D) and (A,B,C,E), each checked in BCNF", "marks": 1.5}, {"point": "Lossless-join justification", "marks": 1}]$a5a679953$::jsonb, 5, $abe0a7739$website$abe0a7739$, $a46a4e962$ea25-5b$a46a4e962$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abf2af112$54a48b41-f2c8-484d-a306-657436d725ee$abf2af112$::uuid, $a2c0425c2$**Entities and keys**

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
- union\_mem\_no is unique for each employee (a candidate key).$a2c0425c2$, $a5278f77b$Do not put date/hours/score on TEST or on AIRPLANE: they describe one testing event, so they belong to the ternary relationship (or an associative entity TEST\_EVENT). Using an associative entity with three 1:N relationships is also accepted.$a5278f77b$, $a68e0517b$[{"point": "Entities with correct attributes and primary keys", "marks": 1.5}, {"point": "OF_TYPE N:1 and EXPERT_ON M:N with participation", "marks": 1}, {"point": "Ternary TEST_EVENT with date, hours, score", "marks": 1.25}, {"point": "EMPLOYEE specialisation (technician, traffic controller)", "marks": 0.75}, {"point": "Assumptions stated", "marks": 0.5}]$a68e0517b$::jsonb, 5, $ad77cd7e3$website$ad77cd7e3$, $ab50008b8$es25-6a$ab50008b8$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a213cf651$d8cb96f1-3bf9-409d-a229-9ded4de41317$a213cf651$::uuid, $a2e9bd344$**Step 1: conflicting pairs** (different transactions, same item, at least one write; edge from the earlier operation's transaction)

| Pair | Type | Edge |
|---|---|---|
| R₄(A) … W₂(A) | R-W on A | T4 → T2 |
| R₃(A) … W₂(A) | R-W on A | T3 → T2 |
| W₁(B) … R₃(B) | W-R on B | T1 → T3 |
| W₁(B) … R₂(B) | W-R on B | T1 → T2 |

(R₄(A), R₂(A), R₃(A) are all reads, as are R₃(B), R₂(B): no conflicts among them.)

**Step 2: precedence graph**

![Precedence graph of S: acyclic](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679358/focus_fox/pyq_answers/dbms/ea25-6a-355652532d.png)

*Precedence graph of S: acyclic*

**Step 3**: no cycle, so S is **conflict serializable**.

**Step 4: all serial orders** = all topological sorts. Constraints: T1 before T3, T3 before T2, T1 before T2, T4 before T2. T2 must be last; T4 can be placed anywhere before T2:

```
T1 → T3 → T4 → T2
T1 → T4 → T3 → T2
T4 → T1 → T3 → T2
```

So there are **3** equivalent serial schedules.$a2e9bd344$, $ae404ad36$"All possible serial schedules" means every topological order, not just one: T4 has no incoming edge and can float anywhere before T2.$ae404ad36$, $a54144d12$[{"point": "All conflicting pairs identified", "marks": 1.5}, {"point": "Precedence graph drawn", "marks": 1}, {"point": "Acyclic: conflict serializable", "marks": 0.5}, {"point": "All three topological orders", "marks": 2}]$a54144d12$::jsonb, 5, $abda86163$website$abda86163$, $a8b1d3e57$ea25-6a$a8b1d3e57$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9b23fb97$8e598c4d-f525-4b1e-97e0-168b4f352e59$a9b23fb97$::uuid, $a13947f72$Mapping rules used: each strong entity → a table; N:1 → foreign key on the N side; M:N and ternary relationships → their own table whose key combines the participating keys; specialisation → one table per subclass with the superclass key as PK and FK.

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

8 tables in total. (TECHNICIAN could be merged into EMPLOYEE with a type column, but then EXPERT\_ON and TEST\_EVENT could reference non-technicians, so a separate table keeps the constraint.)$a13947f72$, $ad9f801c7$The N:1 OF\_TYPE must not become a separate table: put model\_no in AIRPLANE. The ternary relationship's key must include all three participating keys (plus date if repeat tests are allowed); writing only reg\_no as key is a common mistake.$ad9f801c7$, $a8e09e940$[{"point": "Entity tables MODEL, AIRPLANE, TEST, EMPLOYEE with PKs", "marks": 1.5}, {"point": "Subclass tables TECHNICIAN, TRAFFIC_CONTROLLER with PK = FK", "marks": 1}, {"point": "EXPERT_ON (M:N) table with composite PK and FKs", "marks": 1}, {"point": "TEST_EVENT (ternary) table with composite PK and three FKs", "marks": 1.5}]$a8e09e940$::jsonb, 5, $a23e8062c$website$a23e8062c$, $ada6f750e$es25-6b$ada6f750e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac465d331$585349bc-ebbd-4be3-9883-77ea7a2e7e37$ac465d331$::uuid, $ac978f9f0$Storage media are classified by **speed, cost per byte** and **reliability**; whether data survives a power failure separates **volatile** from **non-volatile** storage.

![Storage hierarchy](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679359/focus_fox/pyq_answers/dbms/ea25-6b-6bc179fd50.png)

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
| Tertiary | No | Slowest | Backup, archives |$ac978f9f0$, $ab674d2ba$Draw the pyramid and label the three classes; mention disk access time = seek + rotational latency + transfer, which examiners like to see.$ab674d2ba$, $a115f0b0d$[{"point": "Classification primary / secondary / tertiary with volatility", "marks": 1.5}, {"point": "Description of each medium (cache, RAM, flash, disk, optical, tape)", "marks": 2}, {"point": "Hierarchy diagram (speed / cost / capacity trade-off)", "marks": 1}, {"point": "Stable storage or comparison table", "marks": 0.5}]$a115f0b0d$::jsonb, 5, $a895fe6ac$website$a895fe6ac$, $ab86aa01f$ea25-6b$ab86aa01f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4ed280d1$605fc019-d08d-43d5-9000-7ca0b6b5d867$a4ed280d1$::uuid, $ae09eda2b$```
1. A → B            (given)
2. AC → BC          (augmentation of 1 with C)
3. BC → D           (given)
4. AC → D           (transitivity of 2 and 3)   ∎
```

This derived rule is called **pseudo-transitivity**: if α → β and γβ → δ then αγ → δ.$ae09eda2b$, $ae0da8e85$Name the axiom at every step; marks are for the justification, not the final line.$ae0da8e85$, null, 1, $af7a99bc1$website$af7a99bc1$, $a54cf612f$mid25-1a$a54cf612f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a41a7e04c$54f8d77a-30ab-4d82-9503-431ce660bbb0$a41a7e04c$::uuid, $a3737f353$| Two-tier | Three-tier |
|---|---|
| Client (UI + business logic) talks **directly** to the database server through ODBC/JDBC | Client has only the UI; it talks to an **application server**, which holds the business logic and talks to the database |
| Simple, fast for small LANs; less secure (clients see the DB); hard to scale and to update every client | More secure (DB hidden), scalable (add app servers), logic updated in one place |

![Left: two-tier (client talks to the database server through ODBC/JDBC). Right: three-tier (client → application server → database server)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679444/focus_fox/pyq_answers/dbms/mid25-1d-929ece9a17.png)

*Left: two-tier (client talks to the database server through ODBC/JDBC). Right: three-tier (client → application server → database server)*

**Three-tier** is better suited to web applications: the browser is a thin client, the web/application server runs the logic, and the database server is never exposed to the Internet.$a3737f353$, $afdd54d71$One-line contrast + "3-tier for web" + reason (security / scalability).$afdd54d71$, null, 1, $a351aa9d0$website$a351aa9d0$, $a0a156333$mid25-1d$a0a156333$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a684eb889$085ce091-5dd3-43b9-b134-1d29079fb7c0$a684eb889$::uuid, $aed6033dc$A **DML** lets users retrieve, insert, delete and modify data. There are two types:

- **Procedural DML**: the user says **what** data is needed **and how** to get it (the sequence of operations). Example: relational algebra, π<sub>name</sub>(σ<sub>dept = 'CSE'</sub>(student)), or a PL/SQL cursor loop.
- **Declarative (non-procedural) DML**: the user says only **what** data is needed; the DBMS chooses how. Example: SQL

```
SELECT name FROM student WHERE dept = 'CSE';
```

Declarative DMLs are easier to learn; the query optimizer finds an efficient access path.$aed6033dc$, $add5a6dcd$Name both types with "what" vs "what and how" and give one example each; SQL's DML statements (SELECT, INSERT, UPDATE, DELETE) can be added as a bonus.$add5a6dcd$, null, 1, $a25911a7d$written$a25911a7d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a160907d0$121a9726-2fc3-4edd-8df1-60b703b6daac$a160907d0$::uuid, $a5053ff61$**Specialization** is a **top-down** design process in which a higher-level entity set is divided into **lower-level entity sets (subclasses)** that have extra attributes or relationships of their own. Each subclass **inherits** all attributes and relationships of the superclass (ISA relationship).

> **Example:** EMPLOYEE(<u>emp\_id</u>, name) is specialised by job type into SECRETARY (typing\_speed), ENGINEER (eng\_type) and TECHNICIAN (t\_grade). Every secretary is an employee and also has emp\_id and name.

![Specialization of EMPLOYEE by job type (ISA triangle)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679292/focus_fox/pyq_answers/dbms/121a9726-1.png)

*Specialization of EMPLOYEE by job type (ISA triangle)*

Constraints: **disjoint / overlapping** and **total / partial**. The reverse, bottom-up process is generalization.$a5053ff61$, $ad2d89e5a$Say "top-down, subclasses with their own attributes, inherit from the superclass" and draw the ISA triangle with one example.$ad2d89e5a$, null, 1, $a9033cbc5$written$a9033cbc5$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0c9249cc$d8819e25-6bb8-483c-908c-77298ff205f3$a0c9249cc$::uuid, $adc86b663$**Aggregate functions** take a collection of values (a column) and return a **single value**. SQL has five: COUNT, SUM, AVG, MAX, MIN.

Using instructor(ID, name, dept\_name, salary):

1. **AVG()**: average of the values.
```
SELECT AVG(salary) FROM instructor WHERE dept_name = 'Comp. Sci.';
```
2. **COUNT()**: number of rows / values.
```
SELECT dept_name, COUNT(*) FROM instructor GROUP BY dept_name;
```

All aggregates except COUNT(*) ignore NULL values.$adc86b663$, $ae789e5cc$Name the function, say what it returns, and write a correct SQL query for each; using GROUP BY in one of them shows extra understanding.$ae789e5cc$, null, 1, $a7b684b84$written$a7b684b84$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a250049f2$628e5c56-7a8e-473b-9ccd-3ae93dd1fff0$a250049f2$::uuid, $a17ac14a2$A super key is any set of attributes that contains a key. Every super key must contain a₄; each of the other 4 attributes may be either in or out:

```
Number of super keys = 2^{(n − 1)} = 2^{(5 − 1)} = 2^4 = 16
```

(a₄ itself, the 4 pairs {a₄, aᵢ}, 6 triples, 4 quadruples and all five: 1 + 4 + 6 + 4 + 1 = 16.)$a17ac14a2$, $aaa2cb2ef$Assumes a₄ is the only candidate key. If there were two single-attribute keys A and B: 2<sup>n−1</sup> + 2<sup>n−1</sup> − 2<sup>n−2</sup>.$aaa2cb2ef$, null, 1, $a32908f77$website$a32908f77$, $a2b461c65$mid25-1e$a2b461c65$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4319f058$44736e88-4d64-4b73-a1c4-3fc04b43f059$a4319f058$::uuid, $af127c90d$- **Total participation**: **every** entity of E must take part in at least one relationship of R; drawn with a **double line** between E and R. E.g. every Loan must have a Borrower.
- **Partial participation**: **some** entities of E may take part in no relationship of R; drawn with a single line. E.g. a Customer need not have a loan.

In the **l..h (min..max)** notation on the line between E and R, l is the minimum and h the maximum number of relationships each entity of E takes part in. **l = 1** means every entity must appear **at least once** in R, i.e. **total participation** (l = 0 means partial).

![Partial (single line, 0..*) and total (double line, 1..1) participation](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679451/focus_fox/pyq_answers/dbms/mid26-1b-7bc665ee13.png)

*Partial (single line, 0..\*) and total (double line, 1..1) participation*$af127c90d$, $a1ebc05a7$Link the two parts: minimum 1 = total (double line), minimum 0 = partial. h (\* or 1) says nothing about participation; it gives the cardinality.$a1ebc05a7$, null, 1, $a27c7c96b$adapted$a27c7c96b$, $adaa32582$mid26-1b$adaa32582$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a530faf82$65eb3d0c-f983-4ab9-a0ec-7eaf17e3daa1$a530faf82$::uuid, $a920cc6bb$### (i) ER diagram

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

**Mapping rules used**: each strong entity → a table; M:N relationships (Works\_in, Works\_on) → separate tables whose key is the union of both keys; 1:N Controls → foreign key dept\_id on the N side (Project); 1:1 HOD\_of → foreign key on the total side (Department), so it is never NULL; weak entity Child → table with key = owner key + discriminator, with ON DELETE CASCADE because children are not kept after the parent leaves.$a920cc6bb$, $aaa8fefd5$"Identified uniquely by name when the parent is known" and "not interested once the parent leaves" are the signals for a weak entity; its table key is faculty\_id + child\_name. Put hod\_id in Department (the total side) to avoid NULLs.$aaa8fefd5$, $a60cb1db1$[{"point": "Entities with keys/attributes; Child as weak entity with identifying relationship", "marks": 1.5}, {"point": "Works_in, Works_on, Controls, HOD_of with correct cardinality and participation", "marks": 1.5}, {"point": "Relations for entities and M:N relationships with primary keys", "marks": 1}, {"point": "Foreign keys correctly placed (dept_id in Project, hod_id in Department, weak-entity key)", "marks": 1}]$a60cb1db1$::jsonb, 5, $a5b1b9424$adapted$a5b1b9424$, $a9a250509$mid25-2i$a9a250509$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a4069906f$64f52564-e6cd-4006-871f-9b3ec102a173$a4069906f$::uuid, $a49990d48$### a. E-R diagram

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

Weak entity → key = owner key + discriminator; recursive M:N → table with two foreign keys to the same relation; M:N Teaches and Enrolls → tables keyed by both sides (the offering's 4-attribute key is a composite foreign key). The identifying relationship Offers needs no table.$a49990d48$, $afdc7a001$Grade must sit on Enrolls, not on Student or Course; model prerequisites as a recursive relationship and offerings as a weak entity. Underline the full composite keys: that is where most marks are lost.$afdc7a001$, $ad95e61b1$[{"point": "Entities with keys and attributes; stated mapping assumptions", "marks": 1}, {"point": "Course_Offering as weak entity and recursive Prereq", "marks": 1}, {"point": "Teaches and Enrolls (with grade) with cardinalities", "marks": 0.5}, {"point": "Relational schema: entity tables incl. weak-entity key and Prereq table", "marks": 1.5}, {"point": "Teaches / Enrolls tables with composite keys and foreign keys", "marks": 1}]$ad95e61b1$::jsonb, 5, $adc7e1e65$adapted$adc7e1e65$, $a2a57babd$rmid20-3a$a2a57babd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aeb2e8722$ef57ba1c-7bbc-4dee-8bf1-aa802b687531$aeb2e8722$::uuid, $aeb1b4aaa$### a. Entity sets and primary keys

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

*Generalization: BOOK, CASSETTE and COMPACT\_DISK ISA ITEM; baskets and warehouses relate to ITEM*$aeb1b4aaa$, $ae1af5929$This is Silberschatz's bookstore exercise. In (b) show that one music item can exist in two formats with different prices; in (c) the marks are for moving contains (and stocks) up to the generalized ITEM entity.$ae1af5929$, $a69f6e0d8$[{"point": "(a) all six entity sets with correct primary keys", "marks": 1}, {"point": "(b) music item with separately priced cassette and CD versions, stocked in warehouses", "marks": 2}, {"point": "(c) ITEM generalization (ISA) with contains/stocks moved to ITEM", "marks": 2}]$a69f6e0d8$::jsonb, 5, $ac99596e7$written$ac99596e7$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3a71f099$80cc97eb-44f2-471f-81ab-2f8d47ad5e0b$a3a71f099$::uuid, $ac753e084$Schema (hyphens written as underscores): lives(person\_name, street, city), works(person\_name, company\_name, salary), located\_in(company\_name, city), manages(person\_name, manager\_name). The amount 50,000 is written 50000.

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

> **Note:** In DRC the join is made by **reusing the same domain variable** (p for the person, cn for the company, ct for the city in query 3); in TRC it is made by explicit equalities between tuple components. Result variables (t, or p and ct) stay free; all others are bound by ∃.$ac753e084$, $a1dd93e4c$Query 3 is the classic natural-join trick: because lives and located\_in both call the attribute city, the three-way natural join forces the two cities to be equal. Always quantify every non-result variable with ∃ in calculus.$a1dd93e4c$, $a995b9453$[{"point": "Query 1: RA and calculus", "marks": 1.25}, {"point": "Query 2: join with lives, projection of name and city", "marks": 1.25}, {"point": "Query 3: three-way join matching person, company and city", "marks": 1.25}, {"point": "Query 4: intersection / join of City Bank workers and DC residents", "marks": 1.25}]$a995b9453$::jsonb, 5, $a281374da$adapted$a281374da$, $a5dad3494$es23-3b$a5dad3494$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a16fe4f0c$f77b7050-3412-4d0a-8af0-6971d46d88e6$a16fe4f0c$::uuid, $a6f18f01e$### a. The two X's are completely unrelated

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

*Case (iii): X describes both A and B but is a key of neither: generalize into a superclass C that owns X*$a6f18f01e$, $a02560fb9$Same name, different meaning → rename (the danger is an accidental natural join). Same meaning → relationship (key of one), merge / ISA (key of both), generalization (key of neither). One example per case makes the answer concrete.$a02560fb9$, $a7a73eab3$[{"point": "(a) rename unrelated attributes, with the reason", "marks": 2}, {"point": "(b)(i) replace attribute by a relationship to A (foreign key)", "marks": 1}, {"point": "(b)(ii) same real-world object: merge or ISA / 1:1", "marks": 1}, {"point": "(b)(iii) generalize into a superclass (or separate entity)", "marks": 1}]$a7a73eab3$::jsonb, 5, $acf24c748$adapted$acf24c748$, $a2304074b$mid25-5b$a2304074b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($adfbb5fb8$6fc20ba0-3c87-4c8a-96c9-1640e08c2984$adfbb5fb8$::uuid, $aacc61b21$Schema: emp(<u>eno</u>, ename, bdate, title, salary, dno), proj(<u>pno</u>, pname, budget, dno), dept(<u>dno</u>, dname, mgreno), workson(<u>eno, pno</u>, resp, hours). Amounts are written without a currency sign.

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
- (4) uses the aggregate COUNT(\*); no GROUP BY is needed because only one department is selected.$aacc61b21$, $a465e20a8$Write each query against the given column names and always give the join condition on the foreign key; a missing join condition produces a Cartesian product. Watch the AND/OR precedence in query 3.$a465e20a8$, $abe4f759a$[{"point": "Queries 1-3: correct selections (incl. IN / bracketed OR)", "marks": 1.5}, {"point": "Query 4: COUNT aggregate", "marks": 0.5}, {"point": "Queries 5-6: joins with dept on dno", "marks": 1.5}, {"point": "Queries 7-8: joins with proj / dept and conditions on hours and budget", "marks": 1.5}]$abe4f759a$::jsonb, 5, $a74adf888$written$a74adf888$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a07c4b16d$205b4636-f67c-40ea-bbd6-c309ab28ff64$a07c4b16d$::uuid, $abecebf1f$| Strong entity set | Weak entity set |
|---|---|
| Has its own **primary key** | Has no primary key of its own, only a **discriminator (partial key)** |
| Exists independently | **Existence-dependent** on an identifying (owner) entity set; always **total** participation |
| Single rectangle; key underlined | **Double rectangle**, linked by a **double diamond** (identifying relationship); discriminator underlined with a dashed line |
| PK = own key | PK = owner's PK + discriminator |

> **Example:** EMPLOYEE(<u>emp\_id</u>, name) is strong. DEPENDENT(dep\_name, age) is weak: two employees may each have a dependent called "Riya", so it is identified as (emp\_id, dep\_name) through the identifying relationship HAS\_DEPENDENT.$abecebf1f$, $a010972d1$Mention all three markers of a weak entity: double rectangle, double diamond, dashed-underlined discriminator, and that its key borrows the owner's key.$a010972d1$, null, 1, $a04029d04$website$a04029d04$, $a8394b7ac$es26-1a$a8394b7ac$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($abc08d6f8$d84eb592-02bc-41db-a4ea-0e01f2e1ef8c$abc08d6f8$::uuid, $a2bbb72d6$A **ternary relationship** (degree 3) TAKES associates one student, one course and one instructor at the same time ("student s takes course c from instructor i").

![Ternary relationship TAKES (Chen notation); its key = {roll, course_id, inst_id}](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679401/focus_fox/pyq_answers/dbms/es26-1b-1211b76ee3.png)

*Ternary relationship TAKES (Chen notation); its key = {roll, course\_id, inst\_id}*$a2bbb72d6$, $a226fa3f7$One diamond with three lines, not three binary diamonds: three binary relationships cannot always reconstruct which instructor taught which student which course.$a226fa3f7$, null, 1, $aebb3159a$website$aebb3159a$, $a22eb1e40$es26-1b$a22eb1e40$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ada0a6a97$ed45512d-5861-4288-ae2d-9a492cb2b640$ada0a6a97$::uuid, $a3c58d339$R × S pairs **every** tuple of R with **every** tuple of S, so it always has |R| · |S| tuples. A natural join is R ⋈ S = π<sub>attrs</sub>(σ<sub>R.A = S.A for all common A</sub>(R × S)): the **selection** keeps only pairs that agree on all common attributes and discards the rest, so 0 ≤ |R ⋈ S| ≤ |R| · |S|. (It also has fewer columns, since common attributes appear once.)

> **Example:** EMP has 4 tuples, DEPT has 3: EMP × DEPT = 12 tuples, but EMP ⋈ DEPT (on dno) = 4 tuples, one per employee whose dno exists in DEPT. Only when R and S share no attribute does ⋈ equal ×.$a3c58d339$, $adf18c10d$Say "join = Cartesian product followed by selection on equal common attributes (and projection)", and mention the special case of no common attributes.$adf18c10d$, null, 1, $ad974d46b$website$ad974d46b$, $a09085748$es26-1c$a09085748$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3a5c51e7$2887f23b-db33-4b6a-8fed-9eb756763ce7$a3a5c51e7$::uuid, $aa72160b1$Assume EMPLOYEE(emp\_id, name, salary, dept\_id).

```
SELECT e.emp_id, e.name, e.salary, e.dept_id
FROM   employee e
WHERE  e.salary > ( SELECT AVG(e2.salary)
                     FROM   employee e2
                     WHERE  e2.dept_id = e.dept_id );
```

The inner query refers to **e.dept\_id** from the outer query, so it is **correlated**: it is re-evaluated for every outer row, computing that row's own department average.$aa72160b1$, $a642647be$The WHERE e2.dept\_id = e.dept\_id link is what makes it correlated; without it you compare against the company-wide average.$a642647be$, null, 1, $ad1a53176$website$ad1a53176$, $a2cdd1e5c$es26-1d$a2cdd1e5c$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae2b9d248$1106e44b-58e3-4113-8e39-9484cfae25dd$ae2b9d248$::uuid, $aa5070550$**Augmentation**: if X → Y then XZ → YZ for any set of attributes Z.

```
A → B, augment with C:   AC → BC
(also AC → B, by decomposition of AC → BC)
```

> **Example:** Roll → Name, augmented with Course: (Roll, Course) → (Name, Course).$aa5070550$, $a678f8117$Add the same attribute(s) to **both** sides; adding only to the left (AC → B) is a derived consequence, not the axiom itself.$a678f8117$, null, 1, $a96c41909$website$a96c41909$, $a7ace4e3f$es26-1e$a7ace4e3f$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a77c0a4a8$318128a3-cc06-48ad-b664-5d61e7718eee$a77c0a4a8$::uuid, $a20e98728$2NF removes only **partial** dependencies (non-prime attribute on part of a key). It still allows **transitive dependencies** key → X → Y where X is a non-key attribute, so the fact "X determines Y" is repeated in every tuple with the same X.

> **Example:** EMP(<u>emp\_id</u>, name, dept\_no, dept\_name) with emp\_id → dept\_no → dept\_name. The key is a single attribute, so it is in 2NF. But dept\_name is stored once per employee: renaming a department must update many rows (**update anomaly**), a new department with no employee cannot be stored (**insertion**), deleting the last employee loses the department (**deletion**). Fix: 3NF split EMP(emp\_id, name, dept\_no), DEPT(dept\_no, dept\_name).$a20e98728$, $a43bbf51e$Key phrase: "2NF still permits transitive dependency"; give the 3NF fix.$a43bbf51e$, null, 1, $ad04aa895$website$ad04aa895$, $a90fd1ffd$es26-1f$a90fd1ffd$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a15b1de1e$c6972baa-6c53-4bb8-b491-00c79d9205af$a15b1de1e$::uuid, $a654b2ea2$```
R(A, B, C),   F = { AB → C,  C → B }
Candidate keys: AB (AB⁺ = ABC) and AC (AC⁺ = ACB)
```

- **3NF**: every attribute A, B, C is prime, so for C → B the RHS B is prime: allowed. AB → C has a superkey LHS. ✔
- **Not BCNF**: in C → B, C⁺ = {C, B} ≠ R, so C is not a superkey. ✘

> **Example:** Real example: (Student, Course, Teacher) with {Student, Course} → Teacher and Teacher → Course (each teacher teaches one course).$a654b2ea2$, $a5684d3da$The pattern is always "a non-superkey determines a prime attribute"; check the RHS is part of some candidate key.$a5684d3da$, null, 1, $a843cc911$website$a843cc911$, $aebbd3265$es26-1g$aebbd3265$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac0bd8d04$3adc4e7b-2c75-4c55-acdf-2d724df7266f$ac0bd8d04$::uuid, $a8fe12453$**Such a schedule cannot exist.** Every conflict-serializable schedule is also view serializable: if S is conflict equivalent to a serial schedule S', swapping non-conflicting operations never changes which write a read sees nor the final write of any item, so S is also view equivalent to S'. Hence conflict-serializable ⊂ view-serializable.

The **reverse** case exists (view serializable but not conflict serializable); it needs a **blind write** and at least three transactions:

```
S: R1(A)  W2(A)  W1(A)  W3(A)
Precedence graph: T1 → T2 (R1A, W2A), T2 → T1 (W2A, W1A)  ⇒ cycle ⇒ not conflict serializable
View equivalent to T1 → T2 → T3: T1 reads the initial A, final write by T3 in both  ⇒ view serializable
```$a8fe12453$, $a10a18c74$Do not invent a schedule: the examiner checks you know the inclusion conflict ⊂ view. Then show the opposite case with the classic 3-transaction blind-write example (a schedule that is view but not conflict serializable always contains a blind write).$a10a18c74$, null, 1, $abd132ae6$website$abd132ae6$, $a8abff700$es26-1h$a8abff700$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a39babe63$3bf0cf66-68d1-48ee-8872-2c843c444ee1$a39babe63$::uuid, $a823e3b08$When the **primary index itself becomes too large** to keep in memory or to binary-search cheaply. Binary search over b<sub>i</sub> index blocks costs ⌈log<sub>2</sub> b<sub>i</sub>⌉ + 1 accesses; a multilevel index treats the index as an ordered file and indexes it again, so the cost becomes (number of levels t) + 1, where t = ⌈log<sub>fo</sub> b<sub>i</sub>⌉ and fo = index blocking factor (fan-out).

> **Example:** b<sub>i</sub> = 196 index blocks, fo = 64: single-level binary search = ⌈log<sub>2</sub>196⌉ + 1 = 9 accesses; multilevel (196 → 4 → 1, t = 3) = 4 accesses.

So it is preferred for large files with frequent searches (and is what B/B+ trees implement dynamically); for a small file whose index fits in one or two blocks a single-level index is enough.$a823e3b08$, $a5fc73efa$Compare log<sub>2</sub> (binary search) with log<sub>fan-out</sub> (multilevel): that is the whole argument.$a5fc73efa$, null, 1, $a9e32176e$website$a9e32176e$, $a40de6261$es26-1i$a40de6261$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a60adeb00$569066aa-16f5-436a-9c95-7bba3565ba3e$a60adeb00$::uuid, $a7e60a248$**RAID 1** writes every block to **two disks** (a mirrored pair). If one disk fails, the identical copy on the other disk is used and the failed disk is rebuilt from it, so data is lost only if **both** disks of a pair fail before repair.

```
Mean time to data loss ≈ MTTF² / (2 × MTTR)
e.g. MTTF = 100 000 h, MTTR = 10 h  ⇒  10¹⁰ / 20 = 5 × 10⁸ h (≈ 57 000 years)
```

Bonus: reads can be served from either disk (higher read rate). Cost: 100% storage overhead (usable capacity = half).$a7e60a248$, $a67b9c3aa$Use the words "redundancy" and "both copies must fail"; the MTTF² / 2·MTTR formula is from Silberschatz and earns full credit.$a67b9c3aa$, null, 1, $aa7445242$website$aa7445242$, $a7139ce91$es26-1j$a7139ce91$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($aacc38338$56bfe369-f9ac-44c0-9d0b-81e2843f37c3$aacc38338$::uuid, $a26e0945b$**Assumptions**: a course is offered by exactly one department; a section is identified only within its course (weak entity SECTION, discriminator sec\_id + semester + year); each section is taught by exactly one instructor, an instructor may teach many sections; a student may enroll in many sections and a section has many students; the grade is an attribute of the enrollment.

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

**Foreign keys**: COURSE.dept\_id → DEPARTMENT; INSTRUCTOR.dept\_id → DEPARTMENT; SECTION.course\_id → COURSE (ON DELETE CASCADE, weak entity); SECTION.inst\_id → INSTRUCTOR; ENROLLS.roll → STUDENT; ENROLLS.(course\_id, sec\_id, semester, year) → SECTION. Total: **6 relations** (OFFERS, BELONGS, TEACHES and SEC\_OF need no table of their own).$a26e0945b$, $a645dbec1$Common mistakes: making a separate table for each 1:N relationship (merge it into the N side instead), forgetting the owner key in the weak entity's PK, and putting grade in STUDENT instead of ENROLLS. Modelling SECTION as a strong entity with its own section\_id is also accepted if stated.$a645dbec1$, $abe2fc4a8$[{"point": "Entities with keys and attributes, stated assumptions", "marks": 1}, {"point": "Relationships with correct cardinalities/participation (weak SECTION, M:N ENROLLS)", "marks": 1.5}, {"point": "Relational schema: all relations with attributes and PKs", "marks": 1.5}, {"point": "Foreign keys / referential integrity correctly placed", "marks": 1}]$abe2fc4a8$::jsonb, 5, $a7aaf366f$website$a7aaf366f$, $ae35c9b64$es26-2a$ae35c9b64$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a17346965$1afb7cee-d0db-44b2-8404-07d6be9e519f$a17346965$::uuid, $a74eea96b$```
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
| CHECK | price ≥ 0, copies ≥ 0, max\_books in 1..10, due\_date > loan\_date |$a74eea96b$, $a6c30956d$Create the parent tables (Members, Books) before Loans, otherwise the REFERENCES clause fails. A PK of only (member\_id, book\_id) wrongly forbids borrowing the same book twice; including loan\_date fixes that.$a6c30956d$, $a634ab720$[{"point": "Members and Books tables with sensible attributes and PKs", "marks": 1.5}, {"point": "Loans table with composite PK", "marks": 1}, {"point": "Foreign keys with ON DELETE CASCADE", "marks": 1.5}, {"point": "UNIQUE, NOT NULL and CHECK constraints used correctly", "marks": 1}]$a634ab720$::jsonb, 5, $aa0c653df$website$aa0c653df$, $aecd0dba0$es26-2b$aecd0dba0$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac962e96f$11263ed1-0960-4ad8-bec6-9741a5247177$ac962e96f$::uuid, $af27a4afd$**Step 1: single attribute on the right (decomposition rule).**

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

**Check equivalence**: under F<sub>c</sub>, L⁺ = {L, M, N} (gives L → M and LM → N), O⁺ = {O, L, P, M, N} (gives O → LNP). So every FD of F follows from F<sub>c</sub> and vice versa: F ≡ F<sub>c</sub>. (Also, O is the only candidate key of R: O⁺ = LMNOP and O appears on no RHS.)$af27a4afd$, $a89a46bcc$Do the extraneous-attribute step before the redundant-FD step and then re-check: O → N is redundant through O → L → N. Writing the answer uncombined, {L → M, L → N, O → L, O → P} (Elmasri's minimal-cover form), is also accepted.$a89a46bcc$, $aaaba7a1c$[{"point": "Splitting RHS into single attributes", "marks": 1}, {"point": "Detecting M extraneous in LM → N using L⁺", "marks": 1.5}, {"point": "Detecting O → N redundant (closure test for every FD)", "marks": 1.5}, {"point": "Final combined cover {L → MN, O → LP}", "marks": 1}]$aaaba7a1c$::jsonb, 5, $a1a2a4c45$website$a1a2a4c45$, $a368e2c58$es26-3a$a368e2c58$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a97492790$7c37c423-551f-4717-a714-a68a203af8f5$a97492790$::uuid, $a7139d6dc$**Example**: TEACH(Student, Course, Teacher): each teacher teaches exactly one course, and a student takes a given course from only one teacher.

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

> **Exam tip:** The textbook point: BCNF decomposition is always lossless but not always dependency preserving, while 3NF synthesis always gives both. Here no BCNF decomposition can preserve SC → T, because no BCNF fragment can hold S, C and T together.$a7139d6dc$, $aff672b90$Students often claim the decomposition is dependency preserving: SC → T is lost; show SC⁺ = {S, C} to prove it. Decomposing into (S, C) and (C, T) is wrong: C is not a key of either fragment, so that join is lossy.$aff672b90$, $a07352fee$[{"point": "Valid example schema with FDs and candidate keys", "marks": 1}, {"point": "Justification of 3NF (RHS prime) and BCNF violation (LHS not superkey)", "marks": 1.5}, {"point": "Correct BCNF decomposition", "marks": 1}, {"point": "Lossless and dependency-preservation checks with reasoning", "marks": 1.5}]$a07352fee$::jsonb, 5, $a5b5702ec$website$a5b5702ec$, $a35a17e02$es26-3b$a35a17e02$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a7309ec70$ba6f1c68-ef2d-41a8-9525-337e7bdd26fb$a7309ec70$::uuid, $a536a7f04$**Multivalued dependency (MVD)** X →→ Y holds in R if, whenever two tuples agree on X, the tuples obtained by swapping their Y values also exist; i.e. the set of Y values for an X is independent of the remaining attributes Z = R − X − Y. It is trivial if Y ⊆ X or X ∪ Y = R. Every FD is also an MVD.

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
| In practice | Fairly common | Rare, mostly theoretical |$a536a7f04$, $a0cff689b$Do not define 4NF as "no MVD": trivial MVDs and MVDs whose LHS is a superkey are allowed. For 5NF stress that the decomposition is into three or more tables and that any two-way split is lossy.$a0cff689b$, $aa5e0fc92$[{"point": "Definition of MVD and 4NF", "marks": 1}, {"point": "Definition of JD and 5NF", "marks": 1}, {"point": "4NF example with violation and decomposition", "marks": 1}, {"point": "5NF example with 3-way decomposition", "marks": 1}, {"point": "Comparison table", "marks": 1}]$aa5e0fc92$::jsonb, 5, $ad1aceaee$website$ad1aceaee$, $a6ab95932$es26-4a$a6ab95932$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a24e9624f$34738a2d-334c-4453-bccb-dade0ddfaf77$a24e9624f$::uuid, $a411d7356$**Concurrency control** is the DBMS component (concurrency-control manager) that coordinates the interleaved execution of transactions so that the result equals that of some **serial** execution (serializability). It enforces the **I** of ACID and thereby protects **consistency**.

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
- **Phantoms** need predicate or index locking; distributed databases need distributed locking and commit protocols.$a411d7356$, $a715a0411$Keep apart the advantages of *concurrency* (throughput, response time) and the job of *concurrency control* (keeping it correct). One worked lost-update example earns the illustration marks.$a715a0411$, $a9a84aa97$[{"point": "Definition and purpose (serializability, isolation)", "marks": 1}, {"point": "Problems without control, with an example", "marks": 1.5}, {"point": "Advantages", "marks": 1}, {"point": "Challenges (deadlock, starvation, overhead, cascading rollback)", "marks": 1.5}]$a9a84aa97$::jsonb, 5, $aa7304f46$website$aa7304f46$, $a2e875175$es26-4b$a2e875175$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5d846216$8ef7a079-043f-4105-8057-36e1fa8e23ba$a5d846216$::uuid, $a7655190e$**2PL rule**: a transaction acquires all its locks before it releases any. **Growing phase**: may obtain S/X locks, may not release any. **Shrinking phase**: may release, may not obtain. The moment the last lock is acquired is the **lock point**; conflicting transactions are serialized in lock-point order, so every 2PL schedule is conflict serializable.

![Basic 2PL: number of locks held over time](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679404/focus_fox/pyq_answers/dbms/es26-5a-7c450434e6.png)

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

**Most useful: Strict 2PL** (rigorous 2PL being its simpler form). It gives conflict serializability **and** strict, cascadeless, recoverable schedules (which log-based recovery needs) while still releasing shared locks early. Deadlocks are uncommon and are handled cheaply by detection (wait-for graph) or wait-die / wound-wait. Conservative 2PL avoids deadlock but needs advance knowledge of all data items, which is impractical for interactive queries. This is why commercial DBMSs (Oracle, DB2, SQL Server, MySQL InnoDB) use strict/rigorous 2PL.$a7655190e$, $a83e10b22$Strict = only X locks held to commit; rigorous = all locks held to commit. Only conservative 2PL is deadlock-free; strict and rigorous can still deadlock.$a83e10b22$, $a405c6f57$[{"point": "2PL rule, growing/shrinking phases, lock point", "marks": 1}, {"point": "Four variants explained with schedules", "marks": 2}, {"point": "Comparison on deadlock, recoverability, cascading rollback", "marks": 1}, {"point": "Choice of the most useful variant with justification", "marks": 1}]$a405c6f57$::jsonb, 5, $a6822029b$website$a6822029b$, $aec03de3b$es26-5a$aec03de3b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a5bf48cf6$8d25ae2a-bc15-497f-9730-c13243b266a5$a5bf48cf6$::uuid, $aacf263e2$**Timestamp-ordering rules** (every item Q keeps R-TS(Q) and W-TS(Q), initially 0):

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

> **Common mistake:** Basic timestamp ordering is conflict serializable and deadlock-free but does not guarantee recoverability: T3 read x written by T1 at step 6 (and T2 read it at step 7). When T1 is rolled back, T3 must also be rolled back (cascading rollback) if it has not committed; if T3 has already committed, the schedule is not recoverable. Strict timestamp ordering (delay reads of uncommitted writes) avoids this.$aacf263e2$, $ac3b040d0$Track R-TS as the **maximum** timestamp that read the item, not the latest reader: at step 7 R-TS(x) stays 8. The usual exam convention keeps W-TS(y) = 4 even after T2 rolls back; if your teacher resets it to 0 when T2 rolls back, R1(y) would succeed, so state the convention you use.$ac3b040d0$, $ac2c496e4$[{"point": "Statement of read and write rules of the TO protocol", "marks": 1.5}, {"point": "Step-by-step trace with R-TS / W-TS values", "marks": 2}, {"point": "Identification of T2 abort (step 8) and T1 abort (step 11) with reasons", "marks": 1}, {"point": "Conclusion: only T3 succeeds; cascading rollback remark", "marks": 0.5}]$ac2c496e4$::jsonb, 5, $aa9952ce2$website$aa9952ce2$, $a7b6c4874$es26-5b$a7b6c4874$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a3fc79c5b$0380529e-1a40-455b-81e7-e22dd2910edc$a3fc79c5b$::uuid, $ae655cd6e$New values: A = 50 + 10 = **60**, C = 70 − 50 = **20**; B is only read (no log record, reads are not logged).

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
| (iv) Immediate, not committed | UNDO (reverse order) | 50, 60, 70 |$ae655cd6e$, $a964ea0c1$Deferred logs need only the new value; immediate logs need old and new. Do not "undo" in the deferred case: the database was never changed. Reads (R(B)) are not logged.$a964ea0c1$, $a5369b00d$[{"point": "Correct log records for deferred update (new values)", "marks": 1}, {"point": "Correct log records for immediate update (old and new values)", "marks": 1}, {"point": "Cases (i) and (ii): redo / no action with reasons", "marks": 1.5}, {"point": "Cases (iii) and (iv): redo / undo in reverse order with final values", "marks": 1.5}]$a5369b00d$::jsonb, 5, $a2e7f8d9c$website$a2e7f8d9c$, $ad20e0f7e$es26-6a$ad20e0f7e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a62728f59$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$a62728f59$::uuid, $ad6d2b4b2$**Order 4** (order = maximum number of child pointers): every node holds at most **3 keys**. Non-root leaves hold at least ⌈(4−1)/2⌉ = 2 keys, internal nodes at least ⌈4/2⌉ = 2 children.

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

Splits happened only on inserting **35, 55 and 75**. All 8 keys appear in the leaves; 25, 45, 65 are also copied into the root as separators. Search for 55: 45 ≤ 55 < 65 → third leaf.$ad6d2b4b2$, $a2dfcb908$In a B+ tree the separator copied up from a leaf stays in the leaf (unlike a B-tree). Do not split the root when it holds 3 keys: order 4 allows 3 keys per node; it would split only at a 4th key. Ascending insertion always leaves half-full left leaves.$a2dfcb908$, $a17642bee$[{"point": "Order 4 limits (max 3 keys, min keys) stated", "marks": 0.5}, {"point": "Explanation of leaf split (copy up) and internal split (push up)", "marks": 1.5}, {"point": "Correct trees after the splits at 35 and 55", "marks": 1.5}, {"point": "Correct final tree with leaf links", "marks": 1.5}]$a17642bee$::jsonb, 5, $ae8b6c53f$website$ae8b6c53f$, $aefd543de$es26-6b$aefd543de$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ac7e2beab$696d7f34-174f-46c7-9a78-df7f9ecc76af$ac7e2beab$::uuid, $a761096ff$**Data inconsistency**: different copies of the **same data** hold **different values**, so the database gives conflicting answers. It is a result of uncontrolled **redundancy**.

> **Example:** A student's address is updated in the hostel file but not in the library file; the two files now disagree.

**Why hard to detect in a file system**: each application keeps its own files with its own formats; there is no central schema or data dictionary that records that two fields are the same fact, and no integrity constraints are enforced. Nothing checks the copies against each other, so the mismatch is found only by writing a special program to compare files (or when a user notices a wrong result).$a761096ff$, $ae58922ab$Give the cause (redundant copies updated separately) and the reason it goes unnoticed (no central schema or constraints across separate files).$ae58922ab$, null, 1, $a150eb77e$written$a150eb77e$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9131c39e$6ce06581-8222-48b7-8e63-9765ef6e700a$a9131c39e$::uuid, $af57e4d3a$Applications are written against the **logical (conceptual) schema**: table names, column names and relationships. They never refer to files, blocks or indexes.

- A **physical** change only alters the conceptual/internal mapping, which the DBMS maintains itself, so no program is affected: **physical data independence** is easy.
- A **logical** change alters exactly what programs refer to. Views can hide some changes, but not all (e.g. a dropped column that a program uses), so **logical data independence** is harder.

> **Example:** Adding a B+ tree index on Student(roll) or moving the file to an SSD needs no change to `SELECT name FROM Student WHERE roll = 5` (physical). Splitting Student into Student(roll, name) and Student\_Address(roll, city) breaks every query on Student.city unless a view is created (logical).$af57e4d3a$, $aa6777ccb$State the reason (programs depend on the logical structure, not on storage) and give one example of each kind of change.$aa6777ccb$, null, 1, $a5c2ec4ff$adapted$a5c2ec4ff$, $a607d4533$rdb23-1ii$a607d4533$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a89677000$1965b66f-2040-40c6-ab27-64548d2f4e18$a89677000$::uuid, $ab046cc4d$**Yes.** If B ⊆ A, then A → B is a **trivial functional dependency** and it holds in **every** relation instance. By Armstrong's **reflexivity** rule (if Y ⊆ X then X → Y): any two tuples that agree on all attributes of A certainly agree on the subset B.

```
{roll, name} → name      AB → A      A → A        (trivial, always valid)
roll → name                                        (non-trivial: name ⊄ {roll})
```

Such FDs are always valid but carry no information about the data, so they are ignored when testing normal forms.$ab046cc4d$, $ac6b2d6e9$Name the rule (reflexivity) and the term (trivial FD); the condition B ⊆ A is what earns the mark.$ac6b2d6e9$, null, 1, $a6ac3abeb$adapted$a6ac3abeb$, $a301ae8de$ea23-1e$a301ae8de$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9324567e$2b85aa28-4122-4fb9-bf37-5850d1ec3fa8$a9324567e$::uuid, $a8ed731c9$Assume EMPLOYEE(emp\_id, name, doj, …).

```
SELECT *
FROM   employee
WHERE  doj IS NULL
   OR  doj < DATE '2026-01-12';
```

- **IS NULL** must be used: `doj = NULL` is never true (any comparison with NULL gives UNKNOWN), so such rows would be missed.
- The date literal follows standard SQL (YYYY-MM-DD). In Oracle write `doj < TO_DATE('12-01-2026', 'DD-MM-YYYY')`.$a8ed731c9$, $a94469c98$The mark is for IS NULL (not = NULL) combined with OR, plus a correct date literal.$a94469c98$, null, 1, $af7cc9089$written$af7cc9089$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a9620c54b$84b36732-c63e-4024-8ba3-95fd93378fc7$a9620c54b$::uuid, $acb11afc8$**Yes.** Two entity sets can take part in **several distinct relationship sets**, each with its own meaning, cardinality and participation.

> **Example:** EMPLOYEE and DEPARTMENT are related by **WORKS\_FOR** (N : 1, every employee works for a department) and by **MANAGES** (1 : 1, each department has one manager, with attribute start\_date). The same employee can appear in both: Asha works for Sales and also manages it.

![Two relationship sets between the same pair of entity sets](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679304/focus_fox/pyq_answers/dbms/84b36732-1.png)

*Two relationship sets between the same pair of entity sets*

In tables they become two separate foreign keys: Employee.dno → Department (WORKS\_FOR) and Department.mgr\_id → Employee (MANAGES).$acb11afc8$, $a0ddfc980$Give one concrete pair of relationships with different cardinalities; WORKS\_FOR and MANAGES is the textbook example.$a0ddfc980$, null, 1, $a282712b3$written$a282712b3$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a814e6875$76a5217e-4cdd-4e72-82a9-27c9fb44b429$a814e6875$::uuid, $a207ca10d$STUDENT(<u>Sid</u>, Sname, Dept, Year), COURSE(<u>Cid</u>, Cname, Credits, Dept), ENROLLMENT(<u>Sid, Cid, Semester</u>, Marks).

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

Projecting STUDENT to (Sid, Sname) first removes its Dept, so the joins are on Sid and Cid only.$a207ca10d$, $ad88b457e$Recognise the patterns: "not in any" = set difference, "all" = division, "names with marks" = join and project. Point out the Dept name clash; examiners reward it.$ad88b457e$, $afc0cc478$[{"point": "(i) set difference", "marks": 1}, {"point": "(ii) selection on Year with joins to ENROLLMENT and COURSE", "marks": 1}, {"point": "(iii) division by π_Cid(COURSE)", "marks": 1}, {"point": "(iv) departments offering courses minus departments with enrolments", "marks": 1}, {"point": "(v) join and projection of Sname, course, Marks (Dept clash handled)", "marks": 1}]$afc0cc478$::jsonb, 5, $a3fe94e09$written$a3fe94e09$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($af29d6cd2$a6d0a0df-bad8-44a0-b97d-49d6a0d2b3bc$af29d6cd2$::uuid, $ac7e0ac32$**Database constraints** (integrity constraints) are rules declared in the schema that every legal database state must satisfy. The DBMS checks them on every INSERT, UPDATE and DELETE and rejects (or repairs) operations that violate them, so wrong data never enters.

| Constraint | Rule | How it protects integrity | Example |
|---|---|---|---|
| **Domain** (type, CHECK) | value must come from the attribute's domain / satisfy a condition | no out-of-range or wrongly typed values | `age INT CHECK (age BETWEEN 17 AND 30)` |
| **NOT NULL** | value must be present | mandatory facts are never missing | `name VARCHAR(40) NOT NULL` |
| **Key: PRIMARY KEY / UNIQUE** | no two rows with the same key value | each real-world object stored once | `roll CHAR(8) PRIMARY KEY`, `email … UNIQUE` |
| **Entity integrity** | primary key never NULL | every row can be identified | implied by PRIMARY KEY |
| **Referential integrity (FOREIGN KEY)** | FK value must match an existing PK value or be NULL | no orphan rows; joins stay correct | `dept_id REFERENCES Dept(dept_id) ON DELETE CASCADE` |
| **DEFAULT** | value used when none is supplied | fills missing values sensibly | `status VARCHAR(10) DEFAULT 'Active'` |

> **Example:** inserting Student('S9', 'Ravi', age 45, dept 'D7') is rejected twice: age fails the CHECK, and D7 does not exist in Dept (referential integrity).

**Role of DEFAULT in minimizing NULLs**: when an INSERT omits a column, the DBMS stores the declared default instead of NULL, e.g. `join_date DATE DEFAULT CURRENT_DATE`, `fine DECIMAL(6,2) DEFAULT 0`. Rows therefore get meaningful values (0 fine, today's date) rather than "unknown", so arithmetic, comparisons and aggregates behave predictably. (DEFAULT does not stop an explicit NULL; combine it with NOT NULL for that.)$ac7e0ac32$, $a05b76305$Name each constraint with a one-line SQL example; examiners expect domain, key, entity and referential integrity at minimum, then a separate sentence answering the DEFAULT part.$a05b76305$, $ab8d6fd8f$[{"point": "Definition of constraints and their purpose", "marks": 0.5}, {"point": "Domain/NOT NULL/CHECK, key, entity and referential constraints with examples", "marks": 1.5}, {"point": "Role of DEFAULT in reducing NULLs", "marks": 0.5}]$ab8d6fd8f$::jsonb, 2.5, $a61438fad$adapted$a61438fad$, $ad07beb4b$mid26-7$ad07beb4b$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a10280b8c$737acb6d-a305-4a6e-a6f5-0cbc6c6dd968$a10280b8c$::uuid, $aa9915605$Take STUDENT(roll, email, name, dept\_id) and DEPARTMENT(dept\_id, dname).

| Key | Meaning | Example |
|---|---|---|
| **Super key** | any set of attributes that uniquely identifies a tuple | {roll}, {roll, name}, {email, dept\_id} |
| **Candidate key** | a *minimal* super key (no proper subset is a super key) | {roll}, {email} |
| **Primary key** | the candidate key chosen to identify tuples; unique and NOT NULL | <u>roll</u> |
| **Alternate key** | candidate keys not chosen as primary (declared UNIQUE) | email |
| **Composite key** | a key made of two or more attributes | ENROLL(<u>roll, course\_id</u>) |
| **Foreign key** | attribute(s) referring to the primary key of another (or the same) relation | STUDENT.dept\_id → DEPARTMENT.dept\_id |

**Significance of the foreign key**: it implements relationships between tables and enforces **referential integrity**: STUDENT.dept\_id must match an existing DEPARTMENT.dept\_id (or be NULL). Inserting a student with dept\_id = 'D9' when D9 does not exist is rejected, and deleting a department that still has students is rejected or handled by ON DELETE CASCADE / SET NULL. So there are no orphan students, and joins on dept\_id give correct results.

**Why a primary key cannot be NULL (entity integrity)**: the primary key is the only means of identifying a tuple. NULL means "unknown", and two NULLs cannot be compared as equal or unequal, so a tuple with a NULL key could not be distinguished from others, located, or referenced by a foreign key.$aa9915605$, $a0890ec13$Show the chain super key ⊇ candidate key → primary / alternate key on one schema, and use the term "entity integrity" for the NULL rule.$a0890ec13$, $a1b05fdfc$[{"point": "Types of keys explained with examples", "marks": 1}, {"point": "Significance of foreign key (referential integrity) with example", "marks": 0.75}, {"point": "Why primary key cannot be NULL (entity integrity)", "marks": 0.75}]$a1b05fdfc$::jsonb, 2.5, $aee7d5e90$written$aee7d5e90$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a73a910fa$4b3791c1-6685-4354-91db-9a9333179fcc$a73a910fa$::uuid, $a8c942691$**Entities and attributes**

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

**Constraints shown**: key attributes underlined; Start\_date belongs to MANAGES (it describes the management, not the employee or department); Hours belongs to WORKS\_ON (it depends on the employee–project pair); SUPERVISION carries role names *supervisor* and *supervisee*; DEPENDENT is existence-dependent on EMPLOYEE (double rectangle and double diamond).$a8c942691$, $afdb9ecff$This is Elmasri's COMPANY schema. Examiners check: Locations multivalued, DEPENDENT weak with partial key, recursive SUPERVISION with role names, and Start\_date / Hours on the relationships.$afdb9ecff$, $a4b54dbed$[{"point": "Entities with attributes, keys and multivalued Locations", "marks": 1}, {"point": "DEPENDENT as weak entity with identifying relationship and partial key", "marks": 1}, {"point": "WORKS_FOR, MANAGES, CONTROLS, WORKS_ON with cardinality and participation", "marks": 1.5}, {"point": "Recursive SUPERVISION with roles; Start_date and Hours as relationship attributes", "marks": 1.5}]$a4b54dbed$::jsonb, 5, $a23657b4d$written$a23657b4d$, null)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($ae1c300ad$1c844448-3ea5-48c4-a815-f03f9b78f553$ae1c300ad$::uuid, $ad6b709e3$An ordinary (inner) join r ⋈ s keeps only tuples that have a matching partner, so information about unmatched tuples is lost. The **outer join** is an extended relational-algebra operation that keeps the matching tuples **plus** the unmatched ones, padded with **NULL**s.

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

Use: listing all employees even without a department, or all departments even without employees (SQL: LEFT / RIGHT / FULL OUTER JOIN).$ad6b709e3$, $a5f40fa7c$A two-row example with all three results is the quickest way to full marks; mention NULL padding and that it avoids loss of information.$a5f40fa7c$, $a0cddf222$[{"point": "Definition and purpose (no loss of unmatched tuples, NULL padding)", "marks": 0.75}, {"point": "Left, right and full outer join", "marks": 0.75}, {"point": "Worked example / expression using basic operations", "marks": 1}]$a0cddf222$::jsonb, 2.5, $a010f3bba$adapted$a010f3bba$, $a85277f53$mid23a-5c$a85277f53$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a821e3848$24cbc1d6-ce33-4b09-950e-a3418e91f20b$a821e3848$::uuid, $ade3dc920$Both are early **record-based, navigational** data models in which records are linked by physical pointers (before the relational model).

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

Both are fast for predefined access paths but hard to restructure; they were replaced by the relational model, which links tables by values and is queried declaratively with SQL.$ade3dc920$, $afed64f8a$The key difference is one parent (tree) versus many owners (graph), and hence how M:N relationships are handled; a small sketch of each scores well.$afed64f8a$, $aa3f0ca9a$[{"point": "Hierarchical model: tree structure, one parent, access path", "marks": 0.75}, {"point": "Network model: graph of owner-member sets, many owners", "marks": 0.75}, {"point": "Comparison (M:N, redundancy, flexibility, examples)", "marks": 1}]$aa3f0ca9a$::jsonb, 2.5, $a37c7d508$adapted$a37c7d508$, $a78f4920e$mid26-4$a78f4920e$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
insert into public.question_answers (question_id, answer_md, tips_md, rubric, marks, origin, source_ref) values ($a0204157e$e3dccba0-0605-49bc-a15a-e9c697e258ab$a0204157e$::uuid, $abbb3a082$An **attribute** is a property that describes an entity (or a relationship). Each attribute has a **domain** (value set), e.g. age ∈ integers 17–30. In a Chen ER diagram it is drawn as an **ellipse** joined to its entity set.

**Types of attributes**

- **Simple vs composite**: a simple attribute cannot be divided (roll, age); a composite attribute has sub-parts with their own meaning: name → first\_name, last\_name; address → street, city, pin. Drawn as an ellipse with its component ellipses.
- **Single-valued vs multivalued**: one value per entity (dob) versus several values (phone\_numbers, a student's hobbies). Multivalued = **double ellipse**.
- **Stored vs derived**: a derived attribute is computed from others: age from dob, number\_of\_employees by counting. Derived = **dashed ellipse**.
- **Key attribute**: uniquely identifies an entity (roll); its name is **underlined**. A weak entity's **partial key (discriminator)** has a dashed underline.
- **Descriptive attribute of a relationship**: grade on ENROLLS, hours on WORKS\_ON.
- **NULL-valued**: an attribute may be NULL when the value does not apply or is unknown (apartment\_no).

![Attribute types: key (underlined), simple, composite (name), multivalued (double ellipse), derived (dashed)](https://res.cloudinary.com/y5uz1na7/image/upload/v1796679468/focus_fox/pyq_answers/dbms/rmid24-1d-87bff173a0.png)

*Attribute types: key (underlined), simple, composite (name), multivalued (double ellipse), derived (dashed)*

**In tables**: composite attributes are flattened into their components, a multivalued attribute becomes a separate table (entity key + value), and derived attributes are usually not stored.$abbb3a082$, $ab8b4a97a$List the types in pairs with one example and the ER symbol for each; the symbols (double ellipse, dashed ellipse, underline) are what examiners look for.$ab8b4a97a$, $a0bb459c6$[{"point": "Definition of attribute and domain", "marks": 0.5}, {"point": "Simple/composite, single/multivalued, stored/derived, key with examples", "marks": 1.5}, {"point": "ER notation (diagram) / mapping remarks", "marks": 0.5}]$a0bb459c6$::jsonb, 2.5, $a9a5591f3$adapted$a9a5591f3$, $aa3fb50ec$rmid24-1d$aa3fb50ec$)
  on conflict (question_id) do update set answer_md = excluded.answer_md, tips_md = excluded.tips_md, rubric = excluded.rubric, marks = excluded.marks, origin = excluded.origin, source_ref = excluded.source_ref;
delete from public.answer_images where question_id in ('f281b919-03e2-4be3-b5f6-e411be066d2a', '2c3bb88e-a8fc-4eca-a385-f273b9cf7e07', '0f57dc0f-33fc-4c77-978c-eff7f25f1086', '2633b1de-63a1-4716-8e8a-0c14a5570fbd', '1e0d182d-df6f-47e1-8896-119d7d6b4987', '884ef19b-385e-4926-870c-b305fb0fad8a', '58768f98-4bd4-4ae4-bb61-db49b1cf6a88', '042ee80b-27ae-4061-a56c-d7980e7089fe', '27760b42-0dc2-47b8-ab1e-735cfa277b27', '7ac68c4c-9e04-4004-9124-296f54fbca2d', 'c058ae26-8356-4da0-87ad-df9228ddfecc', 'b3acb58d-3bc7-4042-948b-d8d2a5088454', '949a85d3-1b4d-4d86-bb81-3bfa8466f871', '0478be89-c78f-4177-83ff-8bfdf876fbde', '31da556e-6a84-4f10-a87a-d5594dd62a95', '13a6ceb6-b255-4c82-9694-0841d516f18a', '145cfc80-7b9f-4d48-8d65-6a30c88ea516', '7eac848e-565b-4109-960e-b3b373511d44', 'db88ea30-7e6c-4231-9b80-428b9bc64433', '0285884c-e7cf-47cc-82e7-a3c2c1e9886e', '861f2ce3-f7ae-4bf1-9a8e-f24b50a59bc1', '698511d4-0d3b-4fba-98ee-0bb6863e5832', 'e7996481-1977-4e4e-b0ce-9faa66294f5f', 'bd87e946-d430-4d7e-a5fe-318f4dfb744d', 'a45b9495-a1f1-4ff9-96b5-5d56449c087a', '60f1c7f4-032b-476d-9643-04fbc1497ebb', '15f43f50-322d-4a77-997c-aee3d971653f', '96075df1-ae59-4711-9fca-627af09db1e1', '6235c99f-ab3a-44ad-a58e-746a685179be', '6e46dcbd-dfbb-4737-b740-93ecd63a6278', '5385e4f5-de2e-4854-8c7d-1526f6a9d135', '795d63b6-3bb1-45ec-bf32-c982a1afb8cc', 'e1703584-11f5-4257-8726-fb4c0e45eca1', 'f7856d91-564e-4771-8e09-b59b1c9bfd5c', 'c23dfcd9-a216-477f-ab7b-76d84839f0c4', '61f65f51-1d9f-48d8-bfd8-fe3d96237974', 'd4730852-ea72-433d-bddb-51f7172c6302', 'd445a668-23cf-452b-abd6-50caadc2005a', 'bf4e18e6-0950-4eb4-bc0b-be1ba963bfd8', 'cdd66e39-eb47-434c-8bfd-bed5723c64dd', '3cf7483c-096d-4575-808b-2087152c2652', '9473b846-f4f5-44a7-b001-2340b2f35774', 'cb99ef5f-92f6-4919-9188-e034c8b73d4a', '88783c05-e8da-4852-a90a-ea65a4b0f266', 'ce85c7ec-3dc3-489e-857c-8736f7cd62b4', '6f518db9-03b0-4499-afbe-c88723de64cd', '6f5e3592-7887-4c7f-ad0c-eb35ecbe710b', '0981e4af-c3ff-402b-988e-9620081addc2', '3ffa430a-d9a3-41e5-8d32-2636fb752b09', '7ae02118-bb38-4cef-b19e-990d18e76b5a', '6e83805e-207b-433e-b6df-7e76fe0c9466', 'c17c4c53-b4d7-45d9-86a6-1fbf5d42bc64', '67a85a02-e432-4561-8eb4-6472a653fdf9', 'e14a578f-cf67-4ecf-a0a1-4fd2cf927a87', 'b6174ef6-4678-4426-8df5-3bc628051d5a', 'c8d36302-70d8-4eb3-9140-618176223e72', 'cc4ac40c-03bc-48e0-bba6-939febddfca0', 'dcdcb368-5c2a-4191-8dd9-aa74aebbc53b', '6b29f04f-90f1-4138-a325-800a639ec935', 'def2198f-ea78-4ec1-8ee6-08269c0a730f', '239c66c6-0a29-4e20-bfbc-1d875a017d85', '57b65cd8-6e52-4124-90c8-3285dcf1655a', '48f841fa-e8f0-484a-9270-1507d5b0d761', 'c4746e3b-9d71-4d36-967f-0f8f4da1d8f5', '84f1cf48-6e5d-45a3-a40a-88dc95013d90', 'c118be43-aa16-43aa-8629-ade07dcfad8d', 'e6f3a752-7215-4cf5-b42d-a88519f04da1', '81776ce2-6744-457e-bcaa-6a7d27c425d7', '97b371d9-3f41-4223-b8e7-807a2c20e526', '90fd604c-51bd-4440-8e24-94572a2027c3', 'b70e4527-ba28-4505-b4a8-f2bce22e1a14', 'c076e94c-a86b-4ae0-bbe1-1e8a99c97be0', '8f5ed258-a074-465f-a592-1649aa287467', 'f5f255f2-4455-49b2-bebc-edf9d18cc787', '4d37ded5-a848-44ed-82ff-70c51661ecb9', 'b4f2eec4-49af-4cdf-a00f-8499a138d52d', 'ac1f6875-9dff-4ffc-9300-414e33807be8', 'ce6ec308-ef18-4a46-b576-37773eee1608', '07b9d3e8-a506-47d0-ba4f-cc6e7ea50d44', '56daaa2a-10c2-4aef-a27e-a5c5a37b5623', '18a79700-3d08-4786-90d3-397adc869210', 'd9ae0856-2434-4223-8f44-e525bec6a8bd', 'c46d464d-6241-4d2e-864d-ede515e1cb0a', 'f04515e9-f0ad-42bd-be2f-1f05bd7efcd2', '47779282-16f3-4326-9769-9f953a90d81a', 'dd45ac00-43d2-4b40-8de9-228cd7d7d1a8', '11a9c315-adcc-403c-987b-11017c025c5e', '496a791a-c39c-489b-b87b-9f81d874490a', '5a26a264-4410-4cf7-b251-119903a3e01a', 'f3948198-ad40-4cf7-8167-2ff5583e23b2', '4066ac23-d640-461b-a541-65eaef91e7c6', '1c37b225-7d75-4b33-bc99-4a950024cca8', '97f7cbde-e89a-4b43-bda1-36aa5901ffdd', '89080872-d8fa-4120-87ee-4650f9c037e9', '407e895b-d1cd-4ee5-b10f-677ea3333ee8', '942f30b9-66b4-400e-b757-f5b7ae528e74', '88d74cde-03ba-4bb2-aec4-c0f295c3717e', '9a4d4228-9a20-4cc9-8ea9-ab66e273b750', '9668ea7a-0b89-4a8b-8f5f-f0249db684fd', 'd76b3c10-4d5d-4cce-a76c-bdeccd7d09d1', '3d1e88b9-510a-442f-b4ba-ef07f7d8b275', '0822b691-3b89-43c7-b133-175f2b81246b', '6d2f5df7-53b2-489c-bcd8-69d60241adde', 'ac81f392-a5c3-471b-b0d8-aac0180dbe48', '5e51d078-54aa-4abb-9d96-9a77d0c6f0c4', 'd1dbbe7c-dc8a-47ec-a7ee-51108374878a', 'e485ab11-7c0d-40a6-9d3f-cee6ca372645', '4256141b-7037-4a7c-b0e8-724b9699346c', 'ba8d52dd-d490-468b-856f-bfedd2e210a8', '89127754-ce59-4e28-9e24-d43c63a5cc31', 'b90981ca-82bc-4fa3-a606-2b403243e52a', '6c34170e-93ef-4f4e-bb2d-d689441ace09', 'f8328998-22d1-4a4c-83de-78e092c91a8e', '7f6320d9-37d2-4288-9c30-f39e0db49869', '9891c57c-d5c9-4487-983e-7a2bcbdebc0b', '8c05709c-73f8-407a-b802-8e464c9cd1dc', '5288619a-a419-429e-a9fc-7843f37be19d', 'd7f4e7d5-8d07-4440-a2d8-6fc32adcf637', 'a95b60fe-05c3-43df-859f-bbe0c14a771a', '49a4d367-b907-4616-baf0-697d7b4f51d0', 'f9c96f63-ad28-4308-b8dd-b946434b2554', '0b718dfa-b299-417a-ad48-2c809e6a78df', 'c5f998e1-b858-4fa1-9c98-08649a718778', '8a9d2684-1397-4e02-a0b2-aed86ec83ef0', 'b2253299-98bf-4842-b70c-a2f476330a40', '8fb81859-c525-42ff-9eca-613e58ce482a', '34fcdbad-cb2a-4ff5-94b4-b6b895835af9', '43b98407-4a15-45b8-876b-11d0ffd245ce', 'c8e42002-d918-4727-ba24-9a8ee77d0a74', '2c94a164-35f7-4f0c-9ef1-307166e0b606', 'bb0e3e54-2577-4368-ae77-c8f234d8d135', 'd6e5049f-0de1-4846-856f-14273c520583', '1522ac08-43ed-47d1-ab79-629a1c53fc63', 'bd8677bb-80b8-444f-bdb1-46ad715b3d78', 'e34c8f76-f974-4df0-bf97-4da911940d58', 'e2604d7f-66c3-4c6e-8d45-5736561f1f63', '8078292c-014a-45aa-bc18-8d4f62809548', '22bcf472-d451-4827-a620-46d78f8d520a', 'c7248258-8a89-4dd4-adb7-832f9d3860e1', '5217d6a4-61c1-4bc0-8917-5d7c322cb58d', 'aa578f4e-3624-428b-a347-a4b6198c1beb', '1352ada0-c93c-4756-9910-6999653183d8', '188c4213-b4be-4c04-9b4a-d85ded6e9cda', '59a2a57f-f87d-4229-8121-c7b297e69f08', '39182e98-9379-4968-9dd4-bef238116a08', '7bd93955-1ae7-4b25-84a1-696a78df35d5', '0f4f2387-634b-451b-82ab-e0a31a57ce43', '7538ee50-b85f-4e99-8e69-85ed8dc0d640', 'be126fdf-cf43-4772-8fe1-89439bd7ad0a', '975df5e4-d938-43f8-a31d-b02228a405ff', '7c578b79-36e2-47e7-9d25-96a0345866cd', '3e8c5b08-76de-4a00-be12-c98d66d7841d', '66714f54-4f12-4dee-80c4-b466e24e829c', '3e16a37c-f2fa-405e-aee9-cbce5ffe5ccf', '27b98f04-cdec-4dc1-9307-e9ccef73baa5', 'dfa78294-0ba1-41ce-ae1c-5f3f38e13c30', '65f14658-a945-4d96-9f33-6d445f007dce', '78cf896b-8ada-4b34-816c-5e56da3051d7', 'fc8e9e13-0b01-4ac3-b4ba-9289ad075030', '6789d6e1-0ab0-4028-ad7e-d46a37d7fec0', '3064bd57-d2fa-40bc-a9ee-60a01b129b42', '0bbf590c-205f-45d3-89d2-491fdd7c88ed', 'e2463e69-08db-46ca-bbe6-464e20d5ee90', '2f249148-78b6-42be-a58f-0fd851990be6', 'fa445058-be50-4505-b5dd-de1151c81be3', 'e39a4252-bba2-4885-ae2b-5b9e0faa3abb', '34b7189c-5b74-4ea7-93d5-82f2c9aaed3f', '3d27d3b1-921e-4a09-8b13-116d1d1bd589', '2fd84a9d-f45c-4538-83c6-eb81671472ae', '53a9bc33-16ac-4155-b3dc-2f6af8a01a7d', '9dbdc457-f830-4178-a3bd-765988c108a2', '3db22942-a00f-448d-92a6-d953540ccad5', '0b79ef7b-369e-4927-8933-d785449db79c', '9c5bd339-2c62-4703-86de-642987e18f49', 'd0dbe158-eb05-4787-aff3-d817e49493f6', '6f1921db-add9-4663-9fb1-6c9b52fe6a5e', '92821e16-3604-4e0e-ab72-a210089da99c', '31974543-4b5e-4915-8ed7-5e52045f00c3', 'f7c25c80-da10-4045-a9d7-38a611944a5b', '2db08242-8ba6-4523-ad8b-95404b65721b', 'd547abe1-5285-4211-9537-47daeb8e9851', 'd6f37444-3518-4c27-b378-79a6edbac416', '8dc2d11a-e42a-4e3a-b963-ef9d1f271101', '9e081dfa-fc83-4575-9e77-88a0e4235735', 'aab5da48-b57d-4f3a-90b5-35ea1f6ca0bf', '748fd188-2d80-4efe-90ef-d2e05f46ab92', '71d0e49b-1723-4bcb-ad0a-6f5cd203c818', '93b7238b-6cd9-465f-885f-922d128c9d02', '0c8f657f-9094-4e9e-a90f-99fae5396434', '489e71ef-1aca-44ea-8401-5a9ca1dd3046', '3900b140-52f6-4ada-ae0d-d5171c4ce504', '18f1af1f-60ee-4fcd-8ebd-816713b6d2c7', 'b4dba911-6f00-4098-95d0-61cbe35e0c6d', '8665ced6-4c9e-4719-8cf0-d8e5e4855aa4', 'bb9bcf3c-94b2-4b01-886e-71bb8af70493', 'fbc1ff85-451c-4275-9882-4fd919a0e2d3', '0f45fc6d-4ad3-40c4-a9b1-6a0710aae792', 'c14a3de7-0dee-4264-8922-6b2911dd020e', '317b46e4-2d98-4e50-9d33-8056d74eb577', '125dade9-bd0d-41c8-8caf-d742af9eb14f', '250ec14e-28b3-4413-9fb7-328f9ffcc82e', 'eaf0d36b-7131-4dc1-9cfa-22a34819f9ba', '27fadb23-ddc7-42e9-93fa-0ac086266ea7', 'ea8886e9-34e2-4f7a-a844-36e2cf7fa5cf', '5ec30ac6-0b49-43bc-856c-1b2b555b33f4', 'd3f37633-ea6c-4172-8345-7ed464a69745', '610c022c-6069-4844-be48-8fe2b5164614', '03f2cad7-a446-40af-a3e5-093f3c526017', '0597ed16-397c-4163-891d-6877793decb6', 'd64de51f-63a2-4df6-9dc3-8ad1790ec90c', 'b9fdc42b-df6c-4295-85e5-d0bdf50cdc35', 'aab7c06f-dd6e-44e1-8802-937a56e9b28f', '8744120e-9a37-45d0-9a68-5f00ad63f6a5', 'fe708a03-bbeb-430c-a4e9-0392d88af153', '4d734e81-d3b6-44b5-8b49-0b5cadfb6585', 'e37e5b35-2376-4a9b-82d1-a3fb654af9b5', '856b0b49-54f3-4528-b287-3e32a1e7bba1', '4b1b7684-997a-44e8-b913-4639ed96b7ed', 'b55f221a-25f4-403a-9b67-3ca04e3b893a', '1929c76e-f01d-434e-9a0a-73055f00d420', '1ca30ceb-e9c4-4aab-ad93-ff2defd5a4f4', 'dd699dbe-399b-4959-99e5-058884a4b80e', '10a52f82-5e13-428e-b25e-115a8f0e7059', 'fd5b254e-04cc-4273-9a9d-e23a0cf67aa5', '45bfcf54-54f8-4ed7-8697-c4350cd500f4', '47ff87d2-1ba1-49bc-8c4a-9978b9985323', '67ac0af1-fd10-4031-a7b8-f42cd08c94b6', '8c1f0826-bb6b-43a7-95e1-bf5959345ef3', 'f1f8441c-517a-459c-8aa1-b3ea515d0578', '71864176-4cd0-4018-b4f9-fd2ea8f1b379', 'a3cb9bf4-3e4b-434b-920e-1508596dcf4b', 'f4ef315a-b4cb-4019-8d30-62f708af60ff', '643ffc15-6d32-43f5-8880-768a63491072', 'ab20f667-79ff-4b30-8eca-ab93d219235c', '73cea862-826f-4738-80a6-0f436eb2ce50', '40946435-628f-47aa-af0d-6caa978f1cdb', '4da1275b-24c9-4621-91cf-3729b7e7536b', 'ee3e1353-1d74-45b5-b58e-3a1dafb9e300', '7b457a2e-7a8c-444e-8ca1-1639f7aa472d', '92a1f9e7-29ac-4368-b1df-f7cfcae2712f', 'a0223062-07d3-4d80-8aad-7d26536ade71', 'efb269b2-b94f-44cf-9483-583d1fd09a31', '79911df7-37ef-42ea-bb4f-1e3fb42d40f5', '7c9dfcf3-9ca3-49a3-9266-a408632cb4e1', '708004ed-2d18-4ef7-8bc4-3924719b742f', '9b196266-f6b4-44e3-b174-0b0142ea1399', 'a8166ec5-37da-48e6-aec7-fa54f8a717fc', 'b7b9affb-7123-4d32-8859-8d1930fccabd', '92ee6b1b-75f4-4332-bb42-3c12a323ce9b', 'e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d', '2bee1f28-54a2-4a6b-b015-75f5179771a7', 'e602da5f-6f6d-4e74-919e-90ae0c7a4c64', '80b30200-ade0-45d4-9ac0-8e94acadf39a', '36cd6f48-bdfe-4d70-8876-a8b6e928ea8e', '707406e2-e71f-44db-9c60-66fcfae89a8b', 'fee8b238-2da9-4841-9033-c9d632518ca8', '5452ec7c-05b6-4d9c-8942-e89d1433aba4', '426278c0-0b43-4eca-819b-20979f0b6e0e', 'fc1b489a-51ac-476c-b688-589c0ac038ec', 'f92808d6-2616-4911-a840-2150b9bf7ed7', 'b3de744f-bf08-42a0-b59c-c26ff0bfedb3', '98248295-923d-4dd3-ab3f-cfb848767f37', 'b315e9f1-c9b5-40a0-86c6-9a966551b3d8', '3b1432d0-4e69-4341-ab5f-c13b9c12c6d9', 'e74e2a22-1a9d-456d-9fb0-b62b036398ab', '1b6f1191-81c1-4f24-a8f3-891d717d5f7e', '123fcf1a-c9ca-49e1-bab8-bc61dbc20dd8', '3dd1f64e-b91d-462e-8e3b-979439617ad3', 'aa562fd7-4b28-4fd3-9632-a585ebb49010', '422db765-2d65-4633-9a57-7ae5c0a24f82', 'cd6f4664-cae1-4b28-9a65-3b336791d373', 'bdb146d4-b503-4025-b01b-18399dac0a2d', 'fff0e6a3-f13a-4678-ac66-d1d15fb5622c', 'be25ee54-b639-4818-b7dc-ddc81f6540f5', '82bb8fcd-a716-440b-8066-a6450196e9d5', 'fc64f080-471a-42fc-ade5-71a1a204bac6', '806250ae-ffa1-4218-8a90-bd8cee3350d8', '4697f1f7-dec4-4764-b1d3-f68d2b597179', '4680cef8-c81e-41a6-afbd-af13e953d2b0', 'd2e06616-27b9-4f01-a435-d9d94948ac9a', '6418fe52-9f3f-4e04-8d02-622b4e86df25', '38738357-b057-4cff-8161-a606c8f0f2c9', 'd1154287-4d88-48c0-86c2-2371bb79d1f1', '877bc67b-a9fa-4e1a-a07d-3cbdcd6fe5a1', 'fd6a508d-642b-4c34-841f-c70b81d81e78', '54a48b41-f2c8-484d-a306-657436d725ee', 'd8cb96f1-3bf9-409d-a229-9ded4de41317', '8e598c4d-f525-4b1e-97e0-168b4f352e59', '585349bc-ebbd-4be3-9883-77ea7a2e7e37', '605fc019-d08d-43d5-9000-7ca0b6b5d867', '54f8d77a-30ab-4d82-9503-431ce660bbb0', '085ce091-5dd3-43b9-b134-1d29079fb7c0', '121a9726-2fc3-4edd-8df1-60b703b6daac', 'd8819e25-6bb8-483c-908c-77298ff205f3', '628e5c56-7a8e-473b-9ccd-3ae93dd1fff0', '44736e88-4d64-4b73-a1c4-3fc04b43f059', '65eb3d0c-f983-4ab9-a0ec-7eaf17e3daa1', '64f52564-e6cd-4006-871f-9b3ec102a173', 'ef57ba1c-7bbc-4dee-8bf1-aa802b687531', '80cc97eb-44f2-471f-81ab-2f8d47ad5e0b', 'f77b7050-3412-4d0a-8af0-6971d46d88e6', '6fc20ba0-3c87-4c8a-96c9-1640e08c2984', '205b4636-f67c-40ea-bbd6-c309ab28ff64', 'd84eb592-02bc-41db-a4ea-0e01f2e1ef8c', 'ed45512d-5861-4288-ae2d-9a492cb2b640', '2887f23b-db33-4b6a-8fed-9eb756763ce7', '1106e44b-58e3-4113-8e39-9484cfae25dd', '318128a3-cc06-48ad-b664-5d61e7718eee', 'c6972baa-6c53-4bb8-b491-00c79d9205af', '3adc4e7b-2c75-4c55-acdf-2d724df7266f', '3bf0cf66-68d1-48ee-8872-2c843c444ee1', '569066aa-16f5-436a-9c95-7bba3565ba3e', '56bfe369-f9ac-44c0-9d0b-81e2843f37c3', '1afb7cee-d0db-44b2-8404-07d6be9e519f', '11263ed1-0960-4ad8-bec6-9741a5247177', '7c37c423-551f-4717-a714-a68a203af8f5', 'ba6f1c68-ef2d-41a8-9525-337e7bdd26fb', '34738a2d-334c-4453-bccb-dade0ddfaf77', '8ef7a079-043f-4105-8057-36e1fa8e23ba', '8d25ae2a-bc15-497f-9730-c13243b266a5', '0380529e-1a40-455b-81e7-e22dd2910edc', 'ec88cdb8-2f13-4c96-82f7-c1055e1acc1e', '696d7f34-174f-46c7-9a78-df7f9ecc76af', '6ce06581-8222-48b7-8e63-9765ef6e700a', '1965b66f-2040-40c6-ab27-64548d2f4e18', '2b85aa28-4122-4fb9-bf37-5850d1ec3fa8', '84b36732-c63e-4024-8ba3-95fd93378fc7', '76a5217e-4cdd-4e72-82a9-27c9fb44b429', 'a6d0a0df-bad8-44a0-b97d-49d6a0d2b3bc', '737acb6d-a305-4a6e-a6f5-0cbc6c6dd968', '4b3791c1-6685-4354-91db-9a9333179fcc', '1c844448-3ea5-48c4-a815-f03f9b78f553', '24cbc1d6-ce33-4b09-950e-a3418e91f20b', 'e3dccba0-0605-49bc-a15a-e9c697e258ab');
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aea6b5911$884ef19b-385e-4926-870c-b305fb0fad8a$aea6b5911$::uuid, $a6c476c4d$focus_fox/pyq_answers/dbms/es24-5b-2bbcd1dc7d$a6c476c4d$, $ab699d28a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679379/focus_fox/pyq_answers/dbms/es24-5b-2bbcd1dc7d.png$ab699d28a$, $a6a6d9a2b$ER diagram: hospital management (double line = total participation of PATIENT in Registers)$a6a6d9a2b$, 1600, 1000, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a116f2a99$58768f98-4bd4-4ae4-bb61-db49b1cf6a88$a116f2a99$::uuid, $ade1c920f$focus_fox/pyq_answers/dbms/es25-2b-d2e4ee87ad$ade1c920f$, $a9b78b826$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679393/focus_fox/pyq_answers/dbms/es25-2b-d2e4ee87ad.png$a9b78b826$, $a00d1f3d5$Types of integrity constraints$a00d1f3d5$, 1400, 300, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2826a69c$c058ae26-8356-4da0-87ad-df9228ddfecc$a2826a69c$::uuid, $a9c76c85a$focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93$a9c76c85a$, $a93181cc6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png$a93181cc6$, $a8c1ed3d5$Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)$a8c1ed3d5$, 1600, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aaf2dc26a$b3acb58d-3bc7-4042-948b-d8d2a5088454$aaf2dc26a$::uuid, $a93292d04$focus_fox/pyq_answers/dbms/mid24-4-7b0bc7ac73$a93292d04$, $a196906e7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679440/focus_fox/pyq_answers/dbms/mid24-4-7b0bc7ac73.png$a196906e7$, $ad9c09e7d$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$ad9c09e7d$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9b0a736b$698511d4-0d3b-4fba-98ee-0bb6863e5832$a9b0a736b$::uuid, $abeadbb23$focus_fox/pyq_answers/dbms/698511d4-1$abeadbb23$, $a1b79b29e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679301/focus_fox/pyq_answers/dbms/698511d4-1.png$a1b79b29e$, $a6ead7b12$Entity set EMPLOYEE with the multivalued attribute phone_no$a6ead7b12$, 1000, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac4e79188$a45b9495-a1f1-4ff9-96b5-5d56449c087a$ac4e79188$::uuid, $a69df7e0d$focus_fox/pyq_answers/dbms/a45b9495-1$a69df7e0d$, $a87f976e4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679309/focus_fox/pyq_answers/dbms/a45b9495-1.png$a87f976e4$, $a2a988d65$Chen notation: composite attribute name, multivalued attribute phone, composite key {course_id, sec_no}$a2a988d65$, 1300, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0407b90a$60f1c7f4-032b-476d-9643-04fbc1497ebb$a0407b90a$::uuid, $a646bfa54$focus_fox/pyq_answers/dbms/rdb23-2a-cafec35f4a$a646bfa54$, $a0468b2de$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679464/focus_fox/pyq_answers/dbms/rdb23-2a-cafec35f4a.png$a0468b2de$, $a6b425764$ER diagram: organizations, annual fests, persons (Employee / Student / Staff), events and rewards. Notation: rectangle = entity (attributes listed, underlined = key, {a} = multivalued, a() = derived), double rectangle = weak entity, diamond = relationship (double diamond = identifying), double line = total participation, 1/N/M = mapping cardinality.$a6b425764$, 2000, 1663, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a64526ac5$5385e4f5-de2e-4854-8c7d-1526f6a9d135$a64526ac5$::uuid, $a45ea1124$focus_fox/pyq_answers/dbms/5385e4f5-1$a45ea1124$, $aca89c113$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679296/focus_fox/pyq_answers/dbms/5385e4f5-1.png$aca89c113$, $a39105045$After inserting 72: root (35 72), leaves (7 15 22 27) (45 56) (76 87)$a39105045$, 1100, 313, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a877e66a3$5385e4f5-de2e-4854-8c7d-1526f6a9d135$a877e66a3$::uuid, $ad61ddaa1$focus_fox/pyq_answers/dbms/5385e4f5-2$ad61ddaa1$, $af915cff6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679297/focus_fox/pyq_answers/dbms/5385e4f5-2.png$af915cff6$, $a793c6746$Final B-tree of order 5 after all insertions$a793c6746$, 1100, 313, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a39e46485$5385e4f5-de2e-4854-8c7d-1526f6a9d135$a39e46485$::uuid, $a3eab72e2$focus_fox/pyq_answers/dbms/5385e4f5-3$a3eab72e2$, $a2ef759f6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679299/focus_fox/pyq_answers/dbms/5385e4f5-3.png$a2ef759f6$, $ae85547d1$B-tree after deleting 76: the leaf merges with its sibling and 72 comes down$ae85547d1$, 1100, 313, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7211d1b5$e1703584-11f5-4257-8726-fb4c0e45eca1$a7211d1b5$::uuid, $a92a6fc5f$focus_fox/pyq_answers/dbms/e1703584-1$a92a6fc5f$, $ad45228b9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679317/focus_fox/pyq_answers/dbms/e1703584-1.png$ad45228b9$, $a621fa463$Precedence graph: edges in both directions form a cycle$a621fa463$, 1050, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a29d94fdb$d445a668-23cf-452b-abd6-50caadc2005a$a29d94fdb$::uuid, $aba08dac5$focus_fox/pyq_answers/dbms/mid25-1c-f60aca1072$aba08dac5$, $a9c125997$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679442/focus_fox/pyq_answers/dbms/mid25-1c-f60aca1072.png$a9c125997$, $af6a25d29$Recursive (unary) relationship: Employee plays two roles in Supervises$af6a25d29$, 1300, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abc9b202d$9473b846-f4f5-44a7-b001-2340b2f35774$abc9b202d$::uuid, $a8ae43609$focus_fox/pyq_answers/dbms/pred-22-d01d3584b9$a8ae43609$, $aa19e2c0e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679454/focus_fox/pyq_answers/dbms/pred-22-d01d3584b9.png$aa19e2c0e$, $ab311a9c4$A record may have only one parent in the hierarchical model but several owners in the network model.$ab311a9c4$, 1500, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a44897808$ce85c7ec-3dc3-489e-857c-8736f7cd62b4$a44897808$::uuid, $ab4898512$focus_fox/pyq_answers/dbms/es23-1c-cd4ce15490$ab4898512$, $a48bdbbeb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679366/focus_fox/pyq_answers/dbms/es23-1c-cd4ce15490.png$a48bdbbeb$, $a272e3fe7$The aggregate (EMPLOYEE–WORKS_FOR–PROJECT, dashed box) participates in REQUIRE with MACHINERY$a272e3fe7$, 1300, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a51077cc3$7ae02118-bb38-4cef-b19e-990d18e76b5a$a51077cc3$::uuid, $ae019a981$focus_fox/pyq_answers/dbms/mid19-2-7b0bc7ac73$ae019a981$, $a7494b7ab$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679414/focus_fox/pyq_answers/dbms/mid19-2-7b0bc7ac73.png$a7494b7ab$, $a6baa7b63$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$a6baa7b63$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($adf66635c$c17c4c53-b4d7-45d9-86a6-1fbf5d42bc64$adf66635c$::uuid, $ad3d880e5$focus_fox/pyq_answers/dbms/mid19-4-3092c1f751$ad3d880e5$, $ae6428141$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679416/focus_fox/pyq_answers/dbms/mid19-4-3092c1f751.png$ae6428141$, $a83298bf2$ER diagram: hospital (double line = total participation; underlined = key)$a83298bf2$, 1900, 1100, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($abc7305f3$e14a578f-cf67-4ecf-a0a1-4fd2cf927a87$abc7305f3$::uuid, $a17eaa9ed$focus_fox/pyq_answers/dbms/mid23a-1e-18406dedcb$a17eaa9ed$, $aed81b7e3$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679426/focus_fox/pyq_answers/dbms/mid23a-1e-18406dedcb.png$aed81b7e3$, $ac9b057d1$Left: disjoint specialization (an employee is salaried OR hourly). Right: overlapping (a person can be both student and employee)$ac9b057d1$, 1550, 550, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a578d337d$def2198f-ea78-4ec1-8ee6-08269c0a730f$a578d337d$::uuid, $a604c27a3$focus_fox/pyq_answers/dbms/mid20-5a-7a0134f4cc$a604c27a3$, $a5b4723b6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679418/focus_fox/pyq_answers/dbms/mid20-5a-7a0134f4cc.png$a5b4723b6$, $a2bef3578$ER diagram: university (students, courses, lecturers, cabins, subjects, salary history)$a2bef3578$, 2000, 1575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac2b70f62$48f841fa-e8f0-484a-9270-1507d5b0d761$ac2b70f62$::uuid, $addf37bcc$focus_fox/pyq_answers/dbms/es24-3a-6010bb4823$addf37bcc$, $aa7d80b95$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679374/focus_fox/pyq_answers/dbms/es24-3a-6010bb4823.png$aa7d80b95$, $a16293158$Precedence graph of schedule (a): no cycle$a16293158$, 750, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7ebfb25f$48f841fa-e8f0-484a-9270-1507d5b0d761$a7ebfb25f$::uuid, $a28ae1378$focus_fox/pyq_answers/dbms/es24-3a-79141c7d27$a28ae1378$, $a78c8192f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679376/focus_fox/pyq_answers/dbms/es24-3a-79141c7d27.png$a78c8192f$, $a5d9b7313$Precedence graph of schedule (b): no cycle$a5d9b7313$, 900, 350, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a03b0a773$c4746e3b-9d71-4d36-967f-0f8f4da1d8f5$a03b0a773$::uuid, $a1d463cd3$focus_fox/pyq_answers/dbms/rdb22s2-11a-29b7cf61fe$a1d463cd3$, $a6b505838$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679456/focus_fox/pyq_answers/dbms/rdb22s2-11a-29b7cf61fe.png$a6b505838$, $a45844be8$Cycle T1 → T2 → T1: S is not conflict serializable$a45844be8$, 800, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a93f3ddfe$84f1cf48-6e5d-45a3-a40a-88dc95013d90$a93f3ddfe$::uuid, $a1f568a44$focus_fox/pyq_answers/dbms/rdb22s2-11b-fe6ccfc0ce$a1f568a44$, $a7062b3c7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679457/focus_fox/pyq_answers/dbms/rdb22s2-11b-fe6ccfc0ce.png$a7062b3c7$, $ad841e45a$Labelled precedence graph (all edges label 0, i.e. compulsory): cycle T1 ⇄ T3, so S is not view serializable$ad841e45a$, 1300, 525, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a72a7beb2$84f1cf48-6e5d-45a3-a40a-88dc95013d90$a72a7beb2$::uuid, $a0efa6e4f$focus_fox/pyq_answers/dbms/rdb22s2-11c-a761955847$a0efa6e4f$, $a18daf01f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679459/focus_fox/pyq_answers/dbms/rdb22s2-11c-a761955847.png$a18daf01f$, $ae5a7d10f$Wait-for graph: cycle T1 → T2 → T1 means deadlock$ae5a7d10f$, 800, 300, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8c628c08$c118be43-aa16-43aa-8629-ade07dcfad8d$a8c628c08$::uuid, $afe892965$focus_fox/pyq_answers/dbms/rdb22s3-11a-95816cb223$afe892965$, $aa5ff10ec$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679462/focus_fox/pyq_answers/dbms/rdb22s3-11a-95816cb223.png$aa5ff10ec$, $ab64a3265$(a) acyclic (T2→T4 is on Y, all other edges on X): conflict serializable, serial order T2 → T3 → T1 → T4$ab64a3265$, 1225, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2907971c$c118be43-aa16-43aa-8629-ade07dcfad8d$a2907971c$::uuid, $abe7ca1ad$focus_fox/pyq_answers/dbms/rdb22s3-11a-44db21bcfe$abe7ca1ad$, $af7e29ed5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679460/focus_fox/pyq_answers/dbms/rdb22s3-11a-44db21bcfe.png$af7e29ed5$, $a283f2ef4$(b) acyclic: conflict serializable (hence view serializable), order T1 → T2 → T3$a283f2ef4$, 800, 475, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad1a8aade$97b371d9-3f41-4223-b8e7-807a2c20e526$ad1a8aade$::uuid, $a69f0b16a$focus_fox/pyq_answers/dbms/97b371d9-1$a69f0b16a$, $a1f65531e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679308/focus_fox/pyq_answers/dbms/97b371d9-1.png$a1f65531e$, $ae01ac336$Primary (sparse) index on the ordering key roll, and secondary (dense) index on the non-ordering field name$ae01ac336$, 1300, 563, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a47193c37$b70e4527-ba28-4505-b4a8-f2bce22e1a14$a47193c37$::uuid, $acecc7785$focus_fox/pyq_answers/dbms/b70e4527-1$acecc7785$, $a2a86d971$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679313/focus_fox/pyq_answers/dbms/b70e4527-1.png$a2a86d971$, $a85f416f1$Final B+ tree of order 3 (height 3); dashed arrows = leaf chain$a85f416f1$, 1100, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ae2ec8f31$8f5ed258-a074-465f-a592-1649aa287467$ae2ec8f31$::uuid, $ae9055f40$focus_fox/pyq_answers/dbms/8f5ed258-1$ae9055f40$, $ad469ee07$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679306/focus_fox/pyq_answers/dbms/8f5ed258-1.png$ad469ee07$, $a7aea33b4$Final B+ tree of order 4 (height 2); dashed arrows = leaf chain$a7aea33b4$, 1225, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ade23fb31$0822b691-3b89-43c7-b133-175f2b81246b$ade23fb31$::uuid, $a1e253241$focus_fox/pyq_answers/dbms/0822b691-1$a1e253241$, $ad1216f95$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679290/focus_fox/pyq_answers/dbms/0822b691-1.png$ad1216f95$, $aa62aac70$ER diagram of the company database: Chen notation, double line = total participation, double rectangle / double diamond = weak entity / identifying relationship, dashed underline = partial key, {} = multivalued$aa62aac70$, 1500, 1300, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a42dc215c$6d2f5df7-53b2-489c-bcd8-69d60241adde$a42dc215c$::uuid, $a8f3a83a7$focus_fox/pyq_answers/dbms/6d2f5df7-1$a8f3a83a7$, $a54a68183$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679303/focus_fox/pyq_answers/dbms/6d2f5df7-1.png$a54a68183$, $aefa9b1eb$ER diagram for institutions, cultural events, sessions, awards and persons (Employee / Student / Staff). Entity boxes list attributes, underlined = key, dashed underline = partial key, double rectangle / double diamond = weak entity / identifying relationship, double line = total participation$aefa9b1eb$, 1675, 1500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a74d8bdea$ac81f392-a5c3-471b-b0d8-aac0180dbe48$a74d8bdea$::uuid, $ad21d7158$focus_fox/pyq_answers/dbms/ac81f392-1$ad21d7158$, $aa93ccc70$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679311/focus_fox/pyq_answers/dbms/ac81f392-1.png$aa93ccc70$, $a1d264d45$ER diagram of the flight database: Chen notation, entity boxes list attributes, underlined = key, double line = total participation$a1d264d45$, 1400, 1125, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7badaf04$8c05709c-73f8-407a-b802-8e464c9cd1dc$a7badaf04$::uuid, $a51106d8e$focus_fox/pyq_answers/dbms/es24-6a-46f830345c$a51106d8e$, $a0b940f45$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679381/focus_fox/pyq_answers/dbms/es24-6a-46f830345c.png$a0b940f45$, $acdfe4ead$Three-level index, fan-out 64$acdfe4ead$, 1300, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8e2cfb93$2c94a164-35f7-4f0c-9ef1-307166e0b606$a8e2cfb93$::uuid, $aa76c0fa6$focus_fox/pyq_answers/dbms/ea22-2a-286060b994$aa76c0fa6$, $a42a01f6b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679323/focus_fox/pyq_answers/dbms/ea22-2a-286060b994.png$a42a01f6b$, $a53737c93$Main responsibilities of the DBA$a53737c93$, 1300, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab76868ff$d6e5049f-0de1-4846-856f-14273c520583$ab76868ff$::uuid, $a50540ea9$focus_fox/pyq_answers/dbms/ea22-2b-22785529c7$a50540ea9$, $abc7c3e77$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679324/focus_fox/pyq_answers/dbms/ea22-2b-22785529c7.png$abc7c3e77$, $afd20c676$Recursive 1:N relationship SUPERVISES on EMPLOYEE with role names (arrow towards the supervisor role)$afd20c676$, 1175, 513, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac5aba823$22bcf472-d451-4827-a620-46d78f8d520a$ac5aba823$::uuid, $afe8e03ca$focus_fox/pyq_answers/dbms/ea22-3b-8a363719f8$afe8e03ca$, $acecd24dd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679326/focus_fox/pyq_answers/dbms/ea22-3b-8a363719f8.png$acecd24dd$, $a344c5605$Music database: double lines = total participation; PLAYBACK is a weak entity identified by TRACK (partial key played_at, dashed underline)$a344c5605$, 1775, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2a3bdae7$0f4f2387-634b-451b-82ab-e0a31a57ce43$a2a3bdae7$::uuid, $a6b623ec2$focus_fox/pyq_answers/dbms/ea22-5a-b3b3989580$a6b623ec2$, $a87bdd052$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679328/focus_fox/pyq_answers/dbms/ea22-5a-b3b3989580.png$a87bdd052$, $a271ad819$Number of locks held under 2PL$a271ad819$, 1050, 400, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($adb0206dc$78cf896b-8ada-4b34-816c-5e56da3051d7$adb0206dc$::uuid, $a73d29348$focus_fox/pyq_answers/dbms/ea24-6b-a094849ad7$a73d29348$, $a6d8c9d90$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679350/focus_fox/pyq_answers/dbms/ea24-6b-a094849ad7.png$a6d8c9d90$, $a43a5c332$After inserting 10, 3, 8, 20: one leaf (= root) holding the maximum 4 keys$a43a5c332$, 500, 325, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8d763bca$78cf896b-8ada-4b34-816c-5e56da3051d7$a8d763bca$::uuid, $a5f8309f0$focus_fox/pyq_answers/dbms/ea24-6b-82f67fe211$a5f8309f0$, $a192effc4$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679349/focus_fox/pyq_answers/dbms/ea24-6b-82f67fe211.png$a192effc4$, $a84d1ed17$Insert 30: leaf (3,8,10,20,30) overflows, split 3 | 2 (left-biased), 20 copied up to a new root$a84d1ed17$, 535, 325, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac18273e0$78cf896b-8ada-4b34-816c-5e56da3051d7$ac18273e0$::uuid, $a1e71b1ff$focus_fox/pyq_answers/dbms/ea24-6b-df3e52c0dd$a1e71b1ff$, $a4b130d1e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679352/focus_fox/pyq_answers/dbms/ea24-6b-df3e52c0dd.png$a4b130d1e$, $a87ec7f3a$Insert 5: leaf (3,5,8,10,15) overflows, split (3,5,8) | (10,15), 10 copied up$a87ec7f3a$, 820, 325, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9236b959$78cf896b-8ada-4b34-816c-5e56da3051d7$a9236b959$::uuid, $ad75eb257$focus_fox/pyq_answers/dbms/ea24-6b-e934ae379a$ad75eb257$, $a5b57ef97$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679354/focus_fox/pyq_answers/dbms/ea24-6b-e934ae379a.png$a5b57ef97$, $ac608afff$Insert 11: leaf (10,11,12,13,15) overflows, split (10,11,12) | (13,15), 13 copied up. Final B+ tree$ac608afff$, 1180, 325, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a735c589d$e2463e69-08db-46ca-bbe6-464e20d5ee90$a735c589d$::uuid, $adbcad030$focus_fox/pyq_answers/dbms/ea22-8a-a1a9600602$adbcad030$, $a175e925f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679330/focus_fox/pyq_answers/dbms/ea22-8a-a1a9600602.png$a175e925f$, $acaf334ad$Precedence graph of S: every edge goes Ti → Tj with i < j, so there is no cycle$acaf334ad$, 1000, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a87a9153a$fa445058-be50-4505-b5dd-de1151c81be3$a87a9153a$::uuid, $ae8765533$focus_fox/pyq_answers/dbms/fa445058-1$ae8765533$, $aa6675a8b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679412/focus_fox/pyq_answers/dbms/fa445058-1.png$aa6675a8b$, $ae776a56e$Real-estate ER diagram: double line = total participation; d = disjoint specialization$ae776a56e$, 1350, 975, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a77bb4c19$e39a4252-bba2-4885-ae2b-5b9e0faa3abb$a77bb4c19$::uuid, $af66ed078$focus_fox/pyq_answers/dbms/e39a4252-1$af66ed078$, $a029ed2bf$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679319/focus_fox/pyq_answers/dbms/e39a4252-1.png$a029ed2bf$, $a6f52c211$University ER diagram: relationships, cardinalities and participation (double line = total)$a6f52c211$, 1300, 1113, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1034e3df$e39a4252-bba2-4885-ae2b-5b9e0faa3abb$a1034e3df$::uuid, $a56afd470$focus_fox/pyq_answers/dbms/e39a4252-2$a56afd470$, $a147736e6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679321/focus_fox/pyq_answers/dbms/e39a4252-2.png$a147736e6$, $a415db4c2$Attributes of the four entity sets (key attributes underlined)$a415db4c2$, 1300, 750, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($addc53170$748fd188-2d80-4efe-90ef-d2e05f46ab92$addc53170$::uuid, $af1445b38$focus_fox/pyq_answers/dbms/mid25-3-7b0bc7ac73$af1445b38$, $aebf5f612$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679448/focus_fox/pyq_answers/dbms/mid25-3-7b0bc7ac73.png$aebf5f612$, $a43b435a8$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$a43b435a8$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af0235ad2$489e71ef-1aca-44ea-8401-5a9ca1dd3046$af0235ad2$::uuid, $a8c0572f3$focus_fox/pyq_answers/dbms/ea23-3a-16028f67e0$a8c0572f3$, $a6ac18aba$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679332/focus_fox/pyq_answers/dbms/ea23-3a-16028f67e0.png$a6ac18aba$, $afb37c983$Transaction states (Korth): active → partially committed → committed, or → failed → aborted$afb37c983$, 1400, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($afd47f0c6$18f1af1f-60ee-4fcd-8ebd-816713b6d2c7$afd47f0c6$::uuid, $a73aadb27$focus_fox/pyq_answers/dbms/ea23-3b-79225a7044$a73aadb27$, $a59fbedcc$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679333/focus_fox/pyq_answers/dbms/ea23-3b-79225a7044.png$a59fbedcc$, $a83dfc4db$Precedence graph of S: no cycle$a83dfc4db$, 1350, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a996492d4$250ec14e-28b3-4413-9fb7-328f9ffcc82e$a996492d4$::uuid, $aa11a6ee4$focus_fox/pyq_answers/dbms/ea23-5b-2ce79023dc$aa11a6ee4$, $af60ea86a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679335/focus_fox/pyq_answers/dbms/ea23-5b-2ce79023dc.png$af60ea86a$, $a3c933e44$Student(roll, name, dept_id, dept_name) violates 3NF$a3c933e44$, 1300, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2f9aa313$eaf0d36b-7131-4dc1-9cfa-22a34819f9ba$a2f9aa313$::uuid, $abd09296c$focus_fox/pyq_answers/dbms/es23-6a-931bd4c6c1$abd09296c$, $a36386ad2$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679367/focus_fox/pyq_answers/dbms/es23-6a-931bd4c6c1.png$a36386ad2$, $a6431f90c$Wait-for graph has a cycle ⇒ deadlock$a6431f90c$, 750, 225, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a66330601$27fadb23-ddc7-42e9-93fa-0ac086266ea7$a66330601$::uuid, $ab2faf18f$focus_fox/pyq_answers/dbms/es23-6b-bc0dc5ad89$ab2faf18f$, $aaef075bb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679369/focus_fox/pyq_answers/dbms/es23-6b-bc0dc5ad89.png$aaef075bb$, $aa3f7ff13$Precedence graph: T1→T2, T2→T3, T3→T4, T1→T4 (no cycle)$aa3f7ff13$, 1300, 400, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5b700d23$ea8886e9-34e2-4f7a-a844-36e2cf7fa5cf$a5b700d23$::uuid, $ae6da437f$focus_fox/pyq_answers/dbms/ea23-6b-12d59da61f$ae6da437f$, $a15b7b4ef$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679339/focus_fox/pyq_answers/dbms/ea23-6b-12d59da61f.png$a15b7b4ef$, $a4713fedd$Car insurance ER diagram (double line = total participation, double rectangle/diamond = weak entity / identifying relationship, dashed underline = discriminator)$a4713fedd$, 1750, 1075, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8ccb19fc$5ec30ac6-0b49-43bc-856c-1b2b555b33f4$a8ccb19fc$::uuid, $ad95b02ae$focus_fox/pyq_answers/dbms/es23-7a-4acbfeadb1$ad95b02ae$, $afe6393e9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679371/focus_fox/pyq_answers/dbms/es23-7a-4acbfeadb1.png$afe6393e9$, $a947207ab$IPL ER diagram (Chen notation). Underlined = key, double oval = multivalued, dashed oval = derived, double line = total participation.$a947207ab$, 2000, 1200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2c2e5995$d3f37633-ea6c-4172-8345-7ed464a69745$a2c2e5995$::uuid, $a67ad9237$focus_fox/pyq_answers/dbms/ea23-7a-14d43efd7e$a67ad9237$, $a1aecfcc5$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679341/focus_fox/pyq_answers/dbms/ea23-7a-14d43efd7e.png$a1aecfcc5$, $a80b4ba06$B+ tree (n = 4 pointers) after inserting 2, 3, 5, 7, 11, 17, 19, 23, 29, 31$a80b4ba06$, 1600, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a42a769fe$d3f37633-ea6c-4172-8345-7ed464a69745$a42a769fe$::uuid, $a49d1bce8$focus_fox/pyq_answers/dbms/ea23-7a-cb0cd641fa$a49d1bce8$, $a990b8916$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679346/focus_fox/pyq_answers/dbms/ea23-7a-cb0cd641fa.png$a990b8916$, $aea69a8a8$After insert(9): leaf (5|7) has room, becomes (5|7|9); no split$aea69a8a8$, 1600, 450, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5f8cd255$d3f37633-ea6c-4172-8345-7ed464a69745$a5f8cd255$::uuid, $a0837c2b2$focus_fox/pyq_answers/dbms/ea23-7a-641d8bc1b9$a0837c2b2$, $aa9aebe0c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679342/focus_fox/pyq_answers/dbms/ea23-7a-641d8bc1b9.png$aa9aebe0c$, $a49c11c2f$After insert(20): leaf (19|23) becomes (19|20|23); no split$a49c11c2f$, 1600, 450, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad192f1b6$d3f37633-ea6c-4172-8345-7ed464a69745$ad192f1b6$::uuid, $a7bcbcb2e$focus_fox/pyq_answers/dbms/ea23-7a-7c6fdfaec5$a7bcbcb2e$, $a40cf0f6b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679344/focus_fox/pyq_answers/dbms/ea23-7a-7c6fdfaec5.png$a40cf0f6b$, $a1382e3c9$After delete(19): leaf keeps 2 keys (= minimum), no underflow; separator 19 in the root replaced by 20$a1382e3c9$, 1600, 450, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7d5829c3$0597ed16-397c-4163-891d-6877793decb6$a7d5829c3$::uuid, $a481cc888$focus_fox/pyq_answers/dbms/es23-8a-74b6b4ae6a$a481cc888$, $a6cea0807$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679372/focus_fox/pyq_answers/dbms/es23-8a-74b6b4ae6a.png$a6cea0807$, $a0e755cee$Final B+ tree of order 3 (left-biased splits); dashed arrows = leaf chain$a0e755cee$, 1500, 513, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0b1f7883$e37e5b35-2376-4a9b-82d1-a3fb654af9b5$a0b1f7883$::uuid, $a14f58cba$focus_fox/pyq_answers/dbms/mid23a-1b-a25aefa661$a14f58cba$, $a22f341cb$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679425/focus_fox/pyq_answers/dbms/mid23a-1b-a25aefa661.png$a22f341cb$, $a1237dd89$M:N relationship Order with a multivalued attribute cust_contact (double ellipse)$a1237dd89$, 1500, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af9cf4b97$1ca30ceb-e9c4-4aab-ad93-ff2defd5a4f4$af9cf4b97$::uuid, $a1e4a78d7$focus_fox/pyq_answers/dbms/mid23a-2a-40d15e2b86$a1e4a78d7$, $ade714e4d$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679428/focus_fox/pyq_answers/dbms/mid23a-2a-40d15e2b86.png$ade714e4d$, $a57ad8357$ER diagram: book clubs$a57ad8357$, 2050, 1250, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab27ae719$45bfcf54-54f8-4ed7-8697-c4350cd500f4$ab27ae719$::uuid, $af9c1b773$focus_fox/pyq_answers/dbms/mid23-3a-7b0bc7ac73$af9c1b773$, $a0408c918$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679420/focus_fox/pyq_answers/dbms/mid23-3a-7b0bc7ac73.png$a0408c918$, $a30c0f6d5$ANSI/SPARC three-schema architecture: two mappings give logical and physical data independence$a30c0f6d5$, 1600, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a9e10aa89$67ac0af1-fd10-4031-a7b8-f42cd08c94b6$a9e10aa89$::uuid, $a055b72a8$focus_fox/pyq_answers/dbms/mid23a-4a-f927a989e4$a055b72a8$, $a8d03e15f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679431/focus_fox/pyq_answers/dbms/mid23a-4a-f927a989e4.png$a8d03e15f$, $ada715441$EER diagram: university (attribute-defined, disjoint specialization of Staff on job_type)$ada715441$, 2200, 1750, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a26752aa8$71864176-4cd0-4018-b4f9-fd2ea8f1b379$a26752aa8$::uuid, $a87ff9000$focus_fox/pyq_answers/dbms/mid23-5a-5152802631$a87ff9000$, $af9ed1acd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679423/focus_fox/pyq_answers/dbms/mid23-5a-5152802631.png$af9ed1acd$, $a13817b0e$ER diagram: conference review database (2..4 = each paper has between 2 and 4 reviewers)$a13817b0e$, 2050, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a412e4ebc$a3cb9bf4-3e4b-434b-920e-1508596dcf4b$a412e4ebc$::uuid, $a2bcb405e$focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93$a2bcb405e$, $ad1561323$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679432/focus_fox/pyq_answers/dbms/mid23a-5a-55e3365a93.png$ad1561323$, $ad9c7673a$Specialization / generalization: Person → Employee, Student (overlapping, partial: single line); Employee → Instructor, Secretary (disjoint, total: double line)$ad9c7673a$, 1600, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6ba14e47$a8166ec5-37da-48e6-aec7-fa54f8a717fc$a6ba14e47$::uuid, $a0410f1af$focus_fox/pyq_answers/dbms/es24-3b-88286b602b$a0410f1af$, $ab769c003$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679377/focus_fox/pyq_answers/dbms/es24-3b-88286b602b.png$ab769c003$, $a439f8ecf$Two phases of a 2PL transaction$a439f8ecf$, 900, 325, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af8d80bfb$92ee6b1b-75f4-4332-bb42-3c12a323ce9b$af8d80bfb$::uuid, $a334b7ec1$focus_fox/pyq_answers/dbms/ea24-5b-4b09e607fb$a334b7ec1$, $acf1b0c48$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679348/focus_fox/pyq_answers/dbms/ea24-5b-4b09e607fb.png$acf1b0c48$, $a7489e306$Shopping-mall ER diagram (Chen notation): double oval = multi-valued, dashed oval = derived, double line = total participation in the ISA$a7489e306$, 2250, 1188, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5b94d6f8$e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d$a5b94d6f8$::uuid, $ab64e7b57$focus_fox/pyq_answers/dbms/es24-6b-9bb177e7e5$ab64e7b57$, $ab8504d7c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679384/focus_fox/pyq_answers/dbms/es24-6b-9bb177e7e5.png$ab8504d7c$, $a2a9eee2f$Hash index: key → hash function → bucket$a2a9eee2f$, 1150, 350, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5ff6af5c$e742c04e-ec9e-442f-8dfb-d7ba3b1a9d5d$a5ff6af5c$::uuid, $a54cff281$focus_fox/pyq_answers/dbms/es24-6b-971206ee23$a54cff281$, $af0b727a6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679382/focus_fox/pyq_answers/dbms/es24-6b-971206ee23.png$af0b727a6$, $ae049b989$Tree-based (B+ tree) index$ae049b989$, 1150, 350, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a6607ec23$2bee1f28-54a2-4a6b-b015-75f5179771a7$a6607ec23$::uuid, $af06f1ff3$focus_fox/pyq_answers/dbms/mid24-1a-96edd7cf5d$af06f1ff3$, $afdde4ac9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679434/focus_fox/pyq_answers/dbms/mid24-1a-96edd7cf5d.png$afdde4ac9$, $aff0721a5$Strong entity Building, weak entity Apartment (double rectangle), identifying relationship Contains (double diamond); apt_no is the discriminator (dashed underline)$aff0721a5$, 1500, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ad74227e6$36cd6f48-bdfe-4d70-8876-a8b6e928ea8e$ad74227e6$::uuid, $af0d22588$focus_fox/pyq_answers/dbms/mid24-1c-7cbab7e621$af0d22588$, $a1c8cbaaa$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679436/focus_fox/pyq_answers/dbms/mid24-1c-7cbab7e621.png$a1c8cbaaa$, $ad4943360$Descriptive attributes date and amount belong to the relationship Deposits, not to either entity$ad4943360$, 1500, 475, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a4232b927$fc1b489a-51ac-476c-b688-589c0ac038ec$a4232b927$::uuid, $a93b39983$focus_fox/pyq_answers/dbms/mid24-3a-c0f5e55eee$a93b39983$, $adfc2dea7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679438/focus_fox/pyq_answers/dbms/mid24-3a-c0f5e55eee.png$adfc2dea7$, $a7ca3d942$ER diagram: soccer league (Substitutes is a ternary relationship with Player in two roles)$a7ca3d942$, 2200, 1175, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acaccdb8e$f92808d6-2616-4911-a840-2150b9bf7ed7$acaccdb8e$::uuid, $a209c2599$focus_fox/pyq_answers/dbms/f92808d6-1$a209c2599$, $a71b2bd7b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679410/focus_fox/pyq_answers/dbms/f92808d6-1.png$a71b2bd7b$, $aeba407c0$ER diagram of the bank schema (double line = total participation; underlined = key)$aeba407c0$, 1300, 850, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a55141d02$cd6f4664-cae1-4b28-9a65-3b336791d373$a55141d02$::uuid, $a72db9cdd$focus_fox/pyq_answers/dbms/es25-2a-3fb8520670$a72db9cdd$, $ad179d49e$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679385/focus_fox/pyq_answers/dbms/es25-2a-3fb8520670.png$ad179d49e$, $a5a6d0b1b$After inserting 56: (10 23 25 34 56) overflows, median 25 moves up to a new root$a5a6d0b1b$, 900, 313, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a066684c6$cd6f4664-cae1-4b28-9a65-3b336791d373$a066684c6$::uuid, $abb6bda4b$focus_fox/pyq_answers/dbms/es25-2a-f7e1b83bd8$abb6bda4b$, $a5443b3f9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679390/focus_fox/pyq_answers/dbms/es25-2a-f7e1b83bd8.png$a5443b3f9$, $a8814ad22$After inserting 84: (34 45 56 76 84) overflows, median 56 moves up$a8814ad22$, 1000, 313, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a42451a57$cd6f4664-cae1-4b28-9a65-3b336791d373$a42451a57$::uuid, $ada225c86$focus_fox/pyq_answers/dbms/es25-2a-6a2f79b625$ada225c86$, $acfbdd053$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679387/focus_fox/pyq_answers/dbms/es25-2a-6a2f79b625.png$acfbdd053$, $a35e1d006$Final B-tree of order 5 after all insertions$a35e1d006$, 1100, 313, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a7fafed01$cd6f4664-cae1-4b28-9a65-3b336791d373$a7fafed01$::uuid, $a925037d1$focus_fox/pyq_answers/dbms/es25-2a-face1f5dbd$a925037d1$, $a72e8b68b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679392/focus_fox/pyq_answers/dbms/es25-2a-face1f5dbd.png$a72e8b68b$, $aa130d6f2$After deleting 17$aa130d6f2$, 1100, 313, 4) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acd78f7b6$cd6f4664-cae1-4b28-9a65-3b336791d373$acd78f7b6$::uuid, $a9b6bf63d$focus_fox/pyq_answers/dbms/es25-2a-8976b68263$a9b6bf63d$, $a72a19869$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679389/focus_fox/pyq_answers/dbms/es25-2a-8976b68263.png$a72a19869$, $a465e011d$After deleting 10: borrow from the right sibling, 25 comes down, 34 goes up$a465e011d$, 1100, 313, 5) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a83e16bfc$bdb146d4-b503-4025-b01b-18399dac0a2d$a83e16bfc$::uuid, $ac3e19816$focus_fox/pyq_answers/dbms/bdb146d4-1$ac3e19816$, $ab2af0eca$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679315/focus_fox/pyq_answers/dbms/bdb146d4-1.png$ab2af0eca$, $ae1b6f103$ER diagram: M:N ASSIGNED_TO with relationship attribute BILL-RATE; double line = PROJECT's total participation$ae1b6f103$, 1550, 625, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab57057b5$6418fe52-9f3f-4e04-8d02-622b4e86df25$ab57057b5$::uuid, $a03277a8f$focus_fox/pyq_answers/dbms/ea25-4b-9a6b6da3a6$a03277a8f$, $ae09c438b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679355/focus_fox/pyq_answers/dbms/ea25-4b-9a6b6da3a6.png$ae09c438b$, $a836bfde4$Transaction state diagram$a836bfde4$, 1400, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($acba36f0d$38738357-b057-4cff-8161-a606c8f0f2c9$acba36f0d$::uuid, $ace2c94b4$focus_fox/pyq_answers/dbms/es25-5a-34425464e7$ace2c94b4$, $af500d498$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679395/focus_fox/pyq_answers/dbms/es25-5a-34425464e7.png$af500d498$, $a541e5ce4$S1: edges T2→T1, T2→T3, T3→T1: no cycle$a541e5ce4$, 900, 438, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5c458874$38738357-b057-4cff-8161-a606c8f0f2c9$a5c458874$::uuid, $aadc1f75e$focus_fox/pyq_answers/dbms/es25-5a-a75c0b8148$aadc1f75e$, $a46cdc3ee$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679397/focus_fox/pyq_answers/dbms/es25-5a-a75c0b8148.png$a46cdc3ee$, $aad005e62$S2: cycle T1 → T2 → T1 (also T1 → T2 → T3 → T1)$aad005e62$, 900, 438, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af12c0138$54a48b41-f2c8-484d-a306-657436d725ee$af12c0138$::uuid, $a01208bc6$focus_fox/pyq_answers/dbms/es25-6a-8710b45d44$a01208bc6$, $a4cb03e8a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679399/focus_fox/pyq_answers/dbms/es25-6a-8710b45d44.png$a4cb03e8a$, $a9c7b911d$ER diagram of the airport database (Chen notation; double line = total participation; underlined = key)$a9c7b911d$, 1800, 1125, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa0960132$d8cb96f1-3bf9-409d-a229-9ded4de41317$aa0960132$::uuid, $a7b0a8cb3$focus_fox/pyq_answers/dbms/ea25-6a-355652532d$a7b0a8cb3$, $a4fd8e578$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679358/focus_fox/pyq_answers/dbms/ea25-6a-355652532d.png$a4fd8e578$, $a3ae2bff5$Precedence graph of S: acyclic$a3ae2bff5$, 750, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa7a521c5$585349bc-ebbd-4be3-9883-77ea7a2e7e37$aa7a521c5$::uuid, $a66deec19$focus_fox/pyq_answers/dbms/ea25-6b-6bc179fd50$a66deec19$, $a8ad3c03f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679359/focus_fox/pyq_answers/dbms/ea25-6b-6bc179fd50.png$a8ad3c03f$, $a72cbfa3a$Storage hierarchy$a72cbfa3a$, 1400, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a69471f80$54f8d77a-30ab-4d82-9503-431ce660bbb0$a69471f80$::uuid, $a1b55fabe$focus_fox/pyq_answers/dbms/mid25-1d-929ece9a17$a1b55fabe$, $ac71a1cd7$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679444/focus_fox/pyq_answers/dbms/mid25-1d-929ece9a17.png$ac71a1cd7$, $a8f51ccee$Left: two-tier (client talks to the database server through ODBC/JDBC). Right: three-tier (client → application server → database server)$a8f51ccee$, 1550, 650, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af698bac9$121a9726-2fc3-4edd-8df1-60b703b6daac$af698bac9$::uuid, $aa267e4ad$focus_fox/pyq_answers/dbms/121a9726-1$aa267e4ad$, $a37dfd902$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679292/focus_fox/pyq_answers/dbms/121a9726-1.png$a37dfd902$, $a3547ca59$Specialization of EMPLOYEE by job type (ISA triangle)$a3547ca59$, 1150, 625, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a68cb6db9$44736e88-4d64-4b73-a1c4-3fc04b43f059$a68cb6db9$::uuid, $ac407d609$focus_fox/pyq_answers/dbms/mid26-1b-7bc665ee13$ac407d609$, $aeaac2208$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679451/focus_fox/pyq_answers/dbms/mid26-1b-7bc665ee13.png$aeaac2208$, $a816d4eab$Partial (single line, 0..*) and total (double line, 1..1) participation$a816d4eab$, 1500, 300, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ab13a0e64$65eb3d0c-f983-4ab9-a0ec-7eaf17e3daa1$ab13a0e64$::uuid, $a09a41830$focus_fox/pyq_answers/dbms/mid25-2i-2b80b8574f$a09a41830$, $a9182fc45$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679446/focus_fox/pyq_answers/dbms/mid25-2i-2b80b8574f.png$a9182fc45$, $a28492e2e$ER diagram: educational institute (Child is a weak entity; child_name is its discriminator)$a28492e2e$, 1900, 1063, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a3654348a$64f52564-e6cd-4006-871f-9b3ec102a173$a3654348a$::uuid, $a98e73b0f$focus_fox/pyq_answers/dbms/rmid20-3a-97109e23f5$a98e73b0f$, $ab11fe141$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679466/focus_fox/pyq_answers/dbms/rmid20-3a-97109e23f5.png$ab11fe141$, $a5b5d57ab$ER diagram: university registrar (Course_Offering is weak, identified by Course + year, semester, sec_no)$a5b5d57ab$, 1900, 1200, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a1b11033d$ef57ba1c-7bbc-4dee-8bf1-aa802b687531$a1b11033d$::uuid, $ae00f4c63$focus_fox/pyq_answers/dbms/ef57ba1c-1$ae00f4c63$, $a1d0c213b$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679361/focus_fox/pyq_answers/dbms/ef57ba1c-1.png$a1d0c213b$, $a8cf53e99$Music items: one MUSIC_ITEM, separately priced CASSETTE and COMPACT_DISK versions, both stocked in warehouses$a8cf53e99$, 1300, 825, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($af6411ddf$ef57ba1c-7bbc-4dee-8bf1-aa802b687531$af6411ddf$::uuid, $a2c62ca62$focus_fox/pyq_answers/dbms/ef57ba1c-2$a2c62ca62$, $a4de1e85c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679364/focus_fox/pyq_answers/dbms/ef57ba1c-2.png$a4de1e85c$, $a1202f8b7$Generalization: BOOK, CASSETTE and COMPACT_DISK ISA ITEM; baskets and warehouses relate to ITEM$a1202f8b7$, 1300, 825, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a99bcb4b9$f77b7050-3412-4d0a-8af0-6971d46d88e6$a99bcb4b9$::uuid, $a44d36557$focus_fox/pyq_answers/dbms/mid25-5b-5b7401ee80$a44d36557$, $ac8cddd65$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679449/focus_fox/pyq_answers/dbms/mid25-5b-5b7401ee80.png$ac8cddd65$, $a391beaf1$Case (iii): X describes both A and B but is a key of neither: generalize into a superclass C that owns X$a391beaf1$, 1300, 500, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a2ba8c11e$d84eb592-02bc-41db-a4ea-0e01f2e1ef8c$a2ba8c11e$::uuid, $ab2c208d0$focus_fox/pyq_answers/dbms/es26-1b-1211b76ee3$ab2c208d0$, $a5603cca9$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679401/focus_fox/pyq_answers/dbms/es26-1b-1211b76ee3.png$a5603cca9$, $ada51b596$Ternary relationship TAKES (Chen notation); its key = {roll, course_id, inst_id}$ada51b596$, 1150, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a0c3a06d8$56bfe369-f9ac-44c0-9d0b-81e2843f37c3$a0c3a06d8$::uuid, $a894291a1$focus_fox/pyq_answers/dbms/es26-2a-f3f7795036$a894291a1$, $a8db167ff$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679402/focus_fox/pyq_answers/dbms/es26-2a-f3f7795036.png$a8db167ff$, $a6cfc33fb$University ERD (Chen). Double lines = total participation; SECTION is weak (double rectangle, identifying relationship SEC_OF as double diamond, discriminator sec_id + semester + year)$a6cfc33fb$, 1650, 775, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a06ad6102$8ef7a079-043f-4105-8057-36e1fa8e23ba$a06ad6102$::uuid, $aa3889a9f$focus_fox/pyq_answers/dbms/es26-5a-7c450434e6$aa3889a9f$, $a86fa7c7c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679404/focus_fox/pyq_answers/dbms/es26-5a-7c450434e6.png$a86fa7c7c$, $ae9f005a7$Basic 2PL: number of locks held over time$ae9f005a7$, 1150, 375, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a166016e3$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$a166016e3$::uuid, $af1ee00a0$focus_fox/pyq_answers/dbms/es26-6b-84f7e08872$af1ee00a0$, $a11ae1dfe$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679407/focus_fox/pyq_answers/dbms/es26-6b-84f7e08872.png$a11ae1dfe$, $a9df34185$After inserting 35 (first split)$a9df34185$, 750, 275, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aad6d43a0$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$aad6d43a0$::uuid, $a5a306322$focus_fox/pyq_answers/dbms/es26-6b-98f3bb81b2$a5a306322$, $a0b5c5bcd$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679408/focus_fox/pyq_answers/dbms/es26-6b-98f3bb81b2.png$a0b5c5bcd$, $a9d411a0d$After inserting 55 (second split)$a9d411a0d$, 1050, 275, 2) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($ac5678de0$ec88cdb8-2f13-4c96-82f7-c1055e1acc1e$ac5678de0$::uuid, $a0fcca08f$focus_fox/pyq_answers/dbms/es26-6b-4aa89ab343$a0fcca08f$, $a5f7f5a3a$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679405/focus_fox/pyq_answers/dbms/es26-6b-4aa89ab343.png$a5f7f5a3a$, $ace3ada3e$Final B+ tree of order 4 (height 2, dashed arrows = leaf chain)$ace3ada3e$, 1350, 275, 3) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($aa7ed51df$84b36732-c63e-4024-8ba3-95fd93378fc7$aa7ed51df$::uuid, $a737e50f1$focus_fox/pyq_answers/dbms/84b36732-1$a737e50f1$, $a2192c127$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679304/focus_fox/pyq_answers/dbms/84b36732-1.png$a2192c127$, $a50eba9ee$Two relationship sets between the same pair of entity sets$a50eba9ee$, 1100, 450, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a8af6a675$4b3791c1-6685-4354-91db-9a9333179fcc$a8af6a675$::uuid, $a2b796993$focus_fox/pyq_answers/dbms/4b3791c1-1$a2b796993$, $a9306590f$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679294/focus_fox/pyq_answers/dbms/4b3791c1-1.png$a9306590f$, $ac505e364$COMPANY ER diagram (Chen): double lines = total participation, DEPENDENT is weak, Locations multivalued$ac505e364$, 1400, 1250, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a5fd0fd08$24cbc1d6-ce33-4b09-950e-a3418e91f20b$a5fd0fd08$::uuid, $acea1765b$focus_fox/pyq_answers/dbms/mid26-4-b40644b97d$acea1765b$, $af86015e6$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679453/focus_fox/pyq_answers/dbms/mid26-4-b40644b97d.png$af86015e6$, $aceb84481$Tree of parent-child records, graph of owner-member sets, and flat tables linked by values$aceb84481$, 1550, 425, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
insert into public.answer_images (question_id, public_id, image_url, caption, width, height, order_index) values ($a20e7752f$e3dccba0-0605-49bc-a15a-e9c697e258ab$a20e7752f$::uuid, $a9d202e66$focus_fox/pyq_answers/dbms/rmid24-1d-87bff173a0$a9d202e66$, $a1336bf2c$https://res.cloudinary.com/y5uz1na7/image/upload/v1796679468/focus_fox/pyq_answers/dbms/rmid24-1d-87bff173a0.png$a1336bf2c$, $a39435279$Attribute types: key (underlined), simple, composite (name), multivalued (double ellipse), derived (dashed)$a39435279$, 1550, 575, 1) on conflict (question_id, public_id) do update set image_url = excluded.image_url, caption = excluded.caption, width = excluded.width, height = excluded.height, order_index = excluded.order_index;
commit;
