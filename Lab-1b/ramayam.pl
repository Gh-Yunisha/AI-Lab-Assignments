% Ramayana Scenario
% Knowledge Base

% Characters
character(ram).
character(sita).
character(ravan).

%relationship
loves(ram, sita).
loves(sita, ram).
loves(ravan, sita).

% Rules
jealous(ravan, ram):-
    loves(ram, sita),
    loves(ravan, sita),
    \+ loves(sita, ravan),
    ravan \= ram.
