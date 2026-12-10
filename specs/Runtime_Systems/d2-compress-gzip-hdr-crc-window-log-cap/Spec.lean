namespace Autoprize

def PD2CompressGzipHdrCrc4ClampWin (w : Nat) : Nat := min w 65536

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressGzipHdrCrc4ClampWin w) ≤ 2 ^ 65536

end Autoprize
