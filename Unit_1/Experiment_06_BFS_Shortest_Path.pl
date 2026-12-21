% ============================================================
% Experiment 6: Breadth-First Search (BFS) in Prolog
% Find the shortest path between two nodes in a graph.
% Name        : Arif Ansari
% Roll Number : Ru-26-02883
% Platform    : SWI-Prolog (swish.swi-prolog.org)
% ============================================================

% ---------------------------- GRAPH -----------------------------------
% road(City1, City2): an undirected road between two cities.
road(bhilai, raipur).
road(raipur, durg).
road(durg, bhilai).
road(raipur, bilaspur).
road(bilaspur, korba).
road(durg, rajnandgaon).

connected(X, Y) :- road(X, Y).
connected(X, Y) :- road(Y, X).

% ---------------------------- BFS -------------------------------------
% bfs(+Start, +Goal, -Path)
% Breadth-First Search using a FIFO queue of partial paths.
% Each partial path is stored in reverse order: [CurrentNode | EarlierNodes].
bfs(Start, Goal, Path) :-
    bfs_queue([[Start]], Goal, Path).

% Goal reached: the first path in the queue ends at the goal.
bfs_queue([[Goal | RevPath] | _], Goal, Path) :-
    reverse([Goal | RevPath], Path),
    !.

% Otherwise expand the first path and append its extensions to the queue.
bfs_queue([[Node | RevPath] | Queue], Goal, Path) :-
    findall([Next, Node | RevPath],
            ( connected(Node, Next),
              \+ member(Next, [Node | RevPath]) ),
            Extensions),
    append(Queue, Extensions, Queue1),
    bfs_queue(Queue1, Goal, Path).

% ---------------------------- DEMO ------------------------------------
demo(Start, Goal) :-
    ( bfs(Start, Goal, Path)
    -> format('Shortest path from ~w to ~w: ~w~n', [Start, Goal, Path])
    ;  format('No path exists from ~w to ~w.~n', [Start, Goal])
    ).

main :-
    writeln('Experiment 6: BFS Shortest Path in Prolog'),
    demo(bhilai, korba),
    demo(bhilai, rajnandgaon).

:- initialization(main).
