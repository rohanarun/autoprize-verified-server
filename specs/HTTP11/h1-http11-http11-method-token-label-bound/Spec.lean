namespace Autoprize

def PHttp11MethodToken1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 16 ∧ used + fieldLen ≤ 64 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11MethodToken1ParseField f u = some u' → f ≤ 16 ∧ u' ≤ 64 ∧ u ≤ u'

end Autoprize
