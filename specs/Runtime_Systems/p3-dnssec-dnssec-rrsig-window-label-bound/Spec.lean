namespace Autoprize

def PDnssecRrsigWindow1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 3600 ∧ used + fieldLen ≤ 86400 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnssecRrsigWindow1ParseField f u = some u' → f ≤ 3600 ∧ u' ≤ 86400 ∧ u ≤ u'

end Autoprize
