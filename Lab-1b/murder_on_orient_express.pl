% Murder on the Orient Express
% Knowledge Base

% Characters
detective(hercule_poirot).
victim(samuel_ratchett).
passenger(mary_debenham).
passenger(colonel_arbuthnot).
passenger(princess_dragomiroff).
passenger(mrs_hubbard).
passenger(hector_macqueen).

% Location
train(orient_express).

% Events
murder_occurred(samuel_ratchett).
investigates(hercule_poirot, samuel_ratchett).

% Relationships

passenger_of(mary_debenham, orient_express).
passenger_of(colonel_arbuthnot, orient_express).
passenger_of(princess_dragomiroff, orient_express).
passenger_of(mrs_hubbard, orient_express).
passenger_of(hector_macqueen, orient_express).

works_for(hector_macqueen, samuel_ratchett).
