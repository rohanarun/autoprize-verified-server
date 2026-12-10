namespace Autoprize

def PD2CompressStreamFlushEof4ClampWin (w : Nat) : Nat := min w 4096

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressStreamFlushEof4ClampWin w) ≤ 2 ^ 4096

end Autoprize
