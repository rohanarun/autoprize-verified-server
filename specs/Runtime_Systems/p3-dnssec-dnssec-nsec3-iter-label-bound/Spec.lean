namespace Autoprize

def PDnssecNsec3Iter1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 50 ∧ used + fieldLen ≤ 150 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnssecNsec3Iter1ParseField f u = some u' → f ≤ 50 ∧ u' ≤ 150 ∧ u ≤ u'

end Autoprize
