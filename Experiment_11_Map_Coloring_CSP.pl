% ============================================================
% Experiment 11: Map-Coloring Problem in Prolog as a CSP
% Solve it using backtracking search.
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

color(red).
color(green).
color(blue).

different(X, Y) :- X \= Y.

% map(A, B, C, D): assign a colour to every region so that adjacent
% regions have different colours.
% Adjacency: A-B, A-C, B-C, B-D, C-D
map(A, B, C, D) :-
    color(A),
    color(B),
    color(C),
    color(D),
    different(A, B),
    different(A, C),
    different(B, C),
    different(B, D),
    different(C, D).

% ---- Example query ----
% ?- map(A, B, C, D).

main :-
    writeln('Experiment 11: Map-Coloring Problem as a CSP (Backtracking Search)'),
    findall([A,B,C,D], map(A,B,C,D), Solutions),
    length(Solutions, Count),
    format('Total valid colourings: ~w~n', [Count]),
    forall(member([A,B,C,D], Solutions),
           format('  A=~w, B=~w, C=~w, D=~w~n', [A,B,C,D])).

:- initialization(main).
