namespace Autoprize

def PD2CompressHttpCeChain4ClampWin (w : Nat) : Nat := min w 3

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressHttpCeChain4ClampWin w) ≤ 2 ^ 3

end Autoprize
