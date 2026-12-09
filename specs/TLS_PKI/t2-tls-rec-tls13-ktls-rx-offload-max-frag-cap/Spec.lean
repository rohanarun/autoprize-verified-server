namespace Autoprize

def PTls13KtlsRxOffload0Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13KtlsRxOffload0Chunk rem ∧ PTls13KtlsRxOffload0Chunk rem ≤ 16384 ∧ PTls13KtlsRxOffload0Chunk rem ≤ rem

end Autoprize
