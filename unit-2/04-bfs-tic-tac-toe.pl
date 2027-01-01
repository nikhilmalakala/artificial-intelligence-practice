% ============================================================
% Artificial Intelligence Practice - UNIT II, Practice 4
% Aim: Implementation of BFS (Breadth First Search) for the
%      Tic-Tac-Toe problem using PROLOG.
% Problem: Given a board position, find the shortest sequence
%          of moves by which X wins.
% Author: Nikhil Malakala, CSE, Aditya University
% Run: swipl 04-bfs-tic-tac-toe.pl   then   ?- solve.
% ============================================================

% Board = list of 9 cells (x, o, or e for empty), row by row:
%   0 | 1 | 2
%   3 | 4 | 5
%   6 | 7 | 8

win_line([0,1,2]). win_line([3,4,5]). win_line([6,7,8]).
win_line([0,3,6]). win_line([1,4,7]). win_line([2,5,8]).
win_line([0,4,8]). win_line([2,4,6]).

% winner(Board, Player)
winner(Board, Player) :-
    win_line(Line),
    forall(member(I, Line), nth0(I, Board, Player)).

% place(Board, Index, Player, NewBoard)
place(Board, Index, Player, NewBoard) :-
    nth0(Index, Board, e, Rest),
    nth0(Index, NewBoard, Player, Rest).

% ---------- Breadth First Search ----------
% Queue elements are node(Board, PathSoFarReversed).
% New nodes are added to the END of the queue, so boards are
% explored level by level and the first win found is shortest.

bfs([node(Board, Path)|_], Solution) :-
    winner(Board, x), !,
    reverse(Path, Solution).
bfs([node(Board, Path)|Queue], Solution) :-
    findall(node(Next, [Cell|Path]),
            ( nth0(Cell, Board, e),
              place(Board, Cell, x, Next) ),
            Children),
    append(Queue, Children, NewQueue),
    bfs(NewQueue, Solution).

solve :-
    % Start: X O X / O X e / e e O  (X wins via cell 8)
    Start = [x,o,x, o,x,e, e,e,o],
    format('Start board: ~w~n', [Start]),
    bfs([node(Start, [])], Solution),
    format('BFS result: X wins by playing cell(s): ~w~n', [Solution]).

% Sample output of ?- solve.
% Start board: [x,o,x,o,x,e,e,e,o]
% BFS result: X wins by playing cell(s): [8]
