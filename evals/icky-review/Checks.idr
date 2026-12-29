module Checks

import Glyph
import Diagnostic
import Located
import Source
import Token
import Scan
import Name
import Syntax
import Parse
import System

check : String -> Bool -> IO ()
check label result = putStrLn (label ++ (if result then " PASS" else " FAIL"))

tree : String -> Expr -> Bool
tree source expected =
  case parseWithWarnings source of
    Right (MkParseResult (MkProgram [actual]) []) => actual == expected
    _ => False

weak : String -> IO ()
weak input = do
  case parseWithWarnings input of
    Right (MkParseResult program []) => do
      check "enumeration" (show program == "[" ++ input ++ "]")
      check "wrappers" (parse input == Right program)
    _ => exitFailure

strong : String -> String -> IO ()
strong left right = do
  let infinity = FinalNoun (ConstantNoun Infinity)
  let negative = MkExpr [GlyphPiece Minus] infinity
  check "infinity" (tree "∞" (MkExpr [] infinity))
  check "minus" (tree "−∞" negative)
  check "group" (tree "⌖ (−∞)" (MkExpr [GlyphPiece Target] (FinalGroup negative)))
  check "epsilon" (tree "ε" (MkExpr [] (FinalNoun (ConstantNoun Epsilon))))
  case (nameFromString left, nameFromString right) of
    (Just x, Just a) => do
      check "element" (tree "x ∈ A" (MkExpr [NounPiece (NameNoun x), GlyphPiece ElementOf] (FinalNoun (NameNoun a))))
      check "contains" (tree "A ∋ x" (MkExpr [NounPiece (NameNoun a), GlyphPiece ContainsElement] (FinalNoun (NameNoun x))))
    _ => exitFailure

main : IO ()
main = do
  args <- getArgs
  case args of
    [_, "weak"] => weak "← → ⇐ ⇒ = ⌖ ↥ ↧ · ∘ ÷ × √ ² ³ ≠ ≟ λ ∞ − – ∈ ∋ image"
    [_, "strong"] => strong "x" "A"
    _ => exitFailure
