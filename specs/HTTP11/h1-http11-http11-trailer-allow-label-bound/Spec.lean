namespace Autoprize

def PHttp11TrailerAllow1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 64 ∧ used + fieldLen ≤ 4096 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11TrailerAllow1ParseField f u = some u' → f ≤ 64 ∧ u' ≤ 4096 ∧ u ≤ u'

end Autoprize
