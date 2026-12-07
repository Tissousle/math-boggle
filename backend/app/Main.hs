module Main where

import Game.Board

printBoards :: Int -> IO ()
printBoards 0 = return ()
printBoards n = do
    board <- generateBoard 4
    putStrLn $ printableBoard board
    printBoards (n - 1)

main :: IO ()
main = do
    printBoards 6
