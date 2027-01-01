% ============================================================
% Artificial Intelligence Practice - UNIT II, Practice 3
% Aim: Implementation of DFS (Depth First Search) for the
%      Water Jug problem using PROLOG.
% Problem: A 4-litre jug and a 3-litre jug, no markings.
%          Measure exactly 2 litres in the 4-litre jug.
% Author: Nikhil Malakala, CSE, Aditya University
% Run: swipl 03-dfs-water-jug.pl   then   ?- solve.
% ============================================================

% State is state(Jug4, Jug3) = litres in each jug.
% Capacities: Jug4 = 4, Jug3 = 3.  Goal: Jug4 = 2.

% ---------- Moves: move(State, NextState, Action) ----------

% Pour 4L -> 3L (until 3L is full or 4L is empty)
move(state(A, B), state(A2, B2), 'Pour 4L into 3L') :-
    A > 0, B < 3,
    Pour is min(A, 3 - B),
    A2 is A - Pour,
    B2 is B + Pour.
% Empty the 3-litre jug
move(state(A, B), state(A, 0), 'Empty 3L jug') :- B > 0.
% Pour 3L -> 4L (until 4L is full or 3L is empty)
move(state(A, B), state(A2, B2), 'Pour 3L into 4L') :-
    B > 0, A < 4,
    Pour is min(B, 4 - A),
    A2 is A + Pour,
    B2 is B - Pour.
% Fill the 4-litre jug
move(state(_, B), state(4, B), 'Fill 4L jug') :- B =< 3.
% Fill the 3-litre jug
move(state(A, _), state(A, 3), 'Fill 3L jug') :- A =< 4.
% Empty the 4-litre jug
move(state(A, B), state(0, B), 'Empty 4L jug') :- A > 0.

% ---------- Depth First Search ----------
% dfs(State, Visited, Path)
% Goes as deep as possible along one branch before backtracking.
% Visited prevents loops; Path collects (Action, State) steps.

dfs(state(2, _), _, []).                      % goal reached
dfs(State, Visited, [(Action, Next)|Rest]) :-
    move(State, Next, Action),
    \+ member(Next, Visited),                 % not seen before
    dfs(Next, [Next|Visited], Rest).          % go deeper first

solve :-
    Start = state(0, 0),
    dfs(Start, [Start], Path),
    format('Start: ~w~n', [Start]),
    print_path(Path, 1),
    format('Goal reached: 2 litres in the 4L jug.~n'), !.

print_path([], _).
print_path([(Action, State)|Rest], N) :-
    format('Step ~w: ~w -> ~w~n', [N, Action, State]),
    N1 is N + 1,
    print_path(Rest, N1).

% Sample output of ?- solve.
% Start: state(0,0)
% Step 1: Fill 4L jug -> state(4,0)
% Step 2: Pour 4L into 3L -> state(1,3)
% Step 3: Empty 3L jug -> state(1,0)
% Step 4: Pour 4L into 3L -> state(0,1)
% Step 5: Fill 4L jug -> state(4,1)
% Step 6: Pour 4L into 3L -> state(2,3)
% Goal reached: 2 litres in the 4L jug.
