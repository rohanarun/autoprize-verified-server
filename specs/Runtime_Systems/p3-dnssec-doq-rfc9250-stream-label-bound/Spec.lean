namespace Autoprize

def PDoqRfc9250Stream1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 512 ∧ used + fieldLen ≤ 65535 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDoqRfc9250Stream1ParseField f u = some u' → f ≤ 512 ∧ u' ≤ 65535 ∧ u ≤ u'

end Autoprize
