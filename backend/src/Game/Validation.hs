module Game.Validation where

import Game.Equation
import Game.Parser

--  TODO: Check paths and mathematical validity.

-- Structural Validation

-- Mathematical Validation
evaluateExpression :: Expression -> Rational
evaluateExpression (ExprVal x) = x
evaluateExpression (ExprAdd a b) = evaluateExpression a + evaluateExpression b
evaluateExpression (ExprSub a b) = evaluateExpression a - evaluateExpression b
evaluateExpression (ExprMul a b) = evaluateExpression a * evaluateExpression b
evaluateExpression (ExprDiv a b) = evaluateExpression a / evaluateExpression b

-- evaluateEquation :: Equation -> Bool
-- evaluateEquation (a, b) =
--  if evaluateExpression a == evaluateExpression b
--    then True
--    else False
