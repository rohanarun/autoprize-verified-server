namespace Autoprize

def PTls13RekeyAeadLim0Chunk (rem : Nat) : Nat := min rem 32768

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13RekeyAeadLim0Chunk rem ∧ PTls13RekeyAeadLim0Chunk rem ≤ 32768 ∧ PTls13RekeyAeadLim0Chunk rem ≤ rem

end Autoprize
