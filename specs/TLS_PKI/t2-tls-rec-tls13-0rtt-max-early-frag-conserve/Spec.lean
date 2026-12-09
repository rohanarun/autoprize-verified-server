namespace Autoprize

def PTls130rttMaxEarly1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls130rttMaxEarly1Chunk rem + (rem - PTls130rttMaxEarly1Chunk rem) = rem

end Autoprize
