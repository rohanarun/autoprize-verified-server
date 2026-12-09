namespace Autoprize

def PHpkePqCombiner9CtLen (uLen vLen : Nat) : Nat := 4 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PHpkePqCombiner9CtLen u1 v ≤ PHpkePqCombiner9CtLen u2 v

end Autoprize
