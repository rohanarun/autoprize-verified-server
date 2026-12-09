namespace Autoprize

def PTls13KtlsRxOffload1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls13KtlsRxOffload1Chunk rem + (rem - PTls13KtlsRxOffload1Chunk rem) = rem

end Autoprize
