-- Implement board construction and adjacency
module Game.Board where

import Control.Monad (replicateM)
import Game.Types
import List.Shuffle (shuffleIO)
import System.Random

-- Board Generators

-- Constructs a board filled with plus signs.
-- Useful for testing.
constructBoard :: Int -> Board
constructBoard n = [[Op Plus | _ <- [1 .. n]] | _ <- [1 .. n]]

-- Gets the amount of tiles, based on percentage. (Rounded up)
ceilPercent :: Int -> Int -> Int
ceilPercent percentage total =
  (percentage * total + 99) `div` 100

-- Converts a board into a printable string.
printableBoard :: Board -> String
printableBoard board =
  unlines [unwords [[toChar tile] | tile <- row] | row <- board]

-- START IO FUNCTIONS --
--
-- Generates a random digit tile.
randomDigit :: IO Tile
randomDigit = do
  n <- randomRIO (0, 9 :: Int)
  pure $ Dig (toEnum n)

-- Generates a random operator tile.
randomOperator :: IO Tile
randomOperator = do
  n <- randomRIO (0, 3 :: Int)
  pure $ Op (toEnum n)

-- Generates a random tile, equal proportion equal category.
randomTile :: IO Tile
randomTile = do
  category <- randomRIO (0, 2 :: Int)
  case category of
    0 -> randomDigit
    1 -> randomOperator
    _ -> pure Equals

listToRows :: Int -> [a'] -> [[a']]
listToRows n [] = [] :: [[a']]
listToRows n l =
  take n l
    : listToRows n (drop n l)

-- Generates an n x n random board.
generateBoard :: Int -> IO Board
generateBoard n = do
  let numTiles = n * n
      digitAmnt = ceilPercent 50 numTiles
      operatorAmnt = ceilPercent 20 numTiles
      equalAmnt = ceilPercent 16 numTiles
      randomAmnt = numTiles - digitAmnt - operatorAmnt - equalAmnt

  digitTiles <- replicateM digitAmnt randomDigit
  operatorTiles <- replicateM operatorAmnt randomOperator
  equalTiles <- pure [Equals | _ <- [1 .. equalAmnt]]
  randomTiles <- replicateM randomAmnt randomTile

  totalTiles <- pure (digitTiles ++ operatorTiles ++ equalTiles ++ randomTiles)

  shuffledTiles <- shuffleIO totalTiles

  pure $ listToRows n shuffledTiles
