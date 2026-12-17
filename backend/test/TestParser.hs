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
       in
        do
          handleUnaryMinus a `shouldBe` a
          handleUnaryMinus b `shouldBe` (TokenVal (-5) : TokenOp Add : a)
          handleUnaryMinus c `shouldBe` (TokenVal 3 : TokenOp Add : a)
          handleUnaryMinus d `shouldBe` [TokenVal (-3)]

    it "creates a list of ExprTokens from a Path" $
      pendingWith "don't feel like writing unit tests right now"
