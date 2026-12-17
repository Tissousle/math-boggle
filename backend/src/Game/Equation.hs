module Game.Equation where

import Game.Types

--  TODO: Define expression representation

-- Expression: Abstract Syntax Tree
-- Can be a ExprVal (Rational number)
-- ExprAdd, ExprSub, ExprMul, ExprDiv are the operations
data Expression
  = ExprVal Rational
  | ExprAdd Expression Expression
  | ExprSub Expression Expression
  | ExprMul Expression Expression
  | ExprDiv Expression Expression

data ExprToken
  = TokenVal Rational
  | TokenOp Operation
  deriving (Eq, Show)

-- Equation: Expression = Expression = ...
type Equation = [Expression]
