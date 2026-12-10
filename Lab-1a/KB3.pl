%Knowledge Base-3
motivated(kiran).
studiesDaily(nisha).

% Conjunction (AND)
joinsTeam(kiran) :-
    studiesDaily(kiran),
    motivated(kiran).

% Disjunction (OR)
joinsTeam(nisha) :-
    motivated(nisha).
joinsTeam(nisha) :-
    studiesDaily(nisha).
