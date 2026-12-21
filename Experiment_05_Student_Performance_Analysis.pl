% ============================================================
% Experiment 5: Student Performance Analysis
% Rule-based classification using Prolog
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% student(Name, Mark1, Mark2, Mark3)
student(amit,  92, 88, 90).
student(neha,  75, 68, 72).
student(rahul, 45, 50, 48).
student(priya, 85, 78, 82).
student(rohit, 35, 55, 60).
student(sneha, 65, 58, 70).

% Calculate average marks.
average(M1, M2, M3, Avg) :-
    Avg is (M1 + M2 + M3) / 3.

% Topper: average >= 80 and every subject >= 60.
topper(Name) :-
    student(Name, M1, M2, M3),
    average(M1, M2, M3, Avg),
    Avg >= 80,
    M1 >= 60,
    M2 >= 60,
    M3 >= 60.

% Pass: every subject mark is at least 40.
pass(Name) :-
    student(Name, M1, M2, M3),
    M1 >= 40,
    M2 >= 40,
    M3 >= 40.

% Fail: the student does not pass.
fail(Name) :-
    student(Name, _, _, _),
    \+ pass(Name).

main :-
    writeln('Experiment 5: Student Performance Analysis'),
    nl,
    forall(student(Name, M1, M2, M3),
           ( average(M1, M2, M3, Avg),
             format('  ~w: marks = (~w, ~w, ~w), average = ~2f~n',
                    [Name, M1, M2, M3, Avg]) )),
    nl,
    findall(Name, topper(Name), Toppers),
    format('Toppers (average >= 80 and every subject >= 60): ~w~n', [Toppers]),
    findall(Name, pass(Name), Passed),
    format('Passed (every subject >= 40): ~w~n', [Passed]),
    findall(Name, fail(Name), Failed),
    format('Failed: ~w~n', [Failed]).

:- initialization(main).
