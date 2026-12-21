% ============================================================
% Experiment 2 - Program 1: Basic Arithmetic Operations
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% arithmetic(+A, +B)
% Performs the basic arithmetic operations on A and B and prints the results.
arithmetic(A, B) :-
    Sum is A + B,
    Diff is A - B,
    Prod is A * B,
    Quot is A / B,
    Rem is A mod B,
    format('A = ~w, B = ~w~n', [A, B]),
    format('Sum        = ~w~n', [Sum]),
    format('Difference = ~w~n', [Diff]),
    format('Product    = ~w~n', [Prod]),
    format('Quotient   = ~w~n', [Quot]),
    format('Remainder  = ~w~n', [Rem]).

main :-
    writeln('Experiment 2 - Program 1: Basic Arithmetic Operations'),
    arithmetic(20, 6).

:- initialization(main).
