# Search Problems

This lab contains three AI search problems implemented in Python using the Breadth-First Search (BFS) algorithm.

## 1. Water Jug Problem

### Problem Description
There are two water jugs:
- A 4-litre jug
- A 3-litre jug

The objective is to obtain exactly 2 litres of water in the 4-litre jug while leaving the 3-litre jug empty.

### Operations
- Fill either jug completely.
- Empty either jug.
- Pour water from one jug into the other until the source is empty or the destination is full.

### State Representation
Each state is represented as `(lit4, lit3)`, where:
- `lit4` = Amount of water in the 4-litre jug.
- `lit3` = Amount of water in the 3-litre jug.

Initial state: `(0, 0)`

Goal state: `(2, 0)`

## 2. Missionaries and Cannibals Problem

### Problem Description
There are 3 missionaries and 3 cannibals who need to cross a river using a boat with a capacity of 2 people.

### Rules
- The boat can carry a maximum of two people.
- The boat cannot cross without passengers.
- Missionaries must never be outnumbered by cannibals on either bank when missionaries are present.

### State Representation
Each state is represented as `(M, C, B)`, where:
- `M` = Number of missionaries on the left bank.
- `C` = Number of cannibals on the left bank.
- `B` = Boat position (`1` = Left bank, `0` = Right bank).

Initial state: `(3, 3, 1)`

Goal state: `(0, 0, 0)`

## 3. Man, Goat, Lion, and Cabbage Problem

### Problem Description
A man needs to transport a goat, a lion, and a cabbage across a river using a boat.

The boat can carry the man and only one item at a time.

### Rules
- The man must operate the boat during every crossing.
- The lion cannot be left alone with the goat.
- The goat cannot be left alone with the cabbage.
- The man can cross alone or take one item with him.

### State Representation
Each state is represented as `(M, G, L, C)`, where:
- `M` = Man
- `G` = Goat
- `L` = Lion
- `C` = Cabbage

Each value represents the bank:
- `0` = Left bank
- `1` = Right bank

Initial state: `(0, 0, 0, 0)`

Goal state: `(1, 1, 1, 1)`

## Algorithm Used

All three problems are solved using Breadth-First Search (BFS).

The general approach includes:
- **Successor Function:** Generates all possible next states.
- **Visited Set:** Keeps track of visited states to avoid repetition.
- **Queue:** Stores states waiting to be explored.
- **Parent Dictionary:** Tracks previous states to reconstruct the solution path.
- **Goal Test:** Checks whether the required goal state has been reached.

For problems with restrictions, additional conditions are used to reject invalid states.

BFS explores states level by level and finds the shortest solution path when all actions have equal cost.

## How to Run

Run the Python code for each problem separately.

Each program displays the solution path from the initial state to the goal state, along with the total number of operations or crossings required.

## Technologies Used
- Python
- Collections (deque)
