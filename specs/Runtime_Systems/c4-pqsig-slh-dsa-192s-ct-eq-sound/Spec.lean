namespace Autoprize

def PSlhDsa192s0CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PSlhDsa192s0CtDiff a b = 0 ↔ a = b

end Autoprize
