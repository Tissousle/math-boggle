# Math Boggle

## 1. What is Math Boggle?

Math Boggle is a browser-based multiplayer game inspired by the traditional word game Boggle.

Instead of searching for words, players search for mathematical equations.

Players are presented with an N × N board of tiles containing digits, arithmetic operators, and equals signs. By connecting adjacent tiles, players construct mathematical equations that satisfy the game's rules.

Players compete simultaneously to discover equations, accumulate points, and achieve the highest score before the round ends.

## 2. Project Goals

The primary goal of Math Boggle is to create an enjoyable and competitive mathematical puzzle game.

The project also aims to:

- Provide an extensible rules system that supports multiple gamemodes and scoring strategies.
- Support simultaneous multiplayer gameplay.
- Separate mathematical evaluation from game mechanics.
- Maintain a modular architecture that makes future development and experimentation straightforward.
- Provide an opportunity for contributors to experiment with functional programming and web development.

## 3. Gameplay Overview

A typical game consists of the following:

1. A game session is created, generating a randomized board of mathematical tiles.
2. Players join the game session.
3. Once the game begins, all players receive the same board and ruleset.
4. Players independently search for valid mathematical equations by connecting adjacent tiles.
5. Players submit their discoveries and receive points for valid, previously undiscovered equations.
6. When the round ends, the player with the highest score wins.

The exact gameplay requirements, including equation validity, scoring, and tile selection, are documented in [002-game-rules.md](002-game-rules.md).

## 4. Technical Overview

Math Boggle is intended to use a client-server architecture.

The project is divided into several major responsibilities:

- **Frontend:** Displays the board, handles player interaction, and communicates with the server.
- **Application Server:** Manages game sessions, player connections, and communication.
- **Game Engine:** Handles board operations, mathematical evaluation, rule validation, and scoring.

The backend is currently planned to use Haskell, with the frontend technology yet to be finalized.

The game engine is intended to be independent of the web application, allowing its functionality to be tested and reused separately.

## 5. Project Scope

The initial release is focused on establishing the core gameplay experience:

- Randomized mathematical boards.
- Basic arithmetic operations.
- Mathematical equation validation.
- Configurable scoring.
- Simultaneous multiplayer gameplay.

Potential future additions include:

- Additional mathematical operators.
- New gamemodes and scoring strategies.
- Customizable game rules.
- Player statistics and leaderboards.
- Additional board-generation options.

These features are not necessarily part of the initial release.

## 6. Project Status

Math Boggle is currently in the planning and design stage.

The game rules and initial software requirements are being established before implementation begins.

The project is open to contributions involving game design, mathematical rules, documentation, testing, and software development.

See [CONTRIBUTING.md](../CONTRIBUTING.md) for information about participating in the project.

---

## Documentation

| Document | Description |
|---|---|
| 001-project-overview.md | General introduction to the project |
| 002-game-rules.md | Gameplay mechanics and rules |
| 003-software-requirements.md | Functional and non-functional requirements |
| CONTRIBUTING.md | Contribution guidelines |
