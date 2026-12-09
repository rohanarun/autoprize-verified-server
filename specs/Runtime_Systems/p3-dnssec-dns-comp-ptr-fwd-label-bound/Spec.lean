namespace Autoprize

def PDnsCompPtrFwd1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 64 ∧ used + fieldLen ≤ 512 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnsCompPtrFwd1ParseField f u = some u' → f ≤ 64 ∧ u' ≤ 512 ∧ u ≤ u'

end Autoprize
