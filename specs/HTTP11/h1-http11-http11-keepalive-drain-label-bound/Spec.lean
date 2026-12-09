namespace Autoprize

def PHttp11KeepaliveDrain1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 128 ∧ used + fieldLen ≤ 65536 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11KeepaliveDrain1ParseField f u = some u' → f ≤ 128 ∧ u' ≤ 65536 ∧ u ≤ u'

end Autoprize
