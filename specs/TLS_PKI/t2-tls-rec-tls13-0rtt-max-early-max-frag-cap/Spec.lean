namespace Autoprize

def PTls130rttMaxEarly0Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls130rttMaxEarly0Chunk rem ∧ PTls130rttMaxEarly0Chunk rem ≤ 16384 ∧ PTls130rttMaxEarly0Chunk rem ≤ rem

end Autoprize
