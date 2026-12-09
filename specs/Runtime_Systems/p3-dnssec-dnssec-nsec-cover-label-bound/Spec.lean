namespace Autoprize

def PDnssecNsecCover1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 64 ∧ used + fieldLen ≤ 256 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnssecNsecCover1ParseField f u = some u' → f ≤ 64 ∧ u' ≤ 256 ∧ u ≤ u'

end Autoprize
