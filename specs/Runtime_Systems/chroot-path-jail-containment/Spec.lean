namespace Autoprize

def dotDot : Nat := 0   -- sentinel representing ".."
def dot    : Nat := 1   -- sentinel representing "."

def resolveRel : List Nat -> List Nat -> List Nat
  | acc, [] => acc.reverse
  | acc, seg :: rest =>
      if seg = dot then resolveRel acc rest
      else if seg = dotDot then resolveRel acc.tail rest
      else resolveRel (seg :: acc) rest

def resolveJailed (baseDir rel : List Nat) : List Nat :=
  baseDir ++ resolveRel [] rel

def Statement : Prop :=
  ∀ (baseDir rel : List Nat),
    (∀ s ∈ baseDir, s ≠ dotDot) ->
    (resolveJailed baseDir rel).take baseDir.length = baseDir ∧
    dotDot ∉ resolveJailed baseDir rel

end Autoprize
