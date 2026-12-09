namespace Autoprize

def PRsaPss40960CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PRsaPss40960CtDiff a b = 0 ↔ a = b

end Autoprize
