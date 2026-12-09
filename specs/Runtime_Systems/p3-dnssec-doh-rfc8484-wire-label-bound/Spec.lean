namespace Autoprize

def PDohRfc8484Wire1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 512 ∧ used + fieldLen ≤ 65535 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDohRfc8484Wire1ParseField f u = some u' → f ≤ 512 ∧ u' ≤ 65535 ∧ u ≤ u'

end Autoprize
