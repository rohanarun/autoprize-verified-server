namespace Autoprize

def PHttp11TeChunkedLast1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 4096 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11TeChunkedLast1ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 4096 ∧ u ≤ u'

end Autoprize
