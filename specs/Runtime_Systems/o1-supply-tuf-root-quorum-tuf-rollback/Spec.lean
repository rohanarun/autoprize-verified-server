namespace Autoprize

def PO1SupplyTufRootQuorum1AcceptVer (trusted cand : Nat) : Option Nat :=
  if trusted ≤ cand then some cand else none

def Statement : Prop :=
  ∀ t c v : Nat, PO1SupplyTufRootQuorum1AcceptVer t c = some v → t ≤ v ∧ v = c

end Autoprize
