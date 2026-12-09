namespace Autoprize

def PEd448Goldilocks0CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PEd448Goldilocks0CtDiff a b = 0 ↔ a = b

end Autoprize
