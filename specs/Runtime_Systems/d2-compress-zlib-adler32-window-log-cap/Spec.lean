namespace Autoprize

def PD2CompressZlibAdler324ClampWin (w : Nat) : Nat := min w 31

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressZlibAdler324ClampWin w) ≤ 2 ^ 31

end Autoprize
