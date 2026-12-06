module Main where

import Test.Hspec

main :: IO ()
main = hspec $ do
    describe "Game.Board" $ do
        it "has tests here once board functionality is implemented" $ do
            True `shouldBe` True
