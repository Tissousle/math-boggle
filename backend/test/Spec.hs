module Main where

import Game.Board
import Test.Hspec
import TestBoard
import TestParser

main :: IO ()
main = hspec $ do
    testBoard
    testParser
