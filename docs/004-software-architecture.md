# Software Architecture

This document's purpose is to explain the layout of the program.

## Project Structure

### Language

The Game and Server are written in Haskell.

The program layout is made with `cabal 3.0.0`, requiring `GHC2024`.

The Game is a library where the game logic is implemented.

### Implementation Details

The game logic will use pure functions wherever practical.

IO operations are kept outside the core game logic.

#### Module Responsibility Table

- Types: Shared domain types
- Board: Board representation and generation
- Equation: Equation representation
- Parser: Convert submitted input into an equation
- Validation: Determine whether an equation is valid
- Rules: Game rule configuration
- Scoring: Calculate points
- Engine: Coordinate game operations

#### Module Dependencies

Modules should depend only on the abstractions
necessary to perform their responsibilities.

The Engine coordinates the other game modules.
Lower-level modules should not depend on the Engine.

### Testing

Unit testing for individual modules, integration tests for Game behavior.

### Dependencies

The Game must not depend on anything from the Server.

### Public API

TBD


