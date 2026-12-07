module TestBoard where

import Game.Board
import Game.Types
import Test.Hspec

testBoard :: Spec
testBoard = do
    describe "Game.Board" $ do
        it "generates a board" $
            constructBoard 2
                `shouldBe` [ [Op Plus, Op Plus]
                           , [Op Plus, Op Plus]
                           ]

        it "generates the right string" $
            printableBoard (constructBoard 2)
                `shouldBe` "+ +\n+ +\n"
