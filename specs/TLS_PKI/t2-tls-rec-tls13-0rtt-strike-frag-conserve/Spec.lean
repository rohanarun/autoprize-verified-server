namespace Autoprize

def PTls130rttStrike1Chunk (rem : Nat) : Nat := min rem 4096

def Statement : Prop :=
  ∀ rem : Nat, PTls130rttStrike1Chunk rem + (rem - PTls130rttStrike1Chunk rem) = rem

end Autoprize
