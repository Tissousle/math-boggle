module Game.Parser where

import Game.Equation
import Game.Types

--  TODO: Convert tile sequences into expressions

digitToExprToken :: Digit -> ExprToken
digitToExprToken d = TokenVal (toRational (fromEnum d))

-- Use this when a number is added after an operation.
handleUnaryMinus :: [ExprToken] -> [ExprToken]
handleUnaryMinus [] = []
handleUnaryMinus [a] = [a]
handleUnaryMinus [a, b] =
  -- Handle cases like -4, -9
  case a of
    TokenVal a ->
      case b of
        TokenOp Subtract ->
          [TokenVal (a * (-1))]
handleUnaryMinus (a : b : c : ds) =
  case a of
    TokenVal z ->
      case b of
        TokenOp Subtract ->
          case c of
            TokenOp _ ->
              let
                num = (-1 * z)
               in
                handleUnaryMinus (TokenVal num : c : ds) -- Must do it recursively as we don't know how many minus signs there are
            TokenVal _ ->
              let
                num = (-1 * z)
               in
                (TokenVal num : TokenOp Add : c : ds) -- No need for recursion since there's a digit.
        _ -> a : b : c : ds
    _ -> a : b : c : ds

pathToExpressionTokens :: Path -> [ExprToken]
pathToExpressionTokens path = helper path [digitToExprToken D0]
 where
  helper :: Path -> [ExprToken] -> [ExprToken]
  helper [] acc = reverse acc
  helper (a : bs) (z : ys) = case a of
    Dig a -> case z of
      TokenVal z ->
        -- Digit after digit
        let
          TokenVal dig = (digitToExprToken a)
          acc = TokenVal ((z * 10) + (dig)) : ys
         in
          helper bs acc
      TokenOp z ->
        -- Digit after operator
        helper
          bs
          (handleUnaryMinus ((digitToExprToken a) : ys))
    Op a -> case z of
      TokenVal z ->
        -- Operator after digit
        helper bs (TokenOp a : ys)
      TokenOp z ->
        -- Operator after operator
        helper bs (TokenOp a : ys)
