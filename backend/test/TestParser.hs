module TestParser where

import Control.Exception (handle)
import Game.Equation
import Game.Parser
import Game.Types
import Test.Hspec

testParser :: Spec
testParser = do
  describe "Game.Parser" $ do
    it "converts a digit to its ExprToken equivalent" $
      let
        a = D9
        b = D3
        c = D0
        d = D8
       in
        do
          digitToExprToken a `shouldBe` TokenVal 9
          digitToExprToken b `shouldBe` TokenVal 3
          digitToExprToken c `shouldBe` TokenVal 0
          digitToExprToken d `shouldBe` TokenVal 8

    it "handles unary minus" $
      let
        -- TODO: add more unit tests
        a = [TokenVal 3, TokenOp Add, TokenVal 52, TokenOp Subtract, TokenOp Add, TokenVal 0]
        b = TokenVal 5 : TokenOp Subtract : a
        c = TokenVal 3 : TokenOp Subtract : TokenOp Subtract : a
        d = [TokenVal 3, TokenOp Subtract]
        e = [TokenVal 5, TokenOp Subtract, TokenOp Subtract, TokenOp Subtract, TokenOp Subtract, TokenVal 7]
       in
        do
          handleUnaryMinus a `shouldBe` [TokenVal 3, TokenOp Add, TokenVal (-52), TokenOp Add, TokenVal 0]
          handleUnaryMinus b `shouldBe` (TokenVal (-5) : TokenOp Add : a)
          handleUnaryMinus c `shouldBe` (TokenVal 3 : TokenOp Add : a)
          handleUnaryMinus d `shouldBe` [TokenVal (-3)]
          handleUnaryMinus e `shouldBe` [TokenVal 5, TokenOp Add, TokenVal 7]

    it "creates a list of ExprTokens from a [Tile]" $
      let
        a = [Dig D0]
        b = [Dig D3, Op Divide, Dig D1]
        c = [Dig D4, Dig D8, Op Multiply, Dig D2, Op Add, Dig D5]
        d = [Op Subtract, Dig D9, Op Subtract, Op Subtract, Dig D7]
        e = [Dig D1, Op Subtract, Op Subtract, Op Subtract, Dig D9]
       in
        do
          tilesToExpressionTokens a
            `shouldBe` [TokenVal 0]
          tilesToExpressionTokens b
            `shouldBe` [TokenVal 3, TokenOp Divide, TokenVal 1]
          tilesToExpressionTokens c
            `shouldBe` [TokenVal 48, TokenOp Multiply, TokenVal 2, TokenOp Add, TokenVal 5]
          -- NOTE: test case d is this way due to the weird way we add D0 to the start in the function. it's equivalent and that's all that matters
          tilesToExpressionTokens d
            `shouldBe` [TokenVal 0, TokenOp Add, TokenVal (-9), TokenOp Add, TokenVal 7]
          tilesToExpressionTokens e
            `shouldBe` [TokenVal 1, TokenOp Add, TokenVal (-9)]
