namespace Autoprize

def PDnsCacheTtlDecay1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 300 ∧ used + fieldLen ≤ 86400 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnsCacheTtlDecay1ParseField f u = some u' → f ≤ 300 ∧ u' ≤ 86400 ∧ u ≤ u'

end Autoprize
