% ============================================================
% Experiment 4: Develop a Timetable Database in Prolog
%               and Answer Queries
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% ---------------------------- FACULTY ---------------------------------
faculty(ravi, artificial_intelligence).
faculty(priya, machine_learning).
faculty(amit, data_structure).
faculty(neha, database_management).
faculty(suresh, computer_networks).

% ---------------------------- SUBJECTS --------------------------------
% subject(SubjectCode, SubjectName)
subject(ai, artificial_intelligence).
subject(ml, machine_learning).
subject(ds, data_structure).
subject(dbms, database_management).
subject(cn, computer_networks).

% ---------------------------- CLASSROOMS ------------------------------
% classroom(Room, Block, Capacity)
classroom(c101, block_a, 60).
classroom(c102, block_a, 60).
classroom(c103, block_a, 60).
classroom(c104, block_a, 60).
classroom(c105, block_a, 60).

% ---------------------------- TIMETABLE -------------------------------
% timetable(SubjectCode, Faculty, Room, Day, Slot)
timetable(ai,   ravi,   c101, monday,    1).
timetable(ml,   priya,  c102, monday,    2).
timetable(ds,   amit,   c103, tuesday,   1).
timetable(dbms, neha,   c104, tuesday,   2).
timetable(cn,   suresh, c105, wednesday, 1).

% ---------------------------- QUERY RULES -----------------------------
% teacher_of(?SubjectCode, ?FacultyName)
teacher_of(Code, Faculty) :-
    timetable(Code, Faculty, _, _, _).

% room_of(?SubjectCode, ?Room, ?Block, ?Capacity)
room_of(Code, Room, Block, Capacity) :-
    timetable(Code, _, Room, _, _),
    classroom(Room, Block, Capacity).

% classes_on(?Day, ?SubjectCode, ?SubjectName, ?Faculty, ?Slot)
classes_on(Day, Code, Name, Faculty, Slot) :-
    timetable(Code, Faculty, _, Day, Slot),
    subject(Code, Name).

% ---------------------------- DEMO QUERIES ----------------------------
main :-
    writeln('Experiment 4: Timetable Database in Prolog'),
    nl,
    writeln('Faculty:'),
    forall(faculty(F, Dept),
           format('  ~w teaches ~w~n', [F, Dept])),
    nl,
    writeln('Subjects:'),
    forall(subject(Code, Name),
           format('  ~w = ~w~n', [Code, Name])),
    nl,
    writeln('Classrooms:'),
    forall(classroom(Room, Block, Capacity),
           format('  ~w (~w, capacity ~w)~n', [Room, Block, Capacity])),
    nl,
    writeln('Weekly timetable:'),
    forall(timetable(Code, Fac, Room, Day, Slot),
           ( subject(Code, Name),
             format('  ~w slot ~w: ~w (~w) by ~w in ~w~n',
                    [Day, Slot, Code, Name, Fac, Room]) )),
    nl,
    writeln('Query: Which subjects does priya teach?'),
    forall(teacher_of(Code, priya),
           ( subject(Code, Name),
             format('  ~w (~w)~n', [Code, Name]) )),
    nl,
    writeln('Query: Which classes are held on tuesday?'),
    forall(classes_on(tuesday, Code, Name, Fac, Slot),
           format('  slot ~w: ~w (~w) by ~w~n', [Slot, Code, Name, Fac])),
    nl,
    writeln('Query: Where is the DBMS class held?'),
    forall(room_of(dbms, Room, Block, Capacity),
           format('  ~w in ~w (capacity ~w)~n', [Room, Block, Capacity])).

:- initialization(main).
