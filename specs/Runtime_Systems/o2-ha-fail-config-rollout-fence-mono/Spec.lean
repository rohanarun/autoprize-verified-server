namespace Autoprize

def PO2HaFailConfigRollout0AcceptWrite (highest tok : Nat) : Option Nat :=
  if highest ≤ tok then some tok else none

def Statement : Prop :=
  ∀ h t v : Nat, t < h → PO2HaFailConfigRollout0AcceptWrite h t = none

end Autoprize
