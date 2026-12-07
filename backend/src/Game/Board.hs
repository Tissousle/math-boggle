module Game.Board where

import Game.Types

--  TODO: Implement board construction and adjacency

-- type Board = [[Tile]]

-- A board must be square.
constructBoard :: Int -> Board
constructBoard n = [[Op Plus | i <- [1 .. n]] | j <- [1 .. n]]

printableBoard :: Board -> String
printableBoard board =
  unlines [unwords [[toChar tile] | tile <- row] | row <- board]
