namespace Autoprize

def selectTierAux (idx : Nat) : List Nat → Option Nat
  | [] => none
  | cap :: rest => if 0 < cap then some idx else selectTierAux (idx + 1) rest

def selectTier (caps : List Nat) : Option Nat :=
  selectTierAux 0 caps

def Statement : Prop :=
  (∀ (c0 : Nat) (rest : List Nat), 0 < c0 → selectTier (c0 :: rest) = some 0) ∧
  (∀ (caps : List Nat) (k : Nat),
    selectTier caps = some k →
    ∃ cap : Nat, caps[k]? = some cap ∧ 0 < cap ∧
      ∀ j : Nat, j < k → caps[j]? = some 0)

end Autoprize