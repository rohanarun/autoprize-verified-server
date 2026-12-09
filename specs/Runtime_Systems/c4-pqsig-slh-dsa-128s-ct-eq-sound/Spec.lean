namespace Autoprize

def PSlhDsa128s0CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PSlhDsa128s0CtDiff a b = 0 ↔ a = b

end Autoprize
