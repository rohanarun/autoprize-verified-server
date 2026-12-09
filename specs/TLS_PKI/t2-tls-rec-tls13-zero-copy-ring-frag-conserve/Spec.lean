namespace Autoprize

def PTls13ZeroCopyRing1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls13ZeroCopyRing1Chunk rem + (rem - PTls13ZeroCopyRing1Chunk rem) = rem

end Autoprize
