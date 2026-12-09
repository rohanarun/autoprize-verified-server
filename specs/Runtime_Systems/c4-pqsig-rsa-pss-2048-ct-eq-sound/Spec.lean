namespace Autoprize

def PRsaPss20480CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PRsaPss20480CtDiff a b = 0 ↔ a = b

end Autoprize
