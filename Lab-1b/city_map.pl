% edge(Source, Destination)
edge(thamel, swayambhu).
edge(thamel, boudhanath).
edge(thamel, kathmandu_durbar_square).
edge(thamel, maharajgunj).

edge(swayambhu, kathmandu_durbar_square).
edge(swayambhu, boudhanath).

edge(maharajgunj, kathmandu_durbar_square).
edge(maharajgunj, patan).

edge(kathmandu_durbar_square, boudhanath).
edge(kathmandu_durbar_square, sankhamul).
edge(kathmandu_durbar_square, new_baneshwor).

edge(boudhanath, sankhamul).
edge(sankhamul, bhaktapur).

edge(new_baneshwor, patan).
edge(new_baneshwor, bhaktapur).


%Find a simple path from start(S) to goal(G)
find_path(S, G):-
    edge(S, G),
    write(S),
    write('-->'),
    write(G).
find_path(S, G):-
    edge(S, CommonVertex),
    write(S),
    write('-->'),
    find_path(CommonVertex, G).

