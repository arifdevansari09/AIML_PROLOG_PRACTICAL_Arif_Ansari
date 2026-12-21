% ============================================================
% Experiment 1: Knowledge Base of Facts in Prolog
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% ---------------- CLAUSES: "likes" relationship facts ----------------
likes(ravi, cricket).
likes(ravi, chess).
likes(anita, painting).
likes(anita, cricket).
likes(sameer, football).
likes(priya, chess).
likes(priya, painting).

% ---------------- CLAUSES: student-course enrollment facts -----------
enrolled(ravi, ai_ml).
enrolled(ravi, dbms).
enrolled(anita, ai_ml).
enrolled(anita, dsa).
enrolled(sameer, dbms).
enrolled(priya, dsa).
enrolled(priya, ai_ml).

% ---------------- A simple rule built on the facts (optional) --------
% classmates(X, Y) is true if X and Y are enrolled in the same course
% and X is not the same person as Y.
classmates(X, Y) :-
    enrolled(X, Course),
    enrolled(Y, Course),
    X \== Y.

% ---------------- Demo queries ----------------
main :-
    writeln('Experiment 1: Knowledge Base of Facts in Prolog'),
    nl,
    writeln('likes/2 facts:'),
    forall(likes(Person, Activity),
           format('  ~w likes ~w~n', [Person, Activity])),
    nl,
    writeln('enrolled/2 facts:'),
    forall(enrolled(Student, Course),
           format('  ~w enrolled in ~w~n', [Student, Course])),
    nl,
    writeln('Query: What does ravi like?'),
    forall(likes(ravi, Activity),
           format('  ravi likes ~w~n', [Activity])),
    nl,
    writeln('Query: Which courses is priya enrolled in?'),
    forall(enrolled(priya, Course),
           format('  priya enrolled in ~w~n', [Course])),
    nl,
    writeln('Query: Who are ravi''s classmates?'),
    forall(classmates(ravi, Person),
           format('  ~w is a classmate of ravi~n', [Person])).

:- initialization(main).
