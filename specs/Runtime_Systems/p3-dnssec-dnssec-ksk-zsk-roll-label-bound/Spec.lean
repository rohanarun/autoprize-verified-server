namespace Autoprize

def PDnssecKskZskRoll1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 128 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnssecKskZskRoll1ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 128 ∧ u ≤ u'

end Autoprize
