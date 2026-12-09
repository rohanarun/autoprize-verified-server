namespace Autoprize

def PTls13RecLimitExt1Chunk (rem : Nat) : Nat := min rem 4096

def Statement : Prop :=
  ∀ rem : Nat, PTls13RecLimitExt1Chunk rem + (rem - PTls13RecLimitExt1Chunk rem) = rem

end Autoprize
