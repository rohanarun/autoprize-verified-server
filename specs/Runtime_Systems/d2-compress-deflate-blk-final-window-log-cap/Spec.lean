namespace Autoprize

def PD2CompressDeflateBlkFinal4ClampWin (w : Nat) : Nat := min w 16

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressDeflateBlkFinal4ClampWin w) ≤ 2 ^ 16

end Autoprize
