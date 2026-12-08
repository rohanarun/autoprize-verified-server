namespace Autoprize

def levelCap (base ratio i : Nat) : Nat :=
  base * ratio ^ i

def totalBytes : List Nat → Nat
  | [] => 0
  | x :: xs => x + totalBytes xs

def LevelsWithinCap (base ratio : Nat) : Nat → List Nat → Prop
  | _, [] => True
  | i, sz :: rest => sz ≤ levelCap base ratio i ∧ LevelsWithinCap base ratio (i + 1) rest

def Statement : Prop :=
  ∀ (base ratio : Nat) (levels : List Nat),
    ratio ≥ 2 →
    LevelsWithinCap base ratio 0 levels →
    totalBytes levels * (ratio - 1) ≤ base * (ratio ^ levels.length - 1)

end Autoprize