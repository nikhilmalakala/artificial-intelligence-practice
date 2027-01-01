% ============================================================
% Artificial Intelligence Practice - UNIT III, Practice 3
% Aim: Implementation of TSP (Travelling Salesman Problem)
%      using heuristic approach (Nearest Neighbour) in Prolog.
% Author: Nikhil Malakala, CSE, Aditya University
% Run: swipl 03-tsp-heuristic.pl   then   ?- solve.
% ============================================================

% city(Name, X, Y)
city(a, 0, 0).
city(b, 2, 3).
city(c, 5, 1).
city(d, 6, 4).
city(e, 3, 6).
city(f, 8, 2).

% Euclidean distance between two cities
distance(C1, C2, D) :-
    city(C1, X1, Y1),
    city(C2, X2, Y2),
    D is sqrt((X2 - X1)^2 + (Y2 - Y1)^2).

% nearest(Current, Unvisited, Nearest, Distance)
% Heuristic choice: unvisited city closest to Current.
nearest(Current, Unvisited, Nearest, MinD) :-
    findall(D-C, (member(C, Unvisited), distance(Current, C, D)), Pairs),
    sort(Pairs, [MinD-Nearest|_]).

% tour(Current, Unvisited, Tour, TotalDistance)
tour(Current, [], [Current], 0).
tour(Current, Unvisited, [Current|Rest], Total) :-
    Unvisited \= [],
    nearest(Current, Unvisited, Next, D),
    delete(Unvisited, Next, Remaining),
    tour(Next, Remaining, Rest, RestTotal),
    Total is D + RestTotal.

solve :-
    Start = a,
    findall(C, (city(C, _, _), C \= Start), Others),
    tour(Start, Others, Tour, Partial),
    last(Tour, Last),
    distance(Last, Start, Back),
    Total is Partial + Back,
    append(Tour, [Start], FullTour),
    format('Nearest-neighbour tour: ~w~n', [FullTour]),
    format('Total distance: ~2f units~n', [Total]).

% Sample output of ?- solve.
% Nearest-neighbour tour: [a,b,e,d,f,c,a]
% Total distance: 21.46 units
