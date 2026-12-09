namespace Autoprize

def PTls130rttBloom0Chunk (rem : Nat) : Nat := min rem 8192

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls130rttBloom0Chunk rem ∧ PTls130rttBloom0Chunk rem ≤ 8192 ∧ PTls130rttBloom0Chunk rem ≤ rem

end Autoprize
