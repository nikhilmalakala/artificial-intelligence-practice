# Artificial Intelligence Practice

Practice programs for the **Artificial Intelligence** subject, written from the
practice questions in the Aditya University B.Tech (CSE) Curriculum-2024 syllabus.

**Author:** Nikhil Malakala, CSE, Aditya University

Programs are organised unit-wise. Each program contains the aim/question in
its header comment, clean commented code, and sample output — suitable for
lab record and viva preparation.

## Practice questions

| Unit | # | Practice question | Program |
|------|---|-------------------|---------|
| I | 1 | Introduction to LISP — simple recursive functions and list manipulation | [01-lisp-recursion-and-lists.lisp](unit-1/01-lisp-recursion-and-lists.lisp) |
| I | 2 | Introduction to Prolog — syntax, facts, rules and queries | [02-prolog-facts-rules-queries.pl](unit-1/02-prolog-facts-rules-queries.pl) |
| II | 3 | DFS for Water Jug problem (LISP / Prolog) | [03-dfs-water-jug.lisp](unit-2/03-dfs-water-jug.lisp) · [03-dfs-water-jug.pl](unit-2/03-dfs-water-jug.pl) |
| II | 4 | BFS for Tic-Tac-Toe problem (LISP / Prolog) | [04-bfs-tic-tac-toe.lisp](unit-2/04-bfs-tic-tac-toe.lisp) · [04-bfs-tic-tac-toe.pl](unit-2/04-bfs-tic-tac-toe.pl) |
| III | 3 | TSP using heuristic approach (Nearest Neighbour) (LISP / Prolog) | [03-tsp-heuristic.lisp](unit-3/03-tsp-heuristic.lisp) · [03-tsp-heuristic.pl](unit-3/03-tsp-heuristic.pl) |
| III | 4 | Hill Climbing to solve 8 Puzzle problem (Python) | [04-hill-climbing-8-puzzle.py](unit-3/04-hill-climbing-8-puzzle.py) |
| IV | 3 | Semantic network for a domain (animals) — node types, relationships, attributes (Python) | [03-semantic-network.py](unit-4/03-semantic-network.py) |
| IV | 4 | Frame based representation for a restaurant — menu items, customers, orders (Python) | [04-frame-representation-restaurant.py](unit-4/04-frame-representation-restaurant.py) |
| V | 3 | Expert system to plan travel itineraries — transportation, accommodation, activities (Python) | [03-travel-expert-system.py](unit-5/03-travel-expert-system.py) |

## Unit topics (from syllabus)

- **Unit I** — Introduction to AI languages: LISP (recursion, list processing) and Prolog (facts, rules, queries).
- **Unit II** — Problem formulation, production systems, control and search strategies: uninformed search (DFS, BFS) and informed (heuristic) search.
- **Unit III** — Problem solving methods: problem graphs, heuristic functions, local search and optimization (hill climbing), constraint satisfaction, game playing.
- **Unit IV** — Knowledge representation: predicate logic, resolution, semantic networks, frames, plan generation systems (STRIPS).
- **Unit V** — Expert systems: architecture, knowledge acquisition, heuristics, expert system shells (MYCIN, DART, XCON).

## How to run

### Python programs
```bash
python3 unit-3/04-hill-climbing-8-puzzle.py
python3 unit-4/03-semantic-network.py
python3 unit-4/04-frame-representation-restaurant.py
python3 unit-5/03-travel-expert-system.py               # demo mode
python3 unit-5/03-travel-expert-system.py --interactive # enter your preferences
```

### LISP programs (SBCL or CLISP)
```bash
sbcl --script unit-1/01-lisp-recursion-and-lists.lisp
sbcl --script unit-2/03-dfs-water-jug.lisp
sbcl --script unit-2/04-bfs-tic-tac-toe.lisp
sbcl --script unit-3/03-tsp-heuristic.lisp
```
Or load a file in the REPL: `(load "unit-1/01-lisp-recursion-and-lists.lisp")`

### Prolog programs (SWI-Prolog)
```bash
swipl unit-1/02-prolog-facts-rules-queries.pl   # then type: main.
swipl unit-2/03-dfs-water-jug.pl                # then type: solve.
swipl unit-2/04-bfs-tic-tac-toe.pl              # then type: solve.
swipl unit-3/03-tsp-heuristic.pl                # then type: solve.
```

## Repository structure

```
artificial-intelligence-practice/
├── unit-1/   LISP recursion & lists, Prolog facts/rules/queries
├── unit-2/   DFS water jug, BFS tic-tac-toe (LISP + Prolog)
├── unit-3/   TSP heuristic (LISP + Prolog), hill climbing 8-puzzle (Python)
├── unit-4/   Semantic network, frame representation (Python)
└── unit-5/   Travel itinerary expert system (Python)
```
