namespace Autoprize

def PHttp11UriNorm1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 64 ∧ used + fieldLen ≤ 2048 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11UriNorm1ParseField f u = some u' → f ≤ 64 ∧ u' ≤ 2048 ∧ u ≤ u'

end Autoprize
