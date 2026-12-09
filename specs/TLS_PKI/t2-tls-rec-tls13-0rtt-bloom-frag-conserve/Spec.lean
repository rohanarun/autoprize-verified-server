namespace Autoprize

def PTls130rttBloom1Chunk (rem : Nat) : Nat := min rem 8192

def Statement : Prop :=
  ∀ rem : Nat, PTls130rttBloom1Chunk rem + (rem - PTls130rttBloom1Chunk rem) = rem

end Autoprize
