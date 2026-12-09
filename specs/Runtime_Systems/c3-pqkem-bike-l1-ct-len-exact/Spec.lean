namespace Autoprize

def PBikeL19CtLen (uLen vLen : Nat) : Nat := 2 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PBikeL19CtLen u1 v ≤ PBikeL19CtLen u2 v

end Autoprize
