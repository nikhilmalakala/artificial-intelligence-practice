% ============================================================
% Artificial Intelligence Practice - UNIT I, Practice 2
% Aim: Introduction to Prolog - brief introduction to Prolog
%      syntax, including facts, rules and queries.
% Author: Nikhil Malakala, CSE, Aditya University
% Run: swipl 02-prolog-facts-rules-queries.pl
%      then type queries at the ?- prompt (examples below),
%      or run the built-in demo:  ?- main.
% ============================================================

% ---------------- FACTS ----------------
% A fact states something that is always true.
% Syntax: predicate(argument1, argument2).
% Names starting with a lowercase letter are atoms (constants).

% parent(Parent, Child)
parent(ram, nikhil).
parent(sita, nikhil).
parent(ram, priya).
parent(sita, priya).
parent(dasharath, ram).
parent(kausalya, ram).

% male(Person) / female(Person)
male(ram).
male(nikhil).
male(dasharath).
female(sita).
female(priya).
female(kausalya).

% studies(Student, Subject)
studies(nikhil, artificial_intelligence).
studies(nikhil, data_structures).
studies(priya, databases).

% ---------------- RULES ----------------
% A rule states something true IF other things are true.
% Syntax: head :- body.   (read "head if body")
% Names starting with an uppercase letter are variables.
% A comma in the body means AND.

% father(Father, Child): Father is a male parent of Child
father(Father, Child) :-
    parent(Father, Child),
    male(Father).

% mother(Mother, Child): Mother is a female parent of Child
mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

% grandparent(Grandparent, Grandchild)
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

% sibling(X, Y): X and Y share a parent and are different people
sibling(X, Y) :-
    parent(Parent, X),
    parent(Parent, Y),
    X \= Y.

% brother(Brother, Person)
brother(Brother, Person) :-
    sibling(Brother, Person),
    male(Brother).

% sister(Sister, Person)
sister(Sister, Person) :-
    sibling(Sister, Person),
    female(Sister).

% ancestor(Ancestor, Person): recursive rule
ancestor(Ancestor, Person) :-
    parent(Ancestor, Person).
ancestor(Ancestor, Person) :-
    parent(Ancestor, Middle),
    ancestor(Middle, Person).

% ---------------- QUERIES (try these at the ?- prompt) ----------------
% ?- parent(ram, nikhil).          % true
% ?- father(F, nikhil).            % F = ram
% ?- mother(M, priya).             % M = sita
% ?- grandparent(G, nikhil).       % G = dasharath ; G = kausalya
% ?- sibling(nikhil, priya).       % true
% ?- sister(S, nikhil).            % S = priya
% ?- ancestor(A, nikhil).          % A = ram ; sita ; dasharath ; kausalya
% ?- studies(nikhil, Subject).     % Subject = artificial_intelligence ; data_structures

% ---------------- Demo ----------------
main :-
    format('Father of nikhil: '),
    forall(father(F, nikhil), format('~w ', [F])), nl,
    format('Mother of priya: '),
    forall(mother(M, priya), format('~w ', [M])), nl,
    format('Grandparents of nikhil: '),
    forall(grandparent(G, nikhil), format('~w ', [G])), nl,
    format('Sister of nikhil: '),
    forall(sister(S, nikhil), format('~w ', [S])), nl,
    format('Ancestors of nikhil: '),
    forall(ancestor(A, nikhil), format('~w ', [A])), nl,
    format('Subjects studied by nikhil: '),
    forall(studies(nikhil, Sub), format('~w ', [Sub])), nl.

% Sample output of ?- main.
% Father of nikhil: ram
% Mother of priya: sita
% Grandparents of nikhil: dasharath kausalya
% Sister of nikhil: priya
% Ancestors of nikhil: ram sita dasharath kausalya
% Subjects studied by nikhil: artificial_intelligence data_structures
