module TestBoard where

import Game.Board
import Game.Types
import Test.Hspec

testBoard :: Spec
testBoard = do
    describe "Game.Board" $ do
        it "constructs a board" $
            constructBoard 2
                `shouldBe` [ [Op Plus, Op Plus]
                           , [Op Plus, Op Plus]
                           ]

        it "takes the correct ceiling of a percent" $ do
            ceilPercent 35 16 `shouldBe` 6
            ceilPercent 25 16 `shouldBe` 4
            ceilPercent 16 16 `shouldBe` 3

        it "generates the right string" $
            printableBoard (constructBoard 2)
                `shouldBe` "+ +\n+ +\n"

        it "converts a list to rows" $
            listToRows 3 [1, 2, 3, 4, 5, 6, 7, 8, 9]
                `shouldBe` [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
