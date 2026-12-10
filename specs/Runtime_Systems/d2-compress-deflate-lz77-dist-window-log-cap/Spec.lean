namespace Autoprize

def PD2CompressDeflateLz77Dist4ClampWin (w : Nat) : Nat := min w 32768

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressDeflateLz77Dist4ClampWin w) ≤ 2 ^ 32768

end Autoprize
