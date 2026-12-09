namespace Autoprize

def PTls130rttStrike0Chunk (rem : Nat) : Nat := min rem 4096

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls130rttStrike0Chunk rem ∧ PTls130rttStrike0Chunk rem ≤ 4096 ∧ PTls130rttStrike0Chunk rem ≤ rem

end Autoprize
