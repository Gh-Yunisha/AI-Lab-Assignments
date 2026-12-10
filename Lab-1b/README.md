# Lab 1b: Family Tree, Graph Routing & Prolog Knowledge Bases

This folder consists of Prolog programs for a **family tree**, **graph search and routing**, and two scenario-based knowledge bases (**Ramayana** and **Murder on the Orient Express**).

---

## 1. `family_tree.pl` — Family Tree
Stores gender, parent, and marriage facts, and defines rules for `sibling/2`, `cousin/2`, and `brother_in_law/2`.
**Family Tree Diagram:**
```mermaid
graph TD
    GF[grandfather] --- GM[grandmother]
    GF --> F[father]
    GM --> F
    GF --> U[uncle]
    GM --> U

    F --- M[mother]
    F --> ME[me]
    M --> ME
    F --> B[brother]
    M --> B

    U --- A[aunt]
    U --> CS[cousin_sister]
    A --> CS
    U --> CB[cousin_brother]
    A --> CB

    CS --- BIL[brother_in_law]
```
**Queries & Output:**
```text
?- sibling(me, brother).
true.

?- cousin(me, X).
X = cousin_sister ;
X = cousin_brother.

?- brother_in_law(brother_in_law, cousin_brother).
true.
```
**Explanation:**
- `sibling(X, Y)` checks if `X` and `Y` share the same parent `P` and are not the same person (`X \= Y`).
- `cousin(X, Y)` checks if the parents of `X` and `Y` are siblings.
- `brother_in_law(X, Y)` checks if `X` is male and married to a sibling of `Y`.

---

## 2. `city_map.pl` — Graph Search and Routing
Models directed routes between places in Kathmandu Valley using `edge(Source, Destination)` and finds a path using the recursive `find_path(S, G)` rule.
**City Map Graph:**
```mermaid
graph LR
    thamel --> swayambhu
    thamel --> boudhanath
    thamel --> kathmandu_durbar_square
    thamel --> maharajgunj

    swayambhu --> kathmandu_durbar_square
    swayambhu --> boudhanath

    maharajgunj --> kathmandu_durbar_square
    maharajgunj --> patan

    kathmandu_durbar_square --> boudhanath
    kathmandu_durbar_square --> sankhamul
    kathmandu_durbar_square --> new_baneshwor

    boudhanath --> sankhamul
    sankhamul --> bhaktapur

    new_baneshwor --> patan
    new_baneshwor --> bhaktapur
```
**Queries & Output:**
```text
?- find_path(maharajgunj, patan).
maharajgunj-->patan
true.

?- find_path(boudhanath, bhaktapur).
boudhanath-->sankhamul-->bhaktapur
true.

?- find_path(thamel, bhaktapur).
thamel-->swayambhu-->kathmandu_durbar_square-->boudhanath-->sankhamul-->bhaktapur
true.
```
**Explanation:**
- If there is a direct `edge(S, G)`, `find_path(S, G)` prints `S-->G` and stops.
- Otherwise, it moves to a connected location `CommonVertex` and keeps searching recursively until it reaches the destination `G`.

---

## 3. `ramayam.pl` — Ramayana Scenario
Models characters and relationships (`loves/2`) between `ram`, `sita`, and `ravan`, and defines a `jealous/2` rule using negation (`\+`).

**Queries & Output:**
```text
?- loves(ram, sita).
true.

?- jealous(ravan, ram).
true.

?- jealous(ram, ravan).
false.
```
**Explanation:** `jealous(ravan, ram)` is `true` because both `ram` and `ravan` love `sita`, `sita` does not love `ravan` (`\+ loves(sita, ravan)`), and `ravan \= ram`.

---

## 4. `murder_on_orient_express.pl` — Mystery Knowledge Base
Models the characters, train, murder event, and relationships from *Murder on the Orient Express*.

**Queries & Output:**
```text
?- investigates(hercule_poirot, X).
X = samuel_ratchett.

?- works_for(X, samuel_ratchett).
X = hector_macqueen.

?- passenger(X).
X = mary_debenham ;
X = colonel_arbuthnot ;
X = princess_dragomiroff ;
X = mrs_hubbard ;
X = hector_macqueen.
```
**Explanation:** Stores facts about the detective, victim, passengers, and who works for whom so Prolog can query suspects and relationships.
