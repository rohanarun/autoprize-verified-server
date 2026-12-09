namespace Autoprize

def PDnsQnameLen1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 255 ∧ used + fieldLen ≤ 512 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnsQnameLen1ParseField f u = some u' → f ≤ 255 ∧ u' ≤ 512 ∧ u ≤ u'

end Autoprize
