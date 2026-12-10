%Knowlege Base-5
mentors(kiran, rita).
mentors(nisha, rita).
mentors(ram, gita).
mentors(gita, ram).

co_mentors(X, Y) :-
    mentors(X, Z),
    mentors(Y, Z).
