namespace Autoprize

def PHttp11HostAuthority1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 64 ∧ used + fieldLen ≤ 255 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11HostAuthority1ParseField f u = some u' → f ≤ 64 ∧ u' ≤ 255 ∧ u ≤ u'

end Autoprize
