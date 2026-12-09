namespace Autoprize

def PHttp11HeaderCap1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 100 ∧ used + fieldLen ≤ 8192 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11HeaderCap1ParseField f u = some u' → f ≤ 100 ∧ u' ≤ 8192 ∧ u ≤ u'

end Autoprize
