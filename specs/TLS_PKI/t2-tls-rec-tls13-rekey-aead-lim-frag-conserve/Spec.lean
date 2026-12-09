namespace Autoprize

def PTls13RekeyAeadLim1Chunk (rem : Nat) : Nat := min rem 32768

def Statement : Prop :=
  ∀ rem : Nat, PTls13RekeyAeadLim1Chunk rem + (rem - PTls13RekeyAeadLim1Chunk rem) = rem

end Autoprize
