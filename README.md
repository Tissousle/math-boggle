# math-boggle
A boggle-like game where you create equations

## Understanding the Repo

Jump down to [Running](#running) if you want to run the program!

The [docs](./docs/) folder contains important documentation, such as:
- `001-project-overview.md` — Overview of the project ([link](./docs/001-project-overview.md))
- `002-game-rules.md` — Rules of the game ([link](./docs/002-game-rules.md))
- `003-software-requirements.md` — Software requirements specification ([link](./docs/003-software-requirements.md))
- `004-software-architecture.md` — Overview of the architecture of the project ([link](./docs/004-software-architecture.md))

The [backend](./backend/) is written in Haskell:
- The [Game](./backend/src/Game/) directory includes the game library. All game logic is in there.
- The [Server](./backend/src/Server/) directory includes the server.

The [frontend](./frontend/) does not exist yet. Come back later!

# Running

## Requirements

- GHC version `9.10` or higher
- Cabal version `3.0` or higher

### Backend

Open up your terminal into a safe directory.

`git clone https://github.com/Tissousle/math-boggle.git`

`cd math-boggle/backend`

`cabal run` will run the main program

`cabal tests` will run unit tests
