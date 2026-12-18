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
handleUnaryMinus (TokenVal a : TokenOp Subtract : TokenOp c : rest) =
  handleUnaryMinus (TokenVal (-a) : TokenOp c : rest)
handleUnaryMinus (TokenVal a : TokenOp Subtract : TokenVal c : rest) =
  (TokenVal (-a) : TokenOp Add : TokenVal c : rest)
handleUnaryMinus (a : rest) =
  a : handleUnaryMinus rest

tilesToExpressionTokens :: [Tile] -> [ExprToken]
tilesToExpressionTokens path =
  reverse (go path [digitToExprToken D0])
 where
  digitToRational :: Digit -> Rational
  digitToRational dig = x
   where
    TokenVal x = (digitToExprToken dig)

  appendDigit :: Rational -> Digit -> Rational
  appendDigit current digit =
    (current * 10) + digitToRational digit

  go :: Path -> [ExprToken] -> [ExprToken]
  go [] acc = acc
  go (Dig a : rest) (TokenVal z : tokens) =
    go rest (TokenVal (appendDigit z a) : tokens)
  go (Dig a : rest) (tokens) =
    go rest (handleUnaryMinus ((digitToExprToken a) : tokens))
  go (Op a : rest) (tokens) =
    go rest (TokenOp a : tokens)
