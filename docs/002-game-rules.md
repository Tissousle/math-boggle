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

**Digits `0-9`:** At least 35% of the board must be digits.

**Operators `+, -, ×, ÷`:** At least 25% of the board must be operators.

**Equals signs `=`:** At least 16% of the board must be equals signs.

**Pure random:** The remaining percentage will be filled with a random choice of the three.

## Game Logic

- Symbols can be chained to create mathematical equations.

### Valid Equations:

All valid equations must sastisfy these rules:

- The equation must be playable on the board:
    - Start from any tile.
    - Choose any adjacent (orthogonal or diagonal) tile to add to the equation.
    - Repeat the above step from the last added tile any number of times.
    - A tile may not be reused in the same equation.
- Must have at least one equals sign, forming an equation instead of simply an expression.
- There must be at least 1 digit in all individual expressions that make up the equation.
- All expressions in each equation must evaluate to the same value. Expressions are evaluated with PEMDAS precedence.
- Chaining operators (such as `+=`, `×÷`, `+++`) is not allowed.
- Dangling operators (e.g. `4=4-`, `7*+=`) is not allowed.
- Unary negation is allowed, like `-5`, `5 + -2`, and `-25 + --15`, but no other unary operations are allowed. 
- `0` rules:
    - No division by `0`.
    - No multiplication involving `0`.
    - `0` cannot be prepended to another digit to add length. (e.g. `05` is not allowed)
- The minimum length of an equation is 4 symbols.

### Scoring

*NOTE: The scoring is very much in development.*

- The base score for each equation is 1 point for a 4 symbol equation, with every additional symbol adding 1 point.
- Multi-digit number bonuses are added to the base score. Each is valued `n * (n - 1)` points, where `n` is the number of digits for each multi-digit number.
- Multiple ways to write the same equation are known as duplicates. Players get no additional points for entering equations that are duplicates of ones they already have.
- Equations are considered duplicates of each other if they are only different by any combination of the following:
    - Using the commutative property of multiplication or addition.
    - Using the symmetric property (Flipping across the `=`)
- This also means that reversing any equation gives you a duplicate, given the only operations are `+` and `×`.
- Additionally, sections of expressions which don't affect evaluation values are used to group duplicates together. This includes:
    - `× 1`, `÷ 1`,
    - `1 ×`,
    - `+ 0`, `- 0`,
    - `0 +`,
    - `0 -` is scored as `-`.
- These substrings are effectively disregarded in scoring except for cases in which they enable new equations. For example, if `2×4=8` and `2×4=1×8` are both on the board, both equations would be worth 2 points. If only `2×4=1×8` can be found, it would be worth 4 points.

### Multiplayer

person with the most score wins W
