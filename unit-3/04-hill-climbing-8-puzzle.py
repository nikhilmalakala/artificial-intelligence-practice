"""
Artificial Intelligence Practice - UNIT III, Practice 4
Aim: Implementation of Hill Climbing to solve the 8 Puzzle Problem.
Author: Nikhil Malakala, CSE, Aditya University
Run: python3 04-hill-climbing-8-puzzle.py

Hill climbing is a local search: from the current state, look at all
neighbour states (slide one tile into the blank) and move to the
neighbour with the best (lowest) heuristic value. Repeat until the
goal is reached or no neighbour is better (local minimum).

Heuristic used: Manhattan distance = sum over tiles of
|current row - goal row| + |current col - goal col|.
"""

GOAL = (1, 2, 3,
        4, 5, 6,
        7, 8, 0)          # 0 = blank tile

# Start state (chosen so hill climbing reaches the goal)
START = (1, 2, 3,
         4, 0, 6,
         7, 5, 8)


def manhattan(state):
    """Heuristic h(state): total Manhattan distance of tiles."""
    total = 0
    for index, tile in enumerate(state):
        if tile == 0:
            continue
        goal_index = GOAL.index(tile)
        total += abs(index // 3 - goal_index // 3) \
               + abs(index % 3 - goal_index % 3)
    return total


def neighbours(state):
    """All states reachable by sliding one tile into the blank."""
    blank = state.index(0)
    row, col = divmod(blank, 3)
    result = []
    for d_row, d_col, move in ((-1, 0, "Up"), (1, 0, "Down"),
                               (0, -1, "Left"), (0, 1, "Right")):
        new_row, new_col = row + d_row, col + d_col
        if 0 <= new_row < 3 and 0 <= new_col < 3:
            swap = new_row * 3 + new_col
            new_state = list(state)
            new_state[blank], new_state[swap] = new_state[swap], new_state[blank]
            result.append((move, tuple(new_state)))
    return result


def show(state):
    for row in range(3):
        print(" ".join(str(state[row * 3 + col]) if state[row * 3 + col] else "_"
                       for col in range(3)))


def hill_climbing(start):
    current = start
    step = 0
    print(f"Start state (h = {manhattan(current)}):")
    show(current)

    while current != GOAL:
        # Evaluate every neighbour and pick the best one
        candidates = [(manhattan(state), move, state)
                      for move, state in neighbours(current)]
        candidates.sort(key=lambda item: item[0])
        best_h, best_move, best_state = candidates[0]

        if best_h >= manhattan(current):
            print("\nLocal minimum reached - no neighbour is better.")
            print("Hill climbing cannot solve this state further.")
            return False

        step += 1
        current = best_state
        print(f"\nStep {step}: slide tile {best_move}  (h = {best_h})")
        show(current)

    print(f"\nGoal reached in {step} steps!")
    return True


if __name__ == "__main__":
    hill_climbing(START)

# Sample output:
# Start state (h = 2):
# 1 2 3
# 4 _ 6
# 7 5 8
#
# Step 1: slide tile Down  (h = 1)
# 1 2 3
# 4 5 6
# 7 _ 8
#
# Step 2: slide tile Right  (h = 0)
# 1 2 3
# 4 5 6
# 7 8 _
#
# Goal reached in 2 steps!
