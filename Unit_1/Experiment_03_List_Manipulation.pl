% ============================================================
% Experiment 3: List Manipulation in Prolog
% Operations  : append, reverse, search (member)
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% ---- 1. Append Two Lists ----
my_append([], L2, L2).
my_append([H|T1], L2, [H|T3]) :-
    my_append(T1, L2, T3).

% ---- 2. Reverse a List (accumulator-based) ----
my_reverse(List, Reversed) :-
    reverse_acc(List, [], Reversed).

reverse_acc([], Acc, Acc).                 % Base case
reverse_acc([H|T], Acc, Reversed) :-
    reverse_acc(T, [H|Acc], Reversed).

% ---- 3. Search for an Element in a List ----
my_member(X, [X|_]).
my_member(X, [_|T]) :-
    my_member(X, T).

% ---- Driver predicate to demonstrate all three ----
run_demo :-
    L1 = [1,2,3],
    L2 = [4,5,6],
    my_append(L1, L2, L3),
    format('Append: ~w ++ ~w = ~w~n', [L1, L2, L3]),

    my_reverse(L3, R),
    format('Reverse of ~w = ~w~n', [L3, R]),

    ( my_member(5, L3)
    -> format('Search: 5 found in ~w~n', [L3])
    ;  format('Search: 5 not found in ~w~n', [L3])
    ),
    ( my_member(9, L3)
    -> format('Search: 9 found in ~w~n', [L3])
    ;  format('Search: 9 not found in ~w~n', [L3])
    ).

main :-
    writeln('Experiment 3: List Manipulation in Prolog'),
    run_demo.

:- initialization(main).
