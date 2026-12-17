module Game.Types where

-- Defining a digit
data Digit
    = D0
    | D1
    | D2
    | D3
    | D4
    | D5
    | D6
    | D7
    | D8
    | D9
    deriving (Eq, Ord, Enum, Bounded, Show)

data Operation
    = Add
    | Subtract
    | Multiply
    | Divide
    deriving (Eq, Ord, Enum, Bounded, Show)

data Tile
    = Dig Digit
    | Op Operation
    | Equals
    deriving (Eq, Ord, Show)

data Position = Position
    { row :: Int
    , col :: Int
    }
    deriving (Eq, Ord, Show)

type Board = [[Tile]]

type Path = [Tile]

-- Convert a Tile to a Char representation of it.
toChar :: Tile -> Char
toChar tile = case tile of
    Dig d -> toEnum (fromEnum d + fromEnum '0')
    Op op -> case op of
        Add -> '+'
        Subtract -> '-'
        Multiply -> '×'
        Divide -> '÷'
    Equals -> '='
