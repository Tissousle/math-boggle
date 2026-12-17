# Software Architecture

This document's purpose is to explain the layout of the program.

# Project Structure

## Language

The Game and Server are written in Haskell.

The program layout is made with `cabal 3.0.0`, requiring `GHC2024`.

The Game is a library where the game logic is implemented.

## Implementation Details

The game logic will use pure functions wherever practical.

### Module Responsibility Table

- Types: Shared domain types
- Board: Board representation and generation
- Equation: Equation representation
- Parser: Convert submitted input into an equation
- Validation: Determine whether an equation is valid
- Rules: TBD (Define configurable game rules)
- Scoring: Calculate points
- Engine: Coordinate game operations

### Module Dependencies

Modules should depend only on the abstractions
necessary to perform their responsibilities.

The Engine coordinates the other game modules.
Lower-level modules should not depend on the Engine.

## Modules

### Game.Types:

Contains the important shared types every file needs.

- `Digit`: Represents the digits 0-9. `D0`, `D1`, ..., `D9`
- `Operation`: Represents a mathematical operation. `Add`, `Subtract`, `Multiply`, `Divide`
- `Tile`: Represents a tile. Can be a `Digit`, `Operation`, or `Equals`.
- `Position`: Represents a position on the board.
- `Board`: Alias for `[[Tile]]`, a list of a list of tiles.
- `Path`: Alias for `[Position]`

- `toChar`: Takes a `Tile` and returns a `Char` representation of it.

### Game.Board:

Contains the logic for board construction and adjacency.

- `generateBoard`: Takes an `Int` and generates a `Board`.
- `renderBoard`: Takes a `Board` and converts it to a `String`, which can be printed.

TBD:
- `getNeighbors`: Takes a `Position` and `Int` (board size) and returns `[Position]`, which is the neighbors of position.

### Game.Equation

Defines expression and equation representation. This is to be used in the Parser.

- `Expression`: Represents a mathematical expression. Type: AST. `Val Rational`, `ExprAdd Expression Expression`, ...
- `Equation`: Represents a mathematical equation. Type: `[Expression]`
- `ExprToken`: Represents a list of mathematical operations. Type: `TokenVal Rational`, `TokenOp Operation`

TBD:
- `expressionToString`: Converts an `Expression` to a `String`.
- `equationToString`: Converts an `Equation` to a `String`.

### Game.Parser

Contains logic for parsing tile sequences into expressions and equations.

- `tilesToExpressionTokens`: Converts `[Tile]` to an intermediate `[ExprToken]`
TBD:
- `pathToTiles`: Converts a `Path` to a `[Tile]` by indexing the board.
- `tilesToExpression`: Converts `Path` to a `Maybe Expression`.
- `tilesToEquation`: Splits `Path` down the equals sign and sends to `tilesToExpression`. Returns `Maybe Equation`, if it didn't work.
- establish parsing pipeline

### Game.Validation

Contains logic for checking paths and mathematical validity.

TBD:

Structural Evaluation:
- `checkPathPossible`: Takes a `Path` and `Board`, returns `True` if valid, `False` if not.

Mathematical Evaluation:
- `evaluateExpression`: Takes an `Expression` and returns `Rational`.
- `evaluateEquation`: Takes an `Equation`, returns `True` or `False`.

### Game.Scoring

Contains the implementation for the scoring rules.

TBD:
- `scoreSimple`: Takes an `Equation`, returns `Int` based on SRS scoring logic.
- probably a lot more

### Game.Engine

Contains the underlying engine that ties the whole game together.

TBD:
- definitely some stuff goes in here.

## Testing

Unit testing for individual modules, integration tests for Game behavior.

## Dependencies

The Game must not depend on anything from the Server.

## Public API

TBD


