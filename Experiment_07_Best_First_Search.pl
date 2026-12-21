% ============================================================
% Experiment 7: Best First Search in Prolog
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% ---------------------------- GRAPH -----------------------------------
edge(a, b).
edge(a, c).
edge(b, d).
edge(b, e).
edge(c, f).
edge(e, g).

% ---------------------------- HEURISTIC -------------------------------
% h(Node, H): estimated distance from Node to the goal (lower is better).
h(b, 4).
h(c, 5).
h(d, 3).
h(e, 2).
h(f, 1).
h(g, 0).

% ---------------------------- BEST FIRST SEARCH -----------------------
% best_first(+Start, +Goal, -Path)
best_first(Start, Goal, Path) :-
    best_first_search(Start, Goal, [Start], PathRev),
    reverse(PathRev, Path).

best_first_search(Goal, Goal, VisitedRev, VisitedRev) :- !.
best_first_search(Node, Goal, VisitedRev, FinalRev) :-
    find_best(Node, Next),
    \+ member(Next, VisitedRev),
    best_first_search(Next, Goal, [Next|VisitedRev], FinalRev).

% find_best(+Node, -Next): neighbour of Node with the lowest h-value.
find_best(Node, Next) :-
    edge(Node, Next),
    h(Next, H),
    \+ ( edge(Node, Other), h(Other, H2), H2 < H ).

% ---------------------------- DEMO ------------------------------------
main :-
    writeln('Experiment 7: Best First Search in Prolog'),
    ( best_first(a, g, Path)
    -> format('Best First Search path from a to g: ~w~n', [Path])
    ;  writeln('Goal not reachable using Best First Search.')
    ).

:- initialization(main).
