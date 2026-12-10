namespace Autoprize

def PD2CompressDeflateHuffKraft4ClampWin (w : Nat) : Nat := min w 15

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressDeflateHuffKraft4ClampWin w) ≤ 2 ^ 15

end Autoprize
