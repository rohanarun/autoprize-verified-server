namespace Autoprize

def PDaneTlsa2011ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 64 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDaneTlsa2011ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 64 ∧ u ≤ u'

end Autoprize
