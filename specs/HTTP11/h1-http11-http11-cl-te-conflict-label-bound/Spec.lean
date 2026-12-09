namespace Autoprize

def PHttp11ClTeConflict1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 64 ∧ used + fieldLen ≤ 8192 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11ClTeConflict1ParseField f u = some u' → f ≤ 64 ∧ u' ≤ 8192 ∧ u ≤ u'

end Autoprize
