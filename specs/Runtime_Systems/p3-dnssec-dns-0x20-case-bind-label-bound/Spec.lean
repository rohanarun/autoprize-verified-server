namespace Autoprize

def PDns0x20CaseBind1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 63 ∧ used + fieldLen ≤ 255 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDns0x20CaseBind1ParseField f u = some u' → f ≤ 63 ∧ u' ≤ 255 ∧ u ≤ u'

end Autoprize
