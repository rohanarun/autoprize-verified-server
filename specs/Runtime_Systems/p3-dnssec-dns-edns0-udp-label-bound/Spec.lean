namespace Autoprize

def PDnsEdns0Udp1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 1232 ∧ used + fieldLen ≤ 4096 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnsEdns0Udp1ParseField f u = some u' → f ≤ 1232 ∧ u' ≤ 4096 ∧ u ≤ u'

end Autoprize
