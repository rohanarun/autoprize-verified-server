namespace Autoprize

def PD2CompressZstdWindowLog4ClampWin (w : Nat) : Nat := min w 27

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressZstdWindowLog4ClampWin w) ≤ 2 ^ 27

end Autoprize
