namespace Autoprize

def PTls13KtlsTxOffload1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls13KtlsTxOffload1Chunk rem + (rem - PTls13KtlsTxOffload1Chunk rem) = rem

end Autoprize
