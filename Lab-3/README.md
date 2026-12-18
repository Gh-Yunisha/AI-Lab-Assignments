# Lab 3 – 8-Puzzle and Tic-Tac-Toe Agent

This lab contains two Artificial Intelligence programs implemented using Python. The first program solves the 8-Puzzle problem using the Hill Climbing algorithm, while the second implements a simple heuristic-based Tic-Tac-Toe agent.

## 1. 8-Puzzle Solver

The 8-Puzzle is a sliding tile puzzle consisting of a 3 × 3 board with eight numbered tiles and one empty space represented by `0`.

### Functions Used

- **Successor Function:** Generates all valid child states by moving the blank tile Up, Down, Left, or Right.
- **Heuristic Function:** Uses Manhattan Distance to calculate the distance of each tile from its goal position.
- **Hill Climbing Algorithm:** Evaluates the possible child states and selects the one with the lowest heuristic value.

The algorithm continues until the goal state is reached or no better neighboring state is available.

### Goal State

```text
1  2  3
4  5  6
7  8  0
```

### Limitation

Hill Climbing does not guarantee a solution for every solvable puzzle. It can get stuck at a local minimum or plateau when no neighboring state has a better heuristic value.

## 2. Tic-Tac-Toe Agent

This program implements a simple heuristic-based agent for a 3 × 3 Tic-Tac-Toe board.

### Board Representation

| Symbol | Meaning |
|---|---|
| `1` | Cross |
| `0` | Circle |
| `-` | Empty position |

### Functions Used

- **Successor Function:** Generates all possible child boards by placing the current player's mark in an empty position.
- **Heuristic Function:** Evaluates the board by assigning scores to possible winning opportunities and opponent threats.

### Heuristic Scoring

| Condition | Score |
|---|---:|
| Two of the player's marks and one empty position | +5 |
| One of the player's marks and two empty positions | +2 |
| Two opponent marks and one empty position | -5 |
| One opponent mark and two empty positions | -2 |

The heuristic score helps evaluate the potential of each resulting board state.

The program generates possible moves and calculates their heuristic values so that the moves can be compared.

## How to Run

1. Open the respective `.ipynb` notebook in Google Colab or Jupyter Notebook.
2. Run the cells in order.
3. Observe the generated states, heuristic values, and algorithm outputs.

## Limitations

- The 8-Puzzle Hill Climbing algorithm may get stuck at a local minimum.
- The Tic-Tac-Toe heuristic is a simple evaluation method and does not guarantee an optimal move.
- The Tic-Tac-Toe implementation focuses on generating and evaluating possible moves rather than implementing a complete Minimax-based game-playing system.
