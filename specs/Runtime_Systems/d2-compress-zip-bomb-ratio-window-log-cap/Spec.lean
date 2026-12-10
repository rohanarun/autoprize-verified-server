namespace Autoprize

def PD2CompressZipBombRatio4ClampWin (w : Nat) : Nat := min w 100

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressZipBombRatio4ClampWin w) ≤ 2 ^ 100

end Autoprize
