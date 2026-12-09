namespace Autoprize

def PDnsBailiwickCheck1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 255 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnsBailiwickCheck1ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 255 ∧ u ≤ u'

end Autoprize
