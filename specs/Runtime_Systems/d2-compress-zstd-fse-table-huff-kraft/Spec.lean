namespace Autoprize

def PD2CompressZstdFseTable3AddSym (sum w maxSum : Nat) : Option Nat :=
  if sum + w ≤ maxSum then some (sum + w) else none

def Statement : Prop :=
  ∀ s w m s' : Nat, PD2CompressZstdFseTable3AddSym s w m = some s' → s ≤ s' ∧ s' ≤ m

end Autoprize
