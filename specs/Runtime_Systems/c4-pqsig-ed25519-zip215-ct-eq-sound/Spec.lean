namespace Autoprize

def PEd25519Zip2150CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PEd25519Zip2150CtDiff a b = 0 ↔ a = b

end Autoprize
