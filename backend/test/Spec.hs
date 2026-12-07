module Main where

import Game.Board
import Test.Hspec
import TestBoard

main :: IO ()
main = hspec $ do
    testBoard
