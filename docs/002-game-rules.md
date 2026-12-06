# 002-game-rules.md

## Tiles

- A tile has one of:
    - digit 0-9
    - equals sign (=)
    - operations (+, -, ×, ÷) (May be expanded in the future.)

## Board

- Composed of tiles. The tiles will be arranged in an N x N square of tiles.

### Board Generation

This lays out the board tile generation rules.

*This might not be the final implementation.*

Weight:

**Digits `0-9`:** At least 35%

**Operators `+, -, ×, ÷`:** At least 25%

**Equals signs:** At least 16%

**Pure random:** The remaining.

## Game Logic

- Symbols can be chained to create mathematical expressions.

### Valid Expressions:

All valid expression must sastisfy these rules:

- The expression must be playable on the board:
    - Start from any tile.
    - Choose any adjacent (orthogonal or diagonal) tile to add to the equation.
    - Repeat the above step from the last added tile any number of times.
    - A tile may not be reused in the same equation.
- Must have exactly one equals sign.
- There must be at least 1 digit on both sides of the equation.
- Both sides of the equation must evaluate to the same value.
- Chaining operators (such as `+=`, `×÷`, `+++`) is not allowed, unless the operator is a `-` followed immediately by a digit or `-`. For example, `5 -+ 5` is not allowed, but `5 +-- 5` is allowed.
- In addition to the above, every statement must be a valid math expression.
- `0` rules:
    - No division or multiplication by `0`.
    - `0` cannot be prepended to another digit to add length. (Ex: `05` is not allowed)
- The minimum length of an equation is 4 symbols.

### Scoring

*NOTE: The scoring is very much in development.*

- The game is scored 1 point per symbol used in the equation.
- The minimum score is 1 point for a 4 symbol equation, and it scales up for every additional symbol.
- Multi-digit number bonus is scored `n * n - n` for the amount of digits used (`n`).
- Groupings which don't affect the outcome of the equation are disregarded in scoring. This includes:
    - `× 1`, `÷ 1`,
    - `1 ×`,
    - `+ 0`, `- 0`,
    - `0 +`,
    - `0 -` is scored as `-`.
- Duplicates are not allowed by the same player. A duplicate is:
    - An equation that is reversed from another equation is a duplicate, given the only operations are `+` and `×`
    - Using the commutative property of multiplication or addition.
    - Using the symmetric property (Flipping across the `=`)
    - TODO: add more

### Multiplayer

person with the most score wins W
