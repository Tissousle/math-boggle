module Game.Parser where

import Control.Exception (handle)
import Game.Equation
import Game.Types

--  TODO: Convert tile sequences into expressions

digitToExprToken :: Digit -> ExprToken
digitToExprToken d = TokenVal (toRational (fromEnum d))

-- Use this when a number is added after an operation.
handleUnaryMinus :: [ExprToken] -> [ExprToken]
handleUnaryMinus [] = []
handleUnaryMinus [TokenVal a, TokenOp Subtract] =
  [TokenVal (-a)]
handleUnaryMinus (TokenVal a : TokenOp Subtract : TokenOp c : ds) =
  handleUnaryMinus (TokenVal (-a) : TokenOp c : ds)
handleUnaryMinus (TokenVal a : TokenOp Subtract : TokenVal c : ds) =
  (TokenVal (-a) : TokenOp Add : TokenVal c : ds)
handleUnaryMinus (a : rest) =
  a : handleUnaryMinus rest

tilesToExpressionTokens :: [Tile] -> [ExprToken]
tilesToExpressionTokens path = helper path [digitToExprToken D0]
 where
  helper :: Path -> [ExprToken] -> [ExprToken]
  helper [] acc = reverse acc
  helper (Dig a : bs) (TokenVal z : ys) = helper bs acc
   where
    TokenVal dig = (digitToExprToken a)
    acc = TokenVal ((z * 10) + dig) : ys
  helper (Dig a : bs) (ys) =
    helper bs (handleUnaryMinus ((digitToExprToken a) : ys))
  helper (Op a : bs) (ys) =
    helper bs (TokenOp a : ys)
