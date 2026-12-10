% --- Gender Facts ---
male(grandfather).
male(father).
male(uncle).
male(brother).
male(brother_in_law).
male(cousin_brother).

female(grandmother).
female(mother).
female(aunt).
female(cousin_sister).
female(me).

% --- Parent Facts ---
parent(grandfather, father).
parent(grandmother, father).
parent(grandfather, uncle).
parent(grandmother, uncle).

parent(father, me).
parent(mother, me).
parent(father, brother).
parent(mother, brother).

parent(uncle, cousin_sister).
parent(aunt, cousin_sister).
parent(uncle, cousin_brother).
parent(aunt, cousin_brother).

% --- Marriage Facts ---
married(grandfather, grandmother).
married(grandmother, grandfather).
married(father, mother).
married(mother, father).
married(uncle, aunt).
married(aunt, uncle).
married(cousin_sister, brother_in_law).
married(brother_in_law, cousin_sister).

% --- Direct & Indirect Rules ---
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% Brother-in-law: male X married to a sibling of Y
brother_in_law(X, Y) :-
    male(X),
    married(X, Spouse),
    sibling(Spouse, Y).
