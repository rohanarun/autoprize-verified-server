namespace Autoprize

def PDnssecDsDnskey1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 256 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnssecDsDnskey1ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 256 ∧ u ≤ u'

end Autoprize
