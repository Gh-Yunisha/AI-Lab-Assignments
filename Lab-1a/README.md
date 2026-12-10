# Lab 1a: Prolog Knowledge Bases (KB1–KB5)

## Scenario: College Environment
This lab models a **college environment** with students, subjects, study habits, and mentoring relationships using Prolog facts, rules, and queries.

---

### 1. `KB1.pl` — Simple Facts
Stores basic facts about students (`ram`, `shyam`, `hari`, `rita`, `gita`), subjects (`ai`, `dbms`), and `study`.

**Queries & Output:**
```text
?- student(X).
X = ram ;
X = shyam ;
X = hari ;
X = rita ;
X = gita.

?- study.
true.

?- subject(software).
false.
```
**Explanation:** Prolog answers `true` for facts written in the file and `false` for anything not in the file (like `subject(software)`).

---

### 2. `KB2.pl` — Rules and Chaining
Uses `:-` ("if") rules to decide who studies daily and who scores good marks.

**Queries & Output:**
```text
?- studiesDaily(rita).
true.

?- scoreGood(X).
X = gita ;
X = rita.

?- motivated(X).
X = rita.
```
**Explanation:** Since `rita` is `motivated`, the rule infers `studiesDaily(rita)` is true, which then infers `scoreGood(rita)` is true.

---

### 3. `KB3.pl` — AND (`,`) and OR (Multiple Rules)
Shows how to combine conditions:
- **AND (`,`):** `kiran` joins the team only if he both studies daily **and** is motivated.
- **OR (separate rules):** `nisha` joins the team if she is motivated **or** studies daily.

**Queries & Output:**
```text
?- joinsTeam(kiran).
false.

?- joinsTeam(nisha).
true.
```
**Explanation:** `joinsTeam(kiran)` is `false` because `studiesDaily(kiran)` is missing. `joinsTeam(nisha)` is `true` because `studiesDaily(nisha)` is true.

---

### 4. `KB4.pl` — Two-Person Relations and Variables
Connects two people using `mentors(Mentor, Student)` and uses uppercase variables (`X`, `Y`) to search for matches.

**Queries & Output:**
```text
?- mentors(nisha, X), student(X).
X = gita.

?- mentors(X, Y).
X = kiran, Y = rita ;
X = nisha, Y = gita ;
X = ram, Y = rita ;
X = gita, Y = ram.
```
**Explanation:** Prolog matches uppercase variables (`X`, `Y`) with matching facts from top to bottom, and `;` shows the next match.

---

### 5. `KB5.pl` — Variables Inside Rules
Defines a general rule `co_mentors(X, Y)` for any two mentors who mentor the same student `Z`.

**Queries & Output:**
```text
?- co_mentors(X, rita).
false.

?- co_mentors(kiran, W).
W = kiran ;
W = nisha.
```
**Explanation:** `co_mentors(X, rita)` is `false` because `rita` does not mentor anyone. `co_mentors(kiran, W)` returns `kiran` and `nisha` because both mentor `rita`.
