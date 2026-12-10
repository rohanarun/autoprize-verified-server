namespace Autoprize

def PD2CompressBrotliWinBits4ClampWin (w : Nat) : Nat := min w 24

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressBrotliWinBits4ClampWin w) ≤ 2 ^ 24

end Autoprize
