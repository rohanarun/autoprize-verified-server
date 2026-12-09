namespace Autoprize

def PDotRfc7858Len1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 512 ∧ used + fieldLen ≤ 65535 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDotRfc7858Len1ParseField f u = some u' → f ≤ 512 ∧ u' ≤ 65535 ∧ u ≤ u'

end Autoprize
