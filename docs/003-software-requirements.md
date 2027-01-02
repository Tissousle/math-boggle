# Software Requirements Specification
## Math Boggle

**Document Status:** Draft  
**Version:** 0.1.1
**Last Updated:** December 17, 2026  
**Project:** Math Boggle

---

# 1. Introduction

## 1.1 Purpose

This document specifies the functional and non-functional requirements of Math Boggle, a browser-based multiplayer game in which players construct mathematically valid equations using adjacent tiles on a shared game board.

The purpose of this document is to establish a common understanding of the application's expected behavior, scope, and technical constraints.

This document serves as a reference for development, testing, and future feature development.

## 1.2 Scope

Math Boggle is a web application inspired by the traditional game Boggle.

Players are presented with an N × N board containing mathematical symbols. Players construct equations by selecting adjacent tiles, subject to restrictions on tile reuse and mathematical validity.

Players compete simultaneously to discover equations and accumulate points. The player with the highest score at the end of a round wins.

The application will initially support basic arithmetic operations:

- Addition (+)
- Subtraction (-)
- Multiplication (×)
- Division (÷)

The architecture should accommodate future mathematical operators, additional gamemodes, and expanded game rules.

## 1.3 Intended Audience

This document is intended for:

- Project developers.
- Game designers.
- Testers and quality assurance contributors.
- Other project contributors.

No prior knowledge of the implementation language is required to understand the gameplay requirements.

## 1.4 Definitions

| Term | Definition |
|---|---|
| Tile | An individual square on the game board containing a mathematical symbol. |
| Board | An N × N arrangement of tiles. |
| Equation | A mathematical statement stating the equality of 2 or more expressions, separated by equals signs. |
| Expression | A mathematical string of symbols that evaluate to a value. |
| Submission | An equation submitted by a player for validation. |
| Valid equation | An equation satisfying all applicable game rules. |
| Duplicate | An equation already submitted by the same player during the current game, according to the duplicate rules. |
| Game session | An instance of a game involving one or more players. |
| Gamemode | A configuration of game rules, including scoring behavior. |

---

# 2. General Description

## 2.1 Product Perspective

Math Boggle will be a browser-based application with a client-server architecture.

The application will consist of:

- A frontend responsible for rendering the game and handling player interaction.
- A backend responsible for game sessions, player submissions, and authoritative game-state management.
- A game engine responsible for board operations, mathematical validation, rule evaluation, and scoring.

The mathematical evaluation system should remain independent of the board and web application.

## 2.2 User Classes

### Players

Players participate in game sessions, interact with the board, submit equations, and accumulate points.

### Contributors / Developers

Contributors maintain the application, implement new features, modify game rules, and perform testing.

### Game Administrators

**TBD:** Whether administrative functionality will exist in the initial release.

## 2.3 Operating Environment

- The application shall be accessible through a modern web browser.
- The application shall support desktop browsers.
- Mobile browser support is desirable but its exact requirements remain TBD.
- The backend shall run independently of the frontend.

## 2.4 Constraints

- The backend shall be implemented using a functional programming language, with Haskell currently selected.
- The frontend technology is TBD.
- The application shall support simultaneous multiplayer gameplay.
- The mathematical evaluation system shall use exact arithmetic where applicable.
- The game engine shall not depend on frontend-specific functionality.

## 2.5 Assumptions and Dependencies

- Players have access to an internet connection.
- Players have access to a supported web browser.
- A game session has a shared board and shared set of rules.
- Players submit equations independently.
- A player's submissions do not prevent other players from submitting the same equation.

---

# 3. Functional Requirements

Functional requirements describe the behavior that the application must provide.

## 3.1 Board Generation

**FR-001 — Board Construction**

The system shall generate a square game board consisting of N × N tiles.

**FR-002 — Tile Types**

The system shall support the following tile types:

- Digits 0–9.
- Equals sign (=).
- Arithmetic operators (+, -, ×, ÷).

**FR-003 — Random Generation**

The system shall generate boards using a random tile-generation process.

**FR-004 — Tile Distribution**

The board-generation system shall respect the configured minimum tile proportions:

- Digits: at least 35% of the board.
- Operators: at least 25% of the board.
- Equals signs: at least 16% of the board.

The remaining tile distribution is subject to the board-generation rules.

**FR-005 — Board Consistency**

Once a game session has started, the board shall remain unchanged for the duration of that game.

## 3.2 Tile Selection

**FR-006 — Tile Adjacency**

The system shall permit players to select any tile adjacent to their previously selected tile.

Adjacency shall include all eight neighboring positions:

- North.
- South.
- East.
- West.
- Northeast.
- Northwest.
- Southeast.
- Southwest.

**FR-007 — Starting Position**

A player shall be permitted to begin an equation from any tile on the board.

**FR-008 — Tile Reuse Restriction**

The system shall prohibit a player from selecting the same tile more than once within a single submission.

**FR-009 — Consecutive Digit Selection**

The system shall interpret consecutive digit tiles as a single multi-digit number when they occur in the same expression position.

## 3.3 Equation Validation

**FR-010 — Equals Sign Count**

A submitted equation shall contain at least one equals sign.

**FR-011 — Minimum Digit Count**

Each expression shall contain at least one digit.

**FR-012 — Mathematical Equality**

The system shall accept an equation only if every expression separated by an equals sign evaluates to the same mathematical value.

**FR-013 — Expression Validity**

All parts of an equation shall conform to the supported mathematical expression syntax.

**FR-014 — Operator Restrictions**

The system shall reject invalid consecutive operator sequences.

Unary negation using the minus operator shall be permitted according to the game rules.

**FR-015 — Zero Restrictions**

The system shall enforce the game's restrictions regarding multiplication by zero, division by zero, and leading zeros.

**FR-016 — Minimum Equation Length**

A submitted equation shall contain at least four selected tiles, subject to confirmation of the minimum-length definition.

**FR-017 — Invalid Submission Handling**

The system shall reject submissions that violate any applicable equation or board-selection rule.

**FR-018 — Submission Feedback**

The system shall communicate whether a submission was accepted or rejected.

## 3.4 Duplicate Detection

**FR-019 — Player-Specific Duplicate Detection**

The system shall prevent a player from receiving points for submitting an equation that they have already successfully submitted during the current game.

**FR-020 — Equation Equivalence**

The system shall identify duplicate equations according to the configured equation-equivalence rules.

The initial equivalence rules shall include:

- Commutativity of addition.
- Commutativity of multiplication.
- Symmetry across the equals sign.
- Reversal of equations involving only addition and multiplication, as specified by the game rules.
- Certain groupings that do not affect the mathematical outcome of an equation, according to the game rules.

Additional equivalence rules may be introduced in future versions.

**FR-021 — Independent Player Submissions**

An equation submitted by one player shall remain available for submission by other players.

## 3.5 Scoring

**FR-022 — Score Calculation**

The system shall calculate points for accepted submissions according to the active gamemode's scoring rules.

**FR-023 — Equation Length**

The scoring system shall account for the number of symbols used in an equation.

**FR-024 — Multi-Digit Bonus**

The scoring system shall support an additional bonus based on the number of digits used in multi-digit numbers.

**FR-025 — Score Tracking**

The system shall maintain a separate score for each player.

**FR-026 — Score Updates**

The system shall update a player's score following an accepted submission.

## 3.6 Multiplayer

**FR-027 — Simultaneous Gameplay**

The system shall permit all players in a game session to participate simultaneously.

**FR-028 — Shared Board**

All players participating in the same game session shall use the same board.

**FR-029 — Shared Rules**

All players participating in the same game session shall use the same active ruleset.

**FR-030 — Game Completion**

The system shall support the completion of a game session.

**FR-031 — Winner Determination**

Upon game completion, the system shall determine the winner based on player scores.

**FR-032 — Game Results**

The system shall provide the final scores and winner information to participating players.

---

# 4. Non-Functional Requirements

## 4.1 Performance

**NFR-001 — Submission Responsiveness**

Equation submissions should be validated and receive a response without noticeable delay under normal operating conditions.

**NFR-002 — Multiplayer Responsiveness**

Player score updates and game-state changes should be communicated to connected players promptly.

**NFR-003 — Scalability**

The architecture should permit multiple independent game sessions to operate concurrently.

Specific performance targets and maximum player counts are TBD.

## 4.2 Reliability

**NFR-004 — Authoritative Validation**

The backend shall be responsible for authoritative equation validation and score calculation.

**NFR-005 — Submission Integrity**

A submission shall not award points more than once to the same player.

**NFR-006 — Game-State Consistency**

The server shall maintain a consistent game state when processing simultaneous player submissions.

## 4.3 Maintainability

**NFR-007 — Separation of Concerns**

The mathematical evaluation system, board system, rules system, and game-session management shall be logically separated.

**NFR-008 — Extensibility**

The architecture shall support the introduction of additional mathematical operators, scoring strategies, and gamemodes without requiring a complete redesign of the game engine.

**NFR-009 — Testability**

Core game functionality shall be testable independently of the web application and its external dependencies.

## 4.4 Compatibility

**NFR-010 — Browser Compatibility**

The application shall support the agreed-upon set of modern web browsers.

The exact browser support matrix is TBD.

---

# 5. Out of Scope

The following features are not required for the initial release:

- Additional mathematical operators beyond basic arithmetic.
- Single-player gameplay against computer-controlled opponents.
- Automated difficulty adjustment.
- Ranked matchmaking.
- Persistent player statistics and leaderboards.
- User profiles and account customization.
- Spectator functionality.
- Custom user-created gamemodes.

These features may be considered for future releases.

---

# 6. Acceptance Criteria

The initial release shall be considered functionally complete when:

1. The system can generate a valid N × N board.
2. Players can construct equations through adjacent tile selection.
3. The system correctly validates tile paths.
4. The system correctly parses and evaluates supported mathematical expressions.
5. Invalid equations are rejected.
6. Valid equations are accepted.
7. Duplicate detection operates independently for each player.
8. Scores are calculated according to the active scoring rules.
9. Multiple players can participate in the same game session simultaneously.
10. The system can determine and display the winner after game completion.

---

# 7. Open Issues

The following decisions remain unresolved and must be clarified before their associated requirements can be finalized.

| ID | Issue |
|---|---|
| TBD-001 | What is the default board dimension? |
| TBD-002 | How are tile-generation percentages interpreted? |
| TBD-003 | Are individual digits and operators uniformly distributed? |
| TBD-004 | Is unary negation permitted at the beginning of an expression? |
| TBD-005 | Are fractional results permitted? |
| TBD-006 | Are negative results permitted? |
| TBD-007 | Are leading zeros prohibited in all circumstances? |
| TBD-008 | How is the minimum equation length calculated? |
| TBD-009 | What is the finalized scoring formula? |
| TBD-010 | Is the multi-digit bonus calculated per number or across the entire equation? |
| TBD-011 | What constitutes a duplicate equation beyond the currently defined equivalence rules? |
| TBD-012 | What is the game duration? |
| TBD-013 | How do players create and join game sessions? |
| TBD-014 | Are submissions visible to other players during an active round? |
| TBD-015 | How are ties handled? |
| TBD-016 | What happens when a player disconnects? |

---

# 8. Revision History

| Version | Date | Description |
|---|---|---|
| 0.1 | 2026-12-05 | Initial SRS draft based on game rules version 002. |
| 0.1.1 | 2026-12-17 | Update Equation rules. |
| 0.1.2 | 2026-12-30 | Update definitions, minimum digit count, and fix typo. |
| 0.1.3 | 2027-01-01 | Merge FR-025 into FR-020 to account for new duplicate rules. |
