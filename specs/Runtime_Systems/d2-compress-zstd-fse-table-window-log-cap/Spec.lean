namespace Autoprize

def PD2CompressZstdFseTable4ClampWin (w : Nat) : Nat := min w 12

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressZstdFseTable4ClampWin w) ≤ 2 ^ 12

end Autoprize
