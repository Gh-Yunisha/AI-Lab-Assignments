# Vacuum Cleaning Agent

This project implements a simple vacuum cleaning agent in Python using NumPy. The agent operates in a 10 × 10 room, cleans dirty locations, and moves around the room while keeping track of previously visited positions.

## Room Representation

The room is represented as a 10 × 10 NumPy array.

Each cell has one of three possible states:

| Symbol | Meaning |
|---|---|
| `R` | Dirty room |
| `W` | Already clean room |
| `P` | Dirty room that has been cleaned |

## How It Works

The agent starts at position `(8, 5)` and performs the following steps:

1. Checks the current room.
2. If the room is dirty (`R`), it cleans it and changes its state to `P`.
3. If the room is already clean (`W`), no cleaning is needed.
4. Finds valid neighboring positions (Up, Down, Left, Right).
5. Avoids positions that have already been visited.
6. Randomly selects one of the available positions and moves there.

The process continues until no unvisited neighboring position is available or the maximum number of steps (100) is reached.

A separate list named `visited` keeps track of the positions visited by the agent. This is separate from the room states because `P` only represents dirty rooms that have been cleaned.


## How to Run

1. Open `Vacuum_cleaning_agent.ipynb` in Google Colab or Jupyter Notebook.
2. Run the cells in order.
3. Observe the agent's movements and the changes in the room.

## Limitation

The agent uses random movement and does not implement backtracking. It may get stuck when all neighboring positions have been visited, even if other unvisited rooms remain elsewhere. Therefore, it does not guarantee that all rooms will be visited or all dirty locations will be cleaned.
